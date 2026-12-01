;; extends

; gopls calls these plain keywords (priority 125-127), which hid the theme's
; import colour, moonfly's red
([
  "import"
  "package"
] @keyword.import
  (#set! priority 130))
