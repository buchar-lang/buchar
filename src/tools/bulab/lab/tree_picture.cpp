// =============================================
// File: src\tools\bulab\lab\tree_picture.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

// `--tree svg` and `--tree html`: the tree as a picture bulab lays out
// itself, so it is complete without a script or a renderer; the page adds a
// script for reading it, never for drawing it.

#include "tree_render.hpp"

#include "tree_layout.hpp"

#include <algorithm>
#include <cstdio>
#include <string>
#include <utility>
#include <vector>

namespace bulab {
namespace {

const char* const kFontFamily =
    "ui-monospace, 'Cascadia Mono', Consolas, 'DejaVu Sans Mono', monospace";
const char* const kDot = " \xC2\xB7 ";   // " · "

// One decimal place, without a trailing ".0": stable across runs, short in
// the file.
std::string num(double v) {
  char buf[32];
  std::snprintf(buf, sizeof buf, "%.1f", v);
  std::string s = buf;
  if (s.size() > 2 && s.compare(s.size() - 2, 2, ".0") == 0) s.resize(s.size() - 2);
  if (s == "-0") s = "0";
  return s;
}

std::string xml_escape(const std::string& s) {
  std::string out;
  for (char c : s) {
    switch (c) {
      case '&':  out += "&amp;";  break;
      case '<':  out += "&lt;";   break;
      case '>':  out += "&gt;";   break;
      case '"':  out += "&quot;"; break;
      case '\'': out += "&#39;";  break;
      default:   out += c;
    }
  }
  return out;
}

// The tokens a node's highlight runs over, as indices into the source's
// tokens. A node records the token the parser stood on when it created the
// node, and only that, so the span is derived:
//   - a leaf covers its own token;
//   - a node created after its operands stood on the token after them - a
//     closing bracket, the end of the file - and had read everything before
//     it, so it covers its first operand up to the token before its own;
//   - a node created on its first token, before or among its operands - a
//     statement on its keyword - covers that token up to its last operand.
struct Span {
  int first = -1;
  int last = -1;
};

std::vector<Span> spans_of(const Picture& p, const SourceText& text) {
  std::vector<Span> spans(p.boxes.size());
  for (std::size_t i = p.boxes.size(); i-- > 0;) {
    const TreeNode& n = *p.boxes[i].node;
    const int own = n.hasToken ? text.tokenAt(n.line, n.column, n.token == "TK_EOF") : -1;
    Span below;
    for (int c : p.boxes[i].children) {
      const Span& cs = spans[static_cast<std::size_t>(c)];
      if (cs.first < 0) continue;
      below.first = below.first < 0 ? cs.first : std::min(below.first, cs.first);
      below.last = std::max(below.last, cs.last);
    }
    Span s;
    if (below.first < 0) {
      if (own >= 0) s.first = s.last = own;
    } else if (own > below.last) {
      s.first = below.first;
      s.last = own - 1;
    } else {
      s.first = own >= 0 ? std::min(below.first, own) : below.first;
      s.last = below.last;
    }
    spans[i] = s;
  }
  return spans;
}

std::string position(std::pair<unsigned, unsigned> p) {
  return std::to_string(p.first) + ":" + std::to_string(p.second);
}

// What the page's readout says about a node.
std::string info(const Box& b, const Span& s, const SourceText& text) {
  std::string out = b.node->type + kDot;
  out += b.node->hasToken ? "token " + token_label(*b.node) : std::string("no token");
  out += kDot;
  if (s.first < 0) return out + "no source span";
  const TokenExtent& first = text.tokens[static_cast<std::size_t>(s.first)];
  const TokenExtent& last = text.tokens[static_cast<std::size_t>(s.last)];
  if (last.end == first.begin) return out + "source at the end of the file";
  out += "source " + position({first.line, first.column}) + " to " +
         position(text.positionOf(last.end - 1));
  return out;
}

// The edges, then the boxes over them. `spans` and `text` are given for the
// page, which needs each node's readout and highlight; the bare SVG has
// neither.
void draw(const Picture& p, const std::vector<Span>* spans, const SourceText* text,
          std::string& out) {
  for (std::size_t i = 1; i < p.boxes.size(); ++i) {
    const Box& b = p.boxes[i];
    const Box& parent = p.boxes[static_cast<std::size_t>(b.parent)];
    const double y0 = parent.y + parent.height;
    const double ym = (y0 + b.y) / 2;
    out += "<g class=\"edge\" id=\"e" + std::to_string(i) + "\"><path d=\"M" + num(parent.x) +
           " " + num(y0) + " C" + num(parent.x) + " " + num(ym) + " " + num(b.x) + " " +
           num(ym) + " " + num(b.x) + " " + num(b.y) + "\"/><text x=\"" + num(b.x) +
           "\" y=\"" + num(b.y - 5) + "\">" + xml_escape(b.edge) + "</text></g>\n";
  }

  for (std::size_t i = 0; i < p.boxes.size(); ++i) {
    const Box& b = p.boxes[i];
    const double left = b.x - b.width / 2;
    out += "<g class=\"node\" id=\"n" + std::to_string(i) + "\"";
    if (b.parent >= 0) out += " data-parent=\"n" + std::to_string(b.parent) + "\"";
    if (spans) {
      const Span& s = (*spans)[i];
      out += " tabindex=\"0\" data-info=\"" + xml_escape(info(b, s, *text)) + "\"";
      if (s.first >= 0)
        out += " data-first=\"" + std::to_string(s.first) + "\" data-last=\"" +
               std::to_string(s.last) + "\"";
    }
    out += ">";
    if (b.node->hasToken) out += "<title>" + xml_escape(token_label(*b.node)) + "</title>";
    out += "<rect x=\"" + num(left) + "\" y=\"" + num(b.y) + "\" width=\"" + num(b.width) +
           "\" height=\"" + num(b.height) + "\" rx=\"4\"/>";
    for (std::size_t l = 0; l < b.lines.size(); ++l) {
      out += "<text class=\"" + std::string(l == 0 ? "type" : "field") + "\" x=\"" +
             num(left + kPadX) + "\" y=\"" +
             num(b.y + kPadY + static_cast<double>(l) * kLineHeight + kFontSize) + "\">" +
             xml_escape(b.lines[l]) + "</text>";
    }
    if (spans && !b.children.empty()) {
      const double cy = b.y + b.height;
      out += "<g class=\"toggle\"><circle cx=\"" + num(b.x) + "\" cy=\"" + num(cy) +
             "\" r=\"7\"/><text x=\"" + num(b.x) + "\" y=\"" + num(cy + 4) +
             "\">\xE2\x88\x92</text></g>";   // "−"
    }
    out += "</g>\n";
  }
}

std::string svg_open(const Picture& p, const char* id) {
  std::string out = "<svg xmlns=\"http://www.w3.org/2000/svg\"";
  if (id) out += std::string(" id=\"") + id + "\"";
  out += " width=\"" + num(p.width) + "\" height=\"" + num(p.height) + "\" viewBox=\"0 0 " +
         num(p.width) + " " + num(p.height) + "\" font-family=\"" + kFontFamily +
         "\" font-size=\"" + num(kFontSize) + "\">\n";
  return out;
}

// The bare picture's colours, which are its own: it is pasted into slides
// and printed, where no page sets a theme.
const char* const kSvgStyle = R"(<style>
.bg { fill: #ffffff; }
.edge path { fill: none; stroke: #8a94a6; stroke-width: 1.2; }
.edge text { fill: #5b6578; font-size: 11px; text-anchor: middle; font-style: italic;
  paint-order: stroke; stroke: #ffffff; stroke-width: 4px; stroke-linejoin: round; }
.node rect { fill: #f4f7fb; stroke: #4a5568; stroke-width: 1.2; }
.node .type { fill: #1a202c; font-weight: 700; }
.node .field { fill: #2d3748; }
</style>
)";

const char* const kPageStyle = R"(<style>
:root {
  --bg: #ffffff; --panel: #f6f8fb; --fg: #1a202c; --fg2: #2d3748; --muted: #5b6578;
  --line: #4a5568; --edge: #8a94a6; --box: #f4f7fb; --accent: #2563eb;
  --mark: #fde68a; --rule: #d9dee7;
  color-scheme: light dark;
}
@media (prefers-color-scheme: dark) {
  :root {
    --bg: #14171c; --panel: #1b1f26; --fg: #e8ebf0; --fg2: #c9cfd8; --muted: #9aa3b2;
    --line: #8d97a8; --edge: #6b7486; --box: #222833; --accent: #7aa7ff;
    --mark: #6b5310; --rule: #2c323d;
  }
}
* { box-sizing: border-box; }
html, body { margin: 0; height: 100%; }
body { background: var(--bg); color: var(--fg); display: flex; flex-direction: column;
  font: 15px/1.45 system-ui, -apple-system, "Segoe UI", sans-serif; }
header { padding: 12px 16px 8px; border-bottom: 1px solid var(--rule); }
h1 { font-size: 17px; margin: 0 0 4px; font-weight: 600; }
h1 code, .hint code { font-family: ui-monospace, "Cascadia Mono", Consolas, monospace; }
.hint { margin: 0; color: var(--muted); font-size: 13px; }
#readout { margin: 0; padding: 6px 16px; min-height: 2.2em; background: var(--panel);
  border-bottom: 1px solid var(--rule); font: 13px/1.5 ui-monospace, "Cascadia Mono", Consolas, monospace;
  overflow-wrap: anywhere; }
main { flex: 1; min-height: 0; display: grid; grid-template-columns: minmax(0, 3fr) minmax(0, 2fr); }
.pane { overflow: auto; min-height: 0; }
.tree { padding: 8px; }
.code { border-left: 1px solid var(--rule); background: var(--panel); display: flex; align-items: flex-start; }
.code pre { margin: 0; padding: 12px 10px; font: 13px/1.5 ui-monospace, "Cascadia Mono", Consolas, monospace; }
.gutter { color: var(--muted); text-align: right; user-select: none; border-right: 1px solid var(--rule); }
#source span.hl { background: var(--mark); border-radius: 2px; }
#tree .edge path { fill: none; stroke: var(--edge); stroke-width: 1.2; }
#tree .edge text { fill: var(--muted); font-size: 11px; text-anchor: middle; font-style: italic;
  paint-order: stroke; stroke: var(--bg); stroke-width: 4px; stroke-linejoin: round; }
#tree .node { cursor: pointer; outline: none; }
#tree .node rect { fill: var(--box); stroke: var(--line); stroke-width: 1.2; }
#tree .node .type { fill: var(--fg); font-weight: 700; }
#tree .node .field { fill: var(--fg2); }
#tree .node:hover rect, #tree .node:focus-visible rect { stroke: var(--accent); }
#tree .node.selected rect { stroke: var(--accent); stroke-width: 2.5; }
#tree .node.collapsed rect { stroke-dasharray: 5 3; }
#tree .toggle circle { fill: var(--bg); stroke: var(--line); }
#tree .toggle text { fill: var(--fg); text-anchor: middle; font-size: 12px; font-weight: 700; }
#tree .toggle:hover circle { stroke: var(--accent); }
#tree .hidden { display: none; }
@media (max-width: 760px) {
  main { grid-template-columns: minmax(0, 1fr); grid-template-rows: minmax(0, 3fr) minmax(0, 2fr); }
  .code { border-left: 0; border-top: 1px solid var(--rule); }
}
</style>
)";

// Reading aids only: the picture above is complete without it.
const char* const kPageScript = R"(<script>
(function () {
  var svg = document.getElementById('tree');
  var readout = document.getElementById('readout');
  var idle = readout.textContent;
  var kids = {};
  var selected = null, marked = [];
  Array.prototype.forEach.call(svg.querySelectorAll('g.node'), function (g) {
    var p = g.getAttribute('data-parent');
    if (p) (kids[p] = kids[p] || []).push(g.id);
  });
  function show(g) { readout.textContent = g.getAttribute('data-info'); }
  function mark(id) {
    var el = document.getElementById(id);
    if (el) { el.classList.add('hl'); marked.push(el); }
  }
  function select(g) {
    marked.forEach(function (el) { el.classList.remove('hl'); });
    marked = [];
    if (selected) selected.classList.remove('selected');
    selected = g;
    g.classList.add('selected');
    show(g);
    if (!g.hasAttribute('data-first')) return;
    var first = +g.getAttribute('data-first'), last = +g.getAttribute('data-last');
    for (var k = first; k <= last; k++) { mark('t' + k); if (k < last) mark('g' + k); }
    if (marked.length) marked[0].scrollIntoView({ block: 'nearest', inline: 'nearest' });
  }
  function apply(id, visible) {
    (kids[id] || []).forEach(function (k) {
      var n = document.getElementById(k);
      n.classList.toggle('hidden', !visible);
      document.getElementById('e' + k.slice(1)).classList.toggle('hidden', !visible);
      apply(k, visible && !n.classList.contains('collapsed'));
    });
  }
  function toggle(g) {
    var collapsed = g.classList.toggle('collapsed');
    g.querySelector('.toggle text').textContent = collapsed ? '+' : '−';
    apply(g.id, !collapsed);
  }
  function nodeOf(e) { return e.target.closest ? e.target.closest('g.node') : null; }
  svg.addEventListener('click', function (e) {
    var g = nodeOf(e);
    if (!g) return;
    if (e.target.closest('.toggle')) toggle(g); else select(g);
  });
  svg.addEventListener('keydown', function (e) {
    var g = nodeOf(e);
    if (!g) return;
    if (e.key === 'Enter') { select(g); e.preventDefault(); }
    else if (e.key === ' ' && g.querySelector('.toggle')) { toggle(g); e.preventDefault(); }
  });
  svg.addEventListener('mouseover', function (e) { var g = nodeOf(e); if (g) show(g); });
  svg.addEventListener('focusin', function (e) { var g = nodeOf(e); if (g) show(g); });
  svg.addEventListener('mouseleave', function () {
    if (selected) show(selected); else readout.textContent = idle;
  });
})();
</script>
)";

// The source as segments the script can mark: token k is `t<k>`, and the
// text between tokens k and k+1 is `g<k>`, so a span's highlight is
// continuous. Text before the first token and after the last stays plain.
// A token states where it starts and where it ends, one past its last byte,
// in the 1-based byte columns of bulab's diagnostics, so an editor hosting the
// page can select a node's span without counting through the markup.
std::string source_pane(const SourceText& text) {
  const auto position = [&text](const char* name, std::size_t offset) {
    const std::pair<unsigned, unsigned> at = text.positionOf(offset);
    return std::string(" data-") + name + "line=\"" + std::to_string(at.first) + "\" data-" +
           name + "col=\"" + std::to_string(at.second) + "\"";
  };
  std::string out;
  std::size_t pos = 0;
  for (std::size_t k = 0; k < text.tokens.size(); ++k) {
    const TokenExtent& t = text.tokens[k];
    const std::size_t begin = std::max(pos, t.begin);
    const std::size_t end = std::max(begin, t.end);
    if (begin > pos) {
      const std::string gap = xml_escape(text.text.substr(pos, begin - pos));
      out += k == 0 ? gap : "<span id=\"g" + std::to_string(k - 1) + "\">" + gap + "</span>";
    }
    out += "<span id=\"t" + std::to_string(k) + "\"" + position("", begin) +
           position("end-", end) + ">" +
           xml_escape(text.text.substr(begin, end - begin)) + "</span>";
    pos = end;
  }
  if (pos < text.text.size()) out += xml_escape(text.text.substr(pos));
  return out;
}

std::string tag_comments(const PictureTags& tags) {
  std::string out;
  if (!tags.copyright.empty())
    out += "<!-- SPDX-FileCopyrightText: " + tags.copyright + " -->\n";
  if (!tags.licence.empty())
    out += "<!-- SPDX-License-Identifier: " + tags.licence + " -->\n";
  return out;
}

std::string gutter(const SourceText& text) {
  std::size_t lines = text.lineStarts.size();
  // A final newline ends the last line; it does not start another.
  if (lines > 1 && text.lineStarts.back() == text.text.size()) --lines;
  std::string out;
  for (std::size_t i = 1; i <= lines; ++i) out += std::to_string(i) + "\n";
  return out;
}

} // namespace

std::string render_svg(const TreeNode* root, const std::string& source,
                       const PictureTags& tags) {
  Picture p = make_picture(root);
  layout_picture(p);
  // No XML declaration: UTF-8 is XML's default, and the tags then open the
  // file as they open every figure BUCHAR draws.
  std::string out = tag_comments(tags) + svg_open(p, nullptr);
  out += "<title>" + xml_escape("bulab: " + source) + "</title>\n";
  out += kSvgStyle;
  out += "<rect class=\"bg\" width=\"100%\" height=\"100%\"/>\n";
  draw(p, nullptr, nullptr, out);
  out += "</svg>\n";
  return out;
}

std::string render_html(const TreeNode* root, const std::string& source,
                        const SourceText& text, const PictureTags& tags) {
  Picture p = make_picture(root);
  layout_picture(p);
  const std::vector<Span> spans = spans_of(p, text);

  std::string out =
      "<!DOCTYPE html>\n" + tag_comments(tags) +
      "<html lang=\"en\">\n<head>\n<meta charset=\"utf-8\">\n"
      "<meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">\n"
      "<title>" + xml_escape("bulab: " + source) + "</title>\n";
  out += kPageStyle;
  out += "</head>\n<body>\n<header>\n<h1>Syntax tree of <code>" + xml_escape(source) +
         "</code></h1>\n"
         "<p class=\"hint\">Click a node to highlight the source it was built from; click "
         "<code>\xE2\x88\x92</code> to fold its subtree. A node records only the token the "
         "parser stood on when it created the node, so the highlight is derived: a leaf shows "
         "its own token; a node created after its operands shows them and what was read up to "
         "its token; a node created on its first token shows that token up to its last "
         "operand.</p>\n</header>\n";
  out += "<p id=\"readout\" role=\"status\">";
  out += p.boxes.empty() ? "The grammar left no node at the root."
                         : "Point at a node to read its token and its place in the source.";
  out += "</p>\n<main>\n<section class=\"pane tree\" aria-label=\"Syntax tree\">\n";
  out += svg_open(p, "tree");
  draw(p, &spans, &text, out);
  out += "</svg>\n</section>\n";
  out += "<section class=\"pane code\" aria-label=\"Source\"><pre class=\"gutter\" "
         "aria-hidden=\"true\">" + gutter(text) + "</pre><pre id=\"source\">" +
         source_pane(text) + "</pre></section>\n</main>\n";
  out += kPageScript;
  out += "</body>\n</html>\n";
  return out;
}

} // namespace bulab
