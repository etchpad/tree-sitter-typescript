; Function signatures
(function_signature
  name: (identifier) @name) @definition.function

; Method signatures
(method_signature
  name: (property_identifier) @name) @definition.method

(abstract_method_signature
  name: (property_identifier) @name) @definition.method

; Classes
(class_declaration
  name: (type_identifier) @name) @definition.class

(abstract_class_declaration
  name: (type_identifier) @name) @definition.class

; Functions
(function_declaration
  name: (identifier) @name) @definition.function

; Methods
(method_definition
  name: (property_identifier) @name) @definition.method

; Interfaces
(interface_declaration
  name: (type_identifier) @name) @definition.interface

; Enums
(enum_declaration
  name: (identifier) @name) @definition.enum

; Type aliases
(type_alias_declaration
  name: (type_identifier) @name) @definition.type

; Modules / namespaces
(module
  name: (identifier) @name) @definition.module

; Field definitions
(public_field_definition
  name: (property_identifier) @name) @definition.field

(property_signature
  name: (property_identifier) @name) @definition.field

; Method/function calls
(call_expression
  function: (identifier) @name) @reference.call

(call_expression
  function: (member_expression
    property: (property_identifier) @name)) @reference.call

; Class instantiation
(new_expression
  constructor: (identifier) @name) @reference.class

; Type references
(type_annotation
  (type_identifier) @name) @reference.type

; Implements / extends (class heritage)
(class_heritage
  (extends_clause
    value: (identifier) @name)) @reference.implementation

(class_heritage
  (implements_clause
    (type_identifier) @name)) @reference.implementation
