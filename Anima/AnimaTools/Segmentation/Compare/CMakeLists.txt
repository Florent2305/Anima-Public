cmake_path(GET CMAKE_CURRENT_SOURCE_DIR STEM DIRNAME)
set(PROJECT_PREFIX ${PROJECT_PREFIX}${DIRNAME})

add_subdirectory(BinaryImages)
add_subdirectory(FuzzyLabelImages)
add_subdirectory(LabelImages)
add_subdirectory(LesionDetectionAlgorithms)
