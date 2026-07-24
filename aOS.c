#include "stm32h7xx.h"
#include "aOS.h"


__WEAK void app_main( void * pvParameters )
{
    (void)pvParameters;
    vTaskDelete(NULL);
}


int aOS_Create_Task(void)
{
    BaseType_t ret;

    ret = xTaskCreate(
        app_main,                           // 任务函数
        "app_main",                         // 任务名称
        2048,                                // 传感器任务可能需要更多堆栈
        NULL,                               // 无参数传递
        AOS_TASK_PRIO_HIGH,                 // 优先级略高
        NULL);

    if (ret != pdPASS) {
        return -1;
    }
    return 0;

}



