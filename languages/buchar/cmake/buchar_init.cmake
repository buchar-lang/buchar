# Generated structure for BUCHAR language wiring.
# Include from root CMakeLists.txt after bucle_add_language_frontend():
#   include("${BUCLE_LANG_DIR}/buchar/cmake/buchar_init.cmake" OPTIONAL)

if(TARGET bucle_lang_buchar)

  set(_BUCHAR_SEM_SRCS
    languages/buchar/sem/src/passes.cpp
    languages/buchar/sem/src/json_hooks.cpp
  )
  if(EXISTS "${CMAKE_SOURCE_DIR}/languages/buchar/sem/src/package.cpp")
    list(APPEND _BUCHAR_SEM_SRCS
      languages/buchar/sem/src/package.cpp
    )
  endif()

  set(_BUCHAR_LOWER_SRCS
    languages/buchar/lowering/src/context.cpp
    languages/buchar/lowering/src/lower_ops.cpp
    languages/buchar/lowering/src/lower_hooks.cpp
    languages/buchar/lowering/src/dynamic_lowerer.cpp
    languages/buchar/lowering/src/buchar_runtime.cpp
    languages/buchar/lowering/src/lowering_engine.cpp
  )
  if(EXISTS "${CMAKE_SOURCE_DIR}/languages/buchar/lowering/src/package.cpp")
    list(APPEND _BUCHAR_LOWER_SRCS
      languages/buchar/lowering/src/package.cpp
    )
  endif()

  add_library(bucle_lang_buchar_provider_adapter OBJECT
    languages/buchar/interface/src/provider_adapter.cpp
    languages/buchar/interface/src/buchar_control_panel.cpp
    languages/buchar/interface/src/lowering_entrypoint.cpp
    ${_BUCHAR_SEM_SRCS}
    ${_BUCHAR_LOWER_SRCS}
  )

  target_include_directories(bucle_lang_buchar_provider_adapter PUBLIC
    ${BUCLE_INCLUDE_DIR}
    ${BUCLE_LANG_DIR}/buchar/interface/include
    ${BUCLE_LANG_BUCHAR_AST_ROOT}/ast/include
    ${BUCLE_LANG_DIR}/buchar/ast/include
    ${BUCLE_LANG_DIR}/buchar/sem/include
    ${BUCLE_LANG_DIR}/buchar/lowering/include
    ${BUCLE_LANG_BUCHAR_PARSER_INC}
    ${BUCLE_LANG_BUCHAR_LEXER_INC}
    ${PROJECT_SOURCE_DIR}/third_party
  )

  set_target_properties(bucle_lang_buchar_provider_adapter PROPERTIES
    FOLDER "languages/buchar")

endif()
