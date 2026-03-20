#!/bin/sh
# 指定使用 sh 解释器执行此脚本

# 将标准输入（文件描述符0）重定向到第一个命令行参数指定的文件
# 这样后续的 read 命令就会从该文件读取内容而不是从键盘输入
exec 0<$1

# 初始化行号计数器为1
counter=1

# 使用while循环逐行读取输入文件的内容
while read line; do
    # 输出当前行号和行内容
    echo "Line $counter: $line"
    # 行号计数器递增1，准备处理下一行
    counter=$((counter + 1))
done
