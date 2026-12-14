# set_outputs_and_install_rules
macro(set_exe_install_rules
  target
  )

################################################################################
#
# Usage: set_exe_install_rules(target)
# set rules for the executable designed by the target
#
################################################################################
get_property(GENERATOR_MULTI_CONFIG GLOBAL PROPERTY GENERATOR_IS_MULTI_CONFIG)

if(EXECUTABLE_OUTPUT_PATH)
  set(_anima_exe_dir "${EXECUTABLE_OUTPUT_PATH}")
else()
  set(_anima_exe_dir "${CMAKE_BINARY_DIR}/bin")
endif()

if(${GENERATOR_MULTI_CONFIG})
  set_target_properties(${target} PROPERTIES
    RUNTIME_OUTPUT_DIRECTORY_DEBUG          "${_anima_exe_dir}/Debug"
    RUNTIME_OUTPUT_DIRECTORY_RELEASE        "${_anima_exe_dir}/Release"
    RUNTIME_OUTPUT_DIRECTORY_MINSIZEREL     "${_anima_exe_dir}/MinSizeRel"
    RUNTIME_OUTPUT_DIRECTORY_RELWITHDEBINFO "${_anima_exe_dir}/RelWithDebInfo"
  )
else()
  set_target_properties(${target} PROPERTIES
    RUNTIME_OUTPUT_DIRECTORY                "${_anima_exe_dir}"
  )
endif()

if(${ARGC} GREATER 1)
  legacy_name(${target} "${ARGV1}")
endif()

install(TARGETS ${target}
  RUNTIME DESTINATION bin
  BUNDLE  DESTINATION bin
  ARCHIVE DESTINATION bin
)

endmacro()
