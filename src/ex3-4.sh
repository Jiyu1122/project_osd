#!/bin/bash

declare -a scores

function show_menu() {
  echo -e "\n--- 성적 관리 시스템 ---"
  echo "1) 과목 성적 추가"
  echo "2) 입력된 모든 점수 보기"
  echo "3) 평균 점수 확인"
  echo "4) 평균 등급 (GPA) 변환"
  echo "5) 종료"
  read -p "메뉴를 선택하세요 (1-5): " choice
}

function add_score() {
  read -p "추가할 과목 점수를 입력하세요 (0-100): " score
  if [[ "$score" =~ ^[0-9]+$ ]] && [ "$score" -ge 0 ] && [ "$score" -le 100 ]; then
    scores+=($score)
    echo "점수 $score 가 추가되었습니다."
  else
    echo "유효하지 않은 점수입니다."
  fi
}

function view_scores() {
  if [ ${#scores[@]} -eq 0 ]; then
    echo "입력된 점수가 없습니다."
  else
    echo -e "\n--- 모든 점수 ---"
    printf '%s\n' "${scores[@]}"
  fi
}

function calculate_average() {
  if [ ${#scores[@]} -eq 0 ]; then
    echo "계산할 점수가 없습니다."
    return
  fi

  total=0
  for score in "${scores[@]}"; do
    total=$(($total + $score))
  done

  # bc를 이용한 실수 평균 계산
  average=$(echo "scale=2; $total / ${#scores[@]}" | bc)
  echo "총 점수: $total"
  echo "과목 수: ${#scores[@]}"
  echo "평균 점수: $average"
}

function convert_gpa() {
  if [ ${#scores[@]} -eq 0 ]; then
    echo "변환할 점수가 없습니다."
    return
  fi

  calculate_average # 평균 점수를 먼저 계산

  if [ -z "$average" ]; then # calculate_average가 계산을 못했을 경우
    return
  fi

  # 90점 이상 A, 미만 B로 가정
  if (( $(echo "$average >= 90" | bc -l) )); then
    gpa="A"
  else
    gpa="B"
  fi
  echo "평균 등급 (GPA): $gpa"
}

while true; do
  show_menu
  case $choice in
    1) add_score ;;
    2) view_scores ;;
    3) calculate_average ;;
    4) convert_gpa ;;
    5) echo "프로그램을 종료합니다."; break ;;
    *) echo "잘못된 입력입니다. 1에서 5 사이의 숫자를 입력하세요." ;;
  esac
done