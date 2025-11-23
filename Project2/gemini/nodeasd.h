/*
 * Copyright(c) 2020-2024 All rights reserved by Heekuck Oh.
 * 이 프로그램은 한양대학교 ERICA 컴퓨터학부 학생을 위한 교육용으로 제작되었다.
 * 한양대학교 ERICA 학생이 아닌 자는 이 프로그램을 수정하거나 배포할 수 없다.
 * 프로그램을 수정할 경우 날짜, 학과, 학번, 이름, 수정 내용을 기록한다.
 */
#ifndef _NODE_H_
#define _NODE_H_

/*
 * C-style enum for abstract syntax tree node types
 */
typedef enum {
    PROGRAM_NODE,
    CLASS_LIST_NODE,
    CLASS_NODE,
    FEATURE_LIST_NODE,
    FEATURE_METHOD_NODE,
    FEATURE_ATTR_NODE,
    FORMAL_LIST_NODE,
    FORMAL_NODE,
    EXPR_LIST_NODE,
    EXPR_ASSIGN_NODE,
    EXPR_STATIC_DISPATCH_NODE,
    EXPR_DISPATCH_NODE,
    EXPR_COND_NODE,
    EXPR_LOOP_NODE,
    EXPR_BLOCK_NODE,
    EXPR_LET_NODE,
    EXPR_CASE_NODE,
    EXPR_NEW_NODE,
    EXPR_ISVOID_NODE,
    EXPR_PLUS_NODE,
    EXPR_MINUS_NODE,
    EXPR_TIMES_NODE,
    EXPR_DIVIDE_NODE,
    EXPR_NEG_NODE,
    EXPR_LT_NODE,
    EXPR_LE_NODE,
    EXPR_EQ_NODE,
    EXPR_NOT_NODE,
    EXPR_IDENT_NODE,
    EXPR_INT_NODE,
    EXPR_STRING_NODE,
    EXPR_BOOL_NODE,
    EXPR_METHOD_CALL_NODE
} node_type;

/*
 * The following structs are used to represent the abstract syntax tree (AST).
 */
typedef struct node {
    node_type type;
    struct node *next;
} node_t;

typedef struct program_node {
    node_type type;
    struct class_list_node *classes;
} program_node_t;

typedef struct class_list_node {
    node_type type;
    struct class_node *class;
    struct class_list_node *next;
} class_list_node_t;

typedef struct class_node {
    node_type type;
    char *name;
    char *superclass;
    struct feature_list_node *features;
} class_node_t;

typedef struct feature_list_node {
    node_type type;
    struct feature_node *feature;
    struct feature_list_node *next;
} feature_list_node_t;

typedef struct feature_node {
    node_type type;
    char *name;
    // For methods
    struct formal_list_node *formals;
    char *return_type;
    struct expr_node *body;
    // For attributes
    char *attr_type;
    struct expr_node *init;
} feature_node_t;

typedef struct formal_list_node {
    node_type type;
    struct formal_node *formal;
    struct formal_list_node *next;
} formal_list_node_t;

typedef struct formal_node {
    node_type type;
    char *name;
    char *param_type;
} formal_node_t;

typedef struct expr_node {
    node_type type;
    struct expr_node *next; // for lists of expressions
    char *name;
    char *string_val;
    int int_val;
    int bool_val;
    struct expr_node *lexpr, *rexpr; // for binary operators
    struct expr_node *expr; // for unary operators
    char *type_name;
    struct expr_node *init;
    struct expr_node *body;
    struct node *branches;
    struct node *let_bindings;
    struct node *args;
} expr_node_t;

/*
 * Functions to create AST nodes
 */
node_t *create_program(node_t *classes);
node_t *create_class_list(node_t *class, node_t *next_class);
node_t *create_class(char *name, char *superclass, node_t *features);
node_t *create_feature_list(node_t *feature, node_t *next_feature);
node_t *create_feature_method(char *name, node_t *formals, char *return_type, node_t *body);
node_t *create_feature_attr(char *name, char *attr_type, node_t *init);
node_t *create_formal_list(node_t *formal, node_t *next_formal);
node_t *create_formal(char *name, char *param_type);
node_t *create_expr_list(node_t *expr, node_t *next_expr);
node_t *create_case_branch_list(node_t *branch, node_t *next_branch);
node_t *create_case_branch(char *name, char* type, node_t *body);
node_t *create_let_binding_list(node_t *binding, node_t *next_binding);
node_t *create_let_binding(char *name, char* type, node_t* init);
node_t *create_binary_expr(node_type type, node_t *lexpr, node_t *rexpr);
node_t *create_unary_expr(node_type type, node_t *expr);
node_t *create_cond_expr(node_t *cond, node_t *then_expr, node_t *else_expr);
node_t *create_loop_expr(node_t *cond, node_t *body);
node_t *create_let_expr(node_t *bindings, node_t *body);
node_t *create_case_expr(node_t *expr, node_t *branches);
node_t *create_dispatch_expr(node_t *expr, char *type, char* method, node_t *args);
node_t *create_method_call_expr(char *name, node_t *args);
node_t *create_new_expr(char *type);
node_t *create_assign_expr(char *name, node_t *expr);
node_t *create_block_expr(node_t *expr_list);
node_t *create_simple_expr(node_type type, char *name);


/*
 * Function to print the AST
 */
void print_ast(node_t *node, int level);

#endif
