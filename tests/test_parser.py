"""
Parser test cases for MKotlin compiler.
TODO: Implement 100 test cases for parser
"""

from tests.utils import Parser


# ========== Simple Test Cases (10 types) ==========
def test_empty_program():
    """1. Empty program"""
    assert Parser.parse("") == "success"


def test_hello_world():
    """2. Program with main function"""
    src = 'fun main() {\n    printString("Hello, World!")\n}'
    assert Parser.parse(src) == "success"


def test_data_class():
    """3. Data class declaration"""
    assert Parser.parse("data class Point(x: Int, y: Int)") == "success"


def test_val_decl():
    """4. Variable declaration"""
    assert Parser.parse("fun main() {\n  val x = 10\n}") == "success"


def test_var_with_type():
    """5. Variable with type annotation"""
    assert Parser.parse("fun main() {\n  var x: Int = 10\n}") == "success"


def test_if_else():
    """6. If statement"""
    src = "fun main() {\n  if (x > 0) printInt(1) else printInt(0)\n}"
    assert Parser.parse(src) == "success"


def test_while():
    """7. While statement"""
    src = "fun main() {\n  while (i < 10) {\n    i++\n  }\n}"
    assert Parser.parse(src) == "success"


def test_for_in_range():
    """8. For-in-range statement"""
    src = "fun main() {\n  for (i in 0 .. 9) {\n    printInt(i)\n  }\n}"
    assert Parser.parse(src) == "success"


def test_when():
    """9. When statement"""
    src = "fun main() {\n  when (d) {\n    1 -> printInt(1)\n    else -> printInt(0)\n  }\n}"
    assert Parser.parse(src) == "success"


def test_syntax_error():
    """10. Syntax error"""
    assert Parser.parse("fun main( {\n}") != "success"


# ========== Additional Test Cases (11-100) ==========
def test_011_only_newlines():
    """11. only newlines"""
    src = '\n\n'
    assert Parser.parse(src) == "success"


def test_012_layout_before_function():
    """12. layout before function"""
    src = '\n;\nfun main() {}'
    assert Parser.parse(src) == "success"


def test_013_two_top_level_functions_newline():
    """13. two top level functions newline"""
    src = 'fun a() {}\nfun b() {}'
    assert Parser.parse(src) == "success"


def test_014_data_class_one_member():
    """14. data class one member"""
    src = 'data class Point(x: Int)'
    assert Parser.parse(src) == "success"


def test_015_data_class_multiline_members():
    """15. data class multiline members"""
    src = 'data class User(\n  name: String,\n  age: Int\n)'
    assert Parser.parse(src) == "success"


def test_016_data_class_custom_type_member():
    """16. data class custom type member"""
    src = 'data class Box(value: Item)'
    assert Parser.parse(src) == "success"


def test_017_two_data_classes():
    """17. two data classes"""
    src = 'data class A(x: Int)\ndata class B(a: A)'
    assert Parser.parse(src) == "success"


def test_018_data_then_function():
    """18. data then function"""
    src = 'data class Point(x: Int, y: Int)\nfun main() {}'
    assert Parser.parse(src) == "success"


def test_019_func_empty_main():
    """19. func empty main"""
    src = 'fun main() {}'
    assert Parser.parse(src) == "success"


def test_020_func_unit_return():
    """20. func unit return"""
    src = 'fun main(): Unit {}'
    assert Parser.parse(src) == "success"


def test_021_func_int_return():
    """21. func int return"""
    src = 'fun answer(): Int { return 42 }'
    assert Parser.parse(src) == "success"


def test_022_func_one_param():
    """22. func one param"""
    src = 'fun square(x: Int): Int { return x * x }'
    assert Parser.parse(src) == "success"


def test_023_func_two_params():
    """23. func two params"""
    src = 'fun add(a: Int, b: Int): Int { return a + b }'
    assert Parser.parse(src) == "success"


def test_024_func_multiline_params():
    """24. func multiline params"""
    src = 'fun add(\n a: Int,\n b: Int\n): Int {\n return a + b\n}'
    assert Parser.parse(src) == "success"


def test_025_func_custom_param_type():
    """25. func custom param type"""
    src = 'fun distance(p: Point): Float { return 0.0 }'
    assert Parser.parse(src) == "success"


def test_026_val_typed():
    """26. val typed"""
    src = 'fun main() { val x: Int = 10 }'
    assert Parser.parse(src) == "success"


def test_027_var_typed_no_init():
    """27. var typed no init"""
    src = 'fun main() { var x: Int }'
    assert Parser.parse(src) == "success"


def test_028_var_inferred_init():
    """28. var inferred init"""
    src = 'fun main() { var x = 10 }'
    assert Parser.parse(src) == "success"


def test_029_many_var_decls_newline():
    """29. many var decls newline"""
    src = 'fun main() {\n val x = 1\n val y = 2\n var z: Int\n}'
    assert Parser.parse(src) == "success"


def test_030_many_var_decls_semicolon():
    """30. many var decls semicolon"""
    src = 'fun main() { val x = 1; val y = 2; var z = 3 }'
    assert Parser.parse(src) == "success"


def test_031_string_var_decl():
    """31. string var decl"""
    src = 'fun main() { val s: String = "hello" }'
    assert Parser.parse(src) == "success"


def test_032_boolean_var_decl():
    """32. boolean var decl"""
    src = 'fun main() { val ok: Boolean = true }'
    assert Parser.parse(src) == "success"


def test_033_float_var_decl():
    """33. float var decl"""
    src = 'fun main() { val pi: Float = 3.14 }'
    assert Parser.parse(src) == "success"


def test_034_simple_assignment():
    """34. simple assignment"""
    src = 'fun main() { x = 1 }'
    assert Parser.parse(src) == "success"


def test_035_right_associative_assignment_expr():
    """35. right associative assignment expr"""
    src = 'fun main() { x = y = 1 }'
    assert Parser.parse(src) == "success"


def test_036_member_assignment():
    """36. member assignment"""
    src = 'fun main() { p.x = 1 }'
    assert Parser.parse(src) == "success"


def test_037_deep_member_assignment():
    """37. deep member assignment"""
    src = 'fun main() { a.b.c = 1 }'
    assert Parser.parse(src) == "success"


def test_038_nested_call_statement():
    """38. nested call statement"""
    src = 'fun main() { printInt(add(1, 2)) }'
    assert Parser.parse(src) == "success"


def test_039_postfix_inc_statement():
    """39. postfix inc statement"""
    src = 'fun main() { i++ }'
    assert Parser.parse(src) == "success"


def test_040_postfix_dec_statement():
    """40. postfix dec statement"""
    src = 'fun main() { i-- }'
    assert Parser.parse(src) == "success"


def test_041_prefix_inc_statement():
    """41. prefix inc statement"""
    src = 'fun main() { ++i }'
    assert Parser.parse(src) == "success"


def test_042_arithmetic_precedence():
    """42. arithmetic precedence"""
    src = 'fun main() { val x = 1 + 2 * 3 - 4 / 2 % 2 }'
    assert Parser.parse(src) == "success"


def test_043_parenthesized_expr():
    """43. parenthesized expr"""
    src = 'fun main() { val x = (1 + 2) * 3 }'
    assert Parser.parse(src) == "success"


def test_044_unary_expr():
    """44. unary expr"""
    src = 'fun main() { val x = -a + +b }'
    assert Parser.parse(src) == "success"


def test_045_not_expr():
    """45. not expr"""
    src = 'fun main() { val ok = !done }'
    assert Parser.parse(src) == "success"


def test_046_comparison_expr():
    """46. comparison expr"""
    src = 'fun main() { val ok = x < 10 }'
    assert Parser.parse(src) == "success"


def test_047_comparison_lte_gte():
    """47. comparison lte gte"""
    src = 'fun main() { val ok = x <= y && y >= z }'
    assert Parser.parse(src) == "success"


def test_048_equality_expr():
    """48. equality expr"""
    src = 'fun main() { val ok = x == y || x != z }'
    assert Parser.parse(src) == "success"


def test_049_range_expr():
    """49. range expr"""
    src = 'fun main() { val r = 0 .. 9 }'
    assert Parser.parse(src) == "success"


def test_050_float_expr_forms():
    """50. float expr forms"""
    src = 'fun main() { val x = .5 + 1. + 2e3 + 4f }'
    assert Parser.parse(src) == "success"


def test_051_string_escape_expr():
    """51. string escape expr"""
    src = 'fun main() { val s = "a\\n" }'
    assert Parser.parse(src) == "success"


def test_052_member_access_chain():
    """52. member access chain"""
    src = 'fun main() { val x = p.address.zip }'
    assert Parser.parse(src) == "success"


def test_053_method_like_call_chain():
    """53. method like call chain"""
    src = 'fun main() { val x = obj.f(1).g(2) }'
    assert Parser.parse(src) == "success"


def test_054_constructor_call_expr():
    """54. constructor call expr"""
    src = 'fun main() { val p = Point(1, 2) }'
    assert Parser.parse(src) == "success"


def test_055_nested_block():
    """55. nested block"""
    src = 'fun main() { { val x = 1 } }'
    assert Parser.parse(src) == "success"


def test_056_if_block_no_else():
    """56. if block no else"""
    src = 'fun main() { if (x > 0) { printInt(x) } }'
    assert Parser.parse(src) == "success"


def test_057_if_single_stmt_no_else():
    """57. if single stmt no else"""
    src = 'fun main() { if (x > 0) printInt(x) }'
    assert Parser.parse(src) == "success"


def test_058_if_else_blocks():
    """58. if else blocks"""
    src = 'fun main() { if (x > 0) { printInt(1) } else { printInt(0) } }'
    assert Parser.parse(src) == "success"


def test_059_nested_if_else():
    """59. nested if else"""
    src = 'fun main() { if (a) if (b) printInt(1) else printInt(2) }'
    assert Parser.parse(src) == "success"


def test_060_if_expression_decl():
    """60. if expression decl"""
    src = 'fun main() { val x = if (ok) 1 else 2 }'
    assert Parser.parse(src) == "success"


def test_061_while_single_stmt():
    """61. while single stmt"""
    src = 'fun main() { while (i < 10) i++ }'
    assert Parser.parse(src) == "success"


def test_062_while_with_break_continue():
    """62. while with break continue"""
    src = 'fun main() { while (true) { if (done) break; continue } }'
    assert Parser.parse(src) == "success"


def test_063_for_expr_single_stmt():
    """63. for expr single stmt"""
    src = 'fun main() { for (i in items) printInt(i) }'
    assert Parser.parse(src) == "success"


def test_064_nested_loops():
    """64. nested loops"""
    src = 'fun main() { for (i in 0 .. 9) { while (j < i) { j++ } } }'
    assert Parser.parse(src) == "success"


def test_065_return_no_expr():
    """65. return no expr"""
    src = 'fun main() { return }'
    assert Parser.parse(src) == "success"


def test_066_return_expr():
    """66. return expr"""
    src = 'fun f(): Int { return 1 + 2 }'
    assert Parser.parse(src) == "success"


def test_067_return_if_expr():
    """67. return if expr"""
    src = 'fun f(): Int { return if (ok) 1 else 0 }'
    assert Parser.parse(src) == "success"


def test_068_when_statement_no_subject():
    """68. when statement no subject"""
    src = 'fun main() { when { x > 0 -> printInt(1)\n else -> printInt(0) } }'
    assert Parser.parse(src) == "success"


def test_069_when_statement_multiple_labels():
    """69. when statement multiple labels"""
    src = 'fun main() { when (x) { 1, 2 -> printInt(1)\n else -> printInt(0) } }'
    assert Parser.parse(src) == "success"


def test_070_when_statement_else_only():
    """70. when statement else only"""
    src = 'fun main() { when (x) { else -> printInt(0) } }'
    assert Parser.parse(src) == "success"


def test_071_when_expr_subject():
    """71. when expr subject"""
    src = 'fun main() { val y = when (x) { 1 -> 10\n else -> 0 } }'
    assert Parser.parse(src) == "success"


def test_072_when_expr_no_subject():
    """72. when expr no subject"""
    src = 'fun main() { val y = when { x > 0 -> 1\n else -> 0 } }'
    assert Parser.parse(src) == "success"


def test_073_when_expr_multiple_labels():
    """73. when expr multiple labels"""
    src = 'fun main() { val y = when (x) { 1, 2 -> 12\n else -> 0 } }'
    assert Parser.parse(src) == "success"


def test_074_when_expr_chained():
    """74. when expr chained"""
    src = 'fun main() { val y = when (x) { 1 -> when (z) { else -> 2 }\n else -> 0 } }'
    assert Parser.parse(src) == "success"


def test_075_blank_lines_in_block():
    """75. blank lines in block"""
    src = 'fun main() {\n\n val x = 1\n\n printInt(x)\n\n}'
    assert Parser.parse(src) == "success"


def test_076_semicolon_layout_mix():
    """76. semicolon layout mix"""
    src = 'fun main() { val x = 1;\n val y = 2; printInt(x + y) }'
    assert Parser.parse(src) == "success"


def test_077_newlines_inside_call_args():
    """77. newlines inside call args"""
    src = 'fun main() { printInt(\n 1 + 2\n ) }'
    assert Parser.parse(src) == "success"


def test_078_newlines_inside_paren_expr():
    """78. newlines inside paren expr"""
    src = 'fun main() { val x = (\n1 + 2\n) }'
    assert Parser.parse(src) == "success"


def test_079_newlines_inside_if_condition():
    """79. newlines inside if condition"""
    src = 'fun main() { if (\n x > 0\n ) printInt(x) }'
    assert Parser.parse(src) == "success"


def test_080_newlines_inside_for_header():
    """80. newlines inside for header"""
    src = 'fun main() { for (\n i in 0 .. 9\n ) printInt(i) }'
    assert Parser.parse(src) == "success"


def test_081_newlines_inside_when_subject():
    """81. newlines inside when subject"""
    src = 'fun main() { when (\n x\n ) { else -> printInt(0) } }'
    assert Parser.parse(src) == "success"


def test_082_invalid_top_level_var():
    """82. invalid top level var"""
    src = 'val x = 1'
    assert Parser.parse(src) != "success"


def test_083_invalid_missing_function_name():
    """83. invalid missing function name"""
    src = 'fun () {}'
    assert Parser.parse(src) != "success"


def test_084_invalid_missing_lparen():
    """84. invalid missing lparen"""
    src = 'fun main) {}'
    assert Parser.parse(src) != "success"


def test_085_invalid_missing_block():
    """85. invalid missing block"""
    src = 'fun main()'
    assert Parser.parse(src) != "success"


def test_086_invalid_val_without_initializer():
    """86. invalid val without initializer"""
    src = 'fun main() { val x }'
    assert Parser.parse(src) != "success"


def test_087_invalid_val_type_without_initializer():
    """87. invalid val type without initializer"""
    src = 'fun main() { val x: Int }'
    assert Parser.parse(src) != "success"


def test_088_invalid_data_member_missing_type():
    """88. invalid data member missing type"""
    src = 'data class Point(x)'
    assert Parser.parse(src) != "success"


def test_089_invalid_data_trailing_comma():
    """89. invalid data trailing comma"""
    src = 'data class Point(x: Int,)'
    assert Parser.parse(src) != "success"


def test_090_invalid_param_missing_type():
    """90. invalid param missing type"""
    src = 'fun f(x) {}'
    assert Parser.parse(src) != "success"


def test_091_invalid_param_trailing_comma():
    """91. invalid param trailing comma"""
    src = 'fun f(x: Int,) {}'
    assert Parser.parse(src) != "success"


def test_092_invalid_if_missing_condition():
    """92. invalid if missing condition"""
    src = 'fun main() { if () printInt(1) }'
    assert Parser.parse(src) != "success"


def test_093_invalid_if_expr_missing_else():
    """93. invalid if expr missing else"""
    src = 'fun main() { val x = if (ok) 1 }'
    assert Parser.parse(src) != "success"


def test_094_invalid_while_missing_condition():
    """94. invalid while missing condition"""
    src = 'fun main() { while () {} }'
    assert Parser.parse(src) != "success"


def test_095_invalid_for_missing_in():
    """95. invalid for missing in"""
    src = 'fun main() { for (i 0 .. 9) {} }'
    assert Parser.parse(src) != "success"


def test_096_invalid_when_expr_missing_else():
    """96. invalid when expr missing else"""
    src = 'fun main() { val x = when (y) { 1 -> 2 } }'
    assert Parser.parse(src) != "success"


def test_097_invalid_when_branch_missing_arrow():
    """97. invalid when branch missing arrow"""
    src = 'fun main() { when (x) { 1 printInt(1) } }'
    assert Parser.parse(src) != "success"


def test_098_invalid_missing_rhs_assignment():
    """98. invalid missing rhs assignment"""
    src = 'fun main() { x = }'
    assert Parser.parse(src) != "success"


def test_099_invalid_double_operator():
    """99. invalid double operator"""
    src = 'fun main() { val x = 1 + * 2 }'
    assert Parser.parse(src) != "success"


def test_100_invalid_unclosed_block():
    """100. invalid unclosed block"""
    src = 'fun main() { val x = 1 '
    assert Parser.parse(src) != "success"


