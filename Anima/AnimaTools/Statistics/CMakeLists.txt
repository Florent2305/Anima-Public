cmake_path(GET CMAKE_CURRENT_SOURCE_DIR STEM DIRNAME)
set(PROJECT_PREFIX anima${DIRNAME})

################################################################################
# Here go the add_subdirectories, no code should be at the root of the project
################################################################################

add_subdirectory(AdjustPValues)
add_subdirectory(Compare)
add_subdirectory(Estimate)
add_subdirectory(Extract)
add_subdirectory(Generate)
add_subdirectory(GenerateImageByBootstrap)
add_subdirectory(Summarize)
