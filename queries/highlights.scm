; Identifiers

(type_identifier) @type
(predefined_type) @type.builtin
(property_identifier) @property

; Identifier conventions

; Assume all-caps names are constants
((identifier) @constant
 (#match? @constant "^[A-Z][A-Z\\d_]+$"))

; Assume uppercase names are types
((identifier) @type
 (#match? @type "^[A-Z]"))

; Function calls

(call_expression
  function: (identifier) @function)
(call_expression
  function: (member_expression
    property: (property_identifier) @function.method))

; Function definitions

(function_declaration
  name: (identifier) @function)
(generator_function_declaration
  name: (identifier) @function)

; Comments

(comment) @comment

; Brackets

"(" @punctuation.bracket
")" @punctuation.bracket
"[" @punctuation.bracket
"]" @punctuation.bracket
"{" @punctuation.bracket
"}" @punctuation.bracket

(type_arguments
  "<" @punctuation.bracket
  ">" @punctuation.bracket)
(type_parameters
  "<" @punctuation.bracket
  ">" @punctuation.bracket)

; Delimiters

"." @punctuation.delimiter
"," @punctuation.delimiter
";" @punctuation.delimiter
":" @punctuation.delimiter
"?." @punctuation.delimiter

; Parameters

(required_parameter (identifier) @variable.parameter)
(optional_parameter (identifier) @variable.parameter)

; Keywords

[ "abstract"
  "as"
  "async"
  "await"
  "break"
  "case"
  "catch"
  "class"
  "const"
  "continue"
  "debugger"
  "declare"
  "default"
  "delete"
  "do"
  "else"
  "enum"
  "export"
  "extends"
  "finally"
  "for"
  "from"
  "function"
  "get"
  "if"
  "implements"
  "import"
  "in"
  "instanceof"
  "interface"
  "keyof"
  "let"
  "namespace"
  "new"
  "of"
  "override"
  "private"
  "protected"
  "public"
  "readonly"
  "return"
  "satisfies"
  "set"
  "static"
  "switch"
  "throw"
  "try"
  "type"
  "typeof"
  "var"
  "void"
  "while"
  "with"
  "yield"
] @keyword

; Built-in variables

(this) @variable.builtin
(super) @variable.builtin

; Literals

(string) @string
(template_string) @string
(number) @number
(escape_sequence) @escape
(regex) @string

; Constants

(true) @constant.builtin
(false) @constant.builtin
(null) @constant.builtin
(undefined) @constant.builtin

; Decorators

(decorator) @attribute

; Operators

"*" @operator
"+" @operator
"-" @operator
"/" @operator
"%" @operator
"**" @operator
"!" @operator
"~" @operator
"==" @operator
"===" @operator
"!=" @operator
"!==" @operator
">" @operator
"<" @operator
">=" @operator
"<=" @operator
"&&" @operator
"||" @operator
"??" @operator
"=" @operator
"+=" @operator
"-=" @operator
"*=" @operator
"/=" @operator
"%=" @operator
"&" @operator
"|" @operator
"^" @operator
">>" @operator
"<<" @operator
">>>" @operator
"=>" @operator
"..." @operator
