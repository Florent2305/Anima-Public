## #############################################################################
## ExternalProject: VTK (Visualization Toolkit)
## Options:      USE_VTK, USE_SYSTEM_VTK, LATEST_ALL / LATEST_VTK
## Dependencies: none
## #############################################################################

set(proj VTK)

set(cmake_args
  ${common_cache_args}
  -DVTK_BUILD_DOCUMENTATION:BOOL=OFF
  -DVTK_BUILD_EXAMPLES:BOOL=OFF
  -DVTK_BUILD_TESTING:BOOL=OFF
  -DVTK_LEGACY_REMOVE:BOOL=ON
)

option(LATEST_VTK "Use latest VTK (default branch) instead of pinned release tag" OFF)

set(location "")
if(NOT DEFINED ${proj}_SRC_DIR)
  if(LATEST_ALL OR LATEST_VTK)
    set(location GIT_REPOSITORY ${GITHUB_PREFIX}Kitware/VTK.git)
  else()
    set(tag v9.7.2)
    set(location GIT_REPOSITORY ${GITHUB_PREFIX}Kitware/VTK.git GIT_TAG ${tag})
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
