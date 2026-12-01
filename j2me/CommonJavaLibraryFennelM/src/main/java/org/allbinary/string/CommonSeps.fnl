;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;; 
;; Generated Code Do Not Modify
;; package org.allbinary.string
(var CommonSeps {})
(tset package.loaded "org.allbinary.string.CommonSeps" CommonSeps)
(require "java.lang.String")
(fn java_lazy [name]
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (. (require name) key)) "__newindex" (fn [_ key value]
      (tset (require name) key value))}))
(fn java_real [class]
  (var metatable (and (= (type class) "table") (getmetatable class)))
  (if (and metatable (rawget metatable "__jmodule"))
    (do
      (require metatable.__jmodule))
    (do
      class)))
(var JsType (java_lazy "jsinterop.annotations.JsType"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var JsMethod (java_lazy "jsinterop.annotations.JsMethod"))
(var JsProperty (java_lazy "jsinterop.annotations.JsProperty"))
(fn java_idiv [a b]
  (var q (/ a b))
  (if (< q 0)
    (do
      (math.ceil q))
    (do
      (math.floor q))))
(fn java_int [value]
  (if (= (type value) "string")
    (do
      (var (ok code) (pcall utf8.codepoint value))
      (if (and ok (not= code nil))
        (do
          code)
        (do
          (or (string.byte value) 0))))
    (do
      (if (< value 0)
        (do
          (math.tointeger (math.ceil value)))
        (do
          (math.tointeger (math.floor value)))))))
(set CommonSeps.__index CommonSeps)
(set CommonSeps.className "CommonSeps")
(set CommonSeps.javaClassName "org.allbinary.string.CommonSeps")
(fn CommonSeps._init_fields [self]
  (set self.NEW_LINE "\n")
  (set self.SEMICOLON ";")
  (set self.EQUALS "=")
  (set self.SPACE " ")
  (set self.COMMA ",")
  (set self.COLON ":")
  (set self.PERIOD ".")
  (set self.UNDERSCORE "_")
  (set self.COLON_SEP (tostring (: (: (StringMaker.new) "append" self.COLON) "append" self.SPACE)))
  (set self.COMMA_SEP (tostring (: (: (StringMaker.new) "append" self.COMMA) "append" self.SPACE)))
  (set self.PARENTHESIS_OPEN "(")
  (set self.PARENTHESIS_CLOSE ")")
  (set self.BRACE_OPEN "{")
  (set self.BRACE_CLOSE "}")
  (set self.BRACKET_OPEN "[")
  (set self.BRACKET_CLOSE "]")
  (set self.DASH "-")
  (set self.PERCENT "%")
  (set self.AMPERSAND "&")
  (set self.FORWARD_SLASH "/")
  (set self.BACK_SLASH "\\")
  (set self.QUESTION "?")
  (set self.QUOTE "\"")
  (set self.QUOTE_END "\",")
  (set self.COMMENT "//")
  (set self.INDENT "    "))
(fn CommonSeps._jinit [self]
  (CommonSeps._init_fields self)
  self)
(fn CommonSeps.new []
  (CommonSeps._jinit (setmetatable {} CommonSeps)))
(fn CommonSeps.getInstance []
  CommonSeps.instance_f)
(set CommonSeps.instance_f (CommonSeps.new))
CommonSeps

