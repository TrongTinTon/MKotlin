"""
Lexer test cases for MKotlin compiler.
TODO: Implement 100 test cases for lexer
"""

from tests.utils import Tokenizer


# ========== Simple Test Cases (10 types) ==========
def test_keyword_val():
    """1. Keyword"""
    assert Tokenizer.tokens("val") == "val,EOF"


def test_operator_eq():
    """2. Operator"""
    assert Tokenizer.tokens("==") == "==,EOF"


def test_separator_semi():
    """3. Separator"""
    assert Tokenizer.tokens(";") == ";,EOF"


def test_integer_with_underscores():
    """4. Integer literal"""
    assert Tokenizer.tokens("1_000") == "1_000,EOF"


def test_float_literal():
    """5. Float literal"""
    assert Tokenizer.tokens("3.14") == "3.14,EOF"


def test_string_simple():
    """6. String literal"""
    assert Tokenizer.tokens('"hello"') == "hello,EOF"


def test_identifier_simple():
    """7. Identifier"""
    assert Tokenizer.tokens("foo") == "foo,EOF"


def test_line_comment():
    """8. Line comment"""
    assert Tokenizer.tokens("val x // comment") == "val,x,EOF"


def test_mixed_expression():
    """9. Mixed: operators and literals"""
    assert Tokenizer.tokens("1 + 2") == "1,+,2,EOF"


def test_unrecognized_char():
    """10. Lexical error"""
    assert Tokenizer.tokens("@") == "@"


# ========== Additional Test Cases (11-100) ==========
def test_011_keyword_break():
    """11. keyword break"""
    assert Tokenizer.tokens('break') == 'break,EOF'


def test_012_keyword_class():
    """12. keyword class"""
    assert Tokenizer.tokens('class') == 'class,EOF'


def test_013_keyword_continue():
    """13. keyword continue"""
    assert Tokenizer.tokens('continue') == 'continue,EOF'


def test_014_keyword_data():
    """14. keyword data"""
    assert Tokenizer.tokens('data') == 'data,EOF'


def test_015_keyword_else():
    """15. keyword else"""
    assert Tokenizer.tokens('else') == 'else,EOF'


def test_016_keyword_false():
    """16. keyword false"""
    assert Tokenizer.tokens('false') == 'false,EOF'


def test_017_keyword_for():
    """17. keyword for"""
    assert Tokenizer.tokens('for') == 'for,EOF'


def test_018_keyword_fun():
    """18. keyword fun"""
    assert Tokenizer.tokens('fun') == 'fun,EOF'


def test_019_keyword_if():
    """19. keyword if"""
    assert Tokenizer.tokens('if') == 'if,EOF'


def test_020_keyword_in():
    """20. keyword in"""
    assert Tokenizer.tokens('in') == 'in,EOF'


def test_021_keyword_is():
    """21. keyword is"""
    assert Tokenizer.tokens('is') == 'is,EOF'


def test_022_keyword_return():
    """22. keyword return"""
    assert Tokenizer.tokens('return') == 'return,EOF'


def test_023_keyword_true():
    """23. keyword true"""
    assert Tokenizer.tokens('true') == 'true,EOF'


def test_024_keyword_var():
    """24. keyword var"""
    assert Tokenizer.tokens('var') == 'var,EOF'


def test_025_keyword_when():
    """25. keyword when"""
    assert Tokenizer.tokens('when') == 'when,EOF'


def test_026_keyword_while():
    """26. keyword while"""
    assert Tokenizer.tokens('while') == 'while,EOF'


def test_027_type_int():
    """27. type int"""
    assert Tokenizer.tokens('Int') == 'Int,EOF'


def test_028_type_float():
    """28. type float"""
    assert Tokenizer.tokens('Float') == 'Float,EOF'


def test_029_type_boolean():
    """29. type boolean"""
    assert Tokenizer.tokens('Boolean') == 'Boolean,EOF'


def test_030_type_string():
    """30. type string"""
    assert Tokenizer.tokens('String') == 'String,EOF'


def test_031_type_unit():
    """31. type unit"""
    assert Tokenizer.tokens('Unit') == 'Unit,EOF'


def test_032_operator_arrow():
    """32. operator arrow"""
    assert Tokenizer.tokens('->') == '->,EOF'


def test_033_operator_inc():
    """33. operator inc"""
    assert Tokenizer.tokens('++') == '++,EOF'


def test_034_operator_dec():
    """34. operator dec"""
    assert Tokenizer.tokens('--') == '--,EOF'


def test_035_operator_neq():
    """35. operator neq"""
    assert Tokenizer.tokens('!=') == '!=,EOF'


def test_036_operator_lte():
    """36. operator lte"""
    assert Tokenizer.tokens('<=') == '<=,EOF'


def test_037_operator_gte():
    """37. operator gte"""
    assert Tokenizer.tokens('>=') == '>=,EOF'


def test_038_operator_or():
    """38. operator or"""
    assert Tokenizer.tokens('||') == '||,EOF'


def test_039_operator_and():
    """39. operator and"""
    assert Tokenizer.tokens('&&') == '&&,EOF'


def test_040_operator_range():
    """40. operator range"""
    assert Tokenizer.tokens('..') == '..,EOF'


def test_041_operator_assign():
    """41. operator assign"""
    assert Tokenizer.tokens('=') == '=,EOF'


def test_042_operator_lt():
    """42. operator lt"""
    assert Tokenizer.tokens('<') == '<,EOF'


def test_043_operator_gt():
    """43. operator gt"""
    assert Tokenizer.tokens('>') == '>,EOF'


def test_044_operator_not():
    """44. operator not"""
    assert Tokenizer.tokens('!') == '!,EOF'


def test_045_operator_sub():
    """45. operator sub"""
    assert Tokenizer.tokens('-') == '-,EOF'


def test_046_operator_mul():
    """46. operator mul"""
    assert Tokenizer.tokens('*') == '*,EOF'


def test_047_operator_div():
    """47. operator div"""
    assert Tokenizer.tokens('/') == '/,EOF'


def test_048_operator_mod():
    """48. operator mod"""
    assert Tokenizer.tokens('%') == '%,EOF'


def test_049_operator_dot():
    """49. operator dot"""
    assert Tokenizer.tokens('.') == '.,EOF'


def test_050_separator_lbrace():
    """50. separator lbrace"""
    assert Tokenizer.tokens('{') == '{,EOF'


def test_051_separator_rbrace():
    """51. separator rbrace"""
    assert Tokenizer.tokens('}') == '},EOF'


def test_052_separator_lp():
    """52. separator lp"""
    assert Tokenizer.tokens('(') == '(,EOF'


def test_053_separator_rp():
    """53. separator rp"""
    assert Tokenizer.tokens(')') == '),EOF'


def test_054_separator_comma():
    """54. separator comma"""
    assert Tokenizer.tokens(',') == ',,EOF'


def test_055_separator_colon():
    """55. separator colon"""
    assert Tokenizer.tokens(':') == ':,EOF'


def test_056_id_underscore():
    """56. id underscore"""
    assert Tokenizer.tokens('_tmp') == '_tmp,EOF'


def test_057_id_mixed():
    """57. id mixed"""
    assert Tokenizer.tokens('abc123') == 'abc123,EOF'


def test_058_id_camel():
    """58. id camel"""
    assert Tokenizer.tokens('pointValue') == 'pointValue,EOF'


def test_059_id_all_caps():
    """59. id all caps"""
    assert Tokenizer.tokens('MAX_SIZE') == 'MAX_SIZE,EOF'


def test_060_id_with_keyword_prefix():
    """60. id with keyword prefix"""
    assert Tokenizer.tokens('funny') == 'funny,EOF'


def test_061_id_single_underscore():
    """61. id single underscore"""
    assert Tokenizer.tokens('_') == '_,EOF'


def test_062_id_snake_case():
    """62. id snake case"""
    assert Tokenizer.tokens('user_name_1') == 'user_name_1,EOF'


def test_063_int_zero():
    """63. int zero"""
    assert Tokenizer.tokens('0') == '0,EOF'


def test_064_int_digits():
    """64. int digits"""
    assert Tokenizer.tokens('123456') == '123456,EOF'


def test_065_int_single_digit_groups():
    """65. int single digit groups"""
    assert Tokenizer.tokens('1_2_3') == '1_2_3,EOF'


def test_066_int_then_id_after_bad_underscore():
    """66. int then id after bad underscore"""
    assert Tokenizer.tokens('1_') == '1,_,EOF'


def test_067_float_trailing_dot():
    """67. float trailing dot"""
    assert Tokenizer.tokens('1.') == '1.,EOF'


def test_068_float_leading_dot():
    """68. float leading dot"""
    assert Tokenizer.tokens('.5') == '.5,EOF'


def test_069_float_exponent():
    """69. float exponent"""
    assert Tokenizer.tokens('1e10') == '1e10,EOF'


def test_070_float_exponent_minus():
    """70. float exponent minus"""
    assert Tokenizer.tokens('1e-10') == '1e-10,EOF'


def test_071_float_suffix_lower():
    """71. float suffix lower"""
    assert Tokenizer.tokens('1f') == '1f,EOF'


def test_072_float_decimal_exponent_suffix():
    """72. float decimal exponent suffix"""
    assert Tokenizer.tokens('6.02e23F') == '6.02e23F,EOF'


def test_073_float_range_not_confused():
    """73. float range not confused"""
    assert Tokenizer.tokens('0..9') == '0,..,9,EOF'


def test_074_string_empty():
    """74. string empty"""
    assert Tokenizer.tokens('""') == ',EOF'


def test_075_string_with_space():
    """75. string with space"""
    assert Tokenizer.tokens('"hello world"') == 'hello world,EOF'


def test_076_string_tab_escape():
    """76. string tab escape"""
    assert Tokenizer.tokens('"a\\tb"') == 'a\\tb,EOF'


def test_077_string_newline_escape():
    """77. string newline escape"""
    assert Tokenizer.tokens('"line\\nnext"') == 'line\\nnext,EOF'


def test_078_string_quote_escape():
    """78. string quote escape"""
    assert Tokenizer.tokens('"say \\"hi\\""') == 'say \\"hi\\",EOF'


def test_079_string_backslash_escape():
    """79. string backslash escape"""
    assert Tokenizer.tokens('"c:\\\\tmp"') == 'c:\\\\tmp,EOF'


def test_080_string_dollar_escape():
    """80. string dollar escape"""
    assert Tokenizer.tokens('"price \\$100"') == 'price \\$100,EOF'


def test_081_spaces_skipped():
    """81. spaces skipped"""
    assert Tokenizer.tokens('   val    x   ') == 'val,x,EOF'


def test_082_newline_token():
    """82. newline token"""
    assert Tokenizer.tokens('\n') == '\n,EOF'


def test_083_two_newlines():
    """83. two newlines"""
    assert Tokenizer.tokens('\n\n') == '\n,\n,EOF'


def test_084_semicolon_and_newline():
    """84. semicolon and newline"""
    assert Tokenizer.tokens(';\n') == ';,\n,EOF'


def test_085_line_comment_only():
    """85. line comment only"""
    assert Tokenizer.tokens('// comment') == 'EOF'


def test_086_block_comment_only():
    """86. block comment only"""
    assert Tokenizer.tokens('/* block comment */') == 'EOF'


def test_087_block_comment_between_tokens():
    """87. block comment between tokens"""
    assert Tokenizer.tokens('val /* c */ x') == 'val,x,EOF'


def test_088_mixed_var_decl():
    """88. mixed var decl"""
    assert Tokenizer.tokens('val x: Int = 10') == 'val,x,:,Int,=,10,EOF'


def test_089_mixed_function_header():
    """89. mixed function header"""
    assert Tokenizer.tokens('fun add(a: Int, b: Int): Int') == 'fun,add,(,a,:,Int,,,b,:,Int,),:,Int,EOF'


def test_090_mixed_data_class():
    """90. mixed data class"""
    assert Tokenizer.tokens('data class Point(x: Int)') == 'data,class,Point,(,x,:,Int,),EOF'


def test_091_mixed_call():
    """91. mixed call"""
    assert Tokenizer.tokens('printInt(x + 1)') == 'printInt,(,x,+,1,),EOF'


def test_092_mixed_logical_expr():
    """92. mixed logical expr"""
    assert Tokenizer.tokens('a && !b || c') == 'a,&&,!,b,||,c,EOF'


def test_093_mixed_when_arrow():
    """93. mixed when arrow"""
    assert Tokenizer.tokens('else -> 0') == 'else,->,0,EOF'


def test_094_error_hash():
    """94. error hash"""
    assert Tokenizer.tokens('#') == '#'


def test_095_error_question():
    """95. error question"""
    assert Tokenizer.tokens('?') == '?'


def test_096_illegal_escape_q():
    """96. illegal escape q"""
    assert Tokenizer.tokens('"a\\q"') == 'a\\q'


def test_097_illegal_escape_unicode():
    """97. illegal escape unicode"""
    assert Tokenizer.tokens('"a\\u0041"') == 'a\\u'


def test_098_unclose_string_eof():
    """98. unclose string eof"""
    assert Tokenizer.tokens('"abc') == 'abc'


def test_099_unclose_string_newline():
    """99. unclose string newline"""
    assert Tokenizer.tokens('"abc\n') == 'abc'


def test_100_unclose_string_after_escape_end():
    """100. unclose string after escape end"""
    assert Tokenizer.tokens('"abc\\') == 'abc\\'


