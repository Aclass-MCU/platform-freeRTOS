/**
 ******************************************************************************
 * @file       aOS.h
 * @brief      OS 启动接口
 ******************************************************************************
 */
#ifndef AOS_H
#define AOS_H
#include "FreeRTOS.h"
#include "task.h"

#ifdef __cplusplus
extern "C"
{
#endif

#define AOS_TASK_PRIO_OFFSET        (5)

// 定义 7 个优先级等级，与 CMSIS-RTOS 设计对齐
#define AOS_TASK_PRIO_LOWEST       (AOS_TASK_PRIO_OFFSET - 3)  // 2  (最低)
#define AOS_TASK_PRIO_LOW          (AOS_TASK_PRIO_OFFSET - 2)  // 3
#define AOS_TASK_PRIO_BELOW_NORMAL (AOS_TASK_PRIO_OFFSET - 1)  // 4
#define AOS_TASK_PRIO_NORMAL       (AOS_TASK_PRIO_OFFSET + 0)  // 5  (默认)
#define AOS_TASK_PRIO_ABOVE_NORMAL (AOS_TASK_PRIO_OFFSET + 1)  // 6
#define AOS_TASK_PRIO_HIGH         (AOS_TASK_PRIO_OFFSET + 2)  // 7
#define AOS_TASK_PRIO_REALTIME     (AOS_TASK_PRIO_OFFSET + 3)  // 8  (最高)

static inline void aOS_Init(void)
{
    return;
}

static inline void aOS_Run(void)
{
    vTaskStartScheduler();
}

int aOS_Create_Task(void);

#ifdef __cplusplus
}
#endif

#endif /* AOS_H */
