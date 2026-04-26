%{
#include <stdio.h>
#include <stdlib.h>
#include "symbol_table.h"

int yylex();
void yyerror(const char *s);

// Execution flag to handle simple 'if' block evaluation
int exec_flag = 1; 
%}

%union {
    int val;
    char* str;
}

/* Tokens mapped from Flex */
%token INT IF PRINT EQ NEQ GEQ LEQ
%token <str> ID
%token <val> NUM

/* Types for non-terminals returning values */
%type <val> expr condition

/* Operator Precedence and Associativity */
%left '+' '-'
%left '*' '/' '%'

%%
program:
    stmt_list { if (exec_flag) printf("\nParsing Successful\n"); }
    ;

stmt_list:
    stmt
    | stmt_list stmt
    ;

stmt:
    decl_stmt
    | assign_stmt
    | if_stmt
    | print_stmt
    | block_stmt
    ;

block_stmt:
    '{' stmt_list '}'
    ;

decl_stmt:
    INT ID ';' 
    { 
        if (exec_flag) declare_var($2); 
    }
    | INT ID '=' expr ';' 
    { 
        if (exec_flag) { 
            declare_var($2); 
            assign_var($2, $4); 
        } 
    }
    ;

assign_stmt:
    ID '=' expr ';' 
    { 
        if (exec_flag) assign_var($1, $3); 
    }
    ;

if_stmt:
    IF '(' condition ')' 
    { 
        // If condition is false, turn off execution for the upcoming block
        if (exec_flag && !$3) exec_flag = 0; 
    } 
    block_stmt 
    { 
        // Restore execution flag after block
        exec_flag = 1; 
    }
    ;

print_stmt:
    PRINT '(' expr ')' ';' 
    { 
        if (exec_flag) printf("Output: %d\n", $3); 
    }
    ;

condition:
    expr '>' expr   { $$ = ($1 > $3); }
    | expr '<' expr { $$ = ($1 < $3); }
    | expr EQ expr  { $$ = ($1 == $3); }
    | expr NEQ expr { $$ = ($1 != $3); }
    | expr GEQ expr { $$ = ($1 >= $3); }
    | expr LEQ expr { $$ = ($1 <= $3); }
    ;

expr:
    NUM               { $$ = $1; }
    | ID              { $$ = get_var($1); }
    | expr '+' expr   { $$ = $1 + $3; }
    | expr '-' expr   { $$ = $1 - $3; }
    | expr '*' expr   { $$ = $1 * $3; }
    | expr '/' expr   { 
        if ($3 == 0) { yyerror("Semantic Error: Division by zero"); exit(1); }
        $$ = $1 / $3; 
    }
    | expr '%' expr   { $$ = $1 % $3; }
    | '(' expr ')'    { $$ = $2; }
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Syntax Error: %s\n", s);
}

int main() {
    // Start the parser
    yyparse();
    // Print the final state of memory
    print_symbol_table();
    return 0;
}
