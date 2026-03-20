#!/bin/zsh
export PATH="/usr/bin:/bin:/usr/sbin:/sbin:$PATH"

# ============================================================
# zsh 简单示例脚本 —— 展示 zsh 常用特性
# ============================================================

# ── 1. 变量与字符串 ─────────────────────────────────────────
name="zsh"
version=5

echo "Shell: $name, 版本 >= $version"

str="Hello, World!"
echo "长度: ${#str}"           # 字符串长度
echo "大写: ${str:u}"          # 转大写（zsh 特有）
echo "小写: ${str:l}"          # 转小写（zsh 特有）
echo "截取: ${str:0:5}"        # 截取前5个字符
echo "替换: ${str/World/zsh}"  # 替换第一个匹配

# ── 2. 数组（zsh 数组下标从 1 开始）───────────────────────
fruits=(apple banana cherry grape)

echo "\n--- 数组 ---"
echo "全部元素: ${fruits[@]}"
echo "第2个: ${fruits[2]}"
echo "数组长度: ${#fruits}"
echo "切片[2,3]: ${fruits[2,3]}"

# 追加元素
fruits+=(mango)
echo "追加后: ${fruits[@]}"

# 遍历数组
for fruit in "${fruits[@]}"; do
  echo "  水果: $fruit"
done

# ── 3. 关联数组（哈希表）────────────────────────────────────
echo "\n--- 关联数组 ---"
typeset -A colors
colors=(red "#FF0000" green "#00FF00" blue "#0000FF")

echo "red  = ${colors[red]}"
echo "green= ${colors[green]}"
echo "所有键: ${(k)colors}"
echo "所有值: ${(v)colors}"

# ── 4. 条件判断 ──────────────────────────────────────────────
echo "\n--- 条件判断 ---"
num=42

if (( num > 100 )); then
  echo "$num 大于 100"
elif (( num > 10 )); then
  echo "$num 在 10 到 100 之间"
else
  echo "$num 不大于 10"
fi

# 文件检测
if [[ -f "$0" ]]; then
  echo "当前脚本文件存在: $0"
fi

# ── 5. 循环 ──────────────────────────────────────────────────
echo "\n--- 循环 ---"

# C 风格 for 循环
for (( i = 1; i <= 3; i++ )); do
  echo "  for 循环 i=$i"
done

# while 循环
count=3
while (( count > 0 )); do
  echo "  倒计时: $count"
  (( count-- ))
done

# 范围循环（zsh 特有 {start..end..step}）
echo "偶数: "{2..10..2}

# ── 6. 函数 ──────────────────────────────────────────────────
echo "\n--- 函数 ---"

greet() {
  local who=${1:-"陌生人"}   # 带默认值的参数
  echo "你好, $who!"
}

add() {
  local -i result=$(( $1 + $2 ))
  echo "$1 + $2 = $result"
  return $result
}

greet "zsh 用户"
greet
add 15 27

# ── 7. 算术运算 ──────────────────────────────────────────────
echo "\n--- 算术 ---"
(( a = 10, b = 3 ))
echo "加: $((a + b))"
echo "减: $((a - b))"
echo "乘: $((a * b))"
echo "除: $((a / b))"
echo "取余: $((a % b))"
echo "幂: $((a ** b))"  # zsh 支持幂运算

# ── 8. 参数扩展（zsh 强项）──────────────────────────────────
echo "\n--- 参数扩展 ---"
path="/usr/local/bin/zsh"
echo "文件名: ${path:t}"       # 取尾部（文件名）
echo "目录名: ${path:h}"       # 取头部（目录）
echo "扩展名: ${path:e}"       # 取扩展名（无则空）
echo "去扩展: ${path:r}"       # 去掉扩展名

# ── 9. 命令替换 ──────────────────────────────────────────────
echo "\n--- 命令替换 ---"
today=$(/bin/date +%Y-%m-%d)
echo "今天是: $today"

files_count=$(ls -1 "$(/usr/bin/dirname $0)" 2>/dev/null | /usr/bin/wc -l | /usr/bin/tr -d ' ')
echo "同目录文件数: $files_count"

echo "\n脚本执行完毕"
