// =============================================
// File: src/core/cppgen/emit_lower_package.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/gen/emit_lower_package.hpp>

#include <bucle/util/fs_utils.hpp>

#include <algorithm>
#include <cctype>
#include <filesystem>
#include <fstream>
#include <sstream>
#include <string>
#include <vector>

namespace fs = std::filesystem;

namespace bucle::cppgen::lowergen {
namespace {

std::string make_guard(std::string s) {
  for (char& ch : s) {
    const unsigned char u = static_cast<unsigned char>(ch);
    ch = std::isalnum(u) ? static_cast<char>(std::toupper(u)) : '_';
  }
  return s;
}

std::string cxx_string_literal(const std::string& text) {
  std::ostringstream os;
  os << '"';
  for (char ch : text) {
    switch (ch) {
      case '\\': os << "\\\\"; break;
      case '"':  os << "\\\""; break;
      case '\n': os << "\\n";  break;
      case '\r': os << "\\r";  break;
      case '\t': os << "\\t";  break;
      default:   os << ch;     break;
    }
  }
  os << '"';
  return os.str();
}

std::string json_expr(const nlohmann::json& value) {
  return "::nlohmann::json::parse(" + cxx_string_literal(value.dump()) + ")";
}

void emit_banner(std::ostringstream& os,
                 const std::string& relPath,
                 const std::string& acronym) {
  os << "// =============================================\n";
  os << "// File: " << relPath << "\n";
  os << "// =============================================\n";
  os << "// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory\n";
  if (!acronym.empty()) os << "// " << acronym << "\n";
  os << "\n";
}

bool write_text_file(const fs::path& path, const std::string& body, std::string* err) {
  std::string fsErr;
  if (!::bucle::cli::fsutil::ensure_parent_dir(path, &fsErr)) {
    if (err) *err = fsErr; return false;
  }
  std::ofstream out(path, std::ios::binary | std::ios::trunc);
  if (!out) {
    if (err) *err = "Cannot open output file: " + path.string(); return false;
  }
  out << body;
  if (!out) {
    if (err) *err = "Failed to write output file: " + path.string(); return false;
  }
  return true;
}

std::string package_header_rel(const ::bucle::lower::LoweringPackage& pkg) {
  return "languages\\" + pkg.language + "\\lowering\\include\\bucle\\langs\\"
         + pkg.language + "\\lowering\\package.hpp";
}

std::string package_source_rel(const ::bucle::lower::LoweringPackage& pkg) {
  return "languages\\" + pkg.language + "\\lowering\\src\\package.cpp";
}

std::string engine_header_rel(const ::bucle::lower::LoweringPackage& pkg) {
  return "languages\\" + pkg.language + "\\lowering\\include\\bucle\\langs\\"
         + pkg.language + "\\lowering\\lowering_engine.hpp";
}

std::string engine_source_rel(const ::bucle::lower::LoweringPackage& pkg) {
  return "languages\\" + pkg.language + "\\lowering\\src\\lowering_engine.cpp";
}

// ---- Existing package emitters (unchanged) ----

std::string emit_package_header(const ::bucle::lower::LoweringPackage& pkg,
                                const LowerEmitOptions& opt,
                                const std::string& relPath) {
  std::ostringstream os;
  emit_banner(os, relPath, opt.acronym);
  const std::string guard = make_guard(relPath);
  os << "#ifndef " << guard << "\n";
  os << "#define " << guard << "\n\n";
  os << "#include <bucle/compiler/dyn-lower/package.hpp>\n\n";
  os << "namespace " << pkg.cppNamespace << " {\n\n";
  os << "const ::bucle::lower::LoweringPackage& get_" << pkg.language << "_lowering_package();\n\n";
  os << "} // namespace " << pkg.cppNamespace << "\n\n";
  os << "#endif // " << guard << "\n";
  return os.str();
}

std::string emit_package_source(const ::bucle::lower::LoweringPackage& pkg,
                                const LowerEmitOptions& opt,
                                const std::string& relPath) {
  std::ostringstream os;
  emit_banner(os, relPath, opt.acronym);
  os << "#include <bucle/langs/" << pkg.language << "/lowering/package.hpp>\n\n";
  os << "#include <bucle/compiler/dyn-lower/execution.hpp>\n";
  os << "#include <nlohmann/json.hpp>\n\n";
  os << "namespace " << pkg.cppNamespace << " {\n";
  os << "namespace {\n\n";
  os << "::bucle::lower::LoweringPackage build_package() {\n";
  os << "  ::bucle::lower::LoweringPackage package;\n";
  os << "  package.language = " << cxx_string_literal(pkg.language) << ";\n";
  os << "  package.contractVersion = " << pkg.contractVersion << ";\n";
  os << "  package.cppNamespace = " << cxx_string_literal(pkg.cppNamespace) << ";\n";
  os << "  package.generatedOutRoot = " << cxx_string_literal(pkg.generatedOutRoot) << ";\n";
  os << "  package.hooksDecl = " << json_expr(pkg.hooksDecl) << ";\n\n";

  for (const auto& [nodeName, hook] : pkg.nodeHooks) {
    os << "  {\n";
    os << "    ::bucle::lower::LoweringNodeHook hook;\n";
    os << "    hook.mode = " << cxx_string_literal(hook.mode) << ";\n";
    os << "    hook.hook = " << cxx_string_literal(hook.hook) << ";\n";
    for (const auto& step : hook.steps) {
      os << "    {\n";
      os << "      ::bucle::lower::LoweringInstruction step;\n";
      os << "      step.op = " << cxx_string_literal(step.op) << ";\n";
      os << "      step.args = " << json_expr(step.args) << ";\n";
      os << "      hook.steps.push_back(std::move(step));\n";
      os << "    }\n";
    }
    os << "    package.nodeHooks[" << cxx_string_literal(nodeName) << "] = std::move(hook);\n";
    os << "  }\n";
  }

  os << "\n  return package;\n";
  os << "}\n\n";
  os << "} // namespace\n\n";

  os << "const ::bucle::lower::LoweringPackage& get_" << pkg.language << "_lowering_package() {\n";
  os << "  static const ::bucle::lower::LoweringPackage package = build_package();\n";
  os << "  return package;\n";
  os << "}\n\n";

  os << "namespace {\n";
  os << "struct LowerPackageRegistrar {\n";
  os << "  LowerPackageRegistrar() {\n";
  os << "    ::bucle::lower::registerPrebuiltLoweringPackage(\n";
  os << "      " << cxx_string_literal(pkg.language) << ",\n";
  os << "      &get_" << pkg.language << "_lowering_package);\n";
  os << "  }\n";
  os << "} g_lower_package_registrar;\n";
  os << "} // namespace\n\n";

  os << "} // namespace " << pkg.cppNamespace << "\n";
  return os.str();
}

// ================================================================
// Transpiling engine emitter — generates compiled-in lowering visitor
// with no dependency on LoweringInterpreter at runtime.
// ================================================================

using Json = nlohmann::json;

// ---- Lowering step body emitter ----
// Generates C++ for one LoweringInstruction inside an exec_XXX() method.
// Args are baked in from step.args; lowerExprCallback/lowerStmtCallback are
// used as in the interpreter (constructor binds them to the right methods).
void emit_lower_step_body(std::ostringstream& os,
                           const ::bucle::lower::LoweringInstruction& step) {
  const std::string& op = step.op;
  const Json& A = step.args;
  const std::string I = "    "; // indent inside exec_ method

  if (op == "emit_const_cstr") {
    const std::string vk = (A.contains("value") && A["value"].is_object())
                             ? A["value"].value("kind", "") : "";
    if (vk == "scalar_field") {
      const std::string vn = A["value"].value("name", "text");
      os << I << "{ std::string _t; node.getFieldStr(" << cxx_string_literal(vn)
         << ", _t); C_.val[&node] = C_.B.const_cstr(_t); }\n";
    } else if (vk == "literal") {
      const std::string vv = A["value"].value("value", "");
      os << I << "C_.val[&node] = C_.B.const_cstr(" << cxx_string_literal(vv) << ");\n";
    }
    return;
  }

  if (op == "emit_const_i1") {
    const std::string vk = (A.contains("value") && A["value"].is_object())
                             ? A["value"].value("kind", "") : "";
    if (vk == "scalar_field") {
      const std::string vn = A["value"].value("name", "value");
      os << I << "{ std::string _bt; node.getFieldStr(" << cxx_string_literal(vn)
         << ", _bt); C_.val[&node] = C_.B.const_i1(_bt==\"true\"||_bt==\"1\"); }\n";
    } else if (vk == "literal") {
      const bool vv = (A.contains("value") && A["value"].contains("value"))
                        ? A["value"]["value"].get<bool>() : false;
      os << I << "C_.val[&node] = C_.B.const_i1(" << (vv ? "true" : "false") << ");\n";
    }
    return;
  }

  if (op == "emit_number_const") {
    const std::string vf = A.value("valueField", "value");
    os << I << "{ double _d=0.0; node.getField(" << cxx_string_literal(vf) << ",_d);\n";
    os << I << "  const auto* _ty=resolved_type(C_,&node);\n";
    os << I << "  if (_ty&&_ty->kind==::bucle::sem::TypeKind::Real) C_.val[&node]=C_.B.const_f64(_d);\n";
    os << I << "  else C_.val[&node]=C_.B.const_i64(static_cast<long long>(_d)); }\n";
    return;
  }

  if (op == "load_symbol_value") {
    const std::string rf = A.value("roleField", "role");
    const std::string ar = A.value("addrRole", "variable_assignment_lhs");
    // Builtin value identifiers (e.g. inputln) — resolved via resolvedCall
    const Json& inputFns2 = A.contains("inputFns") ? A["inputFns"] : Json::object();
    if (!inputFns2.empty()) {
      os << I << "if (C_.S) {\n";
      os << I << "  auto _cit=C_.S->resolvedCall.find(&node);\n";
      os << I << "  if (_cit!=C_.S->resolvedCall.end()) {\n";
      bool first2 = true;
      for (const auto& [kind, fn] : inputFns2.items()) {
        const std::string enumVal = "::bucle::sem::BuiltinKind::" + kind;
        os << I << "    " << (first2 ? "if" : "else if") << " (_cit->second.builtin==" << enumVal << ") {\n";
        os << I << "      std::string _role3; node.getFieldStr(" << cxx_string_literal(rf) << ",_role3);\n";
        os << I << "      if (_role3!=\"func_callee\"&&_role3!=\"procedure_callee\") {\n";
        os << I << "        const auto* _rty=resolved_type(C_,&node);\n";
        os << I << "        ::bucle::bir::Type* _rt=bir_type(C_,_rty);\n";
        os << I << "        ::bucle::bir::Function* _f=ensure_fn(C_," << cxx_string_literal(fn.get<std::string>()) << ",_rt,{});\n";
        os << I << "        C_.val[&node]=C_.B.call_v(*_f,{},_rt);\n";
        os << I << "      }\n";
        os << I << "      return;\n";
        os << I << "    }\n";
        first2 = false;
      }
      os << I << "  }\n";
      os << I << "}\n";
    }
    os << I << "{ const auto* _sym=resolved_symbol(C_,&node); if(!_sym) return;\n";
    os << I << "  if (_sym->kind==::bucle::sem::SymbolKind::Function) {\n";
    os << I << "    auto _fi=C_.symToFn.find(_sym);\n";
    os << I << "    const bool _icf=(_fi!=C_.symToFn.end()&&_fi->second==C_.currentFn);\n";
    os << I << "    if (_icf&&C_.resultSlot!=kNoValue) {\n";
    os << I << "      std::string _r; node.getFieldStr(" << cxx_string_literal(rf) << ",_r);\n";
    os << I << "      if (_r==" << cxx_string_literal(ar) << ") C_.addr[&node]=C_.resultSlot;\n";
    os << I << "      else C_.val[&node]=C_.B.load_ty(bir_type(C_,C_.resultType),C_.resultSlot);\n";
    os << I << "    } else if (!_icf&&_fi!=C_.symToFn.end()) {\n";
    os << I << "      std::string _role2; node.getFieldStr(" << cxx_string_literal(rf) << ",_role2);\n";
    os << I << "      if (_role2!=\"func_callee\"&&_role2!=\"procedure_callee\") {\n";
    os << I << "        const auto* _fty=_sym->declaredType;\n";
    os << I << "        ::bucle::bir::Type* _ret=(_fty&&_fty->kind==::bucle::sem::TypeKind::Function\n";
    os << I << "          &&!_fty->params.empty())?bir_type(C_,_fty->params.front()):C_.B.typeVoid();\n";
    os << I << "        C_.val[&node]=C_.B.call_v(*_fi->second,{},_ret);\n";
    os << I << "      }\n";
    os << I << "    } return;\n";
    os << I << "  }\n";
    os << I << "  if (_sym->kind==::bucle::sem::SymbolKind::Constant) {\n";
    os << I << "    if (C_.S) { auto _ci=C_.S->constValue.find(&node);\n";
    os << I << "      if (_ci!=C_.S->constValue.end()&&_ci->second.kind==::bucle::sem::ConstValue::Kind::Int)\n";
    os << I << "        C_.val[&node]=C_.B.const_i64(_ci->second.intValue); } return;\n";
    os << I << "  }\n";
    os << I << "  ensure_slot(C_,_sym);\n";
    os << I << "  ::bucle::bir::ValueId _sl=slot_for(C_,_sym); if(_sl==kNoValue) return;\n";
    os << I << "  std::string _r; node.getFieldStr(" << cxx_string_literal(rf) << ",_r);\n";
    os << I << "  if (_r==" << cxx_string_literal(ar) << ") C_.addr[&node]=_sl;\n";
    os << I << "  else if (_r!=\"array_base\") C_.val[&node]=C_.B.load_ty(bir_type(C_,_sym->declaredType),_sl); }\n";
    return;
  }

  if (op == "emit_unary_op") {
    const std::string of_ = A.value("operField", "oper");
    const std::string odf = A.value("operandField", "OPERAND");
    os << I << "{ std::string _op; node.getFieldStr(" << cxx_string_literal(of_) << ",_op);\n";
    os << I << "  _op=canon_op(_op);\n";
    os << I << "  const auto* _on=child_field(node," << cxx_string_literal(odf) << ");\n";
    os << I << "  ::bucle::bir::ValueId _v=_on?C_.val[_on]:kNoValue;\n";
    os << I << "  const auto* _ty=resolved_type(C_,&node);\n";
    os << I << "  if (_op==\"+\") { C_.val[&node]=_v; }\n";
    os << I << "  else if (_op==\"-\") {\n";
    os << I << "    if (_ty&&_ty->kind==::bucle::sem::TypeKind::Real) C_.val[&node]=C_.B.sub_f64(C_.B.const_f64(0.0),_v);\n";
    os << I << "    else C_.val[&node]=C_.B.sub_i64(C_.B.const_i64(0),_v);\n";
    os << I << "  } else if (_op==\"not\") {\n";
    os << I << "    if (_ty&&_ty->kind==::bucle::sem::TypeKind::Boolean) C_.val[&node]=C_.B.xor_i64(_v,C_.B.const_i1(true));\n";
    os << I << "    else C_.val[&node]=C_.B.not_i64(_v);\n";
    os << I << "  } else { C_.val[&node]=_v; } }\n";
    return;
  }

  if (op == "emit_binary_op") {
    const std::string of_ = A.value("operField", "oper");
    const std::string lf  = A.value("lhsField", "LHS");
    const std::string rf  = A.value("rhsField", "RHS");
    os << I << "{ std::string _op; node.getFieldStr(" << cxx_string_literal(of_) << ",_op); _op=canon_op(_op);\n";
    os << I << "  const auto* _ln=child_field(node," << cxx_string_literal(lf) << ");\n";
    os << I << "  const auto* _rn=child_field(node," << cxx_string_literal(rf) << ");\n";
    os << I << "  ::bucle::bir::ValueId _L=_ln?C_.val[_ln]:kNoValue, _R=_rn?C_.val[_rn]:kNoValue;\n";
    os << I << "  const auto* _nTy=resolved_type(C_,&node), *_lTy=resolved_type(C_,_ln);\n";
    os << I << "  const bool _fp=_nTy&&_nTy->kind==::bucle::sem::TypeKind::Real;\n";
    os << I << "  const bool _fpc=_lTy&&_lTy->kind==::bucle::sem::TypeKind::Real;\n";
    os << I << "  if (_op==\"*\"){C_.val[&node]=_fp?C_.B.mul_f64(_L,_R):C_.B.mul_i64(_L,_R);return;}\n";
    os << I << "  if (_op==\"/\"){C_.val[&node]=_fp?C_.B.fdiv_f64(_L,_R):C_.B.sdiv_i64(_L,_R);return;}\n";
    os << I << "  if (_op==\"div\"){C_.val[&node]=C_.B.sdiv_i64(_L,_R);return;}\n";
    os << I << "  if (_op==\"mod\"){C_.val[&node]=C_.B.srem_i64(_L,_R);return;}\n";
    os << I << "  if (_op==\"and\"){C_.val[&node]=C_.B.and_i64(_L,_R);return;}\n";
    os << I << "  if (_op==\"shr\"||_op==\">>\"){C_.val[&node]=C_.B.lshr_i64(_L,_R);return;}\n";
    os << I << "  if (_op==\"shl\"||_op==\"<<\"){C_.val[&node]=C_.B.shl_i64(_L,_R);return;}\n";
    os << I << "  if (_op==\"+\"){C_.val[&node]=_fp?C_.B.add_f64(_L,_R):C_.B.add_i64(_L,_R);return;}\n";
    os << I << "  if (_op==\"-\"){C_.val[&node]=_fp?C_.B.sub_f64(_L,_R):C_.B.sub_i64(_L,_R);return;}\n";
    os << I << "  if (_op==\"or\"){C_.val[&node]=C_.B.or_i64(_L,_R);return;}\n";
    os << I << "  if (_op==\"xor\"){C_.val[&node]=C_.B.xor_i64(_L,_R);return;}\n";
    os << I << "  if (_fpc) {\n";
    os << I << "    using P=::bucle::bir::ICmpPred;\n";
    os << I << "    if (_op==\"=\") {C_.val[&node]=C_.B.fcmp_f64(P::EQ,_L,_R);return;}\n";
    os << I << "    if (_op==\"<>\"){C_.val[&node]=C_.B.fcmp_f64(P::NE,_L,_R);return;}\n";
    os << I << "    if (_op==\"<\") {C_.val[&node]=C_.B.fcmp_f64(P::SLT,_L,_R);return;}\n";
    os << I << "    if (_op==\"<=\"){C_.val[&node]=C_.B.fcmp_f64(P::SLE,_L,_R);return;}\n";
    os << I << "    if (_op==\">\") {C_.val[&node]=C_.B.fcmp_f64(P::SGT,_L,_R);return;}\n";
    os << I << "    if (_op==\">=\"){C_.val[&node]=C_.B.fcmp_f64(P::SGE,_L,_R);return;}\n";
    os << I << "  } else {\n";
    os << I << "    using P=::bucle::bir::ICmpPred;\n";
    os << I << "    if (_op==\"=\") {C_.val[&node]=C_.B.icmp_i64(P::EQ,_L,_R);return;}\n";
    os << I << "    if (_op==\"<>\"){C_.val[&node]=C_.B.icmp_i64(P::NE,_L,_R);return;}\n";
    os << I << "    if (_op==\"<\") {C_.val[&node]=C_.B.icmp_i64(P::SLT,_L,_R);return;}\n";
    os << I << "    if (_op==\"<=\"){C_.val[&node]=C_.B.icmp_i64(P::SLE,_L,_R);return;}\n";
    os << I << "    if (_op==\">\") {C_.val[&node]=C_.B.icmp_i64(P::SGT,_L,_R);return;}\n";
    os << I << "    if (_op==\">=\"){C_.val[&node]=C_.B.icmp_i64(P::SGE,_L,_R);return;}\n";
    os << I << "  }\n";
    os << I << "  C_.val[&node]=_L; }\n";
    return;
  }

  if (op == "emit_call") {
    const std::string cf = A.value("calleeField", "CALLEE");
    const std::string af = A.value("argumentsField", "ARGUMENTS");
    os << I << "{ const auto* _cn=child_field(node," << cxx_string_literal(cf) << ");\n";
    os << I << "  const auto* _sym=resolved_symbol(C_,_cn); if(!_sym) return;\n";
    os << I << "  auto _fi=C_.symToFn.find(_sym); if(_fi==C_.symToFn.end()) return;\n";
    os << I << "  std::vector<::bucle::bir::ValueId> _ca;\n";
    os << I << "  const auto* _ah=child_field(node," << cxx_string_literal(af) << ");\n";
    os << I << "  for (const auto* _a:collect_sequence_items(_ah)) {\n";
    os << I << "    auto _vi=C_.val.find(_a); if(_vi!=C_.val.end()) _ca.push_back(_vi->second); }\n";
    os << I << "  const auto* _rty=resolved_type(C_,&node);\n";
    os << I << "  C_.val[&node]=C_.B.call_v(*_fi->second,_ca,bir_type(C_,_rty)); }\n";
    return;
  }

  if (op == "lower_assign") {
    const std::string lf = A.value("lhsField", "LHS");
    const std::string rf = A.value("rhsField", "RHS");
    os << I << "{ const auto* _rn=child_field(node," << cxx_string_literal(rf) << ");\n";
    os << I << "  const auto* _ln=child_field(node," << cxx_string_literal(lf) << ");\n";
    os << I << "  if (C_.lowerExprCallback) C_.lowerExprCallback(_rn);\n";
    os << I << "  if (C_.lowerExprCallback) C_.lowerExprCallback(_ln);\n";
    os << I << "  if (!_ln||!_rn) return;\n";
    os << I << "  ::bucle::bir::ValueId _av=C_.addr.count(_ln)?C_.addr[_ln]:kNoValue;\n";
    os << I << "  if (_av==kNoValue) { const auto* _sy=resolved_symbol(C_,_ln); ensure_slot(C_,_sy); _av=slot_for(C_,_sy); }\n";
    os << I << "  if (_av==kNoValue) return;\n";
    os << I << "  ::bucle::bir::ValueId _rv=C_.val.count(_rn)?C_.val[_rn]:kNoValue; if(_rv==kNoValue) return;\n";
    os << I << "  const auto* _sy=resolved_symbol(C_,_ln);\n";
    os << I << "  const auto* _sty=_sy?_sy->declaredType:resolved_type(C_,_ln);\n";
    os << I << "  C_.B.store_ty(bir_type(C_,_sty),_av,_rv); }\n";
    return;
  }

  if (op == "lower_sequence_stmts") {
    const std::string sf = A.value("sequenceField", "STATEMENTS");
    os << I << "{ const auto* _h=child_field(node," << cxx_string_literal(sf) << ");\n";
    os << I << "  for (const auto* _s:collect_sequence_items(_h))\n";
    os << I << "    if (C_.lowerStmtCallback) C_.lowerStmtCallback(_s); }\n";
    return;
  }

  if (op == "lower_call_stmt") {
    const std::string cf  = A.value("calleeField", "CALLEE");
    const std::string af  = A.value("argumentsField", "ARGUMENTS");
    const std::string nlf = A.value("newlineFn", "");
    const Json& wfns = A.contains("writeFns") ? A["writeFns"] : Json::object();
    os << I << "{ const auto* _ah=child_field(node," << cxx_string_literal(af) << ");\n";
    os << I << "  if (C_.lowerExprCallback) C_.lowerExprCallback(_ah);\n";
    os << I << "  ::bucle::sem::BuiltinKind _bk=::bucle::sem::BuiltinKind::None;\n";
    os << I << "  if (C_.S) { auto _it=C_.S->resolvedCall.find(&node);\n";
    os << I << "    if (_it!=C_.S->resolvedCall.end()) _bk=_it->second.builtin; }\n";
    os << I << "  if (_bk==::bucle::sem::BuiltinKind::None) {\n";
    os << I << "    const auto* _cn=child_field(node," << cxx_string_literal(cf) << ");\n";
    os << I << "    if (_cn) { std::string _nm; _cn->getFieldStr(\"identifier\",_nm);\n";
    os << I << "      const std::string _k=canon_op(_nm);\n";
    os << I << "      if (_k==\"write\")   _bk=::bucle::sem::BuiltinKind::Write;\n";
    os << I << "      if (_k==\"writeln\") _bk=::bucle::sem::BuiltinKind::WriteLn;\n";
    os << I << "      if (_k==\"read\")    _bk=::bucle::sem::BuiltinKind::Read;\n";
    os << I << "      if (_k==\"readln\")  _bk=::bucle::sem::BuiltinKind::ReadLn; } }\n";
    os << I << "  const bool _iW=_bk==::bucle::sem::BuiltinKind::Write;\n";
    os << I << "  const bool _iWL=_bk==::bucle::sem::BuiltinKind::WriteLn;\n";
    os << I << "  if (_iW||_iWL) {\n";
    os << I << "    for (const auto* _an:collect_sequence_items(_ah)) {\n";
    os << I << "      const auto* _ty=resolved_type(C_,_an);\n";
    os << I << "      const std::string _tn=_ty?_ty->name:\"integer\";\n";
    os << I << "      std::string _wf;\n";
    bool first = true;
    for (const auto& [tn, fn] : wfns.items()) {
      os << I << "      " << (first ? "if" : "else if") << " (_tn==" << cxx_string_literal(tn)
         << ") _wf=" << cxx_string_literal(fn.get<std::string>()) << ";\n";
      first = false;
    }
    os << I << "      if (_wf.empty()) continue;\n";
    os << I << "      ::bucle::bir::Type* _at=bir_type(C_,_ty);\n";
    os << I << "      ::bucle::bir::Function* _ff=ensure_fn(C_,_wf,C_.B.typeVoid(),{_at});\n";
    os << I << "      ::bucle::bir::ValueId _av=C_.val.count(_an)?C_.val[_an]:kNoValue;\n";
    os << I << "      if (_av==kNoValue) _av=C_.B.const_i64(0);\n";
    os << I << "      (void)C_.B.call(*_ff,{_av},C_.B.typeVoid()); }\n";
    if (!nlf.empty()) {
      os << I << "    if (_iWL) { ::bucle::bir::Function* _nf=ensure_fn(C_," << cxx_string_literal(nlf)
         << ",C_.B.typeVoid(),{});\n";
      os << I << "      (void)C_.B.call(*_nf,{},C_.B.typeVoid()); }\n";
    }
    os << I << "    return; }\n";
    os << I << "  if (_bk==::bucle::sem::BuiltinKind::Read||_bk==::bucle::sem::BuiltinKind::ReadLn) return;\n";
    os << I << "  const auto* _cn2=child_field(node," << cxx_string_literal(cf) << ");\n";
    os << I << "  const auto* _sy=resolved_symbol(C_,_cn2); if(!_sy) return;\n";
    os << I << "  auto _fi=C_.symToFn.find(_sy); if(_fi==C_.symToFn.end()) return;\n";
    os << I << "  std::vector<::bucle::bir::ValueId> _ca;\n";
    os << I << "  for (const auto* _a:collect_sequence_items(_ah)) {\n";
    os << I << "    auto _vi=C_.val.find(_a); if(_vi!=C_.val.end()) _ca.push_back(_vi->second); }\n";
    os << I << "  (void)C_.B.call_v(*_fi->second,_ca,C_.B.typeVoid()); }\n";
    return;
  }

  if (op == "alloca_decl_idents") {
    const std::string idf = A.value("identifiersField", "IDENTIFIERS");
    os << I << "{ const auto* _h=child_field(node," << cxx_string_literal(idf) << ");\n";
    os << I << "  for (const auto* _i:collect_sequence_items(_h))\n";
    os << I << "    ensure_slot(C_,resolved_symbol(C_,_i)); }\n";
    return;
  }

  if (op == "lower_if") {
    const std::string cof = A.value("conditionField", "CONDITION");
    const std::string thf = A.value("thenField", "THEN_BRANCH");
    const std::string elf = A.value("elseField", "ELSE_BRANCH");
    os << I << "{ const auto* _cn=child_field(node," << cxx_string_literal(cof) << ");\n";
    os << I << "  if (C_.lowerExprCallback) C_.lowerExprCallback(_cn);\n";
    os << I << "  ::bucle::bir::ValueId _cond=_cn&&C_.val.count(_cn)?C_.val[_cn]:kNoValue;\n";
    os << I << "  if (_cond==kNoValue) _cond=C_.B.const_i1(false);\n";
    os << I << "  auto* _pre=C_.B.BB;\n";
    os << I << "  auto& _th=C_.B.createBlock(*C_.currentFn,C_.freshLabel(\"if.then\"));\n";
    os << I << "  auto& _mg=C_.B.createBlock(*C_.currentFn,C_.freshLabel(\"if.merge\"));\n";
    os << I << "  const auto* _en=child_field(node," << cxx_string_literal(elf) << ");\n";
    os << I << "  ::bucle::bir::BasicBlock* _eb=nullptr;\n";
    os << I << "  if (_en) { auto& _e2=C_.B.createBlock(*C_.currentFn,C_.freshLabel(\"if.else\")); _eb=&_e2; }\n";
    os << I << "  C_.B.positionAtEnd(_pre);\n";
    os << I << "  C_.B.cond_br(_cond,_th.name,_eb?_eb->name:_mg.name);\n";
    os << I << "  C_.B.positionAtEnd(&_th);\n";
    os << I << "  const auto* _tn=child_field(node," << cxx_string_literal(thf) << ");\n";
    os << I << "  if (_tn&&C_.lowerStmtCallback) C_.lowerStmtCallback(_tn);\n";
    os << I << "  if (!block_has_terminator(C_.B.BB)) C_.B.br(_mg.name);\n";
    os << I << "  if (_eb&&_en) { C_.B.positionAtEnd(_eb);\n";
    os << I << "    if (C_.lowerStmtCallback) C_.lowerStmtCallback(_en);\n";
    os << I << "    if (!block_has_terminator(C_.B.BB)) C_.B.br(_mg.name); }\n";
    os << I << "  C_.B.positionAtEnd(&_mg); }\n";
    return;
  }

  if (op == "lower_while") {
    const std::string cof = A.value("conditionField", "CONDITION");
    const std::string bf  = A.value("bodyField", "BODY");
    os << I << "{ auto* _pre=C_.B.BB;\n";
    os << I << "  auto& _hdr=C_.B.createBlock(*C_.currentFn,C_.freshLabel(\"while.header\"));\n";
    os << I << "  auto& _bdy=C_.B.createBlock(*C_.currentFn,C_.freshLabel(\"while.body\"));\n";
    os << I << "  auto& _ext=C_.B.createBlock(*C_.currentFn,C_.freshLabel(\"while.exit\"));\n";
    os << I << "  C_.B.positionAtEnd(_pre); C_.B.br(_hdr.name);\n";
    os << I << "  C_.B.positionAtEnd(&_hdr);\n";
    os << I << "  const auto* _cn=child_field(node," << cxx_string_literal(cof) << ");\n";
    os << I << "  if (C_.lowerExprCallback) C_.lowerExprCallback(_cn);\n";
    os << I << "  ::bucle::bir::ValueId _cond=_cn&&C_.val.count(_cn)?C_.val[_cn]:kNoValue;\n";
    os << I << "  if (_cond==kNoValue) _cond=C_.B.const_i1(false);\n";
    os << I << "  C_.B.cond_br(_cond,_bdy.name,_ext.name);\n";
    os << I << "  C_.B.positionAtEnd(&_bdy);\n";
    os << I << "  C_.loopStack.push_back({&_hdr,&_ext});\n";
    os << I << "  const auto* _bn=child_field(node," << cxx_string_literal(bf) << ");\n";
    os << I << "  if (_bn&&C_.lowerStmtCallback) C_.lowerStmtCallback(_bn);\n";
    os << I << "  C_.loopStack.pop_back();\n";
    os << I << "  if (!block_has_terminator(C_.B.BB)) C_.B.br(_hdr.name);\n";
    os << I << "  C_.B.positionAtEnd(&_ext); }\n";
    return;
  }

  if (op == "lower_repeat") {
    const std::string bf  = A.value("bodyField", "BODY");
    const std::string cof = A.value("conditionField", "CONDITION");
    os << I << "{ auto* _pre=C_.B.BB;\n";
    os << I << "  auto& _bdy=C_.B.createBlock(*C_.currentFn,C_.freshLabel(\"repeat.body\"));\n";
    os << I << "  auto& _cnd=C_.B.createBlock(*C_.currentFn,C_.freshLabel(\"repeat.cond\"));\n";
    os << I << "  auto& _ext=C_.B.createBlock(*C_.currentFn,C_.freshLabel(\"repeat.exit\"));\n";
    os << I << "  C_.B.positionAtEnd(_pre); C_.B.br(_bdy.name);\n";
    os << I << "  C_.B.positionAtEnd(&_bdy);\n";
    os << I << "  C_.loopStack.push_back({&_cnd,&_ext});\n";
    os << I << "  const auto* _bh=child_field(node," << cxx_string_literal(bf) << ");\n";
    os << I << "  for (const auto* _s:collect_sequence_items(_bh))\n";
    os << I << "    if (C_.lowerStmtCallback) C_.lowerStmtCallback(_s);\n";
    os << I << "  C_.loopStack.pop_back();\n";
    os << I << "  if (!block_has_terminator(C_.B.BB)) C_.B.br(_cnd.name);\n";
    os << I << "  C_.B.positionAtEnd(&_cnd);\n";
    os << I << "  const auto* _cn=child_field(node," << cxx_string_literal(cof) << ");\n";
    os << I << "  if (C_.lowerExprCallback) C_.lowerExprCallback(_cn);\n";
    os << I << "  ::bucle::bir::ValueId _cond=_cn&&C_.val.count(_cn)?C_.val[_cn]:kNoValue;\n";
    os << I << "  if (_cond==kNoValue) _cond=C_.B.const_i1(true);\n";
    os << I << "  C_.B.cond_br(_cond,_ext.name,_bdy.name);\n";
    os << I << "  C_.B.positionAtEnd(&_ext); }\n";
    return;
  }

  if (op == "lower_for") {
    const std::string vf  = A.value("varField", "VARIABLE");
    const std::string inf = A.value("initField", "INITIALIZATION");
    const std::string cof = A.value("conditionField", "CONDITION");
    const std::string bf  = A.value("bodyField", "BODY");
    const std::string svf = A.value("stepValueField", "STEP_VALUE");
    os << I << "{ const auto* _vn=child_field(node," << cxx_string_literal(vf) << ");\n";
    os << I << "  const auto* _sy=resolved_symbol(C_,_vn); ensure_slot(C_,_sy);\n";
    os << I << "  ::bucle::bir::ValueId _vsl=slot_for(C_,_sy); if(_vsl==kNoValue) return;\n";
    os << I << "  ::bucle::bir::Type* _vty=bir_type(C_,_sy?_sy->declaredType:nullptr);\n";
    os << I << "  const auto* _sn=child_field(node," << cxx_string_literal(svf) << ");\n";
    os << I << "  double _sv=1.0; if(_sn) _sn->getField(\"value\",_sv);\n";
    os << I << "  const long long _step=(_sv<0.0)?-1LL:1LL;\n";
    os << I << "  const ::bucle::bir::ICmpPred _fp=(_step>0)\n";
    os << I << "    ? ::bucle::bir::ICmpPred::SLE : ::bucle::bir::ICmpPred::SGE;\n";
    os << I << "  const auto* _in=child_field(node," << cxx_string_literal(inf) << ");\n";
    os << I << "  if (C_.lowerExprCallback) C_.lowerExprCallback(_in);\n";
    os << I << "  ::bucle::bir::ValueId _iv=_in&&C_.val.count(_in)?C_.val[_in]:kNoValue;\n";
    os << I << "  if (_iv!=kNoValue) C_.B.store_ty(_vty,_vsl,_iv);\n";
    os << I << "  auto* _pre=C_.B.BB;\n";
    os << I << "  auto& _hdr=C_.B.createBlock(*C_.currentFn,C_.freshLabel(\"for.header\"));\n";
    os << I << "  auto& _bdy=C_.B.createBlock(*C_.currentFn,C_.freshLabel(\"for.body\"));\n";
    os << I << "  auto& _stp=C_.B.createBlock(*C_.currentFn,C_.freshLabel(\"for.step\"));\n";
    os << I << "  auto& _ext=C_.B.createBlock(*C_.currentFn,C_.freshLabel(\"for.exit\"));\n";
    os << I << "  C_.B.positionAtEnd(_pre); C_.B.br(_hdr.name);\n";
    os << I << "  C_.B.positionAtEnd(&_hdr);\n";
    os << I << "  const auto* _codn=child_field(node," << cxx_string_literal(cof) << ");\n";
    os << I << "  if (C_.lowerExprCallback) C_.lowerExprCallback(_codn);\n";
    os << I << "  ::bucle::bir::ValueId _bv=_codn&&C_.val.count(_codn)?C_.val[_codn]:kNoValue;\n";
    os << I << "  ::bucle::bir::ValueId _ci=C_.B.load_ty(_vty,_vsl);\n";
    os << I << "  ::bucle::bir::ValueId _cmp=(_bv!=kNoValue)?C_.B.icmp_i64(_fp,_ci,_bv):C_.B.const_i1(false);\n";
    os << I << "  C_.B.cond_br(_cmp,_bdy.name,_ext.name);\n";
    os << I << "  C_.B.positionAtEnd(&_bdy);\n";
    os << I << "  C_.loopStack.push_back({&_stp,&_ext});\n";
    os << I << "  const auto* _bn=child_field(node," << cxx_string_literal(bf) << ");\n";
    os << I << "  if (_bn&&C_.lowerStmtCallback) C_.lowerStmtCallback(_bn);\n";
    os << I << "  C_.loopStack.pop_back();\n";
    os << I << "  if (!block_has_terminator(C_.B.BB)) C_.B.br(_stp.name);\n";
    os << I << "  C_.B.positionAtEnd(&_stp);\n";
    os << I << "  ::bucle::bir::ValueId _pi=C_.B.load_ty(_vty,_vsl);\n";
    os << I << "  C_.B.store_ty(_vty,_vsl,C_.B.add_i64(_pi,C_.B.const_i64(_step)));\n";
    os << I << "  C_.B.br(_hdr.name);\n";
    os << I << "  C_.B.positionAtEnd(&_ext); }\n";
    return;
  }

  if (op == "lower_loop_ctrl") {
    const std::string tf = A.value("typeField", "type");
    os << I << "{ if (C_.loopStack.empty()) return;\n";
    os << I << "  const auto& _lc=C_.loopStack.back();\n";
    os << I << "  std::string _ct; node.getFieldStr(" << cxx_string_literal(tf) << ",_ct);\n";
    os << I << "  if (_ct==\"break\"&&_lc.exit) C_.B.br(_lc.exit->name);\n";
    os << I << "  else if (_ct==\"continue\"&&_lc.header) C_.B.br(_lc.header->name); }\n";
    return;
  }

  if (op == "lower_case") {
    const std::string vaf = A.value("valueField",     "VALUE");
    const std::string itf = A.value("caseItemsField", "CASE_ITEMS");
    const std::string sff = A.value("selectorsField", "SELECTORS");
    const std::string stf = A.value("statementField", "STATEMENT");
    const std::string owf = A.value("otherwiseField", "OTHERWISE");
    os << I << "{ const auto* _vn=child_field(node," << cxx_string_literal(vaf) << ");\n";
    os << I << "  if (C_.lowerExprCallback) C_.lowerExprCallback(_vn);\n";
    os << I << "  ::bucle::bir::ValueId _cv=_vn&&C_.val.count(_vn)?C_.val[_vn]:kNoValue; if(_cv==kNoValue) return;\n";
    os << I << "  auto* _pre=C_.B.BB;\n";
    os << I << "  auto& _mrg=C_.B.createBlock(*C_.currentFn,C_.freshLabel(\"case.merge\"));\n";
    os << I << "  const auto* _own=child_field(node," << cxx_string_literal(owf) << ");\n";
    os << I << "  ::bucle::bir::BasicBlock* _obb=nullptr;\n";
    os << I << "  if (_own){auto& _ob=C_.B.createBlock(*C_.currentFn,C_.freshLabel(\"case.otherwise\"));_obb=&_ob;}\n";
    os << I << "  ::bucle::bir::BasicBlock* _fft=_obb?_obb:&_mrg;\n";
    os << I << "  struct _IE{const ::bucle::ast::BaseASTNode* it;::bucle::bir::BasicBlock* bb;};\n";
    os << I << "  std::vector<_IE> _es;\n";
    os << I << "  const auto* _cih=child_field(node," << cxx_string_literal(itf) << ");\n";
    os << I << "  for (const auto* _ci:collect_sequence_items(_cih)) {\n";
    os << I << "    auto& _bb=C_.B.createBlock(*C_.currentFn,C_.freshLabel(\"case.body\")); _es.push_back({_ci,&_bb}); }\n";
    os << I << "  struct _CE{::bucle::bir::BasicBlock* chk;const ::bucle::ast::BaseASTNode* sel;::bucle::bir::BasicBlock* body,*next;};\n";
    os << I << "  std::vector<_CE> _cs;\n";
    os << I << "  for (const auto& _e:_es) {\n";
    os << I << "    const ::bucle::ast::BaseASTNode* _sh=nullptr; _e.it->getField(" << cxx_string_literal(sff) << ",_sh);\n";
    os << I << "    for (const auto* _s:collect_sequence_items(_sh)) {\n";
    os << I << "      auto& _chk=C_.B.createBlock(*C_.currentFn,C_.freshLabel(\"case.check\")); _cs.push_back({&_chk,_s,_e.bb,nullptr}); } }\n";
    os << I << "  for (std::size_t _i=0;_i<_cs.size();++_i) _cs[_i].next=(_i+1<_cs.size())?_cs[_i+1].chk:_fft;\n";
    os << I << "  C_.B.positionAtEnd(_pre); C_.B.br(_cs.empty()?_fft->name:_cs[0].chk->name);\n";
    os << I << "  for (const auto& _c:_cs) { C_.B.positionAtEnd(_c.chk);\n";
    os << I << "    if (C_.lowerExprCallback) C_.lowerExprCallback(_c.sel);\n";
    os << I << "    ::bucle::bir::ValueId _sv=C_.val.count(_c.sel)?C_.val[_c.sel]:kNoValue;\n";
    os << I << "    if (_sv==kNoValue){C_.B.br(_c.next->name);continue;}\n";
    os << I << "    C_.B.cond_br(C_.B.icmp_i64(::bucle::bir::ICmpPred::EQ,_cv,_sv),_c.body->name,_c.next->name); }\n";
    os << I << "  for (const auto& _e:_es) { C_.B.positionAtEnd(_e.bb);\n";
    os << I << "    const ::bucle::ast::BaseASTNode* _sn=nullptr; _e.it->getField(" << cxx_string_literal(stf) << ",_sn);\n";
    os << I << "    if (_sn&&C_.lowerStmtCallback) C_.lowerStmtCallback(_sn);\n";
    os << I << "    if (!block_has_terminator(C_.B.BB)) C_.B.br(_mrg.name); }\n";
    os << I << "  if (_obb&&_own){C_.B.positionAtEnd(_obb);\n";
    os << I << "    if (C_.lowerStmtCallback) C_.lowerStmtCallback(_own);\n";
    os << I << "    if (!block_has_terminator(C_.B.BB)) C_.B.br(_mrg.name);}\n";
    os << I << "  C_.B.positionAtEnd(&_mrg); }\n";
    return;
  }

  if (op == "emit_goto") {
    const std::string lf = A.value("labelField", "LABEL");
    os << I << "{ const auto* _ln=child_field(node," << cxx_string_literal(lf) << "); if(!_ln) return;\n";
    os << I << "  std::string _id; _ln->getFieldStr(\"identifier\",_id);\n";
    os << I << "  ::bucle::bir::BasicBlock& _lbb=label_block(C_,\"label.\"+_id);\n";
    os << I << "  if (!block_has_terminator(C_.B.BB)) C_.B.br(_lbb.name); }\n";
    return;
  }

  if (op == "lower_label_entry") {
    const std::string lf = A.value("labelField", "LABEL");
    const std::string sf = A.value("statementField", "STATEMENT");
    os << I << "{ const auto* _ln=child_field(node," << cxx_string_literal(lf) << "); if(!_ln) return;\n";
    os << I << "  std::string _id; _ln->getFieldStr(\"identifier\",_id);\n";
    os << I << "  ::bucle::bir::BasicBlock& _lbb=label_block(C_,\"label.\"+_id);\n";
    os << I << "  if (!block_has_terminator(C_.B.BB)) C_.B.br(_lbb.name);\n";
    os << I << "  C_.B.positionAtEnd(&_lbb);\n";
    os << I << "  const auto* _sn=child_field(node," << cxx_string_literal(sf) << ");\n";
    os << I << "  if (_sn&&C_.lowerStmtCallback) C_.lowerStmtCallback(_sn); }\n";
    return;
  }

  if (op == "lower_program") {
    const std::string df = A.value("declarationsField", "DECLARATIONS");
    const std::string mf = A.value("mainField", "MAIN");
    os << I << "{ ::bucle::bir::Function* _mf=nullptr;\n";
    os << I << "  for (auto& _f:C_.M.funcs) if (_f.name==\"main\"){_mf=&_f;break;}\n";
    os << I << "  if (!_mf) { auto* _ft=C_.B.typeFn(C_.B.typeI32(),{});\n";
    os << I << "    _mf=&C_.B.createFunction(\"main\",_ft);\n";
    os << I << "    ::bucle::bir::BasicBlock& _e=C_.B.createBlock(*_mf,\"entry\");\n";
    os << I << "    C_.B.positionAtEnd(&_e); C_.currentFn=_mf; }\n";
    os << I << "  const auto* _dh=child_field(node," << cxx_string_literal(df) << ");\n";
    os << I << "  for (const auto* _d:collect_sequence_items(_dh))\n";
    os << I << "    if (C_.lowerStmtCallback) C_.lowerStmtCallback(_d);\n";
    os << I << "  const auto* _mn=child_field(node," << cxx_string_literal(mf) << ");\n";
    os << I << "  if (_mn&&C_.lowerStmtCallback) C_.lowerStmtCallback(_mn);\n";
    os << I << "  if (!block_has_terminator(C_.B.BB)) C_.B.ret_i32(C_.B.const_i64(0)); }\n";
    return;
  }

  if (op == "lower_routine_decl") {
    const std::string rk   = A.value("routineKind", "Procedure");
    const std::string idf  = A.value("identField", "IDENT");
    const std::string parf = A.value("parametersField", "PARAMETERS");
    const std::string impf = A.value("implField", "IMPLEMENTATION");
    const std::string retf = A.value("returnTypeField", "");
    const bool isFn = (rk == "Function");
    os << I << "{ const auto* _in=child_field(node," << cxx_string_literal(idf) << "); if(!_in) return;\n";
    os << I << "  std::string _fn; _in->getFieldStr(\"identifier\",_fn);\n";
    os << I << "  const auto* _sym=resolved_symbol(C_,_in);\n";
    if (isFn && !retf.empty()) {
      os << I << "  const auto* _rn=child_field(node," << cxx_string_literal(retf) << ");\n";
      os << I << "  const auto* _rty=resolved_type(C_,_rn);\n";
      os << I << "  ::bucle::bir::Type* _rb=bir_type(C_,_rty);\n";
    } else {
      os << I << "  const ::bucle::sem::Type* _rty=nullptr;\n";
      os << I << "  ::bucle::bir::Type* _rb=C_.B.typeVoid();\n";
    }
    os << I << "  const auto* _pn=child_field(node," << cxx_string_literal(parf) << ");\n";
    os << I << "  std::vector<::bucle::bir::Type*> _pts;\n";
    os << I << "  if (_pn) { const ::bucle::ast::BaseASTNode* _ph=nullptr; _pn->getField(\"PARAMETERS\",_ph);\n";
    os << I << "    for (const auto* _item:collect_sequence_items(_ph)) {\n";
    os << I << "      const ::bucle::ast::BaseASTNode* _ih=nullptr; _item->getField(\"IDENTIFIERS\",_ih);\n";
    os << I << "      for (const auto* _id:collect_sequence_items(_ih)) {\n";
    os << I << "        const auto* _s=resolved_symbol(C_,_id);\n";
    os << I << "        _pts.push_back(bir_type(C_,_s?_s->declaredType:nullptr)); } } }\n";
    os << I << "  ::bucle::bir::Type* _fty=C_.B.typeFnV(_rb,_pts);\n";
    os << I << "  ::bucle::bir::Function* _ff=nullptr;\n";
    os << I << "  for (auto& _f:C_.M.funcs) if (_f.name==_fn){_ff=&_f;break;}\n";
    os << I << "  if (!_ff) _ff=&C_.B.createFunction(_fn,_fty);\n";
    os << I << "  if (_sym) C_.symToFn[_sym]=_ff;\n";
    os << I << "  const auto* _im=child_field(node," << cxx_string_literal(impf) << ");\n";
    os << I << "  if (!is_forward_or_external(_im)&&_ff->blocks.empty())\n";
    os << I << "    lower_subroutine_body(C_,_im,*_ff,_pn," << (isFn && !retf.empty() ? "_rty" : "nullptr") << "); }\n";
    return;
  }

  if (op == "lower_array_access") {
    const std::string vf = A.value("arrayVarField", "ARRAY_VAR");
    const std::string xf = A.value("indexField",    "INDEX");
    const std::string rf = A.value("roleField",      "role");
    os << I << "{ const auto* _vn=child_field(node," << cxx_string_literal(vf) << ");\n";
    os << I << "  const auto* _sy=_vn?resolved_symbol(C_,_vn):nullptr;\n";
    os << I << "  const auto* _at=_sy?_sy->declaredType:nullptr;\n";
    os << I << "  if (!_sy||!_at||_at->kind!=::bucle::sem::TypeKind::Array||!_at->elementType) {\n";
    os << I << "    C_.val[&node]=C_.B.const_i64(0); }\n";
    os << I << "  else {\n";
    os << I << "    ensure_slot(C_,_sy);\n";
    os << I << "    ::bucle::bir::ValueId _bp=slot_for(C_,_sy);\n";
    os << I << "    if (_bp==kNoValue) { C_.val[&node]=C_.B.const_i64(0); }\n";
    os << I << "    else {\n";
    os << I << "      const auto* _xn=child_field(node," << cxx_string_literal(xf) << ");\n";
    os << I << "      if (_xn&&C_.lowerExprCallback) C_.lowerExprCallback(_xn);\n";
    os << I << "      ::bucle::bir::ValueId _xi=(_xn&&C_.val.count(_xn))?C_.val[_xn]:C_.B.const_i64(0);\n";
    os << I << "      long long _low=_at->lowBound;\n";
    os << I << "      ::bucle::bir::ValueId _off=(_low==0)?_xi:C_.B.sub_i64(_xi,C_.B.const_i64(_low));\n";
    os << I << "      ::bucle::bir::Type* _et=bir_type(C_,_at->elementType);\n";
    os << I << "      ::bucle::bir::ValueId _ep=C_.B.gep(_et,_bp,_off);\n";
    os << I << "      std::string _rl; node.getFieldStr(" << cxx_string_literal(rf) << ",_rl);\n";
    os << I << "      if (_rl==\"array_assignment_lhs\") C_.addr[&node]=_ep;\n";
    os << I << "      else C_.val[&node]=C_.B.load_ty(_et,_ep); } } }\n";
    return;
  }

  os << I << "// Unhandled lowering opcode: " << op << "\n";
}

// ---- Engine header emitter ----
std::string emit_lower_engine_header(const ::bucle::lower::LoweringPackage& pkg,
                                      const LowerEmitOptions& opt,
                                      const std::string& relPath) {
  std::ostringstream os;
  emit_banner(os, relPath, opt.acronym);
  const std::string guard = make_guard(relPath);
  os << "#ifndef " << guard << "\n";
  os << "#define " << guard << "\n\n";
  os << "#include <bucle/compiler/frontend/ast/ast_kernel.hpp>\n";
  os << "#include <bucle/compiler/bir/module.hpp>\n";
  os << "#include <bucle/compiler/dyn-lower/context.hpp>\n";
  os << "#include <bucle/compiler/sem/context.hpp>\n\n";
  os << "namespace " << pkg.cppNamespace << " {\n\n";
  os << "// Entry point for the compiled-in (--hardcoded) lowering path.\n";
  os << "// Drives AST -> BIR via a generated visitor; no interpreter overhead.\n";
  os << "void generated_lower_entry(\n";
  os << "    const ::bucle::ast::BaseASTNode& root,\n";
  os << "    ::bucle::bir::Module& mod,\n";
  os << "    const ::bucle::sem::Context* sem);\n\n";
  os << "} // namespace " << pkg.cppNamespace << "\n\n";
  os << "#endif // " << guard << "\n";
  return os.str();
}

// ---- Engine source emitter ----
std::string emit_lower_engine_source(const ::bucle::lower::LoweringPackage& pkg,
                                      const LowerEmitOptions& opt,
                                      const std::string& relPath) {
  std::ostringstream os;
  emit_banner(os, relPath, opt.acronym);

  os << "#include <bucle/langs/" << pkg.language << "/lowering/lowering_engine.hpp>\n\n";
  os << "#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>\n";
  os << "#include <bucle/compiler/frontend/ast/ast_kernel.hpp>\n";
  os << "#include <bucle/compiler/bir/instruction.hpp>\n";
  os << "#include <bucle/compiler/bir/module.hpp>\n";
  os << "#include <bucle/compiler/dyn-lower/context.hpp>\n";
  os << "#include <bucle/compiler/sem/builtin.hpp>\n";
  os << "#include <bucle/compiler/sem/context.hpp>\n";
  os << "#include <bucle/compiler/sem/names.hpp>\n";
  os << "#include <bucle/compiler/sem/symbol.hpp>\n";
  os << "#include <bucle/compiler/sem/type.hpp>\n\n";
  os << "#include <functional>\n";
  os << "#include <string>\n";
  os << "#include <unordered_set>\n";
  os << "#include <vector>\n\n";

  os << "namespace " << pkg.cppNamespace << " {\n";
  os << "namespace {\n\n";

  // Static const for sentinel value
  os << "static const ::bucle::bir::ValueId kNoValue = ::bucle::bir::kNoValue;\n\n";

  // Verbatim helpers — mirrors interpreter.cpp anonymous namespace
  os << "static void collect_post_order_impl(\n";
  os << "    const ::bucle::ast::BaseASTNode* node,\n";
  os << "    std::vector<const ::bucle::ast::BaseASTNode*>& result,\n";
  os << "    std::unordered_set<const ::bucle::ast::BaseASTNode*>& seen) {\n";
  os << "  if (!node || !seen.insert(node).second) return;\n";
  os << "  for (const auto& fd : node->getFieldDescriptors()) {\n";
  os << "    ::bucle::ast::FieldRole role = fd.role;\n";
  os << "    if (role==::bucle::ast::FieldRole::Auto && fd.getterAny)\n";
  os << "      role = ::bucle::ast::FieldRole::Child;\n";
  os << "    if (role!=::bucle::ast::FieldRole::Child || !fd.getterAny) continue;\n";
  os << "    void* raw = nullptr;\n";
  os << "    if (!fd.getterAny(const_cast<::bucle::ast::BaseASTNode*>(node),raw)||!raw) continue;\n";
  os << "    collect_post_order_impl(static_cast<const ::bucle::ast::BaseASTNode*>(raw),result,seen);\n";
  os << "  }\n";
  os << "  result.push_back(node);\n";
  os << "}\n\n";

  os << "static std::vector<const ::bucle::ast::BaseASTNode*>\n";
  os << "collect_post_order(const ::bucle::ast::BaseASTNode& root) {\n";
  os << "  std::vector<const ::bucle::ast::BaseASTNode*> result;\n";
  os << "  std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;\n";
  os << "  collect_post_order_impl(&root,result,seen);\n";
  os << "  return result;\n";
  os << "}\n\n";

  os << "static std::vector<const ::bucle::ast::BaseASTNode*>\n";
  os << "collect_sequence_items(const ::bucle::ast::BaseASTNode* head) {\n";
  os << "  std::vector<const ::bucle::ast::BaseASTNode*> items;\n";
  os << "  std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;\n";
  os << "  const ::bucle::ast::BaseASTNode* cur = head;\n";
  os << "  while (cur && seen.insert(cur).second) {\n";
  os << "    const ::bucle::ast::BaseASTNode* item=nullptr, *next=nullptr;\n";
  os << "    (void)cur->getField(\"ITEM\",item); (void)cur->getField(\"NEXT\",next);\n";
  os << "    if (item) items.push_back(item); cur=next;\n";
  os << "  }\n";
  os << "  return items;\n";
  os << "}\n\n";

  os << "static const ::bucle::ast::BaseASTNode*\n";
  os << "child_field(const ::bucle::ast::BaseASTNode& node, const std::string& field) {\n";
  os << "  if (field.empty()) return nullptr;\n";
  os << "  const ::bucle::ast::BaseASTNode* child = nullptr;\n";
  os << "  (void)node.getField(field,child);\n";
  os << "  return child;\n";
  os << "}\n\n";

  os << "static bool block_has_terminator(const ::bucle::bir::BasicBlock* BB) {\n";
  os << "  if (!BB || BB->insts.empty()) return false;\n";
  os << "  const auto op = BB->insts.back().op;\n";
  os << "  return op==::bucle::bir::Op::Ret||op==::bucle::bir::Op::Br||op==::bucle::bir::Op::CondBr;\n";
  os << "}\n\n";

  os << "static const ::bucle::sem::Type*\n";
  os << "resolved_type(const ::bucle::lower::LoweringContext& C,\n";
  os << "              const ::bucle::ast::BaseASTNode* n) {\n";
  os << "  if (!C.S||!n) return nullptr;\n";
  os << "  auto it=C.S->resolvedType.find(n);\n";
  os << "  return it!=C.S->resolvedType.end()?it->second:nullptr;\n";
  os << "}\n\n";

  os << "static const ::bucle::sem::Symbol*\n";
  os << "resolved_symbol(const ::bucle::lower::LoweringContext& C,\n";
  os << "                const ::bucle::ast::BaseASTNode* n) {\n";
  os << "  if (!C.S||!n) return nullptr;\n";
  os << "  auto it=C.S->resolvedSymbol.find(n);\n";
  os << "  return it!=C.S->resolvedSymbol.end()?it->second:nullptr;\n";
  os << "}\n\n";

  os << "static ::bucle::bir::ValueId\n";
  os << "slot_for(const ::bucle::lower::LoweringContext& C,\n";
  os << "         const ::bucle::sem::Symbol* sym) {\n";
  os << "  if (!sym) return kNoValue;\n";
  os << "  auto it=C.slots.find(sym);\n";
  os << "  return it!=C.slots.end()?it->second:kNoValue;\n";
  os << "}\n\n";

  os << "static ::bucle::bir::Type*\n";
  os << "bir_type(::bucle::lower::LoweringContext& C,\n";
  os << "         const ::bucle::sem::Type* ty) {\n";
  os << "  if (!ty) return C.B.typeI64();\n";
  os << "  switch (ty->kind) {\n";
  os << "    case ::bucle::sem::TypeKind::Boolean: return C.B.typeI1();\n";
  os << "    case ::bucle::sem::TypeKind::Real:    return C.B.typeF64();\n";
  os << "    case ::bucle::sem::TypeKind::String:  return C.B.typePtr(C.B.typeI8());\n";
  os << "    default:                              return C.B.typeI64();\n";
  os << "  }\n";
  os << "}\n\n";

  os << "static void ensure_slot(::bucle::lower::LoweringContext& C,\n";
  os << "                        const ::bucle::sem::Symbol* sym) {\n";
  os << "  if (!sym) return;\n";
  os << "  if (slot_for(C,sym)!=kNoValue) return;\n";
  os << "  if (sym->kind!=::bucle::sem::SymbolKind::Variable&&\n";
  os << "      sym->kind!=::bucle::sem::SymbolKind::Parameter) return;\n";
  os << "  const auto* _ty=sym->declaredType;\n";
  os << "  if (_ty&&_ty->kind==::bucle::sem::TypeKind::Array&&_ty->elementType) {\n";
  os << "    auto* _et=bir_type(C,_ty->elementType);\n";
  os << "    long long _cnt=_ty->highBound-_ty->lowBound+1;\n";
  os << "    C.slots[sym]=C.B.alloca_array(_et,C.B.const_i64(_cnt));\n";
  os << "  } else {\n";
  os << "    C.slots[sym]=C.B.alloca_ty(bir_type(C,_ty));\n";
  os << "  }\n";
  os << "}\n\n";

  os << "static std::string canon_op(std::string_view text) {\n";
  os << "  return ::bucle::sem::canonicalize_name(text,false);\n";
  os << "}\n\n";

  os << "static ::bucle::bir::BasicBlock&\n";
  os << "label_block(::bucle::lower::LoweringContext& C, const std::string& name) {\n";
  os << "  auto it=C.labelBlocks.find(name);\n";
  os << "  if (it!=C.labelBlocks.end()) return *it->second;\n";
  os << "  auto* saved=C.B.BB;\n";
  os << "  ::bucle::bir::BasicBlock& bb=C.B.createBlock(*C.currentFn,name);\n";
  os << "  C.labelBlocks[name]=&bb;\n";
  os << "  C.B.positionAtEnd(saved);\n";
  os << "  return bb;\n";
  os << "}\n\n";

  os << "static ::bucle::bir::Function*\n";
  os << "ensure_fn(::bucle::lower::LoweringContext& C, const std::string& name,\n";
  os << "          ::bucle::bir::Type* ret,\n";
  os << "          std::initializer_list<::bucle::bir::Type*> params) {\n";
  os << "  for (auto& f:C.M.funcs) if (f.name==name) return &f;\n";
  os << "  return &C.B.createFunction(name,C.B.typeFn(ret,params));\n";
  os << "}\n\n";

  os << "static bool is_forward_or_external(\n";
  os << "    const ::bucle::ast::BaseASTNode* impl) {\n";
  os << "  if (!impl) return true;\n";
  os << "  const ::bucle::ast::BaseASTNode* item=nullptr;\n";
  os << "  if (!impl->getField(\"ITEM\",item)||!item) return false;\n";
  os << "  std::string text;\n";
  os << "  if (!item->getFieldStr(\"text\",text)) return false;\n";
  os << "  return text==\"forward\"||text==\"external\";\n";
  os << "}\n\n";

  os << "static void lower_subroutine_body(\n";
  os << "    ::bucle::lower::LoweringContext& C,\n";
  os << "    const ::bucle::ast::BaseASTNode* impl,\n";
  os << "    ::bucle::bir::Function& fn,\n";
  os << "    const ::bucle::ast::BaseASTNode* paramsNode,\n";
  os << "    const ::bucle::sem::Type* retType) {\n";
  os << "  auto* savedBB=C.B.BB; auto* savedF=C.B.F; auto* savedFn=C.currentFn;\n";
  os << "  auto savedLoops=std::move(C.loopStack); auto savedLabels=std::move(C.labelBlocks);\n";
  os << "  auto savedResult=C.resultSlot; const auto* savedRetTy=C.resultType;\n";
  os << "  const unsigned savedCounter=C.blockCounter;\n";
  os << "  C.loopStack.clear(); C.labelBlocks.clear();\n";
  os << "  C.resultSlot=kNoValue; C.resultType=retType; C.blockCounter=0;\n";
  os << "  ::bucle::bir::BasicBlock& entry=C.B.createBlock(fn,\"entry\");\n";
  os << "  C.B.positionAtEnd(&entry); C.currentFn=&fn;\n";
  os << "  int paramIdx=0;\n";
  os << "  const ::bucle::ast::BaseASTNode* paramsSeqHead=nullptr;\n";
  os << "  if (paramsNode) paramsNode->getField(\"PARAMETERS\",paramsSeqHead);\n";
  os << "  for (const auto* item:collect_sequence_items(paramsSeqHead)) {\n";
  os << "    const ::bucle::ast::BaseASTNode* identsHead=nullptr;\n";
  os << "    item->getField(\"IDENTIFIERS\",identsHead);\n";
  os << "    for (const auto* ident:collect_sequence_items(identsHead)) {\n";
  os << "      const auto* sym=resolved_symbol(C,ident);\n";
  os << "      if (!sym){++paramIdx;continue;}\n";
  os << "      ::bucle::bir::Type* paramTy=bir_type(C,sym->declaredType);\n";
  os << "      ::bucle::bir::ValueId argVal=C.B.arg(paramIdx++,paramTy);\n";
  os << "      ::bucle::bir::ValueId slot=C.B.alloca_ty(paramTy);\n";
  os << "      C.slots[sym]=slot; C.B.store_ty(paramTy,slot,argVal);\n";
  os << "    }\n";
  os << "  }\n";
  os << "  if (retType&&retType->kind!=::bucle::sem::TypeKind::Void) {\n";
  os << "    ::bucle::bir::Type* rty=bir_type(C,retType);\n";
  os << "    C.resultSlot=C.B.alloca_ty(rty);\n";
  os << "  }\n";
  os << "  for (const auto* stmt:collect_sequence_items(impl))\n";
  os << "    if (C.lowerStmtCallback) C.lowerStmtCallback(stmt);\n";
  os << "  if (!block_has_terminator(C.B.BB)) {\n";
  os << "    if (C.resultSlot!=kNoValue&&retType&&retType->kind!=::bucle::sem::TypeKind::Void) {\n";
  os << "      ::bucle::bir::Type* rty=bir_type(C,retType);\n";
  os << "      C.B.ret_val(rty,C.B.load_ty(rty,C.resultSlot));\n";
  os << "    } else { C.B.ret_void(); }\n";
  os << "  }\n";
  os << "  C.B.BB=savedBB; C.B.F=savedF; C.currentFn=savedFn;\n";
  os << "  C.loopStack=std::move(savedLoops); C.labelBlocks=std::move(savedLabels);\n";
  os << "  C.resultSlot=savedResult; C.resultType=savedRetTy; C.blockCounter=savedCounter;\n";
  os << "}\n\n";

  os << "static bool node_type_matches(\n";
  os << "    const ::bucle::ast::BaseASTNode& node, const std::string& key) {\n";
  os << "  std::string actual;\n";
  os << "  if (!::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node.nodeTypeId(),actual)) return false;\n";
  os << "  if (actual==key) return true;\n";
  os << "  const std::string suffix=\"::\"+key;\n";
  os << "  if (actual.size()>suffix.size())\n";
  os << "    return actual.compare(actual.size()-suffix.size(),suffix.size(),suffix)==0;\n";
  os << "  return false;\n";
  os << "}\n\n";

  // ---- GeneratedLowerer class ----
  os << "class GeneratedLowerer {\n";
  os << "public:\n";
  os << "  explicit GeneratedLowerer(::bucle::lower::LoweringContext& C) : C_(C) {\n";
  os << "    C_.lowerExprCallback=[this](const ::bucle::ast::BaseASTNode* n){lowerExprTree(n);};\n";
  os << "    C_.lowerStmtCallback=[this](const ::bucle::ast::BaseASTNode* n){lowerStatement(n);};\n";
  os << "  }\n";
  os << "  ~GeneratedLowerer() {\n";
  os << "    C_.lowerExprCallback=nullptr; C_.lowerStmtCallback=nullptr;\n";
  os << "  }\n\n";

  os << "  void lowerExprTree(const ::bucle::ast::BaseASTNode* root) {\n";
  os << "    if (!root) return;\n";
  os << "    auto nodes=collect_post_order(*root);\n";
  os << "    for (const auto* n:nodes) dispatchExpr(*n);\n";
  os << "  }\n\n";

  os << "  void lowerStatement(const ::bucle::ast::BaseASTNode* stmt) {\n";
  os << "    if (!stmt) return;\n";
  os << "    if (block_has_terminator(C_.B.BB)) {\n";
  os << "      if (!node_type_matches(*stmt,\"LabelEntryPointASTNode\")) return;\n";
  os << "    }\n";
  os << "    dispatchStmt(*stmt);\n";
  os << "  }\n\n";

  // dispatchExpr — routes to exec methods for expr hooks
  os << "  void dispatchExpr(const ::bucle::ast::BaseASTNode& node) {\n";
  for (const auto& [nodeName, hook] : pkg.nodeHooks) {
    if (hook.mode != "expr") continue;
    os << "    if (node_type_matches(node," << cxx_string_literal(nodeName) << ")) { exec_"
       << nodeName << "(node); return; }\n";
  }
  os << "  }\n\n";

  // dispatchStmt — routes to exec methods for stmt hooks
  os << "  void dispatchStmt(const ::bucle::ast::BaseASTNode& node) {\n";
  for (const auto& [nodeName, hook] : pkg.nodeHooks) {
    if (hook.mode == "expr") continue;
    os << "    if (node_type_matches(node," << cxx_string_literal(nodeName) << ")) { exec_"
       << nodeName << "(node); return; }\n";
  }
  os << "  }\n\n";

  // Per-hook exec methods
  for (const auto& [nodeName, hook] : pkg.nodeHooks) {
    os << "  void exec_" << nodeName << "(const ::bucle::ast::BaseASTNode& node) {\n";
    for (const auto& step : hook.steps)
      emit_lower_step_body(os, step);
    os << "  }\n\n";
  }

  os << "private:\n";
  os << "  ::bucle::lower::LoweringContext& C_;\n";
  os << "};\n\n";

  os << "} // namespace\n\n";

  // ---- generated_lower_entry ----
  os << "void generated_lower_entry(\n";
  os << "    const ::bucle::ast::BaseASTNode& root,\n";
  os << "    ::bucle::bir::Module& mod,\n";
  os << "    const ::bucle::sem::Context* sem) {\n";
  os << "  ::bucle::lower::LoweringContext C(mod, sem);\n";
  os << "  GeneratedLowerer lowerer(C);\n";
  os << "  lowerer.lowerStatement(&root);\n";
  os << "}\n\n";

  os << "} // namespace " << pkg.cppNamespace << "\n";
  return os.str();
}

} // namespace

bool emit_lower_from_package(const ::bucle::lower::LoweringPackage& package,
                              const LowerEmitOptions& opt,
                              LowerEmitResult* result,
                              std::string* err) {
  const fs::path outRoot(opt.outRoot);
  const fs::path includeDir =
      outRoot / "include" / "bucle" / "langs" / package.language / "lowering";
  const fs::path srcDir = outRoot / "src";

  std::string fsErr;
  if (!::bucle::cli::fsutil::ensure_dir(includeDir, &fsErr)) {
    if (err) *err = fsErr; return false;
  }
  if (!::bucle::cli::fsutil::ensure_dir(srcDir, &fsErr)) {
    if (err) *err = fsErr; return false;
  }

  const fs::path packageHeaderPath  = includeDir / "package.hpp";
  const fs::path packageSourcePath  = srcDir / "package.cpp";
  const fs::path engineHeaderPath   = includeDir / "lowering_engine.hpp";
  const fs::path engineSourcePath   = srcDir / "lowering_engine.cpp";

  if (!write_text_file(packageHeaderPath,
                       emit_package_header(package, opt, package_header_rel(package)),
                       err)) { return false; }
  if (!write_text_file(packageSourcePath,
                       emit_package_source(package, opt, package_source_rel(package)),
                       err)) { return false; }
  if (!write_text_file(engineHeaderPath,
                       emit_lower_engine_header(package, opt, engine_header_rel(package)),
                       err)) { return false; }
  if (!write_text_file(engineSourcePath,
                       emit_lower_engine_source(package, opt, engine_source_rel(package)),
                       err)) { return false; }

  if (result) {
    result->outputs = {
      packageHeaderPath.string(),
      packageSourcePath.string(),
      engineHeaderPath.string(),
      engineSourcePath.string()
    };
  }
  return true;
}

} // namespace bucle::cppgen::lowergen
