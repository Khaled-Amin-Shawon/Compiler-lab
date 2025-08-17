%{
    #include <stdio.h>
    int c=0;
    int w=0;
    int s=0;
    int l=0;
%}

%%
[a-zA-Z0-9]+ {w++; c+=yyleng;}
[ \t]+ {s++;}
\n {l++;}
. ;
%%

int main(void)
{
    yylex();
    printf("Character =%d\nWord = %d\nSpace =%d\nline = %d",c,w,s,l);
    return 0;
}
int yywrap(){
    return 1;
}