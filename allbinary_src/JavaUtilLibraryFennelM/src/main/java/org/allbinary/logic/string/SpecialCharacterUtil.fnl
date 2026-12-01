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
;; package org.allbinary.logic.string
(var SpecialCharacterUtil {})
(tset package.loaded "org.allbinary.logic.string.SpecialCharacterUtil" SpecialCharacterUtil)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var MathData (java_lazy "org.allbinary.logic.math.MathData"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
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
(set SpecialCharacterUtil.__index SpecialCharacterUtil)
(set SpecialCharacterUtil.className "SpecialCharacterUtil")
(set SpecialCharacterUtil.javaClassName "org.allbinary.logic.string.SpecialCharacterUtil")
(fn SpecialCharacterUtil._jinit [self]
  self)
(fn SpecialCharacterUtil.new []
  (SpecialCharacterUtil._jinit (setmetatable {} SpecialCharacterUtil)))
(fn SpecialCharacterUtil.getHashMap []
  (var commonSeps (CommonSeps.getInstance))
  (var commonPhoneStrings (CommonPhoneStrings.getInstance))
  (var stringUtil (StringUtil.getInstance))
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put "!" stringUtil.EMPTY_STRING)
  (hashMap:put "@" stringUtil.EMPTY_STRING)
  (hashMap:put commonPhoneStrings.POUND stringUtil.EMPTY_STRING)
  (hashMap:put "$" stringUtil.EMPTY_STRING)
  (hashMap:put "%" stringUtil.EMPTY_STRING)
  (hashMap:put "^" stringUtil.EMPTY_STRING)
  (hashMap:put commonSeps.AMPERSAND stringUtil.EMPTY_STRING)
  (hashMap:put commonPhoneStrings.STAR stringUtil.EMPTY_STRING)
  (hashMap:put commonSeps.PARENTHESIS_OPEN stringUtil.EMPTY_STRING)
  (hashMap:put commonSeps.PARENTHESIS_CLOSE stringUtil.EMPTY_STRING)
  (hashMap:put commonSeps.DASH stringUtil.EMPTY_STRING)
  (hashMap:put commonSeps.UNDERSCORE stringUtil.EMPTY_STRING)
  (hashMap:put (. (MathData.getInstance) "PLUS") stringUtil.EMPTY_STRING)
  (hashMap:put commonSeps.EQUALS stringUtil.EMPTY_STRING)
  (hashMap:put "\\" stringUtil.EMPTY_STRING)
  (hashMap:put "|" stringUtil.EMPTY_STRING)
  (hashMap:put (. (AbPathData.getInstance) "EXTENSION_SEP") stringUtil.EMPTY_STRING)
  (hashMap:put "," stringUtil.EMPTY_STRING)
  (hashMap:put "<" stringUtil.EMPTY_STRING)
  (hashMap:put ">" stringUtil.EMPTY_STRING)
  (hashMap:put "?" stringUtil.EMPTY_STRING)
  (hashMap:put (. (AbPathData.getInstance) "SEPARATOR") stringUtil.EMPTY_STRING)
  (hashMap:put "~" stringUtil.EMPTY_STRING)
  (hashMap:put "`" stringUtil.EMPTY_STRING)
  hashMap)
SpecialCharacterUtil

