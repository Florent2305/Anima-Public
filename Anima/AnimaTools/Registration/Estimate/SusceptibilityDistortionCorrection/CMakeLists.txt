cmake_path(GET CMAKE_CURRENT_SOURCE_DIR STEM DIRNAME)
set(PROJECT_PREFIX ${PROJECT_PREFIX}${DIRNAME})

# Short binary directory on Windows avoids exceeding MAX_PATH (260 chars) in MSBuild
if(WIN32)
  add_subdirectory(ByBlockMatching ${CMAKE_BINARY_DIR}/t/reg_sdc_bm)
else()
  add_subdirectory(ByBlockMatching)
endif()
add_subdirectory(ByVoss)
