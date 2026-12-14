## #############################################################################
## Here go the add_subdirectories, no code should be at the root of the project
## #############################################################################

if(BUILD_MODULE_DIFFUSION)
  add_subdirectory(Diffusion)
endif()

if(BUILD_MODULE_FILTERING)
  add_subdirectory(Image)
  add_subdirectory(Intensity)
  add_subdirectory(Legacy)
  add_subdirectory(Noise)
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

if(BUILD_MODULE_MATHS)
  add_subdirectory(Statistics)
endif()
