# Compiler

> ERICA 2025 컴파일러 수업 — COOL 언어 컴파일러 구현

---

## 프로젝트 개요

한양대학교 ERICA 2025년 컴파일러 수업에서 수행한 **COOL (Classroom Object-Oriented Language)** 컴파일러 구현 프로젝트입니다. Flex(Lexer)와 Bison(Parser)을 활용하여 COOL 언어의 어휘 분석기와 구문 분석기를 단계적으로 구현하였습니다.

## 기술 스택

| 분류 | 기술 |
|------|------|
| 언어 | C |
| 대상 언어 | COOL (Classroom Object-Oriented Language) |
| 어휘 분석 | Flex (Lex) |
| 구문 분석 | Bison (Yacc) |
| 빌드 | Makefile |
| 환경 | Linux |

## 프로젝트 구조

```
Compiler/
├── Project1/             # 프로젝트 1: 어휘 분석기 (Lexer)
│   ├── cool.skeleton.l   # Flex 규칙 파일
│   ├── Makefile           # 빌드 설정
│   ├── examples/          # 테스트 예제
│   ├── chk_examples/      # 검증용 예제
│   ├── docs/              # 참고 문서 (Flex 매뉴얼, 과제 명세)
│   └── sample*.cl         # COOL 샘플 코드
├── Project2/             # 프로젝트 2: 구문 분석기 (Parser)
│   ├── cool.y             # Bison 문법 파일
│   ├── cool.l             # Flex 규칙 파일
│   ├── node.c / node.h    # AST 노드 구조체
│   ├── Makefile            # 빌드 설정
│   ├── good.cl / bad.cl   # 정상/오류 테스트 케이스
│   └── examples/          # 테스트 예제
├── Lab1/                 # 실습: 기초 Lexer 학습
│   ├── num.skeleton.l     # 숫자 토큰 인식
│   └── wc.skeleton.l      # 단어 카운터
├── interpreter/          # COOL 인터프리터 (레퍼런스)
├── week1/                # 1주차 학습 자료
└── Test/                 # 테스트 파일
```

## 과제 내용

### Project 1 — 어휘 분석기 (Lexer)
Flex를 사용하여 COOL 언어의 토큰을 인식하는 어휘 분석기 구현:
- 키워드, 식별자(IDENTIFIER), 정수, 문자열 리터럴 인식
- 주석 처리 (`--` 한줄 주석, `(* *)` 블록 주석)
- 문자열(`""`) 내부 이스케이프 시퀀스 처리
- IDENTIFIER 정규식 패턴 수정 및 검증

### Project 2 — 구문 분석기 (Parser)
Bison을 사용하여 COOL 언어의 LR 파서 구현:
- COOL 문법 규칙에 따른 LR Parser Grammar 작성
- AST(Abstract Syntax Tree) 노드 구조체 설계 (`node.c`, `node.h`)
- 연산자 우선순위 및 결합성 처리
- Shift/Reduce, Reduce/Reduce 충돌 분석 및 해결
  - 8개 S/R 충돌: `LET ... IN expr` 뒤의 이항 연산자 처리
  - 1개 R/R 충돌: `optional_dispatch`와 `DOT` 토큰 해석

## 나의 역할 (커밋 로그 기반)

> 개인 프로젝트 — 전체 구현 100% 담당

- Flex 기반 COOL 언어 어휘 분석기 전체 구현
- IDENTIFIER 정규식 패턴 버그 수정 (#4)
- 주석 처리 및 문자열 처리 로직 완성
- Bison 기반 LR Parser Grammar 작성
- AST 노드 구조체 설계 및 구현
- S/R 및 R/R 충돌 원인 분석 (26 S/R, 12 R/R → 8 S/R, 1 R/R로 감소)
- 테스트 케이스(good.cl, bad.cl) 작성 및 검증

## 빌드 및 실행

```bash
# Project 1: Lexer
cd Project1
make
./cool_lexer sample.cl

# Project 2: Parser
cd Project2
make
./cool_parser good.cl
./cool_parser bad.cl
```
