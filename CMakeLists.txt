cmake_minimum_required(VERSION 3.23)

# ═══════════════════════════════════════════════════════
# FreeRTOS 内核构建
#
# 前置条件（由用户或上层 CMake 提供）：
#   freertos_config  — INTERFACE 库，定义 FreeRTOSConfig.h 路径
#   FREERTOS_PORT    — 目标端口，默认 GCC_ARM_CM7
#   FREERTOS_HEAP    — 堆实现 (1-5)，默认 4
#
# 参考：FreeRTOS 官方 CMakeLists.txt
# ═══════════════════════════════════════════════════════

# ── FreeRTOS 内核路径 ────────────────────────────────
set(FREERTOS_KERNEL_PATH "${CMAKE_CURRENT_SOURCE_DIR}")

# ── 默认值（freeRTOS_defaults.cmake → freeRTOS_config.cmake 覆盖）─
include(${CMAKE_CURRENT_SOURCE_DIR}/config/freeRTOS_defaults.cmake)
include(${CMAKE_SOURCE_DIR}/config/freeRTOS_config.cmake OPTIONAL)

# 自动推导 FreeRTOS 端口（config 未设置时生效）
if(NOT FREERTOS_PORT)
    get_filename_component(_ft_tool "${CMAKE_C_COMPILER}" NAME)
    if(_ft_tool MATCHES "armclang")
        set(_ft_part_tool "ARMClang")
    elseif(_ft_tool MATCHES "iar")
        set(_ft_part_tool "IAR")
    else()
        set(_ft_part_tool "GCC")
    endif()

    if(TARGET_CORE MATCHES "^(CM0|CM23|CM33|CM52|CM55|CM85)")
        set(_ft_part_core "ARM_${TARGET_CORE}")
    elseif(TARGET_CORE STREQUAL "CM3")
        set(_ft_part_core "ARM_CM3")
    elseif(TARGET_CORE STREQUAL "CM4")
        if(TARGET_FPU)
            set(_ft_part_core "ARM_CM4F")
        else()
            set(_ft_part_core "ARM_CM4_MPU")
        endif()
    elseif(TARGET_CORE STREQUAL "CM7")
        set(_ft_part_core "ARM_CM7")
    else()
        message(FATAL_ERROR "Cannot auto-detect FreeRTOS port for TARGET_CORE=${TARGET_CORE}")
    endif()

    set(FREERTOS_PORT "${_ft_part_tool}_${_ft_part_core}" CACHE STRING "" FORCE)
endif()

# ── 生成 FreeRTOSConfig.h ────────────────────────────
set(FREERTOS_CONFIG_DIR "${CMAKE_BINARY_DIR}/aOS_config")
configure_file(
    ${CMAKE_CURRENT_SOURCE_DIR}/config/FreeRTOSConfig.h.in
    ${FREERTOS_CONFIG_DIR}/FreeRTOSConfig.h
    @ONLY)

add_library(freertos_config INTERFACE)
target_include_directories(freertos_config SYSTEM INTERFACE ${FREERTOS_CONFIG_DIR})

# ── 包含 FreeRTOS 便携层（生成 freertos_kernel_port）─
add_subdirectory(include)
add_subdirectory(portable)

# ═══════════════════════════════════════════════════════
# aOS — FreeRTOS 内核 + 应用层封装
# ═══════════════════════════════════════════════════════
add_library(aOS STATIC aOS.c)

target_sources(aOS PRIVATE
    croutine.c
    event_groups.c
    list.c
    queue.c
    stream_buffer.c
    tasks.c
    timers.c
)

target_sources(aOS PRIVATE
    $<IF:$<BOOL:$<FILTER:${FREERTOS_HEAP},EXCLUDE,^[1-5]$>>,
        ${FREERTOS_HEAP},
        portable/MemMang/heap_${FREERTOS_HEAP}.c
    >
    portable/GCC/ARM_CM7/r0p1/port.c
)

target_link_libraries(aOS
    PUBLIC
        freertos_kernel_include
        freertos_kernel_port_headers
        aCore
        freertos_kernel_port
)
