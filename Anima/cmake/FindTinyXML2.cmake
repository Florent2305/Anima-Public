# Try to find the TinyXML2 library
# Once done this will define
#
# TinyXML2_FOUND         - system has TinyXML2 and it can be used
# TinyXML2_INCLUDE_DIR   - directory where the header file can be found
# TinyXML2_LIBRARY       - Path where TinyXML2 library file can be found
#

set (TinyXML2_FOUND FALSE)

find_path(TinyXML2_INCLUDE_DIR tinyxml2.h
  /usr/include
  /usr/local/include
)

set(TinyXML2_LIBRARY_DIR "" CACHE PATH "TinyXML2 library folder")

find_library(TinyXML2_LIBRARY NAMES tinyxml2 tinyxml2d libtinyxml2 tinyxml2_static libtinyxml2_static
  HINTS "${TinyXML2_LIBRARY_DIR}" "${TinyXML2_LIBRARY_DIR}/Release" "${TinyXML2_LIBRARY_DIR}/Debug"
)

mark_as_advanced(TinyXML2_LIBRARY)

if( EXISTS "${TinyXML2_INCLUDE_DIR}" AND EXISTS "${TinyXML2_LIBRARY}" )
  set(TinyXML2_FOUND TRUE)
else()
  message(FATAL_ERROR "TinyXML2 not found")
endif()
