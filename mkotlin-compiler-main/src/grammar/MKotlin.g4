grammar MKotlin;

@lexer::header { 
from src.grammar.lexererr import *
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

program
    : EOF
    ;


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
