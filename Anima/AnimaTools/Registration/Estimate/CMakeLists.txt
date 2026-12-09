cmake_path(GET CMAKE_CURRENT_SOURCE_DIR STEM DIRNAME)
set(PROJECT_PREFIX ${PROJECT_PREFIX}${DIRNAME})

add_subdirectory(DenseTransform)
add_subdirectory(EddyCurrentDistortionCorrection)
add_subdirectory(LinearTransform)
add_subdirectory(SusceptibilityDistortionCorrection)
add_subdirectory(SymmetryTransform)
