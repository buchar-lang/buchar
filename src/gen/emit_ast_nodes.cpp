// =============================================
// File: src\core\cppgen\emit_ast_nodes.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/gen/emit_ast_nodes.hpp>

#include "embedded_templates.hpp"
#include <bucle/gen/gen_common.hpp>
#include <bucle/gen/tpl_render.hpp>

#include <bucle/util/fs_utils.hpp>

#include <algorithm>
#include <cctype>
#include <cstdint>
#include <filesystem>
#include <fstream>
#include <sstream>
#include <string>
#include <utility>
#include <vector>

namespace fs = std::filesystem;

namespace bucle::cppgen::astgen {

namespace {

struct FieldSpec {
  std::string name;
  std::string kind;
  std::string type;
};

struct NodeSpec {
  std::string name;
  std::string registrationName;
  std::vector<FieldSpec> fields;
};

struct BatchSpec {
  std::string name;
  std::string registerFunction;
  std::vector<NodeSpec> nodes;
};

struct Spec {
  std::string language;
  std::string cppNamespace;
  std::string visitorNamespace;
  std::string visitorName;
  std::string acceptHookHeader;
  std::string acceptHookMacro;
  std::vector<BatchSpec> batches;
};

std::string windows_rel(const fs::path& p) {
  std::string s = p.generic_string();
  std::replace(s.begin(), s.end(), '/', '\\');
  return s;
}

std::string canonical_header_rel_path(const Spec& spec, const BatchSpec& batch) {
  return "languages\\" + spec.language + "\\ast\\include\\bucle\\langs\\" + spec.language + "\\ast\\" + batch.name + ".hpp";
}

std::string canonical_registry_header_rel_path(const Spec& spec) {
  return "languages\\" + spec.language + "\\ast\\include\\bucle\\langs\\" + spec.language + "\\ast\\registry.hpp";
}

std::string canonical_accept_hook_rel_path(const Spec& spec) {
  return "languages\\" + spec.language + "\\ast\\include\\" + windows_rel(fs::path(spec.acceptHookHeader));
}

std::string canonical_source_rel_path(const Spec& spec, const BatchSpec& batch) {
  return "languages\\" + spec.language + "\\ast\\src\\" + batch.name + ".cpp";
}

std::string canonical_registry_rel_path(const Spec& spec) {
  return "languages\\" + spec.language + "\\ast\\src\\registry.cpp";
}

std::string canonical_visitor_rel_path(const Spec& spec) {
  return "languages\\" + spec.language + "\\lowering\\include\\bucle\\langs\\" + spec.language + "\\lowering\\visitor_api.hpp";
}

std::string ns_tail(const std::string& ns) {
  const std::size_t pos = ns.rfind("::");
  if (pos == std::string::npos) {
    return ns;
  }
  return ns.substr(pos + 2);
}

std::string scalar_cpp_type(const std::string& type) {
  if (type == "string") return "std::string";
  if (type == "bool") return "bool";
  if (type == "double") return "double";
  if (type == "int64") return "std::int64_t";
  return {};
}

std::string scalar_default_value(const std::string& type) {
  if (type == "string") return "\"\"";
  if (type == "bool") return "false";
  if (type == "double") return "0.0";
  if (type == "int64") return "0";
  return {};
}

std::string scalar_ctor_type(const std::string& type) {
  if (type == "string") return "const std::string&";
  return scalar_cpp_type(type);
}

std::string scalar_getter_type(const std::string& type) {
  if (type == "string") return "const std::string&";
  return scalar_cpp_type(type);
}

bool is_scalar(const FieldSpec& field) {
  return field.kind == "scalar";
}

bool is_child(const FieldSpec& field) {
  return field.kind == "child";
}

bool parse_field(const nlohmann::json& j, FieldSpec& out, std::string* err) {
  if (!j.is_object()) {
    if (err) *err = "AST field entry must be an object.";
    return false;
  }
  if (!j.contains("name") || !j["name"].is_string()) {
    if (err) *err = "AST field is missing string key 'name'.";
    return false;
  }
  if (!j.contains("kind") || !j["kind"].is_string()) {
    if (err) *err = "AST field is missing string key 'kind'.";
    return false;
  }
  out.name = j["name"].get<std::string>();
  out.kind = j["kind"].get<std::string>();
  if (out.kind == "scalar") {
    if (!j.contains("type") || !j["type"].is_string()) {
      if (err) *err = "Scalar AST field '" + out.name + "' is missing string key 'type'.";
      return false;
    }
    out.type = j["type"].get<std::string>();
    if (scalar_cpp_type(out.type).empty()) {
      if (err) *err = "Unsupported scalar AST field type '" + out.type + "' for field '" + out.name + "'.";
      return false;
    }
    return true;
  }
  if (out.kind == "child") {
    return true;
  }
  if (err) *err = "Unsupported AST field kind '" + out.kind + "' for field '" + out.name + "'.";
  return false;
}

bool parse_node(const nlohmann::json& j, NodeSpec& out, std::string* err) {
  if (!j.is_object()) {
    if (err) *err = "AST node entry must be an object.";
    return false;
  }
  if (!j.contains("name") || !j["name"].is_string()) {
    if (err) *err = "AST node is missing string key 'name'.";
    return false;
  }
  out.name = j["name"].get<std::string>();
  out.registrationName = j.contains("registrationName") && j["registrationName"].is_string()
    ? j["registrationName"].get<std::string>()
    : out.name;
  if (!j.contains("fields") || !j["fields"].is_array()) {
    if (err) *err = "AST node '" + out.name + "' is missing array key 'fields'.";
    return false;
  }
  for (const auto& fieldJ : j["fields"]) {
    FieldSpec field;
    if (!parse_field(fieldJ, field, err)) {
      return false;
    }
    out.fields.push_back(std::move(field));
  }
  return true;
}

bool parse_batch(const nlohmann::json& j, BatchSpec& out, std::string* err) {
  if (!j.is_object()) {
    if (err) *err = "AST batch entry must be an object.";
    return false;
  }
  if (!j.contains("name") || !j["name"].is_string()) {
    if (err) *err = "AST batch is missing string key 'name'.";
    return false;
  }
  if (!j.contains("registerFunction") || !j["registerFunction"].is_string()) {
    if (err) *err = "AST batch '" + j["name"].get<std::string>() + "' is missing string key 'registerFunction'.";
    return false;
  }
  if (!j.contains("nodes") || !j["nodes"].is_array()) {
    if (err) *err = "AST batch '" + j["name"].get<std::string>() + "' is missing array key 'nodes'.";
    return false;
  }
  out.name = j["name"].get<std::string>();
  out.registerFunction = j["registerFunction"].get<std::string>();
  for (const auto& nodeJ : j["nodes"]) {
    NodeSpec node;
    if (!parse_node(nodeJ, node, err)) {
      return false;
    }
    out.nodes.push_back(std::move(node));
  }
  return true;
}

bool parse_spec(const nlohmann::json& j, Spec& out, std::string* err) {
  if (!j.is_object()) {
    if (err) *err = "AST spec root must be an object.";
    return false;
  }
  auto req_string = [&](const char* key, std::string& dst) -> bool {
    if (!j.contains(key) || !j[key].is_string()) {
      if (err) *err = std::string("AST spec is missing string key '") + key + "'.";
      return false;
    }
    dst = j[key].get<std::string>();
    return true;
  };

  if (!req_string("language", out.language)) return false;
  if (!req_string("cppNamespace", out.cppNamespace)) return false;
  if (!req_string("visitorNamespace", out.visitorNamespace)) return false;
  if (!req_string("visitorName", out.visitorName)) return false;
  if (!req_string("acceptHookHeader", out.acceptHookHeader)) return false;
  if (!req_string("acceptHookMacro", out.acceptHookMacro)) return false;
  if (!j.contains("batches") || !j["batches"].is_array()) {
    if (err) *err = "AST spec is missing array key 'batches'.";
    return false;
  }
  for (const auto& batchJ : j["batches"]) {
    BatchSpec batch;
    if (!parse_batch(batchJ, batch, err)) {
      return false;
    }
    out.batches.push_back(std::move(batch));
  }
  return true;
}

bool write_text_file(const fs::path& path, const std::string& body, std::string* err) {
  std::string fsErr;
  if (!::bucle::cli::fsutil::ensure_parent_dir(path, &fsErr)) {
    if (err) *err = fsErr;
    return false;
  }
  std::ofstream out(path, std::ios::binary | std::ios::trunc);
  if (!out) {
    if (err) *err = "Cannot open output file: " + path.string();
    return false;
  }
  out << body;
  if (!out) {
    if (err) *err = "Failed to write output file: " + path.string();
    return false;
  }
  return true;
}

void emit_scalar_descriptor(std::ostringstream& os,
                            const std::string& nodeName,
                            const FieldSpec& field) {
  const std::string fieldRef = "static_cast<" + nodeName + "*>(obj)->" + field.name;
  os << "    _fields.push_back({\n";
  os << "        \"" << field.name << "\",\n";
  if (field.type == "string") {
    os << "        [](void* obj, const std::string& txt) {\n";
    os << "            " << fieldRef << " = txt;\n";
    os << "        },\n";
    os << "        [](void* obj, std::string& out) -> bool {\n";
    os << "            out = " << fieldRef << ";\n";
    os << "            return true;\n";
    os << "        },\n";
    os << "        [](void* obj, void* vptr) {\n";
    os << "            " << fieldRef << " = *static_cast<std::string*>(vptr);\n";
    os << "        },\n";
    os << "        [](void* obj, void*& vptr) -> bool {\n";
    os << "            vptr = &" << fieldRef << ";\n";
    os << "            return true;\n";
    os << "        }\n";
  } else if (field.type == "bool") {
    os << "        [](void* obj, const std::string& txt) {\n";
    os << "            " << fieldRef << " = (txt == \"true\");\n";
    os << "        },\n";
    os << "        [](void* obj, std::string& out) -> bool {\n";
    os << "            out = " << fieldRef << " ? \"true\" : \"false\";\n";
    os << "            return true;\n";
    os << "        },\n";
    os << "        [](void* obj, void* vptr) {\n";
    os << "            " << fieldRef << " = *static_cast<bool*>(vptr);\n";
    os << "        },\n";
    os << "        [](void* obj, void*& vptr) -> bool {\n";
    os << "            vptr = &" << fieldRef << ";\n";
    os << "            return true;\n";
    os << "        }\n";
  } else if (field.type == "double") {
    os << "        [](void* obj, const std::string& txt) {\n";
    os << "            " << fieldRef << " = std::stod(txt);\n";
    os << "        },\n";
    os << "        [](void* obj, std::string& out) -> bool {\n";
    os << "            out = std::to_string(" << fieldRef << ");\n";
    os << "            return true;\n";
    os << "        },\n";
    os << "        [](void* obj, void* vptr) {\n";
    os << "            " << fieldRef << " = *static_cast<double*>(vptr);\n";
    os << "        },\n";
    os << "        [](void* obj, void*& vptr) -> bool {\n";
    os << "            vptr = &" << fieldRef << ";\n";
    os << "            return true;\n";
    os << "        }\n";
  } else if (field.type == "int64") {
    os << "        [](void* obj, const std::string& txt) {\n";
    os << "            " << fieldRef << " = static_cast<std::int64_t>(std::stoll(txt));\n";
    os << "        },\n";
    os << "        [](void* obj, std::string& out) -> bool {\n";
    os << "            out = std::to_string(" << fieldRef << ");\n";
    os << "            return true;\n";
    os << "        },\n";
    os << "        [](void* obj, void* vptr) {\n";
    os << "            " << fieldRef << " = *static_cast<std::int64_t*>(vptr);\n";
    os << "        },\n";
    os << "        [](void* obj, void*& vptr) -> bool {\n";
    os << "            vptr = &" << fieldRef << ";\n";
    os << "            return true;\n";
    os << "        }\n";
  }
  os << "    });\n";
  os << "    _fields.back().role = ::bucle::ast::FieldRole::Scalar;\n";
}

void emit_child_descriptor(std::ostringstream& os,
                           const std::string& nodeName,
                           const FieldSpec& field) {
  os << "    _fields.push_back({\n";
  os << "        \"" << field.name << "\",\n";
  os << "        {}, {},\n";
  os << "        [](void* obj, void* ValuePtr) {\n";
  os << "            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);\n";
  os << "            auto& fieldPtr = static_cast<" << nodeName << "*>(obj)->" << field.name << ";\n";
  os << "            fieldPtr = std::move(incoming);\n";
  os << "        },\n";
  os << "        [](void* obj, void*& out) {\n";
  os << "            auto& fieldPtr = static_cast<" << nodeName << "*>(obj)->" << field.name << ";\n";
  os << "            if (!fieldPtr) return false;\n";
  os << "            out = fieldPtr.get();\n";
  os << "            return true;\n";
  os << "        }\n";
  os << "    });\n";
  os << "    _fields.back().role = ::bucle::ast::FieldRole::Child;\n";
}

std::string emit_header(const Spec& spec,
                        const BatchSpec& batch,
                        const ASTEmitOptions& opt,
                        const std::string& relPath) {
  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  const std::string guard = ::bucle::gen::make_guard(relPath);
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_OPEN, {{"GUARD", guard}});
  os << "#include <cstdint>\n";
  os << "#include <memory>\n";
  os << "#include <string>\n";
  os << "#include <vector>\n\n";
  os << "#include <bucle/compiler/frontend/ast/ast_kernel.hpp>\n";
  os << "#include <bucle/compiler/frontend/ast/lang_scoped.hpp>\n";
  os << "#include <" << spec.acceptHookHeader << ">\n\n";
  os << "namespace " << spec.cppNamespace << " {\n\n";

  for (const auto& node : batch.nodes) {
    os << "class " << node.name << " : public ::bucle::ast::ReflectableASTNode<" << node.name << "> {\n";
    for (const auto& field : node.fields) {
      if (is_scalar(field)) {
        os << "    " << scalar_cpp_type(field.type) << " " << field.name << ";\n";
      } else {
        os << "    std::unique_ptr<::bucle::ast::BaseASTNode> " << field.name << ";\n";
      }
    }
    os << "public:\n";
    os << "    " << node.name << "()";
    if (!node.fields.empty()) {
      os << " : ";
      for (std::size_t i = 0; i < node.fields.size(); ++i) {
        const auto& field = node.fields[i];
        if (i != 0) os << ", ";
        os << field.name << "(";
        if (is_scalar(field)) {
          os << scalar_default_value(field.type);
        } else {
          os << "nullptr";
        }
        os << ")";
      }
    }
    os << " {}\n";
    if (!node.fields.empty()) {
      const bool single = node.fields.size() == 1;
      os << "    ";
      if (single) os << "explicit ";
      os << node.name << "(";
      for (std::size_t i = 0; i < node.fields.size(); ++i) {
        const auto& field = node.fields[i];
        if (i != 0) os << ", ";
        if (is_scalar(field)) {
          os << scalar_ctor_type(field.type) << " " << field.name;
        } else {
          os << "std::unique_ptr<::bucle::ast::BaseASTNode> " << field.name;
        }
      }
      os << ");\n";
    }
    os << "    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);\n\n";
    for (const auto& field : node.fields) {
      if (is_scalar(field)) {
        os << "    " << scalar_getter_type(field.type) << " get_" << field.name << "() const noexcept { return " << field.name << "; }\n";
      } else {
        os << "    const ::bucle::ast::BaseASTNode* get_" << field.name << "() const noexcept { return " << field.name << ".get(); }\n";
      }
    }
    os << "\n    " << spec.acceptHookMacro << "()\n";
    os << "};\n\n";
  }

  os << "void " << batch.registerFunction << "(::bucle::ast::LangRegistrar* reg);\n\n";
  os << "} // namespace " << spec.cppNamespace << "\n\n";
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_CLOSE, {{"GUARD", guard}});
  return os.str();
}

std::string emit_source(const Spec& spec,
                        const BatchSpec& batch,
                        const ASTEmitOptions& opt,
                        const std::string& relPath) {
  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  os << "#include <bucle/langs/" << spec.language << "/ast/" << batch.name << ".hpp>\n";
  os << "#include <bucle/compiler/frontend/ast/ast_registry.hpp>\n\n";
  os << "#include <cstdlib>\n";
  os << "#include <memory>\n";
  os << "#include <string>\n";
  os << "#include <utility>\n\n";
  os << "namespace " << spec.cppNamespace << " {\n\n";

  for (const auto& node : batch.nodes) {
    if (!node.fields.empty()) {
      os << node.name << "::" << node.name << "(";
      for (std::size_t i = 0; i < node.fields.size(); ++i) {
        const auto& field = node.fields[i];
        if (i != 0) os << ", ";
        if (is_scalar(field)) {
          os << scalar_ctor_type(field.type) << " " << field.name;
        } else {
          os << "std::unique_ptr<::bucle::ast::BaseASTNode> " << field.name;
        }
      }
      os << ")\n    : ";
      for (std::size_t i = 0; i < node.fields.size(); ++i) {
        const auto& field = node.fields[i];
        if (i != 0) os << ", ";
        os << field.name << "(";
        if (is_scalar(field)) {
          os << field.name;
        } else {
          os << "std::move(" << field.name << ")";
        }
        os << ")";
      }
      os << " {}\n\n";
    }

    os << "void " << node.name << "::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {\n";
    for (const auto& field : node.fields) {
      if (is_scalar(field)) {
        emit_scalar_descriptor(os, node.name, field);
      } else {
        emit_child_descriptor(os, node.name, field);
      }
      os << "\n";
    }
    os << "}\n\n";
  }

  os << "void " << batch.registerFunction << "(::bucle::ast::LangRegistrar* reg) {\n";
  os << "    if (!reg) return;\n";
  for (const auto& node : batch.nodes) {
    os << "    reg->add<" << node.name << ">(\"" << node.registrationName << "\");\n";
  }
  os << "}\n\n";
  os << "} // namespace " << spec.cppNamespace << "\n";
  return os.str();
}

std::string emit_visitor(const Spec& spec,
                         const ASTEmitOptions& opt,
                         const std::string& relPath) {
  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  const std::string guard = ::bucle::gen::make_guard(relPath);
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_OPEN, {{"GUARD", guard}});
  os << "#include <bucle/compiler/frontend/ast/ast_kernel.hpp>\n\n";
  os << "namespace " << spec.cppNamespace << " {\n";
  for (const auto& batch : spec.batches) {
    for (const auto& node : batch.nodes) {
      os << "class " << node.name << ";\n";
    }
  }
  os << "} // namespace " << spec.cppNamespace << "\n\n";
  os << "namespace " << spec.visitorNamespace << " {\n\n";
  os << "struct " << spec.visitorName << " : ::bucle::ast::IAstVisitor {\n";
  for (const auto& batch : spec.batches) {
    for (const auto& node : batch.nodes) {
      os << "    virtual void visit(const ::" << spec.cppNamespace << "::" << node.name << "&) = 0;\n";
    }
  }
  os << "};\n\n";
  os << "} // namespace " << spec.visitorNamespace << "\n\n";
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_CLOSE, {{"GUARD", guard}});
  return os.str();
}

std::string emit_registry_header(const Spec& spec,
                                 const ASTEmitOptions& opt,
                                 const std::string& relPath) {
  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  const std::string guard = ::bucle::gen::make_guard(relPath);
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_OPEN, {{"GUARD", guard}});
  os << "#include <bucle/compiler/frontend/ast/lang_scoped.hpp>\n\n";
  os << "namespace " << spec.cppNamespace << " {\n";
  os << "void register_" << spec.language << "_nodes(::bucle::ast::LangRegistrar* reg);\n";
  os << "} // namespace " << spec.cppNamespace << "\n\n";
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_CLOSE, {{"GUARD", guard}});
  return os.str();
}

std::string emit_accept_hook(const Spec& spec,
                             const ASTEmitOptions& opt,
                             const std::string& relPath) {
  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  const std::string guard = ::bucle::gen::make_guard(relPath);
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_OPEN, {{"GUARD", guard}});
  os << "#include <bucle/compiler/frontend/ast/ast_kernel.hpp>\n";
  os << "#include <bucle/langs/" << spec.language << "/" << ns_tail(spec.visitorNamespace) << "/visitor_api.hpp>\n\n";
  os << "#define " << spec.acceptHookMacro << "()                                                      \\\n";
  os << "  void accept(::bucle::ast::IAstVisitor& v) const override {                   \\\n";
  os << "    if (auto* pv = dynamic_cast< ::" << spec.visitorNamespace << "::" << spec.visitorName << "* >(&v)) { \\\n";
  os << "      pv->visit(*this);                                                         \\\n";
  os << "    } else {                                                                    \\\n";
  os << "    }                                                                           \\\n";
  os << "  }\n\n";
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_CLOSE, {{"GUARD", guard}});
  return os.str();
}

std::string emit_registry_source(const Spec& spec,
                                 const ASTEmitOptions& opt,
                                 const std::string& relPath) {
  std::ostringstream os;
  os << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER,
         {{"FILE_PATH", relPath}, {"ACRONYM", opt.acronym}});
  os << "#include <bucle/langs/" << spec.language << "/ast/registry.hpp>\n";
  for (const auto& batch : spec.batches) {
    os << "#include <bucle/langs/" << spec.language << "/ast/" << batch.name << ".hpp>\n";
  }
  os << "\nnamespace " << spec.cppNamespace << " {\n\n";
  os << "void register_" << spec.language << "_nodes(::bucle::ast::LangRegistrar* reg) {\n";
  for (const auto& batch : spec.batches) {
    os << "    " << batch.registerFunction << "(reg);\n";
  }
  os << "}\n\n";
  os << "} // namespace " << spec.cppNamespace << "\n";
  return os.str();
}

} // namespace

bool emit_ast_from_json(const nlohmann::json& j,
                        const ASTEmitOptions& opt,
                        ASTEmitResult* result,
                        std::string* err) {
  Spec spec;
  if (!parse_spec(j, spec, err)) {
    return false;
  }

  const fs::path outRoot(opt.outRoot);
  const fs::path includeAstDir = outRoot / "include" / "bucle" / "langs" / spec.language / "ast";
  const fs::path includeVisitorDir = outRoot / "include" / "bucle" / "langs" / spec.language / ns_tail(spec.visitorNamespace);
  const fs::path acceptHookPath = outRoot / "include" / fs::path(spec.acceptHookHeader);
  const fs::path registryHeaderPath = includeAstDir / "registry.hpp";
  const fs::path srcDir = outRoot / "src";

  std::string fsErr;
  if (!::bucle::cli::fsutil::ensure_dir(includeAstDir, &fsErr)) {
    if (err) *err = fsErr;
    return false;
  }
  if (!::bucle::cli::fsutil::ensure_dir(includeVisitorDir, &fsErr)) {
    if (err) *err = fsErr;
    return false;
  }
  if (!::bucle::cli::fsutil::ensure_parent_dir(acceptHookPath, &fsErr)) {
    if (err) *err = fsErr;
    return false;
  }
  if (!::bucle::cli::fsutil::ensure_dir(srcDir, &fsErr)) {
    if (err) *err = fsErr;
    return false;
  }

  ASTEmitResult localResult;
  for (const auto& batch : spec.batches) {
    const fs::path headerPath = includeAstDir / (batch.name + ".hpp");
    const fs::path sourcePath = srcDir / (batch.name + ".cpp");

    const std::string headerRel = canonical_header_rel_path(spec, batch);
    const std::string sourceRel = canonical_source_rel_path(spec, batch);

    if (!write_text_file(headerPath, emit_header(spec, batch, opt, headerRel), err)) {
      return false;
    }
    if (!write_text_file(sourcePath, emit_source(spec, batch, opt, sourceRel), err)) {
      return false;
    }

    localResult.outputs.push_back(headerPath.string());
    localResult.outputs.push_back(sourcePath.string());
  }

  const fs::path visitorPath = includeVisitorDir / "visitor_api.hpp";
  const fs::path legacyVisitorPath = includeVisitorDir / "generated_visitor_api.hpp";
  const fs::path registryPath = srcDir / "registry.cpp";
  const std::string acceptHookRel = canonical_accept_hook_rel_path(spec);
  const std::string registryHeaderRel = canonical_registry_header_rel_path(spec);
  const std::string visitorRel = canonical_visitor_rel_path(spec);
  const std::string registryRel = canonical_registry_rel_path(spec);

  {
    std::error_code ec;
    fs::remove(legacyVisitorPath, ec);
  }

  if (!write_text_file(acceptHookPath, emit_accept_hook(spec, opt, acceptHookRel), err)) {
    return false;
  }
  if (!write_text_file(registryHeaderPath, emit_registry_header(spec, opt, registryHeaderRel), err)) {
    return false;
  }
  if (!write_text_file(visitorPath, emit_visitor(spec, opt, visitorRel), err)) {
    return false;
  }
  if (!write_text_file(registryPath, emit_registry_source(spec, opt, registryRel), err)) {
    return false;
  }

  localResult.outputs.push_back(acceptHookPath.string());
  localResult.outputs.push_back(registryHeaderPath.string());
  localResult.outputs.push_back(visitorPath.string());
  localResult.outputs.push_back(registryPath.string());

  if (result) {
    *result = std::move(localResult);
  }
  return true;
}

} // namespace bucle::cppgen::astgen
