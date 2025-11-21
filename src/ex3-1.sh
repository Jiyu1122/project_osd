#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "사용법: $0 <숫자1> <숫자2>"
    exit 1
fi

num1=$1
num2=$2

echo "입력된 두 숫자: $num1, $num2"

# 사칙연산
SUM=$(($num1 + $num2))
DIFF=$(($num1 - $num2))
PROD=$(($num1 * $num2))
QUOT=$(($num1 / $num2))

echo "덧셈: $SUM"
echo "뺄셈: $DIFF"
echo "곱셈: $PROD"
echo "나눗셈: $QUOT (정수)"