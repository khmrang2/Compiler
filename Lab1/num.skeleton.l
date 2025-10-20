/*
 * Copyright(c) 2020-2025 All rights reserved by Heekuck Oh.
 * 이 프로그램은 한양대학교 ERICA 컴퓨터학부 학생을 위한 교육용으로 제작되었다.
 * 아래 정의한 패턴을 사용해서 숫자를 인식하는 어휘분석기를 작성한다.
 * EXP   [Ee][-+]?{DIGIT}+
 * FRAC  {DIGIT}+([.]{DIGIT}*)?|[.]{DIGIT}+
 *
 * flex에서 자주 사용되는 함수, 변수, 상수 학습하기
 * 함수: int yylex();
 * 변수: char *yytext;
 * 상수: YY_NULL
 */

%{
#include <stdio.h>
#include "./../Project1/cool.tab.h"
#define NUMBER 1000
#define AM 1001
#define STRONG 1002
#define NAN 1003
%}

DIGIT   [0-9]
EXP     (?i:e)[-+]?{DIGIT}+
FRAC    ({DIGIT}+([.]{DIGIT}*)?)|[.]{DIGIT}+

%%

["][^"]*["]   {return STRONG;}
{FRAC}?{EXP}?        {return NUMBER;}
(0?[0-9]|1[0-2]):(0[0-9]|[1-5][0-9])(AM|PM) {return AM;}
.|\n                {return NAN;}


%%

int main(void){
    /*
     * flex에서 자주 사용되는 함수, 변수, 상수 학습하기
     * 함수: int yylex();   <- 토큰의 식별값. return 우리 위에 쓴거, 호출될때마다 다음 token으로감. 
     * 변수: char *yytext;  <- 해당 yylex로 읽은 토큰 lexeme을 가짐.
     * 상수: YY_NULL        <- 뭐

     * wc < a.txt : 줄수, 단어, char개수를 봐주네 오옹
    */
    int token;

    // 1. 어휘분석할 파일 열기.
    
    // 2. 토큰을 식별하기.
    // 여기는 토큰마다 브레이킹을 걸어줘서 우리가 코드를 하나씩 넣은 느낌
    while((token = yylex()) != YY_NULL){
        if(token == NUMBER) 
            printf("[NUMBER] : %s\n", yytext);
        else if(token == NAN) 
            printf("[NAN] : %s\n", yytext);
        else if(token == AM)
            printf("[ing] : %s\n", yytext);
        else if(token == STRONG)
            printf("[STRING] : %s\n", yytext);
        else {
            printf("what is wrong with that input?\n");
            return -1;
        }
    }
    return 0;
}


