# Try to find the NLOPT library.
# Once done this will define:
#
# NLOPT_FOUND                 - system has NLOPT and it can be used
# NLOPT_INCLUDE_DIR           - directory where nlopt.hpp can be found
# NLOPT_SECONDARY_INCLUDE_DIR - directory where nlopt.h can be found
# NLOPT_LIBRARY               - path where the NLOPT library file can be found
#
# Imported target:
#   NLOPT::nlopt

find_path(NLOPT_INCLUDE_DIR nlopt.hpp
  HINTS
    /usr/include
    /usr/local/include
    /opt/homebrew/include
)

find_path(NLOPT_SECONDARY_INCLUDE_DIR nlopt.h
  HINTS
    /usr/include
    /usr/local/include
    /opt/homebrew/include
)

set(NLOPT_LIBRARY_DIR "" CACHE PATH "NLOPT library folder")

find_library(NLOPT_LIBRARY NAMES nlopt libnlopt
  HINTS
    "${NLOPT_LIBRARY_DIR}"
    "${NLOPT_LIBRARY_DIR}/Release"
    "${NLOPT_LIBRARY_DIR}/Debug"
)

include(FindPackageHandleStandardArgs)
find_package_handle_standard_args(NLOPT
  REQUIRED_VARS NLOPT_LIBRARY NLOPT_INCLUDE_DIR NLOPT_SECONDARY_INCLUDE_DIR
)

mark_as_advanced(NLOPT_LIBRARY NLOPT_INCLUDE_DIR NLOPT_SECONDARY_INCLUDE_DIR)

if(NLOPT_FOUND AND NOT TARGET NLOPT::nlopt)
  add_library(NLOPT::nlopt UNKNOWN IMPORTED)
  set_target_properties(NLOPT::nlopt PROPERTIES
    IMPORTED_LOCATION "${NLOPT_LIBRARY}"
    INTERFACE_INCLUDE_DIRECTORIES "${NLOPT_INCLUDE_DIR};${NLOPT_SECONDARY_INCLUDE_DIR}"
  )
endif()
