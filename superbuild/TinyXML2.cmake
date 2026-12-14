## #############################################################################
## ExternalProject: TinyXML2
## Options:      USE_SYSTEM_TinyXML2, LATEST_ALL / LATEST_TinyXML2
## Dependencies: none
## #############################################################################

set(proj TinyXML2)

if(BUILD_SHARED_LIBS)
  set(BUILD_STATIC_LIBS OFF)
else()
  set(BUILD_STATIC_LIBS ON)
endif()

set(cmake_args
  ${common_cache_args}
  -DBUILD_STATIC_LIBS:BOOL=${BUILD_STATIC_LIBS}
)

option(LATEST_TinyXML2 "Use latest TinyXML2 (default branch) instead of pinned release tag" OFF)

set(location "")
if(NOT DEFINED ${proj}_SRC_DIR)
  if(LATEST_ALL OR LATEST_TinyXML2)
    set(location GIT_REPOSITORY ${GITHUB_PREFIX}leethomason/tinyxml2.git)
  else()
    set(tag 11.0.0)
    set(location GIT_REPOSITORY ${GITHUB_PREFIX}leethomason/tinyxml2.git GIT_TAG ${tag})
  endif()
endif()

ExternalProject_Add(${proj}
  ${location}
  PREFIX ${CMAKE_BINARY_DIR}/External-Projects/${proj}
  SOURCE_DIR ${CMAKE_SOURCE_DIR}/External-Projects/${proj}
  CMAKE_GENERATOR ${cmake_gen}
  CMAKE_GENERATOR_PLATFORM ${CMAKE_GENERATOR_PLATFORM}
  CMAKE_ARGS ${cmake_args}
  LIST_SEPARATOR |
  BINARY_DIR ${CMAKE_BINARY_DIR}/${proj}
  INSTALL_COMMAND ""
)

ExternalProject_Get_Property(${proj} binary_dir)
set(${proj}_BUILD_DIR ${binary_dir})
set(${proj}_SRC_DIR ${CMAKE_SOURCE_DIR}/External-Projects/${proj})

set(Anima_DEPS "${Anima_DEPS};${proj}")
