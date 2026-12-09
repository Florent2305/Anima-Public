cmake_path(GET CMAKE_CURRENT_SOURCE_DIR STEM DIRNAME)
set(PROJECT_PREFIX ${PROJECT_PREFIX}${DIRNAME})

add_subdirectory(LocalPatchCovarianceDistances)
add_subdirectory(LocalPatchMeanDistances)
add_subdirectory(VoxelPerImageDataMatrixFromImages)
