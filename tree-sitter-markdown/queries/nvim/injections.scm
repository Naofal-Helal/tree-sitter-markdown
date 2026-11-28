(fenced_code_block
  [
    (info_string
      (language) @injection.language)
    (#set! injection.language "python")
  ]
  (code_fence_content) @injection.content)

((html_block) @injection.content
  (#set! injection.language "html")
  (#set! injection.combined)
  (#set! injection.include-children))

((minus_metadata) @injection.content
  (#set! injection.language "yaml")
  (#offset! @injection.content 1 0 -1 0)
  (#set! injection.include-children))

((plus_metadata) @injection.content
  (#set! injection.language "toml")
  (#offset! @injection.content 1 0 -1 0)
  (#set! injection.include-children))

([
  (inline)
  (pipe_table_cell)
] @injection.content
  (#set! injection.language "dyno_inline"))

((mention_value) @injection.content
    (#set! injection.language "python"))
    
((property_value) @injection.content
    (#set! injection.language "python"))
    
