#!/bin/bash

function show_status_menu() {
  echo -e "\n--- 리눅스 시스템 상태 확인 ---"
  echo "1) 사용자 정보"
  echo "2) CPU 또는 GPU 사용률"
  echo "3) 메모리 사용량"
  echo "4) 디스크 사용량"
  read -p "선택 (1-4): " choice
}

while true; do
  show_status_menu

  case $choice in
    1)
      echo -e "\n--- 1) 사용자 정보 ---"
      echo "현재 사용자: $(whoami)"
      echo "현재 로그인된 사용자 및 활동 정보:"
      w
      ;;
    2)
      echo -e "\n--- 2) CPU 또는 GPU 사용률 ---"
      if command -v nvidia-smi &> /dev/null; then
          echo "--- NVIDIA GPU 정보 ---"
          nvidia-smi | head -n 15 # 상위 15줄만 출력
      else
          echo "--- CPU 사용률 (top의 상위 5줄) ---"
          top -bn1 | head -n 5
      fi
      ;;
    3)
      echo -e "\n--- 3) 메모리 사용량 ---"
      free -h
      ;;
    4)
      echo -e "\n--- 4) 디스크 사용량 ---"
      echo "--- 파일 시스템 사용량 (전체) ---"
      df -h | head -n 5
      ;;
    *)
      echo "잘못된 입력입니다. 1에서 4 사이의 숫자를 입력하세요."
      continue
      ;;
  esac
done