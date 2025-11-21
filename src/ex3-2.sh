#!/bin/bash

echo "y = 1/2 * x^2 의 값을 계산"

read -p "첫번째 x값 입력: " x1
read -p "두번째 x값 입력: " x2

calculate_y() {
    x=$1
    result=$(echo "scale=4; 0.5 * ($x * $x)" | bc)
    echo "x = $x 일 때, y = $result"
}

echo -e "\n--- 계산 결과 ---"
calculate_y $x1
calculate_y $x2 