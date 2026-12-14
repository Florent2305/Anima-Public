macro(set_lib_install_rules
  project_name
  )

################################################################################
#
# Usage: set_lib_install_rules(project_name)
# set rules for the library designed by project_name
#
################################################################################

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
