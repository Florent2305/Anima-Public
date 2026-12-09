cmake_path(GET CMAKE_CURRENT_SOURCE_DIR STEM DIRNAME)
set(PROJECT_PREFIX ${PROJECT_PREFIX}${DIRNAME})

add_subdirectory(ToFibers)
add_subdirectory(ToMCM)
add_subdirectory(ToODF)
add_subdirectory(ToTensors)
