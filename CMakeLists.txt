cmake_minimum_required(VERSION 3.20)

project(BUCHAR LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)

# apply globally (to every target)
add_compile_options(${EXC_FLAGS})

add_executable(bucharx
    Source/SyntaxChecker/bsc_compiler.cpp
    Source/SyntaxChecker/bucharx.cpp
)
target_include_directories(bucharx 
    PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/Source/!Shared
)

add_executable(demo_ast_factory
    Source/Demos/demo_ast_factory.cpp
    Source/!Shared/AST/ast_kernel.cpp
    Source/!Shared/AST/ast_arithmetic.cpp
)
target_include_directories(demo_ast_factory 
    PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/Source/!Shared
)


# Enable C++ exceptions explicitly
if (MSVC)
    target_compile_options(bucharx PRIVATE /EHsc)
    target_compile_options(demo_ast_factory PRIVATE /EHsc)
else()
    target_compile_options(bucharx PRIVATE -fexceptions)
    target_compile_options(demo_ast_factory PRIVATE -fexceptions)
endif()

