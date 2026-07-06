grammar MKotlin;

@lexer::header { 
from lexererr import *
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

program: optSeparators declList EOF;

// --- Danh sách khai báo (declList) ---
// Vd: data class Point(x: Int, y: Int) fun main() {}

declList: declaration optSeparators declList|;

declaration: dataClassDecl| funcDecl;

// --------------------------------------------------------------------------
// Declarations
// --------------------------------------------------------------------------

// ------------------------------------------------
// Data class
// VD: data class Point(
//              x: Int,
//              y: Int
//                     )
// ------------------------------------------------

dataClassDecl: DATA CLASS ID LP optSeparators memberListOpt optSeparators RP;

// ------------------------------------------------
// memberListOpt
// Data class có thể có danh sách member hoặc không có gì.
// VD: data class Point(x: Int, y: Int) or data class Empty()
// ------------------------------------------------

memberListOpt: memberList|;
memberList: memberDecl memberListTail;
memberListTail: optSeparators COMMA optSeparators memberDecl memberListTail|;

// ------------------------------------------------
// memberDecl
// Tên member : Kiểu dữ liệu
// VD: x: Int
// ------------------------------------------------

memberDecl: ID COLON typeSpec;

// ------------------------------------------------
// funcDecl
// Function có dạng:
// fun add(a: Int, b: Int): Int {
//    return a + b
// }
// ------------------------------------------------

funcDecl: FUN ID LP optSeparators paramListOpt optSeparators RP returnTypeOpt functionBlock;
paramListOpt: paramList|;
paramList: paramDecl paramListTail;
paramListTail: optSeparators COMMA optSeparators paramDecl paramListTail|;
paramDecl: ID COLON typeSpec;
returnTypeOpt: COLON typeSpec|;
functionBlock: LBRACE optSeparators statementList RBRACE;


// --------------------------------------------------------------------------
// Types
// --------------------------------------------------------------------------

// ------------------------------------------------
// typeSpec
// Kiểu dữ liệu có thể là:
// Kiểu có sẵn: Int, Float, Boolean, String, Unit
// Tên data class: Point, Student, Car...
// ------------------------------------------------

typeSpec: primitiveType| ID;

primitiveType: INT_TYPE| FLOAT_TYPE| BOOLEAN_TYPE| STRING_TYPE| UNIT_TYPE;

// --------------------------------------------------------------------------
// Statements and statement lists
// --------------------------------------------------------------------------

// ------------------------------------------------
// statementList - DS Câu lệnh
// Một block có thể có nhiều statement hoặc không có statement nào.
// VD: {}, { val x = 1 val y = 2}
// ------------------------------------------------

statementList: statement statementListTail |;

statementListTail: separators statement statementListTail| optSeparators;

// ------------------------------------------------
// statement - Câu lệnh
// khai báo biến, block, if, while, for, when, break, continue, return, gán, expression
// ------------------------------------------------

statement: varDecl| block| ifStatement| whileStatement| forStatement| whenStatement| breakStatement| continueStatement| returnStatement| assignmentStatement| expressionStatement;
block: LBRACE optSeparators statementList RBRACE;


// ------------------------------------------------
// varDecl - khai báo biến
// val = biến không đổi, bắt buộc phải có giá trị vd: val x = 10
// var = biến có thể đổi
// ------------------------------------------------
varDecl: VAL ID valDeclTail| VAR ID varDeclTail;

valDeclTail: typeAnnotation ASSIGN expression| ASSIGN expression;

varDeclTail: typeAnnotation varInitOpt| ASSIGN expression|;

varInitOpt: ASSIGN expression|;

typeAnnotation: COLON typeSpec;

// ------------------------------------------------
// ifStatement, elseStatementOpt - câu lệnh if else (Opt = không bắt buộc)
// Vd: if (x > 0) {
//       printInt(x)
//     }       
//     else {
//        printInt(0)
//     }
// ------------------------------------------------

ifStatement: IF LP optSeparators expression optSeparators RP optSeparators statement elseStatementOpt;

elseStatementOpt: optSeparators ELSE optSeparators statement|;

// ------------------------------------------------
// whileStatement - câu lệnh while
// Vd: while (i < 10) {
//    i = i + 1
//  }
// ------------------------------------------------
whileStatement: WHILE LP optSeparators expression optSeparators RP optSeparators statement;

// ------------------------------------------------
// whileStatement - câu lệnh for
// VD: for (i in 1..10) {
//     printInt(i)
// }
// ------------------------------------------------
forStatement: FOR LP optSeparators ID IN expression optSeparators RP optSeparators statement;

// ------------------------------------------------
// whenStatement - câu lệnh when
// vd: when (x) {
//    1 -> printString("one")
//    2 -> printString("two")
//    else -> printString("other")
// }
// whenSubjectOpt nghĩa là when có thể có hoặc không có subject.
// VD: when {
//    x > 0 -> printInt(1)
//    else -> printInt(0)
// }
// ------------------------------------------------
whenStatement: WHEN whenSubjectOpt LBRACE optSeparators whenStatementBranchList RBRACE;

whenSubjectOpt: LP optSeparators expression optSeparators RP|;
whenStatementBranchList: whenStatementNonElseBranch whenStatementAfterNonElse| whenStatementElseBranch optSeparators|;
whenStatementAfterNonElse: separators whenStatementBranchList| optSeparators;
whenStatementNonElseBranch: whenLabelList ARROW optSeparators statement;
whenStatementElseBranch: ELSE ARROW optSeparators statement;

// ------------------------------------------------
// breakStatement, continueStatement, returnStatement - câu lệnh break, continue, return
// Return có thể có giá trị hoặc không.

breakStatement: BREAK;

continueStatement: CONTINUE;

returnStatement: RETURN returnExprOpt;

returnExprOpt: expression|;

// ------------------------------------------------
// assignmentStatement - câu lệnh gán
// VD: x = 10
//     p.x = 20
// ------------------------------------------------

assignmentStatement: assignable ASSIGN expression;

assignable: ID assignableTail;

assignableTail: DOT ID assignableTail|;

// ------------------------------------------------
// expressionStatement - 1 expression có thể đứng 1 mình = câu lệnh 
// VD: printInt(10)
//     x++
//     foo()
// ------------------------------------------------

expressionStatement: expression;

// ------------------------------------------------
// expression - Biểu thức ***
// VD: 1 + 2
//     x * y
//     a && b
//     x == 10
//     printInt(x)
//     Point(1, 2).x
// ------------------------------------------------
expression: assignmentExpression;


// ------------------------------------------------
// assignmentExpression - Biểu thức gán
// VD: x = y = 10
// ------------------------------------------------
assignmentExpression: logicalOrExpression ASSIGN assignmentExpression| logicalOrExpression;

// ------------------------------------------------
// logicalOrExpression - Toán tử OR
// VD: a || b
// ------------------------------------------------

logicalOrExpression: logicalOrExpression OR logicalAndExpression| logicalAndExpression;

// ------------------------------------------------
// logicalAndExpression - Xử lý AND (&&)
// VD: a || b && c <=> a || (b && c)
// ------------------------------------------------

logicalAndExpression: logicalAndExpression AND equalityExpression| equalityExpression;

// ------------------------------------------------
// equalityExpression - Xử lý EQ, NEQ (==, !=)
// VD: x == y
//     x != y
// ------------------------------------------------

equalityExpression: equalityExpression equalityOp comparisonExpression| comparisonExpression;
equalityOp: EQ| NEQ;

// ------------------------------------------------
// comparisonExpression - Xử lý LT, LTE, GT, GTE (<, <=, >, >=)
// VD: x < y
//     x <= y
//     x > y
//     x >= y
// ------------------------------------------------

comparisonExpression: comparisonExpression comparisonOp rangeExpression| rangeExpression;

comparisonOp: LT| LTE| GT| GTE;


// ------------------------------------------------
// rangeExpression - Xử lý 1..10
// Dùng nhiều trong for
// ------------------------------------------------

rangeExpression: additiveExpression RANGE additiveExpression| additiveExpression;

// ------------------------------------------------
// additiveOp - Xử lý ADD, SUB (+, -)
// VD: a + b
//     a - b
// -----------------------------------------------

additiveExpression: additiveExpression additiveOp multiplicativeExpression| multiplicativeExpression;

additiveOp: ADD| SUB;

// ------------------------------------------------
// multiplicativeExpression - Xử lý MUL, DIV, MOD (*, /, %)
// VD: 1 + 2 * 3 <=> 1 + (2 * 3) Ở mức thấp hơn (+)  => độ ưu tiên cao hơn
//     a / b
//     a % b
// ------------------------------------------------
multiplicativeExpression: multiplicativeExpression multiplicativeOp unaryExpression| unaryExpression;

multiplicativeOp: MUL| DIV| MOD;

// ------------------------------------------------
// unaryOp - Xử lý toán tử đứng trước
// VD: -x
//     +x
//     !flag
//     ++i
//     --i
// ------------------------------------------------

unaryExpression: unaryOp unaryExpression| postfixExpression;

unaryOp: NOT| SUB| ADD| INC| DEC;


// ------------------------------------------------
// postfixExpression - Xử lý toán tử đứng sau hoặc nối tiếp
// VD: x++
//     x--
//     p.x
//     foo()
//     Point(1, 2).x
// ------------------------------------------------

postfixExpression: postfixExpression postfixSuffix| primaryExpression;

postfixSuffix: DOT ID| LP optSeparators argumentListOpt optSeparators RP| INC| DEC;

// ------------------------------------------------
// primaryExpression - Biểu thức gốc
// tên biến, số, chuỗi, true/false, biểu thức trong ngoặc, if expression, when expression
// VD: x
//     10
//     "hello"
//    (1 + 2)
//    if (a) 1 else 2
// ------------------------------------------------

primaryExpression: ID| literal| LP optSeparators expression optSeparators RP| ifExpression| whenExpression;

ifExpression: IF LP optSeparators expression optSeparators RP optSeparators expression optSeparators ELSE optSeparators expression;

whenExpression: WHEN whenSubjectOpt LBRACE optSeparators whenExpressionBranchList RBRACE;

whenExpressionBranchList: whenExpressionNonElseBranch separators whenExpressionBranchList| whenExpressionElseBranch optSeparators;

whenExpressionNonElseBranch: whenLabelList ARROW optSeparators expression;

whenExpressionElseBranch: ELSE ARROW optSeparators expression;

whenLabelList: expression whenLabelListTail;

whenLabelListTail: optSeparators COMMA optSeparators expression whenLabelListTail|;

argumentListOpt: argumentList|;

argumentList: expression argumentListTail;

argumentListTail: optSeparators COMMA optSeparators expression argumentListTail|;

literal: INTLIT| FLOATLIT| TRUE| FALSE| STRINGLIT;

// --------------------------------------------------------------------------
// Separators
// --------------------------------------------------------------------------

optSeparators: separators|;

separators: separator separators| separator;

separator: NEWLINE| SEMI;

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

INTLIT: DIGIT_SEQ;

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

ID: [a-zA-Z_] [a-zA-Z_0-9]*;

// Comments and whitespace
LINE_COMMENT: '//' ~[\r\n]* -> skip;

BLOCK_COMMENT: '/*' .*? '*/' -> skip;

NEWLINE: '\n';

WS: [ \t\f\r]+ -> skip;

ERROR_CHAR: .;

fragment STR_CHAR_SEQ: STR_CHAR STR_CHAR_SEQ| STR_CHAR;

fragment STR_CHAR: ESC_SEQ| ~["\\\r\n];

fragment ESC_SEQ: '\\' [bfrnt"\\$];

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

// ------------------------------------------------
// fragment DIGIT_SEQ - Số gồm ít nhất một chữ số
// ------------------------------------------------

fragment DIGIT_SEQ: DIGIT DIGIT_SEQ_TAIL;

fragment DIGIT_SEQ_TAIL: DIGIT DIGIT_SEQ_TAIL| '_' DIGIT DIGIT_SEQ_TAIL|;

fragment DIGIT: [0-9];

fragment EXP_PART: [eE] EXP_SIGN DIGIT_NO_UNDERSCORE_SEQ| [eE] DIGIT_NO_UNDERSCORE_SEQ;

fragment EXP_SIGN: ADD| SUB;

fragment DIGIT_NO_UNDERSCORE_SEQ: DIGIT DIGIT_NO_UNDERSCORE_SEQ| DIGIT;

fragment FLOAT_SUFFIX: [fF];