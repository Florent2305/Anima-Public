# Configure MSVC build parallelism and debug symbol generation options.
# All identifiers, cache options, and comments in this module are in English.

include_guard(GLOBAL)

option(ANIMA_ENABLE_MSVC_PARALLEL_BUILD
  "Enable MSVC parallel compilation and symbol optimizations in generated projects"
  ON
)

option(ANIMA_MSVC_USE_MULTI_TOOL_TASK
  "Use MSBuild MultiToolTask across files/projects instead of cl.exe /MP"
  ON
)

option(ANIMA_MSVC_EMBEDDED_DEBUG_INFO
  "Use embedded debug info (/Z7) for Debug and RelWithDebInfo to reduce PDB contention"
  ON
)

set(ANIMA_MSVC_MAX_PROCESS_COUNT "0"
  CACHE STRING
  "Optional maximum parallel compiler processes (0 uses default MSBuild/cl.exe scheduling)"
)

if(MSVC AND ANIMA_ENABLE_MSVC_PARALLEL_BUILD AND ANIMA_MSVC_EMBEDDED_DEBUG_INFO)
  if(POLICY CMP0141)
    cmake_policy(SET CMP0141 NEW)
  endif()
endif()

# Apply MSVC build parallelism settings when targeting Visual Studio generators on Windows.
function(anima_configure_msvc_parallel_build)
  if(NOT ANIMA_ENABLE_MSVC_PARALLEL_BUILD)
    return()
  endif()

  if(NOT MSVC)
    return()
  endif()

  if(ANIMA_MSVC_EMBEDDED_DEBUG_INFO)
    set(CMAKE_MSVC_DEBUG_INFORMATION_FORMAT
      "$<$<CONFIG:Debug,RelWithDebInfo>:Embedded>"
      PARENT_SCOPE
    )
  endif()

  set(_max_procs "${ANIMA_MSVC_MAX_PROCESS_COUNT}")
  set(_has_proc_cap FALSE)
  if(_max_procs MATCHES "^[1-9][0-9]*$")
    set(_has_proc_cap TRUE)
  endif()

  if(CMAKE_GENERATOR MATCHES "Visual Studio")
    if(ANIMA_MSVC_USE_MULTI_TOOL_TASK)
      set(_vs_globals ${CMAKE_VS_GLOBALS})
      list(APPEND _vs_globals
        "UseMultiToolTask=true"
        "EnforceProcessCountAcrossBuilds=true"
      )
      if(_has_proc_cap)
        list(APPEND _vs_globals "MultiProcMaxCount=${_max_procs}")
      endif()
      list(REMOVE_DUPLICATES _vs_globals)
      set(CMAKE_VS_GLOBALS "${_vs_globals}" PARENT_SCOPE)
    else()
      set(_mp_flag "/MP")
      if(_has_proc_cap)
        set(_mp_flag "/MP${_max_procs}")
      endif()
      add_compile_options($<$<COMPILE_LANGUAGE:C,CXX>:${_mp_flag}>)
    endif()
  else()
    # Non-VS generator (e.g., NMake) fallback when /MP is desired without MultiToolTask
    if(NOT ANIMA_MSVC_USE_MULTI_TOOL_TASK)
      set(_mp_flag "/MP")
      if(_has_proc_cap)
        set(_mp_flag "/MP${_max_procs}")
      endif()
      add_compile_options($<$<COMPILE_LANGUAGE:C,CXX>:${_mp_flag}>)
    endif()
  endif()
endfunction()

anima_configure_msvc_parallel_build()
