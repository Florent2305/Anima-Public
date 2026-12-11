macro(list_source_files
  project_name
  directories
  )

################################################################################
#
# Usage: list_source_files_recurse(project_name, directory1, directory2, directory3 ...)
# parse all given directories to list header, source and template path-files
# and them add it to ${project_name}_HEADERS/SOURCES/TEMPLATES.
# a 4th varible is create, ${project_name}_CFILES to embed all the previous ones.
#
################################################################################


foreach(dir ${ARGV})
## #############################################################################
## List all headers and add them to {${project_name}_H
## #############################################################################

  file(GLOB HEADERS CONFIGURE_DEPENDS
    ${dir}/*.h
    ${dir}/*.hpp
    )
  set(${project_name}_HEADERS
    ${HEADERS}
    ${${project_name}_HEADERS}
    )


## #############################################################################
## List all sources and add them to {${project_name}_SOURCES
## #############################################################################

  file(GLOB SOURCES CONFIGURE_DEPENDS
    ${dir}/*.cxx
    ${dir}/*.cpp
    )
  set(${project_name}_SOURCES
    ${SOURCES}
    ${${project_name}_SOURCES}
    )


## #############################################################################
## List all templated files and add them to {${project_name}_TEMPLATE
## #############################################################################

  file(GLOB TEMPLATES CONFIGURE_DEPENDS
    ${dir}/*.txx
    ${dir}/*.hxx
    )
  set(${project_name}_TEMPLATES
    ${TEMPLATES}
    ${${project_name}_TEMPLATES}
    )


## #############################################################################
## List all c++ files
## #############################################################################

  set(${project_name}_CFILES
    ${${project_name}_HEADERS}
    ${${project_name}_SOURCES}
    ${${project_name}_TEMPLATES}
    ${${project_name}_CFILES}
    )

## #############################################################################
## Group files for visual studio
## #############################################################################

  if (WIN32)
    if(${project_name}_HEADERS)
      list(REMOVE_DUPLICATES ${project_name}_HEADERS)
      source_group(TREE ${CMAKE_CURRENT_SOURCE_DIR} PREFIX "Header Files" FILES ${${project_name}_HEADERS})
    endif()
  
    if(${project_name}_SOURCES)
      list(REMOVE_DUPLICATES ${project_name}_SOURCES)
      source_group(TREE ${CMAKE_CURRENT_SOURCE_DIR} PREFIX "Source Files" FILES ${${project_name}_SOURCES})
    endif()
  
    if(${project_name}_TEMPLATES)
      list(REMOVE_DUPLICATES ${project_name}_TEMPLATES)
      source_group(TREE ${CMAKE_CURRENT_SOURCE_DIR} PREFIX "Template Files" FILES ${${project_name}_TEMPLATES})
    endif()
  endif()

endforeach()

endmacro()


macro(list_source_files_recurse
  project_name
  directories
  )

################################################################################
#
# Usage: list_source_files_recurse(project_name, directory1, directory2, directory3 ...)
# parse all given directories to list header, source and template path-files
# and them add it to ${project_name}_HEADERS/SOURCES/TEMPLATES.
# a 4th varible is create, ${project_name}_CFILES to embed all the previous ones.
#
################################################################################


foreach(dir ${ARGV})
## #############################################################################
## List all headers and add them to {${project_name}_H
## #############################################################################

  file(GLOB_RECURSE HEADERS CONFIGURE_DEPENDS
    ${dir}/*.h
    ${dir}/*.hpp
    )
  set(${project_name}_HEADERS
    ${HEADERS}
    ${${project_name}_HEADERS}
    )


## #############################################################################
## List all sources and add them to {${project_name}_SOURCES
## #############################################################################

  file(GLOB_RECURSE SOURCES CONFIGURE_DEPENDS
    ${dir}/*.cxx
    ${dir}/*.cpp
    )
  set(${project_name}_SOURCES
    ${SOURCES}
    ${${project_name}_SOURCES}
    )


## #############################################################################
## List all templated files and add them to {${project_name}_TEMPLATE
## #############################################################################

  file(GLOB_RECURSE TEMPLATES CONFIGURE_DEPENDS
    ${dir}/*.txx
    ${dir}/*.hxx
    )
  set(${project_name}_TEMPLATES
    ${TEMPLATES}
    ${${project_name}_TEMPLATES}
    )


## #############################################################################
## List all c++ files
## #############################################################################

  set(${project_name}_CFILES
    ${${project_name}_HEADERS}
    ${${project_name}_SOURCES}
    ${${project_name}_TEMPLATES}
    ${${project_name}_CFILES}
    )

## #############################################################################
## Group files for visual studio
## #############################################################################

  if (WIN32)
    if(${project_name}_HEADERS)
      list(REMOVE_DUPLICATES ${project_name}_HEADERS)
      source_group(TREE ${CMAKE_CURRENT_SOURCE_DIR} PREFIX "Header Files" FILES ${${project_name}_HEADERS})
    endif()
  
    if(${project_name}_SOURCES)
      list(REMOVE_DUPLICATES ${project_name}_SOURCES)
      source_group(TREE ${CMAKE_CURRENT_SOURCE_DIR} PREFIX "Source Files" FILES ${${project_name}_SOURCES})
    endif()
  
    if(${project_name}_TEMPLATES)
      list(REMOVE_DUPLICATES ${project_name}_TEMPLATES)
      source_group(TREE ${CMAKE_CURRENT_SOURCE_DIR} PREFIX "Template Files" FILES ${${project_name}_TEMPLATES})
    endif()
  endif()

endforeach()

endmacro()


macro(list_include_dirs project_name)

################################################################################
#
# Usage: list_include_dirs(project_name)
# Extract unique parent directories from ${project_name}_HEADERS and
# ${project_name}_TEMPLATES into ${project_name}_INCLUDE_PATHS.
#
################################################################################
  
foreach(header ${${project_name}_HEADERS})
  cmake_path(GET header PARENT_PATH header_path)
  list(APPEND ${project_name}_INCLUDE_PATHS ${header_path})
endforeach()

foreach(header ${${project_name}_TEMPLATES})
  cmake_path(GET header PARENT_PATH header_path)
  list(APPEND ${project_name}_INCLUDE_PATHS ${header_path})
endforeach()


list(REMOVE_DUPLICATES ${project_name}_INCLUDE_PATHS)

endmacro()