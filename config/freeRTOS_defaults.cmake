# ═══════════════════════════════════════════════════════════════
# freeRTOS_defaults.cmake — FreeRTOS 配置默认值
#
# 被 platform/aOS/CMakeLists.txt include，freeRTOS_config.cmake
# 的 para_set 可覆盖其中的任意值。
# ═══════════════════════════════════════════════════════════════

# ── 系统时钟 ──────────────────────────────────────────
set(FREERTOS_CPU_CLOCK_HZ                       400000000   CACHE STRING "" FORCE)
set(FREERTOS_TICK_RATE_HZ                       1000        CACHE STRING "" FORCE)

# ── 内核参数 ──────────────────────────────────────────
set(FREERTOS_TOTAL_HEAP_SIZE                    65536       CACHE STRING "" FORCE)
set(FREERTOS_MAX_PRIORITIES                     32          CACHE STRING "" FORCE)
set(FREERTOS_MINIMAL_STACK_SIZE                 128         CACHE STRING "" FORCE)
set(FREERTOS_MAX_TASK_NAME_LEN                  16          CACHE STRING "" FORCE)
set(FREERTOS_USE_16_BIT_TICKS                   0           CACHE BOOL   "" FORCE)
set(FREERTOS_IDLE_SHOULD_YIELD                  1           CACHE BOOL   "" FORCE)

# ── 功能开关 ──────────────────────────────────────────
set(FREERTOS_CHECK_FOR_STACK_OVERFLOW           0           CACHE STRING "" FORCE)
set(FREERTOS_USE_PREEMPTION                     1           CACHE BOOL   "" FORCE)
set(FREERTOS_USE_TICKLESS_IDLE                  0           CACHE BOOL   "" FORCE)
set(FREERTOS_USE_TASK_NOTIFICATIONS             1           CACHE BOOL   "" FORCE)
set(FREERTOS_USE_TRACE_FACILITY                 1           CACHE BOOL   "" FORCE)
set(FREERTOS_USE_STATS_FORMATTING               0           CACHE BOOL   "" FORCE)
set(FREERTOS_USE_CO_ROUTINES                    0           CACHE BOOL   "" FORCE)
set(FREERTOS_USE_APPLICATION_TASK_TAG           0           CACHE BOOL   "" FORCE)

# ── Hook 开关 ────────────────────────────────────────
set(FREERTOS_USE_IDLE_HOOK                      0           CACHE BOOL   "" FORCE)
set(FREERTOS_USE_TICK_HOOK                      0           CACHE BOOL   "" FORCE)
set(FREERTOS_USE_MALLOC_FAILED_HOOK             0           CACHE BOOL   "" FORCE)
set(FREERTOS_USE_DAEMON_TASK_STARTUP_HOOK       0           CACHE BOOL   "" FORCE)

# ── 软件定时器 ───────────────────────────────────────
set(FREERTOS_USE_TIMERS                         1           CACHE BOOL   "" FORCE)
set(FREERTOS_TIMER_TASK_PRIORITY                "(configMAX_PRIORITIES - 1)" CACHE STRING "" FORCE)
set(FREERTOS_TIMER_QUEUE_LENGTH                 10          CACHE STRING "" FORCE)
set(FREERTOS_TIMER_TASK_STACK_DEPTH             "configMINIMAL_STACK_SIZE"   CACHE STRING "" FORCE)

# ── 内存管理 ──────────────────────────────────────────
set(FREERTOS_SUPPORT_DYNAMIC_ALLOCATION         1           CACHE BOOL   "" FORCE)
set(FREERTOS_SUPPORT_STATIC_ALLOCATION          0           CACHE BOOL   "" FORCE)
set(FREERTOS_APPLICATION_ALLOCATED_HEAP         0           CACHE BOOL   "" FORCE)

# ── IPC ──────────────────────────────────────────────
set(FREERTOS_USE_COUNTING_SEMAPHORES            1           CACHE BOOL   "" FORCE)
set(FREERTOS_USE_MUTEXES                        1           CACHE BOOL   "" FORCE)
set(FREERTOS_USE_RECURSIVE_MUTEXES              1           CACHE BOOL   "" FORCE)
set(FREERTOS_USE_QUEUE_SETS                     1           CACHE BOOL   "" FORCE)

# ── 中断嵌套 ----------------------------
set(FREERTOS_PRIO_BITS                          4           CACHE STRING "" FORCE)
set(FREERTOS_SVC_HANDLER            "SVC_Handler"       CACHE STRING "" FORCE)
set(FREERTOS_PENDSV_HANDLER         "PendSV_Handler"    CACHE STRING "" FORCE)
set(FREERTOS_SYSTICK_HANDLER        "SysTick_Handler"   CACHE STRING "" FORCE)
set(FREERTOS_LIBRARY_LOWEST_INTERRUPT_PRIORITY          15  CACHE STRING "" FORCE)
set(FREERTOS_LIBRARY_MAX_SYSCALL_INTERRUPT_PRIORITY    5   CACHE STRING "" FORCE)

# ── API 选择（INCLUDE_*）─────────────────────────────
set(FREERTOS_INCLUDE_vTaskPrioritySet           1           CACHE BOOL   "" FORCE)
set(FREERTOS_INCLUDE_uxTaskPriorityGet          1           CACHE BOOL   "" FORCE)
set(FREERTOS_INCLUDE_vTaskDelete                1           CACHE BOOL   "" FORCE)
set(FREERTOS_INCLUDE_vTaskSuspend               1           CACHE BOOL   "" FORCE)
set(FREERTOS_INCLUDE_xTaskDelayUntil            1           CACHE BOOL   "" FORCE)
set(FREERTOS_INCLUDE_vTaskDelay                 1           CACHE BOOL   "" FORCE)
set(FREERTOS_INCLUDE_xTaskGetSchedulerState     1           CACHE BOOL   "" FORCE)
set(FREERTOS_INCLUDE_xTaskGetCurrentTaskHandle  1           CACHE BOOL   "" FORCE)
set(FREERTOS_INCLUDE_uxTaskGetStackHighWaterMark 1          CACHE BOOL   "" FORCE)
set(FREERTOS_INCLUDE_xTaskGetIdleTaskHandle     0           CACHE BOOL   "" FORCE)
set(FREERTOS_INCLUDE_eTaskGetState              0           CACHE BOOL   "" FORCE)
set(FREERTOS_INCLUDE_xTimerPendFunctionCall     1           CACHE BOOL   "" FORCE)
set(FREERTOS_INCLUDE_xSemaphoreGetMutexHolder   0           CACHE BOOL   "" FORCE)
set(FREERTOS_INCLUDE_xTaskAbortDelay            0           CACHE BOOL   "" FORCE)

# ── 构建参数 ──────────────────────────────────────────
set(FREERTOS_HEAP                               "4"         CACHE STRING "" FORCE)
