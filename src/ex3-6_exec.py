#!/usr/bin/env python3
import sys

print("--- [Python 실행파일] 시작 ---")

args = sys.argv[1:]

if len(args) < 2:
    print("경고: 최소 2개 이상의 인자가 필요합니다.")

print("입력된 인자:", " ".join(args))

print("--- [Python 실행파일] 끝 ---")