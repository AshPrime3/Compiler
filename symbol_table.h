#ifndef SYMBOL_TABLE_H
#define SYMBOL_TABLE_H

void declare_var(char* name);
void assign_var(char* name, int value);
int get_var(char* name);
void print_symbol_table();

#endif