# Try to find the TinyXML2 library.
# Once done this will define:
#
# TinyXML2_FOUND       - system has TinyXML2 and it can be used
# TinyXML2_INCLUDE_DIR - directory where tinyxml2.h can be found
# TinyXML2_LIBRARY     - path where the TinyXML2 library file can be found
#
# Imported target:
#   TinyXML2::tinyxml2

find_path(TinyXML2_INCLUDE_DIR tinyxml2.h
  HINTS
    /usr/include
    /usr/local/include
    /opt/homebrew/include
)

set(TinyXML2_LIBRARY_DIR "" CACHE PATH "TinyXML2 library folder")

find_library(TinyXML2_LIBRARY NAMES tinyxml2 tinyxml2d libtinyxml2 tinyxml2_static libtinyxml2_static
  HINTS
    "${TinyXML2_LIBRARY_DIR}"
    "${TinyXML2_LIBRARY_DIR}/Release"
    "${TinyXML2_LIBRARY_DIR}/Debug"
)

include(FindPackageHandleStandardArgs)
find_package_handle_standard_args(TinyXML2
  REQUIRED_VARS TinyXML2_LIBRARY TinyXML2_INCLUDE_DIR
)

mark_as_advanced(TinyXML2_LIBRARY TinyXML2_INCLUDE_DIR)

if(TinyXML2_FOUND AND NOT TARGET TinyXML2::tinyxml2)
  add_library(TinyXML2::tinyxml2 UNKNOWN IMPORTED)
  set_target_properties(TinyXML2::tinyxml2 PROPERTIES
    IMPORTED_LOCATION "${TinyXML2_LIBRARY}"
    INTERFACE_INCLUDE_DIRECTORIES "${TinyXML2_INCLUDE_DIR}"
  )
endif()
