cmake_path(GET CMAKE_CURRENT_SOURCE_DIR STEM DIRNAME)
set(PROJECT_PREFIX ${PROJECT_PREFIX}${DIRNAME})

add_subdirectory(JointRelaxationTimes)
add_subdirectory(T1RelaxationTime)
add_subdirectory(T2RelaxationTime)
add_subdirectory(T2RelaxationTimes)
