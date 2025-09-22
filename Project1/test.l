%option noinput nounput
%{
#include <stdio.h>
int num_lines = 0, num_char = 0;
%}

%%
\n  {++num_lines; ++num_char; printf("%d new line has passed!\n", num_lines);}
.   {++num_char; printf("%d of char has input.\n", num_char);};
%%

int yywrap(){}
int main(){
    yylex();
    printf("# of lines : %d\n# of num_char : %d\n", num_lines, num_char);
    return 0;
}