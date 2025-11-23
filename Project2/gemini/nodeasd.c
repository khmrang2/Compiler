/*
 * Copyright(c) 2020-2024 All rights reserved by Heekuck Oh.
 * 이 프로그램은 한양대학교 ERICA 컴퓨터학부 학생을 위한 교육용으로 제작되었다.
 * 한양대학교 ERICA 학생이 아닌 자는 이 프로그램을 수정하거나 배포할 수 없다.
 * 프로그램을 수정할 경우 날짜, 학과, 학번, 이름, 수정 내용을 기록한다.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "node.h"

// Helper function to create a generic node
node_t *create_node(node_type type, size_t size) {
    node_t *node = (node_t *)malloc(size);
    if (!node) {
        fprintf(stderr, "Memory allocation failed\n");
        exit(1);
    }
    memset(node, 0, size);
    node->type = type;
    return node;
}

node_t *create_program(node_t *classes) {
    program_node_t *node = (program_node_t*) create_node(PROGRAM_NODE, sizeof(program_node_t));
    node->classes = (class_list_node_t*) classes;
    return (node_t*) node;
}

node_t *create_class_list(node_t *class, node_t *next_class) {
    class_list_node_t *node = (class_list_node_t*) create_node(CLASS_LIST_NODE, sizeof(class_list_node_t));
    node->class = (class_node_t*)class;
    node->next = (class_list_node_t*)next_class;
    return (node_t*) node;
}

node_t *create_class(char *name, char *superclass, node_t *features) {
    class_node_t *node = (class_node_t*) create_node(CLASS_NODE, sizeof(class_node_t));
    node->name = name;
    node->superclass = superclass;
    node->features = (feature_list_node_t*) features;
    return (node_t*) node;
}

node_t *create_feature_list(node_t *feature, node_t *next_feature) {
    feature_list_node_t *node = (feature_list_node_t*) create_node(FEATURE_LIST_NODE, sizeof(feature_list_node_t));
    node->feature = (feature_node_t*)feature;
    node->next = (feature_list_node_t*)next_feature;
    return (node_t*) node;
}

node_t *create_feature_method(char *name, node_t *formals, char *return_type, node_t *body) {
    feature_node_t *node = (feature_node_t*) create_node(FEATURE_METHOD_NODE, sizeof(feature_node_t));
    node->name = name;
    node->formals = (formal_list_node_t*) formals;
    node->return_type = return_type;
    node->body = (expr_node_t*) body;
    return (node_t*) node;
}

node_t *create_feature_attr(char *name, char *attr_type, node_t *init) {
    feature_node_t *node = (feature_node_t*) create_node(FEATURE_ATTR_NODE, sizeof(feature_node_t));
    node->name = name;
    node->attr_type = attr_type;
    node->init = (expr_node_t*) init;
    return (node_t*) node;
}

node_t *create_formal_list(node_t *formal, node_t *next_formal) {
    formal_list_node_t *node = (formal_list_node_t*) create_node(FORMAL_LIST_NODE, sizeof(formal_list_node_t));
    node->formal = (formal_node_t*) formal;
    node->next = (formal_list_node_t*) next_formal;
    return (node_t*) node;
}

node_t *create_formal(char *name, char *param_type) {
    formal_node_t *node = (formal_node_t*) create_node(FORMAL_NODE, sizeof(formal_node_t));
    node->name = name;
    node->param_type = param_type;
    return (node_t*) node;
}

node_t *create_expr_list(node_t *expr, node_t *next_expr) {
    expr_node_t *node = (expr_node_t*) expr;
    node->next = (expr_node_t*) next_expr;
    return (node_t*) node;
}

node_t *create_case_branch(char *name, char* type, node_t *body){
    expr_node_t *node = (expr_node_t*) create_node(EXPR_CASE_NODE, sizeof(expr_node_t));
    node->name = name;
    node->type_name = type;
    node->body = (expr_node_t*)body;
    return (node_t*) node;
}

node_t *create_case_branch_list(node_t *branch, node_t *next_branch){
    expr_node_t *node = (expr_node_t*) branch;
    node->next = (expr_node_t*) next_branch;
    return (node_t*) node;
}

node_t *create_let_binding(char *name, char* type, node_t* init){
    expr_node_t *node = (expr_node_t*) create_node(EXPR_LET_NODE, sizeof(expr_node_t));
    node->name = name;
    node->type_name = type;
    node->init = (expr_node_t*)init;
    return (node_t*) node;
}

node_t *create_let_binding_list(node_t *binding, node_t *next_binding){
    expr_node_t *node = (expr_node_t*) binding;
    node->next = (expr_node_t*) next_binding;
    return (node_t*) node;
}

node_t *create_binary_expr(node_type type, node_t *lexpr, node_t *rexpr) {
    expr_node_t *node = (expr_node_t*) create_node(type, sizeof(expr_node_t));
    node->lexpr = (expr_node_t*)lexpr;
    node->rexpr = (expr_node_t*)rexpr;
    return (node_t*) node;
}

node_t *create_unary_expr(node_type type, node_t *expr) {
    expr_node_t *node = (expr_node_t*) create_node(type, sizeof(expr_node_t));
    node->expr = (expr_node_t*)expr;
    return (node_t*) node;
}

node_t *create_cond_expr(node_t *cond, node_t *then_expr, node_t *else_expr) {
    expr_node_t *node = (expr_node_t*) create_node(EXPR_COND_NODE, sizeof(expr_node_t));
    node->expr = (expr_node_t*) cond;
    node->lexpr = (expr_node_t*) then_expr;
    node->rexpr = (expr_node_t*) else_expr;
    return (node_t*) node;
}

node_t *create_loop_expr(node_t *cond, node_t *body) {
    expr_node_t *node = (expr_node_t*) create_node(EXPR_LOOP_NODE, sizeof(expr_node_t));
    node->expr = (expr_node_t*) cond;
    node->body = (expr_node_t*) body;
    return (node_t*) node;
}

node_t *create_let_expr(node_t *bindings, node_t *body) {
    expr_node_t *node = (expr_node_t*) create_node(EXPR_LET_NODE, sizeof(expr_node_t));
    node->let_bindings = bindings;
    node->body = (expr_node_t*) body;
    return (node_t*) node;
}

node_t *create_case_expr(node_t *expr, node_t *branches) {
    expr_node_t *node = (expr_node_t*) create_node(EXPR_CASE_NODE, sizeof(expr_node_t));
    node->expr = (expr_node_t*) expr;
    node->branches = branches;
    return (node_t*) node;
}

node_t *create_dispatch_expr(node_t *expr, char *type, char* method, node_t *args) {
    expr_node_t *node = (expr_node_t*) create_node(type ? EXPR_STATIC_DISPATCH_NODE : EXPR_DISPATCH_NODE, sizeof(expr_node_t));
    node->expr = (expr_node_t*) expr;
    node->type_name = type;
    node->name = method;
    node->args = args;
    return (node_t*) node;
}

node_t *create_method_call_expr(char *name, node_t *args) {
    expr_node_t *node = (expr_node_t*) create_node(EXPR_METHOD_CALL_NODE, sizeof(expr_node_t));
    node->name = name;
    node->args = args;
    return (node_t*) node;
}


node_t *create_new_expr(char *type) {
    expr_node_t *node = (expr_node_t*) create_node(EXPR_NEW_NODE, sizeof(expr_node_t));
    node->type_name = type;
    return (node_t*) node;
}

node_t *create_assign_expr(char *name, node_t *expr) {
    expr_node_t *node = (expr_node_t*) create_node(EXPR_ASSIGN_NODE, sizeof(expr_node_t));
    node->name = name;
    node->expr = (expr_node_t*)expr;
    return (node_t*) node;
}

node_t *create_block_expr(node_t *expr_list) {
    expr_node_t *node = (expr_node_t*) create_node(EXPR_BLOCK_NODE, sizeof(expr_node_t));
    node->expr = (expr_node_t*) expr_list;
    return (node_t*) node;
}

node_t *create_simple_expr(node_type type, char *name) {
    expr_node_t *node = (expr_node_t*) create_node(type, sizeof(expr_node_t));
    switch(type) {
        case EXPR_IDENT_NODE: node->name = name; break;
        case EXPR_STRING_NODE: node->string_val = name; break;
        case EXPR_INT_NODE: node->int_val = atoi(name); break;
        case EXPR_BOOL_NODE: node->bool_val = (strcmp(name, "true") == 0); break;
        default: break;
    }
    return (node_t*) node;
}


// Recursive function to print the AST
void print_ast_recursive(node_t *node, int level) {
    if (node == NULL) {
        return;
    }

    // Indentation
    for (int i = 0; i < level; i++) printf("  ");

    switch(node->type) {
        case PROGRAM_NODE:
            printf("Program\n");
            print_ast_recursive((node_t*)((program_node_t*)node)->classes, level + 1);
            break;
        case CLASS_LIST_NODE:
            print_ast_recursive((node_t*)((class_list_node_t*)node)->class, level);
            print_ast_recursive((node_t*)((class_list_node_t*)node)->next, level);
            break;
        case CLASS_NODE:
            printf("Class %s ", ((class_node_t*)node)->name);
            if (((class_node_t*)node)->superclass) {
                printf("inherits %s", ((class_node_t*)node)->superclass);
            }
            printf("\n");
            print_ast_recursive((node_t*)((class_node_t*)node)->features, level + 1);
            break;
        case FEATURE_LIST_NODE:
            print_ast_recursive((node_t*)((feature_list_node_t*)node)->feature, level);
            print_ast_recursive((node_t*)((feature_list_node_t*)node)->next, level);
            break;
        case FEATURE_METHOD_NODE:
            printf("Method: %s\n", ((feature_node_t*)node)->name);
            print_ast_recursive((node_t*)((feature_node_t*)node)->formals, level + 1);
            print_ast_recursive((node_t*)((feature_node_t*)node)->body, level + 1);
            break;
         case FEATURE_ATTR_NODE:
            printf("Attribute: %s\n", ((feature_node_t*)node)->name);
            print_ast_recursive((node_t*)((feature_node_t*)node)->init, level + 1);
            break;
        case FORMAL_LIST_NODE:
            print_ast_recursive((node_t*)((formal_list_node_t*)node)->formal, level);
            print_ast_recursive((node_t*)((formal_list_node_t*)node)->next, level);
            break;
        case FORMAL_NODE:
            printf("Formal: %s: %s\n", ((formal_node_t*)node)->name, ((formal_node_t*)node)->param_type);
            break;
        case EXPR_ASSIGN_NODE:
            printf("Assignment to %s\n", ((expr_node_t*)node)->name);
            print_ast_recursive((node_t*)((expr_node_t*)node)->expr, level + 1);
            break;
        case EXPR_STATIC_DISPATCH_NODE:
            printf("Static Dispatch\n");
            print_ast_recursive((node_t*)((expr_node_t*)node)->expr, level + 1);
            break;
        case EXPR_DISPATCH_NODE:
             printf("Dispatch\n");
             print_ast_recursive((node_t*)((expr_node_t*)node)->expr, level+1);
             break;
        case EXPR_COND_NODE:
            printf("If\n");
            print_ast_recursive((node_t*)((expr_node_t*)node)->expr, level + 1);
            print_ast_recursive((node_t*)((expr_node_t*)node)->lexpr, level + 1);
            print_ast_recursive((node_t*)((expr_node_t*)node)->rexpr, level + 1);
            break;
        case EXPR_LOOP_NODE:
            printf("While\n");
            print_ast_recursive((node_t*)((expr_node_t*)node)->expr, level + 1);
            print_ast_recursive((node_t*)((expr_node_t*)node)->body, level + 1);
            break;
        case EXPR_BLOCK_NODE:
            printf("Block\n");
            print_ast_recursive((node_t*)((expr_node_t*)node)->expr, level + 1);
            break;
        case EXPR_LET_NODE:
             printf("Let\n");
             print_ast_recursive((node_t*)((expr_node_t*)node)->let_bindings, level + 1);
             print_ast_recursive((node_t*)((expr_node_t*)node)->body, level + 1);
             break;
        case EXPR_CASE_NODE:
             printf("Case\n");
             print_ast_recursive((node_t*)((expr_node_t*)node)->expr, level + 1);
             print_ast_recursive((node_t*)((expr_node_t*)node)->branches, level + 1);
             break;
        case EXPR_NEW_NODE:
            printf("New %s\n", ((expr_node_t*)node)->type_name);
            break;
        case EXPR_ISVOID_NODE:
            printf("IsVoid\n");
            print_ast_recursive((node_t*)((expr_node_t*)node)->expr, level + 1);
            break;
        case EXPR_PLUS_NODE:
            printf("+ \n");
            print_ast_recursive((node_t*)((expr_node_t*)node)->lexpr, level + 1);
            print_ast_recursive((node_t*)((expr_node_t*)node)->rexpr, level + 1);
            break;
        case EXPR_MINUS_NODE:
            printf("-\\n");
            print_ast_recursive((node_t*)((expr_node_t*)node)->lexpr, level + 1);
            print_ast_recursive((node_t*)((expr_node_t*)node)->rexpr, level + 1);
            break;
        case EXPR_TIMES_NODE:
            printf("*\n");
            print_ast_recursive((node_t*)((expr_node_t*)node)->lexpr, level + 1);
            print_ast_recursive((node_t*)((expr_node_t*)node)->rexpr, level + 1);
            break;
        case EXPR_DIVIDE_NODE:
            printf("/\n");
            print_ast_recursive((node_t*)((expr_node_t*)node)->lexpr, level + 1);
            print_ast_recursive((node_t*)((expr_node_t*)node)->rexpr, level + 1);
            break;
        case EXPR_NEG_NODE:
            printf("~\n");
            print_ast_recursive((node_t*)((expr_node_t*)node)->expr, level + 1);
            break;
        case EXPR_LT_NODE:
            printf("<");
            print_ast_recursive((node_t*)((expr_node_t*)node)->lexpr, level + 1);
            print_ast_recursive((node_t*)((expr_node_t*)node)->rexpr, level + 1);
            break;
        case EXPR_LE_NODE:
            printf("<=\\n");
            print_ast_recursive((node_t*)((expr_node_t*)node)->lexpr, level + 1);
            print_ast_recursive((node_t*)((expr_node_t*)node)->rexpr, level + 1);
            break;
        case EXPR_EQ_NODE:
            printf("=");
            print_ast_recursive((node_t*)((expr_node_t*)node)->lexpr, level + 1);
            print_ast_recursive((node_t*)((expr_node_t*)node)->rexpr, level + 1);
            break;
        case EXPR_NOT_NODE:
            printf("not\n");
            print_ast_recursive((node_t*)((expr_node_t*)node)->expr, level + 1);
            break;
        case EXPR_IDENT_NODE:
            printf("Identifier: %s\n", ((expr_node_t*)node)->name);
            break;
        case EXPR_INT_NODE:
            printf("Integer: %d\n", ((expr_node_t*)node)->int_val);
            break;
        case EXPR_STRING_NODE:
            printf("String: %s\n", ((expr_node_t*)node)->string_val);
            break;
        case EXPR_BOOL_NODE:
            printf("Boolean: %s\n", ((expr_node_t*)node)->bool_val ? "true" : "false");
            break;
        case EXPR_METHOD_CALL_NODE:
            printf("Method Call: %s\n", ((expr_node_t*)node)->name);
            print_ast_recursive(((expr_node_t*)node)->args, level+1);
            break;
        default:
            fprintf(stderr, "Unknown node type: %d\n", node->type);
    }
}

void print_ast(node_t *node, int level) {
    print_ast_recursive(node, level);
}