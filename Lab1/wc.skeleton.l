/*
    WC를 만들어봐라.
    줄 수, 단어 수, 글자 수 출력하기.

 * Copyright(c) 2020-2025 All rights reserved by Heekuck Oh.
 * 이 프로그램은 한양대학교 ERICA 컴퓨터학부 학생을 위한 교육용으로 제작되었다.
 * flex에서 자주 사용되는 함수, 변수, 상수 학습하기
 * 함수: int yylex();
 * 변수: FILE *yyin; char *yytext;
 * 상수: YY_NULL
 */

%{
#include <stdio.h>
#include <string.h>
int lines = 0;
int words = 0;
int chars = 0;
%}

%%

[^ \t\f\r\v\n]+     {words++; chars += strlen(yytext);}
[\n]                {lines++; chars++;}
.                   {chars++;}

%%

int main(int argc, char* argv[]){
    /*
     * flex에서 자주 사용되는 함수, 변수, 상수 학습하기
     * 함수: int yylex();   <- 토큰의 식별값. return 우리 위에 쓴거, 호출될때마다 다음 token으로감. 
     * 변수: char *yytext;  <- 해당 yylex로 읽은 토큰 lexeme을 가짐.
     * 상수: YY_NULL        <- 뭐

     * wc < a.txt : 줄수, 단어, char개수를 봐주네 오옹
    */
    int token;

    // 1. 어휘분석할 파일 열기.
    //if(argv > 1)
    //    if(!(yyin = fopen(argv[1], "r"))){
    //        printf("ㅈ같은 파일을 넣어줬니?\n");
    //        return -1;
    //    }
    
    // 애는 따로 내가 그 토큰을 식별하는 과정중에 RETURN, 코드를 넣을게 없다보니
    // 걍 하는 느낌.
    yylex();
    printf("%d %d %d\n", lines, words, chars);
    return 0;
}
