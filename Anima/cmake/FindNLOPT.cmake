# Try to find the nlopt library
# Once done this will define
#
# NLOPT_FOUND         - system has nlopt and it can be used
# NLOPT_INCLUDE_DIR   - directory where nlopt.hpp can be found
# NLOPT_SECONDARY_INCLUDE_DIR   - directory where nlopt.h can be found
# NLOPT_LIBRARY       - Path where nlopt library file can be found
#

set (NLOPT_FOUND FALSE)

find_path(NLOPT_INCLUDE_DIR nlopt.hpp
  /usr/include
  /usr/local/include
)

find_path(NLOPT_SECONDARY_INCLUDE_DIR nlopt.h
  /usr/include
  /usr/local/include
)

set(NLOPT_LIBRARY_DIR "" CACHE PATH "NLOPT library folder")

find_library(NLOPT_LIBRARY NAMES nlopt libnlopt
  HINTS "${NLOPT_LIBRARY_DIR}" "${NLOPT_LIBRARY_DIR}/Release" "${NLOPT_LIBRARY_DIR}/Debug"
)

mark_as_advanced(NLOPT_LIBRARY)

if( EXISTS "${NLOPT_INCLUDE_DIR}" AND EXISTS "${NLOPT_SECONDARY_INCLUDE_DIR}" AND EXISTS "${NLOPT_LIBRARY}" )
  set(NLOPT_FOUND TRUE)
else()
  message(FATAL_ERROR "NLOPT not found")
endif()

