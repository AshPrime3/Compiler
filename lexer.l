%{
#include "parser.tab.h"
#include <stdlib.h>
#include <string.h>
%}

/* Flex Options */
%option noyywrap

%%
"int"       { return INT; }
"if"        { return IF; }
"print"     { return PRINT; }

[a-zA-Z_][a-zA-Z0-9_]* { 
    yylval.str = strdup(yytext); 
    return ID; 
}

[0-9]+      { 
    yylval.val = atoi(yytext); 
    return NUM; 
}

"=="        { return EQ; }
"!="        { return NEQ; }
">="        { return GEQ; }
"<="        { return LEQ; }

[-+*/%=<>(){};] { return yytext[0]; }

[ \t\n]     { /* Ignore whitespace and newlines */ }

.           { printf("Lexical Error: Unrecognized character '%s'\n", yytext); exit(1); }
%%