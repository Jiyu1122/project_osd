#!/bin/bash

# 인자: 실행할 명령어의 옵션 (-l, -a, -al 등)
run_linux_command() {
  # 명령어: ls
  COMMAND="ls"
  OPTIONS="$*" # 함수에 전달된 모든 인자

  echo "실행할 명령어: $COMMAND $OPTIONS"

  # eval을 사용하여 명령어와 옵션을 조합하여 실행
  # (주의: eval은 보안에 취약할 수 있으므로 신뢰할 수 있는 입력에만 사용해야 합니다.)
  eval "$COMMAND $OPTIONS"
}

echo "--- 현재 디렉토리 파일 목록 (옵션 없음) ---"
run_linux_command

echo -e "\n--- 현재 디렉토리 파일 목록 (-l 옵션) ---"
run_linux_command -l

echo -e "\n--- 현재 디렉토리 파일 목록 (-al 옵션) ---"
run_linux_command -al

echo -e "\n--- 외부에서 전달된 인자를 옵션으로 사용 (\$@) ---"
echo "외부 인자: $@"
run_linux_command "$@" # 스크립트 실행 시 전달된 인자를 함수에 전달