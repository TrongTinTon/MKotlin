# MKotlin Assignment 1B - Parser Submission

Phần nộp này dùng cho chấm Parser.

## File chính

- `src/grammar/MKotlin.g4`
- `tests/test_parser.py` - 100 parser cases
- `tests/utils.py`

## Cách chạy

```bash
python run.py setup
python run.py build
python run.py test-parser
```

Trên Windows có thể dùng:

```bash
py -3 run.py setup
py -3 run.py build
py -3 run.py test-parser
```

## Ghi chú

ANTLR dùng combined grammar nên `MKotlin.g4` vẫn chứa lexer rules. Parser luôn cần lexer để tạo token stream, vì vậy không thể tách vật lý thành hai grammar độc lập nếu project đang dùng `grammar MKotlin;`.
