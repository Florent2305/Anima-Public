## #############################################################################
## AnimaTests — test executables and CTest registration
## #############################################################################

macro(set_test_exe_rules target)
  get_property(_anima_test_multi_config GLOBAL PROPERTY GENERATOR_IS_MULTI_CONFIG)
  if(_anima_test_multi_config)
    set_target_properties(${target} PROPERTIES
      RUNTIME_OUTPUT_DIRECTORY_DEBUG          "${CMAKE_BINARY_DIR}/tests/Debug"
      RUNTIME_OUTPUT_DIRECTORY_RELEASE        "${CMAKE_BINARY_DIR}/tests/Release"
      RUNTIME_OUTPUT_DIRECTORY_MINSIZEREL     "${CMAKE_BINARY_DIR}/tests/MinSizeRel"
      RUNTIME_OUTPUT_DIRECTORY_RELWITHDEBINFO "${CMAKE_BINARY_DIR}/tests/RelWithDebInfo"
    )
  else()
    set_target_properties(${target} PROPERTIES
      RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/tests"
    )
  endif()
endmacro()

function(anima_register_ctest target)
  add_test(NAME ${target} COMMAND $<TARGET_FILE:${target}> ${ARGN})

  if(WIN32 AND BUILD_SHARED_LIBS AND CMAKE_VERSION VERSION_GREATER_EQUAL "3.22")
    set(_env_mods "")
    if(EXECUTABLE_OUTPUT_PATH)
      list(APPEND _env_mods "PATH=path_list_prepend:${EXECUTABLE_OUTPUT_PATH}/$<CONFIG>")
    else()
      list(APPEND _env_mods "PATH=path_list_prepend:${CMAKE_BINARY_DIR}/bin/$<CONFIG>")
    endif()
    if(ITK_DIR)
      list(APPEND _env_mods "PATH=path_list_prepend:${ITK_DIR}/bin/$<CONFIG>")
    endif()
    if(USE_VTK AND VTK_DIR)
      list(APPEND _env_mods "PATH=path_list_prepend:${VTK_DIR}/bin/$<CONFIG>")
    endif()
    if(USE_RPI AND RPI_DIR)
      list(APPEND _env_mods "PATH=path_list_prepend:${RPI_DIR}/bin/$<CONFIG>")
    endif()
    if(TinyXML2_LIBRARY_DIR)
      list(APPEND _env_mods "PATH=path_list_prepend:${TinyXML2_LIBRARY_DIR}/$<CONFIG>")
    endif()
    if(USE_NLOPT AND NLOPT_LIBRARY_DIR)
      list(APPEND _env_mods "PATH=path_list_prepend:${NLOPT_LIBRARY_DIR}/$<CONFIG>")
    endif()
    set_tests_properties(${target} PROPERTIES ENVIRONMENT_MODIFICATION "${_env_mods}")
  endif()
endfunction()

if(BUILD_MODULE_DIFFUSION)
  add_subdirectory(Diffusion)
endif()

if(BUILD_MODULE_MATHS)
  add_subdirectory(Legacy)
  add_subdirectory(Maths)
endif()

if(BUILD_MODULE_REGISTRATION AND BUILD_MODULE_DIFFUSION)
  add_subdirectory(Registration)
endif()

if(BUILD_MODULE_QUANTITATIVE_MRI)
  add_subdirectory(Relaxometry)
endif()
