; Run buttons in the gutter, in the form Zed reads: `@run` is the text the task gets as
; $ZED_SYMBOL and `tag` picks the entries of tasks.json that apply.

; `fn main`: run the file or package.
((function_declaration
  name: (_) @run
  (#eq? @run "main")) @_pelago-main
  (#set! tag pelago-main))

; A `test "name" { }` block: run it by its name.
(test_declaration
  name: (string_literal
    (string_content) @run)
  (#set! tag pelago-test)) @_pelago-test
