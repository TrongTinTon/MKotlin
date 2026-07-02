grammar MKotlin;

@lexer::header {
from src.grammar.lexererr import (
    ErrorToken,
    UncloseString,
    IllegalEscape,
)
}

@lexer::members {
def emit(self):
    tk = self.type
    if tk == self.UNCLOSE_STRING:
        result = super().emit()
        raise UncloseString(result.text)
    elif tk == self.ILLEGAL_ESCAPE:
        result = super().emit()
        raise IllegalEscape(result.text)
    elif tk == self.ERROR_CHAR:
        result = super().emit()
        raise ErrorToken(result.text)
    else:
        return super().emit()
}

options {
    language = Python3;
}

// ============================================================================
// Parser rules
// ----------------------------------------------------------------------------
// The parser is intentionally written in a BNF style. Optional and repeated
// structures are represented with explicit empty alternatives and recursive
// list/tail rules so later AST and semantic phases can analyze parse-tree
// shapes deterministically.
// ============================================================================

program
    : optSeparators declList EOF
    ;

declList
    : declaration optSeparators declList
    |
    ;

declaration
    : dataClassDecl
    | funcDecl
    ;

// --------------------------------------------------------------------------
// Declarations
// --------------------------------------------------------------------------

dataClassDecl
    : DATA CLASS ID LP optSeparators memberListOpt optSeparators RP
    ;

memberListOpt
    : memberList
    |
    ;

memberList
    : memberDecl memberListTail
    ;

memberListTail
    : optSeparators COMMA optSeparators memberDecl memberListTail
    |
    ;

memberDecl
    : ID COLON typeSpec
    ;

funcDecl
    : FUN ID LP optSeparators paramListOpt optSeparators RP returnTypeOpt functionBlock
    ;

paramListOpt
    : paramList
    |
    ;

paramList
    : paramDecl paramListTail
    ;

paramListTail
    : optSeparators COMMA optSeparators paramDecl paramListTail
    |
    ;

paramDecl
    : ID COLON typeSpec
    ;

returnTypeOpt
    : COLON typeSpec
    |
    ;

functionBlock
    : LBRACE optSeparators statementList RBRACE
    ;

// --------------------------------------------------------------------------
// Types
// --------------------------------------------------------------------------

typeSpec
    : primitiveType
    | ID
    ;

primitiveType
    : INT_TYPE
    | FLOAT_TYPE
    | BOOLEAN_TYPE
    | STRING_TYPE
    | UNIT_TYPE
    ;

// --------------------------------------------------------------------------
// Statements and statement lists
// --------------------------------------------------------------------------

statementList
    : statement statementListTail
    |
    ;

statementListTail
    : separators statement statementListTail
    | optSeparators
    ;

statement
    : varDecl
    | block
    | ifStatement
    | whileStatement
    | forStatement
    | whenStatement
    | breakStatement
    | continueStatement
    | returnStatement
    | assignmentStatement
    | expressionStatement
    ;

block
    : LBRACE optSeparators statementList RBRACE
    ;

varDecl
    : VAL ID valDeclTail
    | VAR ID varDeclTail
    ;

valDeclTail
    : typeAnnotation ASSIGN expression
    | ASSIGN expression
    ;

varDeclTail
    : typeAnnotation varInitOpt
    | ASSIGN expression
    |
    ;

varInitOpt
    : ASSIGN expression
    |
    ;

typeAnnotation
    : COLON typeSpec
    ;

ifStatement
    : IF LP optSeparators expression optSeparators RP optSeparators statement elseStatementOpt
    ;

elseStatementOpt
    : optSeparators ELSE optSeparators statement
    |
    ;

whileStatement
    : WHILE LP optSeparators expression optSeparators RP optSeparators statement
    ;

forStatement
    : FOR LP optSeparators ID IN expression optSeparators RP optSeparators statement
    ;

whenStatement
    : WHEN whenSubjectOpt LBRACE optSeparators whenStatementBranchList RBRACE
    ;

whenSubjectOpt
    : LP optSeparators expression optSeparators RP
    |
    ;

whenStatementBranchList
    : whenStatementNonElseBranch whenStatementAfterNonElse
    | whenStatementElseBranch optSeparators
    |
    ;

whenStatementAfterNonElse
    : separators whenStatementBranchList
    | optSeparators
    ;

whenStatementNonElseBranch
    : whenLabelList ARROW optSeparators statement
    ;

whenStatementElseBranch
    : ELSE ARROW optSeparators statement
    ;

breakStatement
    : BREAK
    ;

continueStatement
    : CONTINUE
    ;

returnStatement
    : RETURN returnExprOpt
    ;

returnExprOpt
    : expression
    |
    ;

assignmentStatement
    : assignable ASSIGN expression
    ;

assignable
    : ID assignableTail
    ;

assignableTail
    : DOT ID assignableTail
    |
    ;

expressionStatement
    : expression
    ;

// --------------------------------------------------------------------------
// Expressions
// Precedence from low to high:
// assignment, logical disjunction/conjunction, equality, ordering, range, arithmetic, unary, postfix, atom.
// --------------------------------------------------------------------------

expression
    : assignmentExpression
    ;

assignmentExpression
    : logicalOrExpression ASSIGN assignmentExpression
    | logicalOrExpression
    ;

logicalOrExpression
    : logicalOrExpression OR logicalAndExpression
    | logicalAndExpression
    ;

logicalAndExpression
    : logicalAndExpression AND equalityExpression
    | equalityExpression
    ;

equalityExpression
    : equalityExpression equalityOp comparisonExpression
    | comparisonExpression
    ;

equalityOp
    : EQ
    | NEQ
    ;

comparisonExpression
    : comparisonExpression comparisonOp rangeExpression
    | rangeExpression
    ;

comparisonOp
    : LT
    | LTE
    | GT
    | GTE
    ;

rangeExpression
    : additiveExpression RANGE additiveExpression
    | additiveExpression
    ;

additiveExpression
    : additiveExpression additiveOp multiplicativeExpression
    | multiplicativeExpression
    ;

additiveOp
    : ADD
    | SUB
    ;

multiplicativeExpression
    : multiplicativeExpression multiplicativeOp unaryExpression
    | unaryExpression
    ;

multiplicativeOp
    : MUL
    | DIV
    | MOD
    ;

unaryExpression
    : unaryOp unaryExpression
    | postfixExpression
    ;

unaryOp
    : NOT
    | SUB
    | ADD
    | INC
    | DEC
    ;

postfixExpression
    : postfixExpression postfixSuffix
    | primaryExpression
    ;

postfixSuffix
    : DOT ID
    | LP optSeparators argumentListOpt optSeparators RP
    | INC
    | DEC
    ;

primaryExpression
    : ID
    | literal
    | LP optSeparators expression optSeparators RP
    | ifExpression
    | whenExpression
    ;

ifExpression
    : IF LP optSeparators expression optSeparators RP optSeparators expression optSeparators ELSE optSeparators expression
    ;

whenExpression
    : WHEN whenSubjectOpt LBRACE optSeparators whenExpressionBranchList RBRACE
    ;

whenExpressionBranchList
    : whenExpressionNonElseBranch separators whenExpressionBranchList
    | whenExpressionElseBranch optSeparators
    ;

whenExpressionNonElseBranch
    : whenLabelList ARROW optSeparators expression
    ;

whenExpressionElseBranch
    : ELSE ARROW optSeparators expression
    ;

whenLabelList
    : expression whenLabelListTail
    ;

whenLabelListTail
    : optSeparators COMMA optSeparators expression whenLabelListTail
    |
    ;

argumentListOpt
    : argumentList
    |
    ;

argumentList
    : expression argumentListTail
    ;

argumentListTail
    : optSeparators COMMA optSeparators expression argumentListTail
    |
    ;

literal
    : INTLIT
    | FLOATLIT
    | TRUE
    | FALSE
    | STRINGLIT
    ;

// --------------------------------------------------------------------------
// Separators and layout helpers
// --------------------------------------------------------------------------

optSeparators
    : separators
    |
    ;

separators
    : separator separators
    | separator
    ;

separator
    : NEWLINE
    | SEMI
    ;

// ============================================================================
// Lexer rules
// ============================================================================

// Keywords
BREAK        : 'break' ;
CLASS        : 'class' ;
CONTINUE     : 'continue' ;
DATA         : 'data' ;
ELSE         : 'else' ;
FALSE        : 'false' ;
FOR          : 'for' ;
FUN          : 'fun' ;
IF           : 'if' ;
IN           : 'in' ;
IS           : 'is' ;
RETURN       : 'return' ;
TRUE         : 'true' ;
VAL          : 'val' ;
VAR          : 'var' ;
WHEN         : 'when' ;
WHILE        : 'while' ;

// Built-in type names
INT_TYPE     : 'Int' ;
FLOAT_TYPE   : 'Float' ;
BOOLEAN_TYPE : 'Boolean' ;
STRING_TYPE  : 'String' ;
UNIT_TYPE    : 'Unit' ;

// Operators
ARROW        : '->' ;
INC          : '++' ;
DEC          : '--' ;
EQ           : '==' ;
NEQ          : '!=' ;
LTE          : '<=' ;
GTE          : '>=' ;
OR           : '||' ;
AND          : '&&' ;
RANGE        : '..' ;
ASSIGN       : '=' ;
LT           : '<' ;
GT           : '>' ;
NOT          : '!' ;
ADD          : '+' ;
SUB          : '-' ;
MUL          : '*' ;
DIV          : '/' ;
MOD          : '%' ;
DOT          : '.' ;

// Separators
LBRACE       : '{' ;
RBRACE       : '}' ;
LP           : '(' ;
RP           : ')' ;
SEMI         : ';' ;
COMMA        : ',' ;
COLON        : ':' ;

// Literals
FLOATLIT
    : DIGIT_SEQ DOT DIGIT_SEQ EXP_PART FLOAT_SUFFIX
    | DIGIT_SEQ DOT DIGIT_SEQ EXP_PART
    | DIGIT_SEQ DOT DIGIT_SEQ FLOAT_SUFFIX
    | DIGIT_SEQ DOT DIGIT_SEQ
    | DIGIT_SEQ DOT {self._input.LA(1) != 46}? EXP_PART FLOAT_SUFFIX
    | DIGIT_SEQ DOT {self._input.LA(1) != 46}? EXP_PART
    | DIGIT_SEQ DOT {self._input.LA(1) != 46}? FLOAT_SUFFIX
    | DIGIT_SEQ DOT {self._input.LA(1) != 46}?
    | DIGIT_SEQ EXP_PART FLOAT_SUFFIX
    | DIGIT_SEQ EXP_PART
    | DIGIT_SEQ FLOAT_SUFFIX
    | DOT DIGIT_SEQ EXP_PART FLOAT_SUFFIX
    | DOT DIGIT_SEQ EXP_PART
    | DOT DIGIT_SEQ FLOAT_SUFFIX
    | DOT DIGIT_SEQ
    ;

INTLIT
    : DIGIT_SEQ
    ;

STRINGLIT
    : '"' STR_CHAR_SEQ '"'
      { self.text = self.text[1:-1] }
    | '"' '"'
      { self.text = "" }
    ;

ILLEGAL_ESCAPE
    : '"' STR_CHAR_SEQ '\\' ~[bfrnt"\\$\r\n]
      { self.text = self.text[1:] }
    | '"' '\\' ~[bfrnt"\\$\r\n]
      { self.text = self.text[1:] }
    ;

UNCLOSE_STRING
    : '"' STR_CHAR_SEQ UNCLOSE_END
      {
text = self.text[1:]
if text.endswith("\r\n"):
    text = text[:-2]
elif text.endswith("\n") or text.endswith("\r"):
    text = text[:-1]
self.text = text
      }
    | '"' UNCLOSE_END
      {
text = self.text[1:]
if text.endswith("\r\n"):
    text = text[:-2]
elif text.endswith("\n") or text.endswith("\r"):
    text = text[:-1]
self.text = text
      }
    ;

ID
    : [a-zA-Z_] [a-zA-Z_0-9]*
    ;

// Comments and whitespace
LINE_COMMENT
    : '//' ~[\r\n]* -> skip
    ;

BLOCK_COMMENT
    : '/*' .*? '*/' -> skip
    ;

NEWLINE
    : '\n'
    ;

WS
    : [ \t\f\r]+ -> skip
    ;

ERROR_CHAR
    : .
    ;

fragment STR_CHAR_SEQ
    : STR_CHAR STR_CHAR_SEQ
    | STR_CHAR
    ;

fragment STR_CHAR
    : ESC_SEQ
    | ~["\\\r\n]
    ;

fragment ESC_SEQ
    : '\\' [bfrnt"\\$]
    ;

fragment UNCLOSE_END
    : '\\' EOF
    | '\\' '\r' '\n'
    | '\\' '\n'
    | '\\' '\r'
    | EOF
    | '\r' '\n'
    | '\n'
    | '\r'
    ;

fragment DIGIT_SEQ
    : DIGIT DIGIT_SEQ_TAIL
    ;

fragment DIGIT_SEQ_TAIL
    : DIGIT DIGIT_SEQ_TAIL
    | '_' DIGIT DIGIT_SEQ_TAIL
    |
    ;

fragment DIGIT
    : [0-9]
    ;

fragment EXP_PART
    : [eE] EXP_SIGN DIGIT_NO_UNDERSCORE_SEQ
    | [eE] DIGIT_NO_UNDERSCORE_SEQ
    ;

fragment EXP_SIGN
    : ADD
    | SUB
    ;

fragment DIGIT_NO_UNDERSCORE_SEQ
    : DIGIT DIGIT_NO_UNDERSCORE_SEQ
    | DIGIT
    ;

fragment FLOAT_SUFFIX
    : [fF]
    ;
