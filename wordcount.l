%{
    #include <stdio.h>
    int number_count=0;
    int word_count=0;
    int keyword_count=0;
%}

%%
(if|else|for|while|do|break|continue|switch|case|default|int|float|double|void) {
    printf("%s is a keyword.\n", yytext);
    keyword_count++;
}

[0-9]+ {printf("%s this is a number.\n",yytext); number_count++;}
[a-zA-Z0-9]+ {printf("%s this is a word.\n",yytext); word_count++;}
[ \t\n]+ ;
%%

int main(void)
{
    printf("Enter the text to be analyzed:\n");
    yylex();
    printf("No. of keyword =%d\n",keyword_count);
    printf("No. of word =%d\n",word_count);
    printf("No. of number =%d\n",number_count);
    return 0;
}
int yywrap(){
    return 1;
}