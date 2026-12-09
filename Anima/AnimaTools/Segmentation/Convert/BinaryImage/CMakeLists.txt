cmake_path(GET CMAKE_CURRENT_SOURCE_DIR STEM DIRNAME)
set(PROJECT_PREFIX ${PROJECT_PREFIX}${DIRNAME})

add_subdirectory(ToEuclideanDistanceTransform)
add_subdirectory(ToIndivuallyLabelledObjects)
add_subdirectory(ToInfluenceZones)
add_subdirectory(ToIsosurface)
add_subdirectory(ToTotalMaskVolume)
