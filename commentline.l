/*** Definition section ***/

%{
    #include <stdio.h>
    #include<string.h>
    int cnt=0;
%}

%%
"/*"([^*]|\*+[^*/])*"*/" {
    cnt++;
    for(int i=0; yytext[i]!='\0'; i++){
        if(yytext[i]=='\n') cnt++;
    }
}

"//".* {
    cnt++;
}

.
%%

/*** C Code section ***/
int main(void)
{
    yylex();
    printf("%d",cnt);
    return 0;
}
int yywrap(){
    return 1;
}