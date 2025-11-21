#!/bin/bash

echo "--- 환경변수 설정 확인 ---"
echo "MYENV 값: $MYENV"

echo -e "\n--- 환경변수 해제 ---"
unset MYENV
echo "MYENV 값 (해제 후): $MYENV"