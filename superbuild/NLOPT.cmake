## #############################################################################
## ExternalProject: NLOPT (nonlinear optimization library)
## Options:      USE_NLOPT, USE_SYSTEM_NLOPT, LATEST_ALL / LATEST_NLOPT
## Dependencies: none
## #############################################################################

set(proj NLOPT)

set(cmake_args
  ${common_cache_args}
  -DNLOPT_GUILE:BOOL=OFF
  -DNLOPT_MATLAB:BOOL=OFF
  -DNLOPT_OCTAVE:BOOL=OFF
  -DNLOPT_LINK_PYTHON:BOOL=OFF
  -DNLOPT_PYTHON:BOOL=OFF
  -DNLOPT_SWIG:BOOL=OFF
  -DNLOPT_TESTS:BOOL=OFF
  -DNLOPT_CXX:BOOL=ON
)

option(LATEST_NLOPT "Use latest NLOPT (default branch) instead of pinned release tag" OFF)

set(location "")
if(NOT DEFINED ${proj}_SRC_DIR)
  if(LATEST_ALL OR LATEST_NLOPT)
    set(location GIT_REPOSITORY ${GITHUB_PREFIX}stevengj/nlopt.git)
  else()
    set(tag v2.11.0)
    set(location GIT_REPOSITORY ${GITHUB_PREFIX}stevengj/nlopt.git GIT_TAG ${tag})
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

ExternalProject_Get_Property(${proj} binary_dir source_dir)
set(${proj}_BUILD_DIR ${binary_dir})
set(${proj}_INCLUDE_DIR ${binary_dir})
set(${proj}_SECONDARY_INCLUDE_DIR ${source_dir}/src/api)

set(Anima_DEPS "${Anima_DEPS};${proj}")
