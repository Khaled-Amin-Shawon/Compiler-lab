/*** Definition section ***/
%option noyywrap
%{
    #include <stdio.h>
    int count=0;
%}

%%
[A-Z]+ {printf("%s is a capital word\n",yytext);count++;}
[a-zA-Z]+ ;
[0-9]+ ;
[ \t\n]+ ;
%%

/*** C Code section ***/
int main(void)
{
    yylex();
    printf("No. of capital word %d",count);
    return 0;
}