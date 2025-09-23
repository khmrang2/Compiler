#
# Copyright 2020-2024. Heekuck Oh, all rights reserved
# 이 파일은 한양대학교 ERICA 컴퓨터학부 재학생을 위해 만들었다.
#
CC = gcc
CFLAGS = -Wall -O3
CLIBS = -ll
#
OS := $(shell uname -s)
ifeq ($(OS), Linux)
#	CLIBS +=
endif
ifeq ($(OS), Darwin)
	CLIBS += -mmacosx-version-min=13.3
endif

all: lex.yy.o
	$(CC) -o cool_lexer lex.yy.o $(CLIBS)

lex.yy.o: cool.skeleton.l cool.tab.h
	flex cool.skeleton.l
	$(CC) $(CFLAGS) -c lex.yy.c

clean:
	rm -rf *.o
	rm -rf cool_lexer
	rm -rf lex.yy.c

# 파일 변수 (원하면 make 호출 시 덮어쓰기 가능)
# flex 입력 .l
LEXSRC      ?= cool.skeleton.l
# 생성 바이너리
OUTFILENAME ?= cool_lexer
# 테스트 입력 파일
INPUT       ?= sample.cl
# 실행 결과 저장 파일
OUTTXT      ?= text.out
# 정답 파일
EXPECT      ?= sample.cl.out

.PHONY: flex test clean

# .l 파일 수정하면 flex → 컴파일
# @test -f "$(LEXSRC)" || { echo "없음: $(LEXSRC)"; exit 2; }
flex:
	@test -f "$(FILE)" || { echo "입력한 파일이 없음 ㅇㅇ"; exit 2; }
	flex "$(FILE)"
	$(CC) $(CFLAGS) -c lex.yy.c
	$(CC) -o cool_lexer lex.yy.o $(CLIBS)

# 실행 결과를 파일로 저장 후 비교
test: $(OUTFILENAME)
	@test -f "$(INPUT)"  || { echo "입력 파일 없음: $(INPUT)"; exit 2; }
	@test -f "$(EXPECT)" || { echo "정답 파일 없음: $(EXPECT)"; exit 2; }
	@./"$(OUTFILENAME)" "$(INPUT)" > "$(OUTTXT)" 2>&1
	@if diff -u "$(EXPECT)" "$(OUTTXT)" >/dev/null; then \
		echo "잘했어요"; \
	else \
		echo "못했어요"; \
		echo "=== diff (EXPECTED vs ACTUAL) ==="; \
		diff -u "$(EXPECT)" "$(OUTTXT)" || true; \
		exit 1; \
	fi

# 바이너리가 없으면 먼저 빌드
$(OUTFILENAME): lex.yy.c
	$(CC) -o "$(OUTFILENAME)" lex.yy.c $(CLIBS)

lex.yy.c: $(LEXSRC)
	flex -o $@ $<
