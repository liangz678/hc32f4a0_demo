/**
 *******************************************************************************
 * @file  hc32f4xx_conf.h
 * @brief HC32F4A0 DDL 驱动库配置文件
 *******************************************************************************
 */
#ifndef __HC32F4XX_CONF_H__
#define __HC32F4XX_CONF_H__

#ifdef __cplusplus
extern "C"
{
#endif

/*******************************************************************************
 * DDL 模块使能配置
 * DDL_ON  = 启用该模块
 * DDL_OFF = 禁用该模块
 ******************************************************************************/

/* 必须开启的模块 */
#define LL_ICG_ENABLE                               (DDL_ON)
#define LL_UTILITY_ENABLE                           (DDL_ON)
#define LL_PRINT_ENABLE                             (DDL_OFF)

/* 外设驱动模块 - 按需开启 */
#define LL_ADC_ENABLE                               (DDL_OFF)
#define LL_AES_ENABLE                               (DDL_OFF)
#define LL_AOS_ENABLE                               (DDL_OFF)
#define LL_CAN_ENABLE                               (DDL_OFF)
#define LL_CLK_ENABLE                               (DDL_ON)   /* 时钟配置 */
#define LL_CMP_ENABLE                               (DDL_OFF)
#define LL_CRC_ENABLE                               (DDL_OFF)
#define LL_CTC_ENABLE                               (DDL_OFF)
#define LL_DAC_ENABLE                               (DDL_OFF)
#define LL_DBGC_ENABLE                              (DDL_OFF)
#define LL_DCU_ENABLE                               (DDL_OFF)
#define LL_DMA_ENABLE                               (DDL_OFF)
#define LL_DMC_ENABLE                               (DDL_OFF)
#define LL_DVP_ENABLE                               (DDL_OFF)
#define LL_EFM_ENABLE                               (DDL_ON)   /* Flash操作 */
#define LL_EMB_ENABLE                               (DDL_OFF)
#define LL_ETH_ENABLE                               (DDL_OFF)
#define LL_EVENT_PORT_ENABLE                        (DDL_OFF)
#define LL_FCG_ENABLE                               (DDL_ON)   /* 外设时钟门控 */
#define LL_FCM_ENABLE                               (DDL_OFF)
#define LL_FMAC_ENABLE                              (DDL_OFF)
#define LL_GPIO_ENABLE                              (DDL_ON)   /* GPIO */
#define LL_HASH_ENABLE                              (DDL_OFF)
#define LL_HRPWM_ENABLE                             (DDL_OFF)
#define LL_I2C_ENABLE                               (DDL_OFF)
#define LL_I2S_ENABLE                               (DDL_OFF)
#define LL_INTERRUPTS_ENABLE                        (DDL_ON)   /* 中断 */
#define LL_INTERRUPTS_SHARE_ENABLE                  (DDL_OFF)
#define LL_KEYSCAN_ENABLE                           (DDL_OFF)
#define LL_MAU_ENABLE                               (DDL_OFF)
#define LL_MPU_ENABLE                               (DDL_OFF)
#define LL_NFC_ENABLE                               (DDL_OFF)
#define LL_OTS_ENABLE                               (DDL_OFF)
#define LL_PWC_ENABLE                               (DDL_ON)   /* 电源控制 */
#define LL_QSPI_ENABLE                              (DDL_OFF)
#define LL_RMU_ENABLE                               (DDL_OFF)
#define LL_RTC_ENABLE                               (DDL_OFF)
#define LL_SDIOC_ENABLE                             (DDL_OFF)
#define LL_SMC_ENABLE                               (DDL_OFF)
#define LL_SPI_ENABLE                               (DDL_OFF)
#define LL_SRAM_ENABLE                              (DDL_ON)   /* SRAM配置 */
#define LL_SWDT_ENABLE                              (DDL_OFF)
#define LL_TMR0_ENABLE                              (DDL_OFF)
#define LL_TMR2_ENABLE                              (DDL_OFF)
#define LL_TMR4_ENABLE                              (DDL_OFF)
#define LL_TMR6_ENABLE                              (DDL_OFF)
#define LL_TMRA_ENABLE                              (DDL_OFF)
#define LL_TRNG_ENABLE                              (DDL_OFF)
#define LL_USART_ENABLE                             (DDL_OFF)
#define LL_USB_ENABLE                               (DDL_OFF)
#define LL_WDT_ENABLE                               (DDL_OFF)

/*******************************************************************************
 * BSP 配置 - 不使用官方开发板
 ******************************************************************************/
#define BSP_EV_HC32F4A0_LQFP176                     (1U)
#define BSP_EV_HC32F4XX                             (0U)

/* BSP 组件 - 全部关闭 */
#define BSP_24CXX_ENABLE                            (DDL_OFF)
#define BSP_GT9XX_ENABLE                            (DDL_OFF)
#define BSP_IS42S16400J7TLI_ENABLE                  (DDL_OFF)
#define BSP_IS62WV51216_ENABLE                      (DDL_OFF)
#define BSP_MT29F2G08AB_ENABLE                      (DDL_OFF)
#define BSP_NT35510_ENABLE                          (DDL_OFF)
#define BSP_OV5640_ENABLE                           (DDL_OFF)
#define BSP_RTL8201_ENABLE                          (DDL_OFF)
#define BSP_TCA9539_ENABLE                          (DDL_OFF)
#define BSP_W25QXX_ENABLE                           (DDL_OFF)
#define BSP_WM8731_ENABLE                           (DDL_OFF)

#ifdef __cplusplus
}
#endif

#endif /* __HC32F4XX_CONF_H__ */
