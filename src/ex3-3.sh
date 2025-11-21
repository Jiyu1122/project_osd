#!/bin/bash

declare -a scores
total_score=0

echo "과목 점수(0-100): (입력을 마치려면 'done')"

while true; do
  read -p "점수 입력: " input
  if [ "$input" == "done" ]; then
    if [ ${#scores[@]} -lt 2 ]; then
      echo "최소 2개 이상의 과목 점수를 입력해야 합니다."
      continue
    fi
    break
  fi

  # 입력값 검증 (0-100 정수)
  if [[ "$input" =~ ^[0-9]+$ ]] && [ "$input" -ge 0 ] && [ "$input" -le 100 ]; then
    scores+=($input)
    total_score=$(($total_score + $input))
  else
    echo "경고: 점수는 0에서 100 사이의 숫자로 입력해야 합니다."
  fi
done

num_subjects=${#scores[@]}

echo -e "\n--- 개별 과목 등급 ---"
for score in "${scores[@]}"; do
  if [ "$score" -ge 90 ]; then
    grade="A"
  else
    grade="B"
  fi
  echo "점수: $score, 등급: $grade"
done

# 평균 점수 계산
average=$(echo "scale=2; $total_score / $num_subjects" | bc)

# 평균 등급 변환 (90점 이상 A, 미만 B)
if (( $(echo "$average >= 90" | bc -l) )); then
  avg_grade="A"
else
  avg_grade="B"
fi

echo -e "\n--- 평균 정보 ---"
echo "총점: $total_score"
echo "과목 수: $num_subjects"
echo "평균 점수: $average"
echo "평균 등급: $avg_grade"