cmake_minimum_required(VERSION 3.20)

project(BUCHAR LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)

# apply globally (to every target)
add_compile_options(${EXC_FLAGS})

add_executable(bucharx
    Source/!Shared/Syntax/syntax_parser.cpp
    Source/BucharSyntaxChecker/code_checker.cpp
    Source/BucharSyntaxChecker/bucharx.cpp
)
target_include_directories(bucharx 
    PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/Source/!Shared
)

add_executable(bucharp
    Source/!Shared/Syntax/syntax_parser.cpp
    Source/!Shared/AST/ast_kernel.cpp
    Source/!Shared/AST/ast_arithmetic.cpp
    Source/!Shared/AST/ast_assembler_engine.cpp
    Source/!Shared/AST/ast_computer.cpp
    Source/!Shared/AST/ast_node_factory.cpp
    Source/BucharASTParser/code_parser.cpp
    Source/BucharASTParser/bucharp.cpp
)
target_include_directories(bucharp
    PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/Source/!Shared
)

add_executable(demo_ast_factory
    Source/Demos/demo_ast_factory.cpp
    Source/!Shared/AST/ast_node_factory.cpp
    Source/!Shared/AST/ast_kernel.cpp
    Source/!Shared/AST/ast_arithmetic.cpp
)
target_include_directories(demo_ast_factory 
    PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/Source/!Shared
)

add_executable(demo_ast_engine
    Source/Demos/demo_ast_engine.cpp
    Source/!Shared/AST/ast_node_factory.cpp
    Source/!Shared/AST/ast_kernel.cpp
    Source/!Shared/AST/ast_arithmetic.cpp
    Source/!Shared/AST/ast_assembler_engine.cpp
    Source/!Shared/AST/ast_computer.cpp
)
target_include_directories(demo_ast_engine
    PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/Source/!Shared
)

add_executable(demo_ast_setnode
    Source/Demos/demo_ast_setnode.cpp
    Source/!Shared/AST/ast_node_factory.cpp
    Source/!Shared/AST/ast_kernel.cpp
    Source/!Shared/AST/ast_arithmetic.cpp
    Source/!Shared/AST/ast_assembler_engine.cpp
    Source/!Shared/AST/ast_computer.cpp
)
target_include_directories(demo_ast_setnode
    PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/Source/!Shared
)

add_executable(demo_ast_setfield
    Source/Demos/demo_ast_setfield.cpp
    Source/!Shared/AST/ast_node_factory.cpp
    Source/!Shared/AST/ast_kernel.cpp
    Source/!Shared/AST/ast_arithmetic.cpp
    Source/!Shared/AST/ast_assembler_engine.cpp
    Source/!Shared/AST/ast_computer.cpp
)
target_include_directories(demo_ast_setfield
    PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/Source/!Shared
)

add_executable(demo_ast_step_by_step
    Source/Demos/demo_ast_step_by_step.cpp
    Source/!Shared/AST/ast_node_factory.cpp
    Source/!Shared/AST/ast_kernel.cpp
    Source/!Shared/AST/ast_arithmetic.cpp
    Source/!Shared/AST/ast_assembler_engine.cpp
    Source/!Shared/AST/ast_computer.cpp
)
target_include_directories(demo_ast_step_by_step
    PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/Source/!Shared
)

add_executable(demo_placeholders
    Source/Demos/demo_placeholders.cpp
    Source/!Shared/AST/ast_node_factory.cpp
    Source/!Shared/AST/ast_kernel.cpp
    Source/!Shared/AST/ast_arithmetic.cpp
    Source/!Shared/AST/ast_assembler_engine.cpp
    Source/!Shared/AST/ast_computer.cpp
)
target_include_directories(demo_placeholders
    PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/Source/!Shared
)

# Enable C++ exceptions explicitly
if (MSVC)
    target_compile_options(bucharx PRIVATE /EHsc)
    target_compile_options(bucharp PRIVATE /EHsc)
    target_compile_options(demo_ast_factory PRIVATE /EHsc)
    target_compile_options(demo_ast_engine PRIVATE /EHsc)
    target_compile_options(demo_ast_setnode PRIVATE /EHsc)
    target_compile_options(demo_ast_setfield PRIVATE /EHsc)
    target_compile_options(demo_ast_step_by_step PRIVATE /EHsc)
    target_compile_options(demo_placeholders PRIVATE /EHsc)    
else()
    target_compile_options(bucharx PRIVATE -fexceptions)
    target_compile_options(bucharp PRIVATE -fexceptions)
    target_compile_options(demo_ast_factory PRIVATE -fexceptions)
    target_compile_options(demo_ast_engine PRIVATE -fexceptions)
    target_compile_options(demo_ast_setnode PRIVATE -fexceptions)
    target_compile_options(demo_ast_setfield PRIVATE -fexceptions)
    target_compile_options(demo_ast_step_by_step PRIVATE -fexceptions)
    target_compile_options(demo_placeholders PRIVATE -fexceptions)
endif()

