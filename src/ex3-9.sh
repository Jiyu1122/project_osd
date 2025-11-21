#!/bin/bash

DB_FILE="DB.txt"

# DB 파일이 없으면 생성
if [ ! -f "$DB_FILE" ]; then
  touch "$DB_FILE"
  echo "데이터베이스 파일 [$DB_FILE]을 생성했습니다."
fi

function show_menu() {
  echo -e "\n--- 팀 DB 관리 시스템 ---"
  echo "1) 팀원 정보 추가"
  echo "2) 팀원과 한 일 기록"
  echo "3) 팀원 검색"
  echo "4) 수행 내용 검색"
  echo "5) 종료"
  read -p "선택 (1-5): " choice
}

function add_member() {
  read -p "이름: " name
  read -p "연락처: " contact
  echo "MEMBER|$name|$contact" >> "$DB_FILE"
  echo "팀원 정보가 추가되었습니다."
}

function add_task() {
  read -p "날짜 (YYYY-MM-DD 형식): " date
  read -p "팀원들과 토의한 일 (내용): " content
  echo "TASK|$date|$content" >> "$DB_FILE"
  echo "수행 내용이 기록되었습니다."
}

function search_member() {
  read -p "검색할 팀원 이름: " search_name
  echo -e "\n--- 검색 결과 (팀원 정보) ---"
  # MEMBER 레코드에서 이름 검색
  grep "MEMBER|$search_name" "$DB_FILE" || echo "검색 결과가 없습니다."
}

function search_task() {
  read -p "검색할 날짜 (YYYY-MM-DD 또는 일부): " search_date
  echo -e "\n--- 검색 결과 (날짜별 수행 내용) ---"
  # TASK 레코드에서 날짜 검색
  grep "TASK|$search_date" "$DB_FILE" || echo "검색 결과가 없습니다."
}

while true; do
  show_menu
  case $choice in
    1) add_member ;;
    2) add_task ;;
    3) search_member ;;
    4) search_task ;;
    5) echo "프로그램을 종료합니다."; break ;;
    *) echo "잘못된 입력입니다. 1에서 5 사이의 숫자를 입력하세요." ;;
  esac
done