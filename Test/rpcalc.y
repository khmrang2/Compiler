%{
#include <stdio.h>
#include <math.h>
int yylex(void);
void yyerror(char const* );
%}

%define api.value.type {double}
%token NUM

%%

input:
    %empty
    | input line 
;

line:
    '\n'
    | exp '\n'  { printf("%.10g\n", $1); }
;

exp:
    NUM
    | exp exp '+'   {$$ = $1 + $2;}
    | exp exp '-'   {$$ = $1 - $2;}
    | exp exp '*'   {$$ = $1 * $2;}
    | exp exp '/'   {$$ = $1 / $2;}
    ;     
%%

#include <ctype.h>
#include <stdlib.h>

/* Called by yyparse on error. */
void yyerror (char const *s){
    fprintf (stderr, "%s\n", s);
}

int yylex (void){
    int c = getchar();
    
    /* Skip white space. */
    while (c == ' ' || c == '\t')
        c = getchar();

    /* Process numbers. */
    if (c == '.' || isdigit(c)){
        ungetc(c, stdin);
        if (scanf("%lf", &yylval) != 1)
            abort();
        return NUM;
    }else if(c == EOF)
        return YYEOF;
    else
        return c;
}

int main (void){
    return yyparse();
}

