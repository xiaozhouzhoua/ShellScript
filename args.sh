#!/bin/bash
# 该脚本用于检查并获取源目录和目标目录参数
show_usage() {
  # 显示用法说明
  echo "Usage: $0 source_dir dest_dir" 1>&2
  exit 1
}


# 检查参数个数是否为2
if [ "$#" -ne 2 ]; then
  show_usage
else
  # 检查第一个参数是否为有效目录
  if [ -d $1 ]; then
    source_dir=$1
  else
    echo "Invalid source directory: $1" 1>&2
    show_usage
  fi
  # 检查第二个参数是否为有效目录
  if [ -d $2 ]; then
     dest_dir=$2
  else
    echo "Invalid destination directory: $2" 1>&2
    show_usage
  fi
fi

# 输出源目录和目标目录
printf "Source directory is ${source_dir}\n"
printf "Destination directory: is ${dest_dir}\n"