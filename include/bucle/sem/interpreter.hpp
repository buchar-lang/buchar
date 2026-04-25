// =============================================
// File: include\bucle\sem\interpreter.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SEM_INTERPRETER_HPP
#define BUCLE_SEM_INTERPRETER_HPP

#include <bucle/sem/context.hpp>

#include <string>

#include <nlohmann/json.hpp>

namespace bucle { namespace ast { class BaseASTNode; } }

namespace bucle::sem {

bool interpretSemanticPackage(const nlohmann::json& package,
                              const ::bucle::ast::BaseASTNode& root,
                              Context& sem,
                              const std::vector<std::string>& selectedPasses,
                              std::string& err);

} // namespace bucle::sem

#endif // BUCLE_SEM_INTERPRETER_HPP
