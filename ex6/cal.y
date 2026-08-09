%{
#include <ctype.h>
#include <stdio.h>
#include <stdlib.h>

int yylex(void);
int yyerror(const char *s);
%}

%define api.value.type {double}

%token NUM

%left '+' '-'
%left '*' '/'
%right UMINUS

%%

statement
    : E '\n' {
        printf("Answer: %g\n", $1);
    }
    ;

E
    : E '+' E {
        $$ = $1 + $3;
    }
    | E '-' E {
        $$ = $1 - $3;
    }
    | E '*' E {
        $$ = $1 * $3;
    }
    | E '/' E {
        $$ = $1 / $3;
    }
    | '-' E %prec UMINUS {
        $$ = -$2;
    }
    | '(' E ')' {
        $$ = $2;
    }
    | NUM {
        $$ = $1;
    }
    ;

%%

int main()
{
    printf("Enter the expression:\n");
    yyparse();
    return 0;
}

int yyerror(const char *s)
{
    printf("Invalid expression: %s\n", s);
    return 0;
}