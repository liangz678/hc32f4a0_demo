# HC32F4A0 Demo Project

基于小华半导体 HC32F4A0 芯片的 GCC 工程模板。

## 目录结构

```
hc32f4a0_demo/
├── src/                    # 应用源代码
│   └── main.c
├── include/                # 应用头文件
│   ├── hc32f4a0pitb.h      # 芯片引脚定义
│   └── hc32f4xx_conf.h     # DDL模块配置
├── system/                 # 系统初始化
│   ├── system_hc32f4a0pitb.c
│   └── system_hc32f4a0pitb.h
├── startup/                # 启动文件
│   └── startup_hc32f4a0.S
├── config/                 # 链接脚本
│   └── HC32F4A0xI.ld
├── libs/                   # 第三方库
│   └── drivers/            # DDL驱动库
│       ├── hc32_ll_driver/ # 外设驱动
│       └── cmsis/          # ARM CMSIS
├── build/                  # 编译输出 (自动生成)
├── Makefile                # 编译脚本
└── .clangd                 # LSP配置
```

## 编译

```bash
make          # 编译项目
make clean    # 清理
make V=1      # 显示完整编译命令
make compdb   # 生成 compile_commands.json (需要 bear)
```

## 工具链

- arm-none-eabi-gcc
- make
- bear (可选，用于生成 compile_commands.json)

## 安装工具链 (macOS)

```bash
brew install arm-none-eabi-gcc
brew install bear
```
