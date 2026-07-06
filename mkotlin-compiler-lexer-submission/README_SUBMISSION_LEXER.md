# MKotlin Assignment 1A - Lexer Submission

Phần nộp này dùng cho chấm Lexer.

## File chính

- `src/grammar/MKotlin.g4`
- `tests/test_lexer.py` - 100 lexer cases
- `tests/utils.py`

## Cách chạy

```bash
python run.py setup
python run.py build
python run.py test-lexer
```

Trên Windows có thể dùng:

```bash
py -3 run.py setup
py -3 run.py build
py -3 run.py test-lexer
```

## Ghi chú

ANTLR dùng combined grammar nên `MKotlin.g4` vẫn chứa cả parser rules và lexer rules. Khi chấm Lexer, hệ thống chỉ cần chạy `test-lexer`.
