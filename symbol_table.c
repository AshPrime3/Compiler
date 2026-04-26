#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "symbol_table.h"

#define MAX_VARS 100

typedef struct {
    char name[50];
    int value;
    int is_declared;
} Symbol;

Symbol sym_table[MAX_VARS];
int sym_count = 0;

// Helper: Find index of a variable
int find_var(char* name) {
    for (int i = 0; i < sym_count; i++) {
        if (strcmp(sym_table[i].name, name) == 0) return i;
    }
    return -1;
}

// Semantic Rule: Declare variable
void declare_var(char* name) {
    if (find_var(name) != -1) {
        printf("Semantic Error: Variable '%s' is already declared.\n", name);
        exit(1);
    }
    strcpy(sym_table[sym_count].name, name);
    sym_table[sym_count].is_declared = 1;
    sym_table[sym_count].value = 0; // Default initialization
    sym_count++;
}

// Semantic Rule: Assign value to variable
void assign_var(char* name, int value) {
    int idx = find_var(name);
    if (idx == -1) {
        printf("Semantic Error: Variable '%s' undeclared before assignment.\n", name);
        exit(1);
    }
    sym_table[idx].value = value;
}

// Semantic Rule: Get value of variable
int get_var(char* name) {
    int idx = find_var(name);
    if (idx == -1) {
        printf("Semantic Error: Variable '%s' undeclared before use.\n", name);
        exit(1);
    }
    return sym_table[idx].value;
}

// Output final state
void print_symbol_table() {
    printf("\nSymbol Table:\n");
    for (int i = 0; i < sym_count; i++) {
        printf("%s = %d\n", sym_table[i].name, sym_table[i].value);
    }
}