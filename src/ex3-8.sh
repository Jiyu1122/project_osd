#!/bin/bash

DB_FOLDER="DB"
TRAIN_FOLDER="train"
ARCHIVE_FILE="db_files.tar.gz"


if [ ! -d "$DB_FOLDER" ]; then
  echo "[$DB_FOLDER] 폴더가 없습니다. 생성합니다."
  mkdir "$DB_FOLDER"
else
  echo "[$DB_FOLDER] 폴더가 이미 존재합니다."
fi


cd "$DB_FOLDER"

echo "[$DB_FOLDER] 폴더 내에 파일 5개를 생성합니다."
for i in {1..5}; do
  FILE_NAME="data_file_$i.txt"
  echo "파일 내용 $i" > "$FILE_NAME"
  echo "파일 생성: $FILE_NAME"
done

echo "생성된 파일 5개를 압축합니다."
# tar 명령어로 압축 --- c(create), z(gzip), f(file)
tar -czf "../$ARCHIVE_FILE" *.txt

cd .. 
echo "압축 파일 생성 완료: $ARCHIVE_FILE"


if [ ! -d "$TRAIN_FOLDER" ]; then
  echo "[$TRAIN_FOLDER] 폴더를 생성합니다."
  mkdir "$TRAIN_FOLDER"
else
  echo "[$TRAIN_FOLDER] 폴더가 이미 존재합니다."
fi


echo "[$DB_FOLDER]의 파일 5개를 [$TRAIN_FOLDER]에 링크합니다."
for i in {1..5}; do
  ORIG_FILE="$DB_FOLDER/data_file_$i.txt"
  LINK_NAME="$TRAIN_FOLDER/link_file_$i.txt"

  # ln -s (심볼릭 링크)
  ln -s "../$ORIG_FILE" "$LINK_NAME"
  echo "링크 생성: $LINK_NAME -> $ORIG_FILE"
done

echo -e "\n--- 결과 확인 ---"
echo "DB 폴더 내용:"
ls -l "$DB_FOLDER"
echo "train 폴더 내용 (링크):"
ls -l "$TRAIN_FOLDER"