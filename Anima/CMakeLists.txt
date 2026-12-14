cmake_minimum_required(VERSION 3.20)

cmake_policy(SET CMP0126 NEW)
cmake_policy(SET CMP0048 NEW)
if(POLICY CMP0167)
  cmake_policy(SET CMP0167 NEW)
endif()
project(ANIMA VERSION 4.2.0)

## #############################################################################
## Add additional cmake modules
## #############################################################################

# Enable relocatable RPATH on macOS and Linux (build tree and portable packages)
set(CMAKE_MACOSX_RPATH ON)
if(APPLE)
  set(CMAKE_BUILD_RPATH "@loader_path;@loader_path/lib")
  set(CMAKE_INSTALL_RPATH "@loader_path;@loader_path/lib")
elseif(UNIX)
  set(CMAKE_BUILD_RPATH "\$ORIGIN;\$ORIGIN/lib")
  set(CMAKE_INSTALL_RPATH "\$ORIGIN;\$ORIGIN/lib")
endif()
set(CMAKE_CXX_STANDARD 17)

# Define default build type if needed
if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
  set(CMAKE_BUILD_TYPE Release CACHE STRING "Choose build type" FORCE)
  set_property(CACHE CMAKE_BUILD_TYPE PROPERTY STRINGS "Debug" "Release" "MinSizeRel" "RelWithDebInfo")
endif()

if(CMAKE_INSTALL_PREFIX_INITIALIZED_TO_DEFAULT)
  set(CMAKE_INSTALL_PREFIX "${CMAKE_BINARY_DIR}/install" CACHE PATH "Install path prefix" FORCE)
endif()

#Add definition for version number
add_definitions(-D${PROJECT_NAME}_VERSION="${${PROJECT_NAME}_VERSION}")

#On windows, add definitions for M_PI
if(WIN32)
  add_definitions(-D_USE_MATH_DEFINES)
  set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} /fp:strict")
endif()

set(ANIMA_CMAKE_DOCUMENTATION_DIR ${CMAKE_CURRENT_SOURCE_DIR}/cmake/documentation)
set(${PROJECT_NAME}_CMAKE_DIRS
  ${CMAKE_SOURCE_DIR}/ # for CTestConfig file
  ${CMAKE_SOURCE_DIR}/cmake
  ${ANIMA_CMAKE_DOCUMENTATION_DIR}
  ${CMAKE_SOURCE_DIR}/cmake/module
  ${CMAKE_CURRENT_BINARY_DIR}/cmake # for auto generated ${PROJECT_NAME}Exports
  )

set(CMAKE_MODULE_PATH
  ${${PROJECT_NAME}_CMAKE_DIRS}
  ${CMAKE_MODULE_PATH}
  )

include(MsvcParallelBuild)

include(GenerateExportHeader)
# if GenerateExportHeader is not include explicitly here,
# it may conflict with redefinition of the module in tierce lib (i.e. vtk6)
include(list_source_files)
include(list_header_directories_to_include)
include(set_exe_install_rules)
include(set_lib_install_rules)
include(GenerateOldExeName)

## #############################################################################
## Output directories
## #############################################################################

set(EXECUTABLE_OUTPUT_PATH
  ${CMAKE_BINARY_DIR}/bin
  CACHE PATH "Single output directory for building all executables and shared libraries."
  )

set(LIBRARY_OUTPUT_PATH
  ${CMAKE_BINARY_DIR}/lib
  CACHE PATH "Single output directory for building all static/import libraries."
  )

## #############################################################################
## Setup project
## #############################################################################

option(BUILD_SHARED_LIBS
  "Build with shared libraries."
  ON
  )

option(BUILD_TESTING
  "Build testing tools."
  OFF
  )

set(${PROJECT_NAME}_LIBRARY_DIRS
  ${LIBRARY_OUTPUT_PATH}
  )

set(${PROJECT_NAME}_USE_FILE
  ${CMAKE_BINARY_DIR}/${PROJECT_NAME}Use.cmake
  )

set(CMAKE_INCLUDE_CURRENT_DIR ON)

## #############################################################################
## Find dependencies
## #############################################################################

include(AnimaDependencies)
include(AnimaModulesSetup)
include(ITKLibs)

## #############################################################################
## Documentation
## #############################################################################

# Create doxygen documentation
option(BUILD_DOCUMENTATION OFF)
if(BUILD_DOCUMENTATION)
    include(UseDoxygen)
    set(DOXYFILE_LATEX "NO")
endif()


## #############################################################################
## add_subdirectories
## #############################################################################

# remove lib prefix for all platforms
set(CMAKE_SHARED_LIBRARY_PREFIX "")
set(CMAKE_STATIC_LIBRARY_PREFIX "")

add_subdirectory(AnimaCore)
if(BUILD_MODULE_MATHS)
  add_subdirectory(AnimaMaths)
endif()
add_subdirectory(AnimaLibs)
if(BUILD_TOOLS)
  add_subdirectory(AnimaTools)
endif()
if(BUILD_TESTING)
  enable_testing()
  add_subdirectory(AnimaTests)
endif()


## #############################################################################
## Setup use file
## #############################################################################

if(EXISTS ${CMAKE_SOURCE_DIR}/cmake/${PROJECT_NAME}Use.cmake.in)
  configure_file( ## Common use file
    ${CMAKE_SOURCE_DIR}/cmake/${PROJECT_NAME}Use.cmake.in
    ${${PROJECT_NAME}_BINARY_DIR}/${PROJECT_NAME}Use.cmake
    @ONLY IMMEDIATE
    )
endif()


## #############################################################################
## Setup Configuration and Export files
## #############################################################################

if(EXISTS ${CMAKE_SOURCE_DIR}/cmake/${PROJECT_NAME}Config.cmake.in)
  include(CMakePackageConfigHelpers)
  configure_file( ## Build tree configure file
    ${CMAKE_SOURCE_DIR}/cmake/${PROJECT_NAME}Config.cmake.in
    ${${PROJECT_NAME}_BINARY_DIR}/${PROJECT_NAME}Config.cmake
    @ONLY IMMEDIATE
    )
  write_basic_package_version_file(
    ${${PROJECT_NAME}_BINARY_DIR}/${PROJECT_NAME}ConfigVersion.cmake
    VERSION ${PROJECT_VERSION}
    COMPATIBILITY SameMajorVersion
    )
  export(EXPORT ANIMATargets
    FILE "${${PROJECT_NAME}_BINARY_DIR}/${PROJECT_NAME}Targets.cmake"
    NAMESPACE ANIMA::
    )
  install(EXPORT ANIMATargets
    FILE ${PROJECT_NAME}Targets.cmake
    NAMESPACE ANIMA::
    DESTINATION lib/cmake/${PROJECT_NAME}
    )
  install(FILES
    ${${PROJECT_NAME}_BINARY_DIR}/${PROJECT_NAME}Config.cmake
    ${${PROJECT_NAME}_BINARY_DIR}/${PROJECT_NAME}ConfigVersion.cmake
    ${${PROJECT_NAME}_BINARY_DIR}/${PROJECT_NAME}Use.cmake
    ${CMAKE_SOURCE_DIR}/cmake/FindNLOPT.cmake
    ${CMAKE_SOURCE_DIR}/cmake/FindTCLAP.cmake
    ${CMAKE_SOURCE_DIR}/cmake/FindTinyXML2.cmake
    DESTINATION lib/cmake/${PROJECT_NAME}
    )
endif()
