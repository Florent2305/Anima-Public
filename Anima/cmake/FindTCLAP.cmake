# Try to find the TCLAP library
# Once done this will define
#
# TCLAP_FOUND         - system has TCLAP and it can be used
# TCLAP_INCLUDE_DIR   - directory where the header file can be found
#

set (TCLAP_FOUND FALSE)

if(EXISTS "${TCLAP_INCLUDE_DIR}")  # already found

  if( TCLAP_INCLUDE_DIR )
    set(TCLAP_FOUND TRUE)
  endif()

else()
  find_path(TCLAP_INCLUDE_DIR tclap/CmdLine.h
  /usr/include /opt/local/include
  )

  if( TCLAP_INCLUDE_DIR )
    set(TCLAP_FOUND TRUE)
  endif()

endif()
