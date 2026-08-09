%{
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include <ctype.h>

int yylex(void);
int yyerror(const char *s);

int isNumber(const char *s)
{
    int i;

    if (s == NULL || s[0] == '\0')
        return 0;

    for (i = 0; s[i] != '\0'; i++)
    {
        if (!isdigit((unsigned char)s[i]))
            return 0;
    }

    return 1;
}
%}

%union {
    char *str;
}

%token <str> ID NUM
%type <str> expr

%left '+' '-'
%left '*' '/'

%%

stmt_list
    : stmt_list stmt
    | stmt
    ;

stmt
    : ID '=' expr ';'
    {
        printf("%s = %s\n", $1, $3);
    }
    ;

expr
    : NUM
    {
        $$ = $1;
    }

    | ID
    {
        $$ = $1;
    }

    | expr '+' expr
    {
        if (isNumber($1) && isNumber($3))
        {
            char buf[40];

            sprintf(buf, "%d", atoi($1) + atoi($3));
            $$ = strdup(buf);

            printf("// Constant Folding: %s + %s -> %s\n",
                   $1, $3, $$);
        }
        else if (strcmp($3, "0") == 0)
        {
            $$ = $1;

            printf("// Algebraic Simplification: x + 0 -> x\n");
        }
        else if (strcmp($1, "0") == 0)
        {
            $$ = $3;

            printf("// Algebraic Simplification: 0 + x -> x\n");
        }
        else
        {
            char buf[80];

            sprintf(buf, "%s + %s", $1, $3);
            $$ = strdup(buf);
        }
    }

    | expr '-' expr
    {
        if (isNumber($1) && isNumber($3))
        {
            char buf[40];

            sprintf(buf, "%d", atoi($1) - atoi($3));
            $$ = strdup(buf);

            printf("// Constant Folding: %s - %s -> %s\n",
                   $1, $3, $$);
        }
        else if (strcmp($3, "0") == 0)
        {
            $$ = $1;

            printf("// Algebraic Simplification: x - 0 -> x\n");
        }
        else
        {
            char buf[80];

            sprintf(buf, "%s - %s", $1, $3);
            $$ = strdup(buf);
        }
    }

    | expr '*' expr
    {
        if (isNumber($1) && isNumber($3))
        {
            char buf[40];

            sprintf(buf, "%d", atoi($1) * atoi($3));
            $$ = strdup(buf);

            printf("// Constant Folding: %s * %s -> %s\n",
                   $1, $3, $$);
        }
        else if (strcmp($3, "1") == 0)
        {
            $$ = $1;

            printf("// Algebraic Simplification: x * 1 -> x\n");
        }
        else if (strcmp($3, "2") == 0)
        {
            char buf[80];

            sprintf(buf, "%s + %s", $1, $1);
            $$ = strdup(buf);

            printf("// Strength Reduction: x * 2 -> x + x\n");
        }
        else
        {
            char buf[80];

            sprintf(buf, "%s * %s", $1, $3);
            $$ = strdup(buf);
        }
    }

    | expr '/' expr
    {
        if (isNumber($1) && isNumber($3))
        {
            if (atoi($3) == 0)
            {
                printf("// Error: Division by zero\n");
                $$ = strdup("0");
            }
            else
            {
                char buf[40];

                sprintf(buf, "%d", atoi($1) / atoi($3));
                $$ = strdup(buf);

                printf("// Constant Folding: %s / %s -> %s\n",
                       $1, $3, $$);
            }
        }
        else if (strcmp($3, "1") == 0)
        {
            $$ = $1;

            printf("// Algebraic Simplification: x / 1 -> x\n");
        }
        else
        {
            char buf[80];

            sprintf(buf, "%s / %s", $1, $3);
            $$ = strdup(buf);
        }
    }
    ;

%%

int main()
{
    printf("Enter Three Address Code statements (end with Ctrl+Z):\n");
    yyparse();
    return 0;
}

int yyerror(const char *s)
{
    printf("Syntax Error: %s\n", s);
    return 0;
}