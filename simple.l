%{
#include <stdio.h>
#include <string.h>

int compound = 0;   // flag to check if conjunction exists
%}

%%
and|or|but|because|although|since|if|when   { compound = 1; }
[a-zA-Z0-9,.!?]+    ;                       
[ \t\n]+   ;                                
. ;
%%

int main() {
    printf("Enter a statement:\n");
    yylex();

    if (compound)
        printf("The statement is a Compound statement.\n");
    else
        printf("The statement is a Simple statement.\n");

    return 0;
}

int yywrap() {
    return 1;
}