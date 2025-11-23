/*
 * Copyright(c) 2020-2024 All rights reserved by Heekuck Oh.
 * 이 프로그램은 한양대학교 ERICA 컴퓨터학부 학생을 위한 교육용으로 제작되었다.
 * 한양대학교 ERICA 학생이 아닌 자는 이 프로그램을 수정하거나 배포할 수 없다.
 * 프로그램을 수정할 경우 날짜, 학과, 학번, 이름, 수정 내용을 기록한다.

안정적인 리스트구조
 list:
      element
    | list COMMA element
    ;
    2020088113 컴퓨터학부 김현민 수정중
 */
%{
#include <stdio.h>
#include <stdbool.h>
#include <stdlib.h>
#include "node.h"

// Forward declare the struct for Bison's %union parsing
struct node;
typedef struct node node_t; // node_t를 struct node의 typedef로 선언

#define YYDEBUG 1 // YYDEBUG 활성화

int yylex();
extern FILE* yyin;
extern int yylineno;
extern char *yytext;
extern int yydebug; // yydebug 선언
static int num_errors = 0;
static class_list_t *program; // This type was causing issues, now node.h is included
void yyerror(char const *s);
%}

%union{
    void *ptr;   // Generic pointer for AST nodes
    int ival;    // For INTEGER tokens (from cool.l)
    char *sval;  // For STRING, ID, TYPE tokens (from cool.l)
}
%token CLASS INHERITS IF THEN ELSE FI LET IN
%token WHILE LOOP POOL CASE OF ESAC // Removed DARROW
%token NEW ISVOID NOT // Removed ASSIGN, LTE
// 값 없이 심볼 자체로 사용되는 토큰들
%token LPAREN RPAREN LBRACE RBRACE // 괄호류
%token EQUAL LTE LT DARROW ASSIGN // 비교/할당 연산자
%token COMMA SEMICOLON COLON DOT  // 구분자
%token PLUS MINUS MUL DIV NEG ATSIGN // 산술/단항 연산자
%token TRUE FALSE // 불리언 리터럴 (값이 없는 토큰으로 정의)

%token <sval> STRING TYPE ID // 문자열 값을 가지는 토큰: STRING, TYPE, ID는 char*sval에 저장
%token <ival> INTEGER      // 정수 값을 가지는 토큰: INTEGER는 intival에 저장

/* 0. 연산자 우선순위 선언: 낮은 우선순위부터 높은 우선순위 순서대로 작성 */

/* 가장 낮은 우선순위: 비교 연산자 */
%right ASSIGN          /* 가장 낮음 */
%right NOT
%nonassoc LT LTE EQUAL
%left PLUS MINUS
%left MUL DIV
%right ISVOID
%right NEG             /* 가장 높음 (이 그룹 안에서) */



%start program

%%
/* 일단 1개 이상의 클래스로 구성됨.*/
program: class_list;

/* left 재귀로.. */
class_list:
    class
    | class_list class;

class:
    CLASS TYPE LBRACE feature_list RBRACE SEMICOLON
    | CLASS TYPE INHERITS TYPE LBRACE feature_list RBRACE SEMICOLON;

feature_list:
    feature_list feature
    | %empty;

feature:
    ID LPAREN parameter_list RPAREN COLON TYPE LBRACE expr RBRACE SEMICOLON /* method grammar 정의 */
    | ID COLON TYPE optional_difinition SEMICOLON;   /* attribute grammar 정의 */

parameter_list:
    parameter
    | parameter_list COMMA parameter
    | %empty;

parameter:
    ID COLON TYPE

optional_difinition:
    ASSIGN expr
    | %empty;

optional_dispatch:
    ATSIGN TYPE
    | %empty;

let_list:
    let_binding
    | let_list COMMA let_binding;

let_binding:
    ID COLON TYPE optional_difinition

case_list:
    case_branch
    | case_list case_branch;

case_branch:
    ID COLON TYPE DARROW expr SEMICOLON;

block_expr_list: 
    block_expr
    | block_expr_list block_expr;

block_expr: 
    expr SEMICOLON;

arg_list:
    arg
    | arg_list COMMA arg
    | %empty;

arg:
    expr;

expr:
    ID ASSIGN expr
    | expr optional_dispatch DOT ID LPAREN arg_list RPAREN
    | ID LPAREN arg_list RPAREN
    | IF expr THEN expr ELSE expr FI
    | WHILE expr LOOP expr POOL
    | LBRACE block_expr_list RBRACE
    | LET let_list IN expr
    | CASE expr OF case_list ESAC
    | NEW TYPE
    | ISVOID expr
    | expr PLUS expr
    | expr MINUS expr
    | expr MUL expr
    | expr DIV expr
    | NEG expr %prec NEG
    | expr LT expr 
    | expr LTE expr
    | expr EQUAL expr
    | NOT expr %prec NOT
    | LPAREN expr RPAREN
    | ID
    | INTEGER
    | STRING
    | TRUE
    | FALSE;
%%
/* C 코드 */
void yyerror(char const *s)
{
    /*
     * 오류의 개수를 누적한다.
     */
    ++num_errors;
    /*
     * 문법 오류가 발생한 줄번호와 관련된 토큰을 출력한다.
     */
    if (yychar > 0)
        printf("%s in line %d at \"%s\"\n", s, yylineno, yytext);
    else
        printf("%s in line %d (unexpected EOF)\n", s, yylineno);
}

int main(int argc, char *argv[])
{
    /*
     * 스캔할 COOL 파일을 연다. 파일명이 없으면 표준입력이 사용된다.
     */
    if (argc > 1)
        if (!(yyin = fopen(argv[1],"r"))) {
            printf("\"%s\"는 잘못된 파일 경로입니다.\n", argv[1]);
            exit(1);
        }
    /*
     * 구문분석을 위해 수행한다.
     */
    //yydebug = 1; // 디버그 출력을 활성화합니다.
    yyparse();
    /*
     * 오류의 개수를 출력한다.
     */
    if (num_errors > 0)
         printf("%d error(s) found\n", num_errors);
    else
         show_class_list(program);
    
    return 0;
}
