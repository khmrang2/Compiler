/*
 * Copyright(c) 2020-2024 All rights reserved by Heekuck Oh.
 * 이 프로그램은 한양대학교 ERICA 컴퓨터학부 학생을 위한 교육용으로 제작되었다. 본 프로그램의 부분 또는 전체를 무단으로 복사하거나 배포할 수 없다.
 * 프로그램을 수정할 경우 날짜, 학과, 학번, 이름, 수정 내용을 기록한다.
 * 2020088113 컴퓨터학부 김현민 -> 프로젝트 #1 Lexcial Analysis 과제를 위해 Flex RE를 작성함.
 */

/*** Definition Section ***/

%option noinput nounput
%{
#include <stdio.h>
#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include "node.h"
#include "cool.tab.h" // cool.y로부터 생성된 토큰 정의 포함

int lineNo = 1;
extern char *yytext; // yytext는 flex가 자동으로 정의

%}

NEWLINE     (\r\n|\n)
WHITESPACE  [ \t\f\r\v]+
LOWER       [a-z]
UPPER       [A-Z]
DIGIT       [0-9]
DIGITS      {DIGIT}+
ALPHABET    ({LOWER}|{UPPER})
IDENTIFIER  {LOWER}({ALPHABET}|{DIGIT}|_)*
TYPENAME    {UPPER}({ALPHABET}|{DIGIT}|_)*

%x          comment string_read
%%

    int comment_caller = 0;
    int comment_depth = 0;


"(*"        {
                comment_caller = INITIAL;
                ++comment_depth;
                BEGIN(comment);
                //printf("[line:%d]주석 시작 : %s\n", lineNo, yytext);
            }

<comment>.*"(*"     {
                        /* 주석 내 주석은 앞의 문자를 .으로 처리하고 시작한다. */
                        ++comment_depth;
                        // printf("[line:%d]주석 안의 주석 시작\n", lineNo);
                    }
<comment>[^*\n]*            /* 주석 내 문자는 SKIP. */
<comment>"*"+[^)\n]*        /* 뒤에 ')'가 오지 않는 '*' 시퀀스 처리 */
<comment>{NEWLINE}          ++lineNo; /* skip : 주석 내 줄바꿈. %x 라..*/
<comment>{WHITESPACE}*"*)"  {
                                comment_depth--;
                                if(!comment_depth){
                                    BEGIN(comment_caller);
                                }   
                            }
"--".*          /* 한줄 주석 처리*/

["]     {
            // 문자열 처리 시작!
            yymore();
            BEGIN(string_read);
        }

<string_read>[^"\\\n]+      { yymore();} // 실제 \n과 를 제외한 모든 문자 받아들이기.
<string_read>\\.    {yymore();} // 이스케이프 문자 모두 버려. 
<string_read>\n     { // 개행문자는 띄어야지 ㅇㅇ
                        ++lineNo;
                        yymore();
                    }

<string_read>["]    { // 문자열 처리 끝!
                        BEGIN(INITIAL);
                        return STRING;
                    }
{WHITESPACE}        /*  SKIP    */
{NEWLINE}           { lineNo++; }
(?i:class)          { return CLASS; }
(?i:inherits)       { return INHERITS; }
(?i:if)             { return IF; }
(?i:then)           { return THEN; }
(?i:else)           { return ELSE; }
(?i:fi)             { return FI; }
(?i:while)          { return WHILE; }
(?i:loop)           { return LOOP; }
(?i:pool)           { return POOL; }
(?i:let)            { return LET; }
(?i:in)             { return IN; }
(?i:case)           { return CASE; }
(?i:of)             { return OF; }
(?i:esac)           { return ESAC; }
(?i:new)            { return NEW; }
(?i:isvoid)         { return ISVOID; }
(?i:not)            { return NOT; }
[t](?i:rue)         { return TRUE; }
[f](?i:alse)        { return FALSE; }
{DIGITS}            { return INTEGER; }
{IDENTIFIER}        { return ID; }
{TYPENAME}          { return TYPE;}
"("     { return LPAREN; }
")"     { return RPAREN; }
"{"     { return LBRACE; }
"}"     { return RBRACE; }
"<="    { return LTE; }
"<-"    { return ASSIGN; }
"<"     { return LT; }
"=>"    { return DARROW; }
"="     { return EQUAL; }
","     { return COMMA; }
";"     { return SEMICOLON; }
":"     { return COLON; }
"."     { return DOT; }
"+"     { return PLUS; }
"-"     { return MINUS; }
"*"     { return MUL; }
"/"     { return DIV; }
"~"     { return NEG; }
"@"     { return ATSIGN; }
.       { fprintf(stderr, "Invalid character %s in line %d\n", yytext, lineNo);
          exit(1);
        }
%%
