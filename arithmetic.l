%{
#include <stdio.h>
#include <string.h>
int valid = 1;
%}

%%
[0-9]+              { printf("Number: %s\n", yytext); }
[a-zA-Z][a-zA-Z0-9]* { printf("Identifier: %s\n", yytext); }
[\+\-\*/\%=]        { printf("Operator: %s\n", yytext); }
[\+\-\*/\%=]+       { printf("Invalid symbol: %s\n", yytext); valid = 0; }
[()] { printf("Parenthesis: %s\n", yytext); }
[ \t\n]            ;
.                   { printf("Invalid symbol: %s\n", yytext); valid = 0; }
%%

int main() {
    printf("Enter an arithmetic expression:\n");
    yylex();

    if (valid)
        printf("\nValid Arithmetic Expression\n");
    else
        printf("\nInvalid Arithmetic Expression\n");

    return 0;
}

int yywrap() {
    return 1;
}