; extends
; NEVO colors declarations (storage.type in VS Code) orange and control keywords teal.
; nvim-treesitter puts both in @keyword, so split declarations out. Under any other
; colorscheme these fall back to @keyword / @operator.

[
  "const"
  "let"
  "var"
] @keyword.declaration

"=>" @operator.arrow
