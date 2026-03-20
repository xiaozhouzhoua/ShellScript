#!/bin/sh
echo "Hello, World!"

echo `date +%Y-%m-%d-%H-%M-%S`

# 简单的 Bash 调试示例脚本
# 可以在每一行设置断点，逐步调试

name="世界"
greeting="你好, ${name}!"

echo "$greeting"

# 循环示例 - 可以在循环体内设断点观察变量变化
for i in {1..5}; do
  result=$((i * i))
  echo "第 ${i} 次循环: ${i} x ${i} = ${result}"
done

# 函数示例 - 可以单步进入函数内部
add() {
  local a=$1
  local b=$2
  local sum=$((a + b))
  echo "${a} + ${b} = ${sum}"
  return $sum
}

add 10 20
add 99 1

echo "脚本执行完毕"