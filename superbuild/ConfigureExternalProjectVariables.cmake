if(${USE_GITHUB_SSH})
  set(GITHUB_PREFIX git@github.com:)
else()
  set(GITHUB_PREFIX https://github.com/)
endif()

# Enable MACOSX_RPATH so macOS dylibs use @rpath and can be relocated with @loader_path
set(MACOSX_RPATH_OPTION "-DCMAKE_MACOSX_RPATH:BOOL=ON")

set(common_c_flags
  "${CMAKE_C_FLAGS} ${CMAKE_C_FLAGS_INIT} ${ADDITIONAL_C_FLAGS}"
  )

set(common_cxx_flags
  "${CMAKE_CXX_FLAGS} ${CMAKE_CXX_FLAGS_INIT} ${ADDITIONAL_CXX_FLAGS}"
  )

set(c_flags "${common_c_flags}")
set(cxx_flags "${common_cxx_flags}")
if(UNIX AND NOT BUILD_SHARED_LIBS AND "${CMAKE_SYSTEM_PROCESSOR}" MATCHES 64)
  set(c_flags "${c_flags} -fPIC")
  set(cxx_flags "${cxx_flags} -fPIC")
endif()

set(_msvc_ep_cache_args "")
if(MSVC AND ANIMA_ENABLE_MSVC_PARALLEL_BUILD)
  if(ANIMA_MSVC_EMBEDDED_DEBUG_INFO)
    list(APPEND _msvc_ep_cache_args
      -DCMAKE_POLICY_DEFAULT_CMP0141:STRING=NEW
      "-DCMAKE_MSVC_DEBUG_INFORMATION_FORMAT:STRING=${CMAKE_MSVC_DEBUG_INFORMATION_FORMAT}"
    )
  endif()
  if(ANIMA_MSVC_USE_MULTI_TOOL_TASK AND CMAKE_VS_GLOBALS)
    string(REPLACE ";" "|" _vs_globals_escaped "${CMAKE_VS_GLOBALS}")
    list(APPEND _msvc_ep_cache_args
      "-DCMAKE_VS_GLOBALS:STRING=${_vs_globals_escaped}"
    )
  elseif(NOT ANIMA_MSVC_USE_MULTI_TOOL_TASK)
    set(_mp_flag "/MP")
    if(ANIMA_MSVC_MAX_PROCESS_COUNT MATCHES "^[1-9][0-9]*$")
      set(_mp_flag "/MP${ANIMA_MSVC_MAX_PROCESS_COUNT}")
    endif()
    set(c_flags "${c_flags} ${_mp_flag}")
    set(cxx_flags "${cxx_flags} ${_mp_flag}")
  endif()
endif()

set(_unix_rpath_cache_args "")
if(APPLE)
  list(APPEND _unix_rpath_cache_args
    "-DCMAKE_BUILD_RPATH:STRING=@loader_path"
    "-DCMAKE_INSTALL_RPATH:STRING=@loader_path"
  )
elseif(UNIX)
  list(APPEND _unix_rpath_cache_args
    "-DCMAKE_BUILD_RPATH:STRING=\$ORIGIN"
    "-DCMAKE_INSTALL_RPATH:STRING=\$ORIGIN"
  )
endif()

set(common_cache_args
  -DCMAKE_C_FLAGS:STRING=${c_flags}
  -DCMAKE_CXX_FLAGS:STRING=${cxx_flags}
  -DCMAKE_CXX_STANDARD:STRING=${CMAKE_CXX_STANDARD}
  -DCMAKE_BUILD_TYPE:STRING=${CMAKE_BUILD_TYPE}
  -DCMAKE_C_COMPILER:FILEPATH=${CMAKE_C_COMPILER}
  -DCMAKE_CXX_COMPILER:FILEPATH=${CMAKE_CXX_COMPILER}
  -DBUILD_SHARED_LIBS:BOOL=${BUILD_SHARED_LIBS}
  -DCMAKE_MAKE_PROGRAM:FILEPATH=${CMAKE_MAKE_PROGRAM}
  -DCMAKE_OSX_ARCHITECTURES:STRING=${CMAKE_OSX_ARCHITECTURES}
  ${MACOSX_RPATH_OPTION}
  ${_unix_rpath_cache_args}
  ${_msvc_ep_cache_args}
)

if(CMAKE_C_COMPILER_LAUNCHER)
  list(APPEND common_cache_args -DCMAKE_C_COMPILER_LAUNCHER:STRING=${CMAKE_C_COMPILER_LAUNCHER})
endif()
if(CMAKE_CXX_COMPILER_LAUNCHER)
  list(APPEND common_cache_args -DCMAKE_CXX_COMPILER_LAUNCHER:STRING=${CMAKE_CXX_COMPILER_LAUNCHER})
endif()

set(EP_PATH_SOURCE ${PROJECT_SOURCE_DIR}/External-Projects)

if(CMAKE_EXTRA_GENERATOR)
  set(cmake_gen "${CMAKE_EXTRA_GENERATOR} -G ${CMAKE_GENERATOR}")
else()
  set(cmake_gen "${CMAKE_GENERATOR}")
endif()
