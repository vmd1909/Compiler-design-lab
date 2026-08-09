%{
#include <stdio.h>
#include "art_expr.tab.h"
%}

%%

[a-zA-Z][0-9a-zA-Z]*    { return ID; }

[0-9]+                  { return DIG; }

[ \t]+                  { /* Ignore whitespace */ }

.                       { return yytext[0]; }

\n                      { return 0; }

%%
int yywrap()
{
    return 1;
}