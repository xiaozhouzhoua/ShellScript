#!/bin/sh
# 指定使用 sh 解释器执行此脚本

# 定义日志消息函数，用于输出不同级别的日志信息
logMsg() {
  # 使用 case 语句根据第一个参数（日志级别）进行分支处理
  case $1 in
  info)
    # 信息级别：直接输出到标准输出
    echo "INFO: $2"
    ;;
  warning)
    # 警告级别：输出到标准错误 (stderr)
    echo "WARNING: $2" >&2
    ;;
  error)
    # 错误级别：输出到标准错误 (stderr)
    echo "ERROR: $2" >&2
    ;;
  *)
    # 未知日志级别：输出错误信息到标准错误并退出程序
    echo "Unknown log level: $1" >&2
    exit 1
    ;;
  esac
}

logMsg $1 $2