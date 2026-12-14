## #############################################################################
## Here go the add_subdirectories, no code should be at the root
## #############################################################################

if(BUILD_MODULE_DIFFUSION)
  add_subdirectory(Diffusion)
endif()

if(BUILD_MODULE_REGISTRATION)
  add_subdirectory(Registration)
endif()

if(BUILD_MODULE_QUANTITATIVE_MRI)
  add_subdirectory(Relaxometry)
endif()

if(BUILD_MODULE_SEGMENTATION)
  add_subdirectory(Segmentation)
endif()

if(BUILD_MODULE_FILTERING)
  add_subdirectory(Smoothing)
endif()
