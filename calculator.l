%{
#include <stdio.h>
#include <stdlib.h>

int num1 = 0, num2 = 0;
char op = 0;
%}

%%

[0-9]+   {
            if(num1 == 0)
                num1 = atoi(yytext);
            else
                num2 = atoi(yytext);
         }

[+\-*/%]  { op = yytext[0]; }

\n       {
            switch(op) {
                case '+': printf("= %d\n", num1 + num2); break;
                case '-': printf("= %d\n", num1 - num2); break;
                case '*': printf("= %d\n", num1 * num2); break;
                case '%': 
                    if(num2==0){
                        printf("Wrong input");break;
                    }else
                    {
                        printf("=%d\n",num1%num2);break;
                    }
                case '/':
                          if(num2 == 0)
                              printf("Error: Division by zero\n");
                          else
                              printf("= %d\n", num1 / num2);
                          break;
                default:  printf("Invalid expression\n");
            }
            num1 = num2 = 0; op = 0;   // reset for next input
         }

[ \t]    ;   /* ignore spaces */

.        { printf("Invalid character: %s\n", yytext); }

%%

int main() {
    printf("Enter expression (e.g. 12+5):\n");
    yylex();
    return 0;
}

int yywrap(){
    return 1;
}