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
;; package org.allbinary.data
(var CamelCaseUtil {})
(tset package.loaded "org.allbinary.data.CamelCaseUtil" CamelCaseUtil)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var Tokenizer (java_lazy "org.allbinary.logic.string.tokens.Tokenizer"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set CamelCaseUtil.__index CamelCaseUtil)
(set CamelCaseUtil.className "CamelCaseUtil")
(set CamelCaseUtil.javaClassName "org.allbinary.data.CamelCaseUtil")
(fn CamelCaseUtil._init_fields [self]
  (set self.commonSeps (CommonSeps.getInstance)))
(fn CamelCaseUtil._jinit [self]
  (CamelCaseUtil._init_fields self)
  self)
(fn CamelCaseUtil.new []
  (CamelCaseUtil._jinit (setmetatable {} CamelCaseUtil)))
(fn CamelCaseUtil.getInstance []
  CamelCaseUtil.instance_f)
(fn CamelCaseUtil.getAsCamelCase [self string_ stringBuilder]
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (stringBuilder:delete 0 (: stringBuilder "length"))
  (var list_jf (BasicArrayListD.new))
  (var tokenizer (Tokenizer.new self.commonSeps.UNDERSCORE))
  (tokenizer:getTokensFromString string_ list_jf)
  (var size (list_jf:size))
  (var word nil)
  (for [i 0 (- size 1)]
    (set word (list_jf:get i))
    (set word ((fn []
      (if (stringValidationUtil:isEmpty word)
        (do
          word)
        (do
          (tostring (: (: (StringMaker.new) "appendchar" (string.upper (string.sub word (+ 0 1) (+ 0 1)))) "append" (string.lower (string.sub word (+ 1 1))))))))))
    (stringBuilder:append word))
  (tostring stringBuilder))
(set CamelCaseUtil.instance_f (CamelCaseUtil.new))
CamelCaseUtil

