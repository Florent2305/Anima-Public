macro(set_lib_install_rules
  project_name
  )

################################################################################
#
# Usage: set_lib_install_rules(project_name)
# set rules for the library designed by project_name
#
################################################################################

get_target_property(_anima_target_type ${project_name} TYPE)
if(NOT _anima_target_type STREQUAL "INTERFACE_LIBRARY")
  get_property(_anima_is_multi_config GLOBAL PROPERTY GENERATOR_IS_MULTI_CONFIG)

  if(EXECUTABLE_OUTPUT_PATH)
    set(_anima_bin_dir "${EXECUTABLE_OUTPUT_PATH}")
  else()
    set(_anima_bin_dir "${CMAKE_BINARY_DIR}/bin")
  endif()

  if(LIBRARY_OUTPUT_PATH)
    set(_anima_lib_dir "${LIBRARY_OUTPUT_PATH}")
  else()
    set(_anima_lib_dir "${CMAKE_BINARY_DIR}/lib")
  endif()

  if(_anima_is_multi_config)
    set_target_properties(${project_name} PROPERTIES
      RUNTIME_OUTPUT_DIRECTORY_DEBUG          "${_anima_bin_dir}/Debug"
      RUNTIME_OUTPUT_DIRECTORY_RELEASE        "${_anima_bin_dir}/Release"
      RUNTIME_OUTPUT_DIRECTORY_MINSIZEREL     "${_anima_bin_dir}/MinSizeRel"
      RUNTIME_OUTPUT_DIRECTORY_RELWITHDEBINFO "${_anima_bin_dir}/RelWithDebInfo"
      LIBRARY_OUTPUT_DIRECTORY_DEBUG          "${_anima_bin_dir}/Debug"
      LIBRARY_OUTPUT_DIRECTORY_RELEASE        "${_anima_bin_dir}/Release"
      LIBRARY_OUTPUT_DIRECTORY_MINSIZEREL     "${_anima_bin_dir}/MinSizeRel"
      LIBRARY_OUTPUT_DIRECTORY_RELWITHDEBINFO "${_anima_bin_dir}/RelWithDebInfo"
      ARCHIVE_OUTPUT_DIRECTORY_DEBUG          "${_anima_lib_dir}/Debug"
      ARCHIVE_OUTPUT_DIRECTORY_RELEASE        "${_anima_lib_dir}/Release"
      ARCHIVE_OUTPUT_DIRECTORY_MINSIZEREL     "${_anima_lib_dir}/MinSizeRel"
      ARCHIVE_OUTPUT_DIRECTORY_RELWITHDEBINFO "${_anima_lib_dir}/RelWithDebInfo"
    )
  else()
    set_target_properties(${project_name} PROPERTIES
      RUNTIME_OUTPUT_DIRECTORY "${_anima_bin_dir}"
      LIBRARY_OUTPUT_DIRECTORY "${_anima_bin_dir}"
      ARCHIVE_OUTPUT_DIRECTORY "${_anima_lib_dir}"
    )
  endif()
endif()

install(TARGETS ${project_name}
  EXPORT ANIMATargets
  RUNTIME DESTINATION bin
  LIBRARY DESTINATION lib
  ARCHIVE DESTINATION lib
)

if(${project_name}_HEADERS OR ${project_name}_TEMPLATES)
  install(FILES ${${project_name}_HEADERS} ${${project_name}_TEMPLATES}
    DESTINATION include/Anima
  )
endif()

if(EXISTS "${CMAKE_BINARY_DIR}/exports/${project_name}Export.h")
  install(FILES "${CMAKE_BINARY_DIR}/exports/${project_name}Export.h"
    DESTINATION include/Anima
  )
endif()

endmacro()
