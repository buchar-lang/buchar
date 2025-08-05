cmake_minimum_required(VERSION 3.20)

project(BUCHAR LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)

# apply globally (to every target)
add_compile_options(${EXC_FLAGS})

add_executable(bucharx
    Source/SyntaxChecker/bsc_compiler.cpp
    Source/SyntaxChecker/bucharx.cpp
)

# Enable C++ exceptions explicitly
if (MSVC)
    target_compile_options(bucharx PRIVATE /EHsc)
else()
    target_compile_options(bucharx PRIVATE -fexceptions)
endif()

target_include_directories(bucharx 
    PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/Source/!Shared
)
