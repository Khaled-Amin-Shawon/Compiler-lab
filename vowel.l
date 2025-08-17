%{
    #include <stdio.h>
    int count1=0;
    int count2=0;
%}

%%
[aeiouAEIOU] {count1++;}
[^aeiouAEIOU] {count2++;}
[ \t\n]+
%%

int main(void)
{
    yylex();
    printf("No. of Vowel %d\nNo.of consonant %d\n",count1,count2);
    return 0;
}
int yywrap(){
    return 1;
}