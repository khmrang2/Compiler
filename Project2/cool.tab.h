/* A Bison parser, made by GNU Bison 3.5.1.  */

/* Bison interface for Yacc-like parsers in C

   Copyright (C) 1984, 1989-1990, 2000-2015, 2018-2020 Free Software Foundation,
   Inc.

   This program is free software: you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation, either version 3 of the License, or
   (at your option) any later version.

   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License
   along with this program.  If not, see <http://www.gnu.org/licenses/>.  */

/* As a special exception, you may create a larger work that contains
   part or all of the Bison parser skeleton and distribute that work
   under terms of your choice, so long as that work isn't itself a
   parser generator using the skeleton or a modified version thereof
   as a parser skeleton.  Alternatively, if you modify or redistribute
   the parser skeleton itself, you may (at your option) remove this
   special exception, which will cause the skeleton and the resulting
   Bison output files to be licensed under the GNU General Public
   License without this special exception.

   This special exception was added by the Free Software Foundation in
   version 2.2 of Bison.  */

/* Undocumented macros, especially those whose name start with YY_,
   are private implementation details.  Do not rely on them.  */

#ifndef YY_YY_COOL_TAB_H_INCLUDED
# define YY_YY_COOL_TAB_H_INCLUDED
/* Debug traces.  */
#ifndef YYDEBUG
# define YYDEBUG 1
#endif
#if YYDEBUG
extern int yydebug;
#endif

/* Token type.  */
#ifndef YYTOKENTYPE
# define YYTOKENTYPE
  enum yytokentype
  {
    CLASS = 258,
    INHERITS = 259,
    IF = 260,
    THEN = 261,
    ELSE = 262,
    FI = 263,
    LET = 264,
    IN = 265,
    WHILE = 266,
    LOOP = 267,
    POOL = 268,
    CASE = 269,
    OF = 270,
    ESAC = 271,
    NEW = 272,
    ISVOID = 273,
    NOT = 274,
    LPAREN = 275,
    RPAREN = 276,
    LBRACE = 277,
    RBRACE = 278,
    EQUAL = 279,
    LTE = 280,
    LT = 281,
    DARROW = 282,
    ASSIGN = 283,
    COMMA = 284,
    SEMICOLON = 285,
    COLON = 286,
    DOT = 287,
    PLUS = 288,
    MINUS = 289,
    MUL = 290,
    DIV = 291,
    NEG = 292,
    ATSIGN = 293,
    TRUE = 294,
    FALSE = 295,
    STRING = 296,
    TYPE = 297,
    ID = 298,
    INTEGER = 299
  };
#endif

/* Value type.  */
#if ! defined YYSTYPE && ! defined YYSTYPE_IS_DECLARED
union YYSTYPE
{
#line 36 "cool.y"

    void *ptr;   // Generic pointer for AST nodes
    int ival;    // For INTEGER tokens (from cool.l)
    char *sval;  // For STRING, ID, TYPE tokens (from cool.l)

#line 108 "cool.tab.h"

};
typedef union YYSTYPE YYSTYPE;
# define YYSTYPE_IS_TRIVIAL 1
# define YYSTYPE_IS_DECLARED 1
#endif


extern YYSTYPE yylval;

int yyparse (void);

#endif /* !YY_YY_COOL_TAB_H_INCLUDED  */
