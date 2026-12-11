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
  RUNTIME DESTINATION bin
  LIBRARY DESTINATION lib
  ARCHIVE DESTINATION lib
  )

endmacro()

