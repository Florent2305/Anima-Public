# Try to find the TCLAP library (header-only).
# Once done this will define:
#
# TCLAP_FOUND       - system has TCLAP and it can be used
# TCLAP_INCLUDE_DIR - directory where tclap/CmdLine.h can be found
#
# Imported target:
#   TCLAP::TCLAP

find_path(TCLAP_INCLUDE_DIR tclap/CmdLine.h
  HINTS
    /usr/include
    /usr/local/include
    /opt/local/include
    /opt/homebrew/include
)

include(FindPackageHandleStandardArgs)
find_package_handle_standard_args(TCLAP
  REQUIRED_VARS TCLAP_INCLUDE_DIR
)

mark_as_advanced(TCLAP_INCLUDE_DIR)

if(TCLAP_FOUND AND NOT TARGET TCLAP::TCLAP)
  add_library(TCLAP::TCLAP INTERFACE IMPORTED)
  set_target_properties(TCLAP::TCLAP PROPERTIES
    INTERFACE_INCLUDE_DIRECTORIES "${TCLAP_INCLUDE_DIR}"
  )
endif()
