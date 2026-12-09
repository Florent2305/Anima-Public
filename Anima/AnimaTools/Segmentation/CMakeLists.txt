cmake_path(GET CMAKE_CURRENT_SOURCE_DIR STEM DIRNAME)
set(PROJECT_PREFIX anima${DIRNAME})

################################################################################
# Here go the add_subdirectories, no code should be at the root
################################################################################

add_subdirectory(Aggregate)
add_subdirectory(Cluster)
add_subdirectory(Compare)
add_subdirectory(Convert)
add_subdirectory(Estimate)
add_subdirectory(FillHole)
add_subdirectory(LesionSimulation)
add_subdirectory(Remove)
add_subdirectory(Threshold)
