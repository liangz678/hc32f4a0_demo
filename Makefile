# HC32F4A0 Demo Project Makefile

# 静默模式 (V=1 显示完整命令)
ifeq ($(V),1)
  Q =
  E = @:
else
  Q = @
  E = @echo
endif

# 颜色定义
GREEN  := \033[32m
YELLOW := \033[33m
CYAN   := \033[36m
RESET  := \033[0m

# 工具链配置
CROSS_COMPILE ?= arm-none-eabi-
CC      = $(CROSS_COMPILE)gcc
AS      = $(CROSS_COMPILE)gcc
LD      = $(CROSS_COMPILE)gcc
OBJCOPY = $(CROSS_COMPILE)objcopy
SIZE    = $(CROSS_COMPILE)size

# 项目配置
TARGET  = hc32f4a0_demo
BUILD   = build

# DDL驱动库路径 (项目内)
DDL_PATH = libs/drivers

# 源文件 - 应用代码
C_SOURCES = \
    src/main.c \
    system/system_hc32f4a0pitb.c

# 源文件 - DDL驱动库
C_SOURCES += \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_adc.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_aes.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_aos.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_can.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_clk.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_cmp.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_crc.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_ctc.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_dac.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_dbgc.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_dcu.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_dma.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_dmc.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_dvp.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_efm.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_emb.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_eth.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_event_port.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_fcg.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_fcm.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_fmac.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_gpio.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_hash.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_hrpwm.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_i2c.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_i2s.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_icg.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_interrupts.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_keyscan.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_mau.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_mpu.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_nfc.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_ots.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_pwc.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_qspi.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_rmu.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_rtc.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_sdioc.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_smc.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_spi.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_sram.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_swdt.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_tmr0.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_tmr2.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_tmr4.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_tmr6.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_tmra.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_trng.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_usart.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_utility.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32_ll_wdt.c \
    $(DDL_PATH)/hc32_ll_driver/src/hc32f4a0_ll_interrupts_share.c

ASM_SOURCES = startup/startup_hc32f4a0.S

# 头文件路径
INCLUDES = \
    -Iinclude \
    -Isystem \
    -I$(DDL_PATH)/hc32_ll_driver/inc \
    -I$(DDL_PATH)/cmsis/Include \
    -I$(DDL_PATH)/cmsis/Device/HDSC/hc32f4xx/Include

# 编译选项
CPU = -mcpu=cortex-m4 -mthumb -mfloat-abi=soft
DEFS = -DHC32F4A0 -DUSE_DDL_DRIVER

CFLAGS  = $(CPU) $(DEFS) $(INCLUDES) -Wall -fdata-sections -ffunction-sections -g -O2
ASFLAGS = $(CPU) -x assembler-with-cpp
LDFLAGS = $(CPU) -specs=nano.specs -specs=nosys.specs \
          -Tconfig/HC32F4A0xI.ld \
          -Wl,--gc-sections -Wl,-Map=$(BUILD)/$(TARGET).map

# 目标文件
OBJECTS = $(addprefix $(BUILD)/,$(notdir $(C_SOURCES:.c=.o)))
OBJECTS += $(addprefix $(BUILD)/,$(notdir $(ASM_SOURCES:.S=.o)))
vpath %.c $(sort $(dir $(C_SOURCES)))
vpath %.S $(sort $(dir $(ASM_SOURCES)))

# 默认目标
all: $(BUILD)/$(TARGET).elf $(BUILD)/$(TARGET).hex $(BUILD)/$(TARGET).bin
	$(E) "$(GREEN)[SIZE]$(RESET) $(TARGET).elf"
	$(Q)$(SIZE) $(BUILD)/$(TARGET).elf

$(BUILD)/%.o: %.c | $(BUILD)
	$(E) "$(CYAN)[CC]$(RESET)   $<"
	$(Q)$(CC) -c $(CFLAGS) $< -o $@

$(BUILD)/%.o: %.S | $(BUILD)
	$(E) "$(CYAN)[AS]$(RESET)   $<"
	$(Q)$(AS) -c $(ASFLAGS) $< -o $@

$(BUILD)/$(TARGET).elf: $(OBJECTS)
	$(E) "$(YELLOW)[LD]$(RESET)   $@"
	$(Q)$(LD) $(OBJECTS) $(LDFLAGS) -o $@

$(BUILD)/$(TARGET).hex: $(BUILD)/$(TARGET).elf
	$(E) "$(GREEN)[HEX]$(RESET)  $@"
	$(Q)$(OBJCOPY) -O ihex $< $@

$(BUILD)/$(TARGET).bin: $(BUILD)/$(TARGET).elf
	$(E) "$(GREEN)[BIN]$(RESET)  $@"
	$(Q)$(OBJCOPY) -O binary $< $@

$(BUILD):
	$(Q)mkdir -p $@

clean:
	$(E) "$(YELLOW)[CLEAN]$(RESET)"
	$(Q)rm -rf $(BUILD) compile_commands.json

# 生成 compile_commands.json
compdb:
	bear -- $(MAKE) clean all

# pyOCD 烧录和调试
PYOCD_TARGET = hc32f4a0xi

flash: $(BUILD)/$(TARGET).hex
	$(E) "$(GREEN)[FLASH]$(RESET) $<"
	$(Q)pyocd flash -t $(PYOCD_TARGET) $<

debug:
	pyocd gdbserver -t $(PYOCD_TARGET)

.PHONY: all clean compdb flash debug
