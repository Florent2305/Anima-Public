cmake_path(GET CMAKE_CURRENT_SOURCE_DIR STEM DIRNAME)
set(PROJECT_PREFIX ${PROJECT_PREFIX}${DIRNAME})

# Short binary directories on Windows avoid exceeding MAX_PATH (260 chars) in MSBuild
if(WIN32)
  add_subdirectory(FromRegularizedMultiComponentModel ${CMAKE_BINARY_DIR}/t/rlx_t2_rmcm)
  add_subdirectory(FromThreeFixedGaussianDistributions ${CMAKE_BINARY_DIR}/t/rlx_t2_3fg)
else()
  add_subdirectory(FromRegularizedMultiComponentModel)
  add_subdirectory(FromThreeFixedGaussianDistributions)
endif()
add_subdirectory(FromThreeGammaDistributions)
