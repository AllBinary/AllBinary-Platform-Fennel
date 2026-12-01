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
;; package org.allbinary.game.paint.help
(var UpdateMyFontProperties {})
(tset package.loaded "org.allbinary.game.paint.help.UpdateMyFontProperties" UpdateMyFontProperties)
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
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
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
(set UpdateMyFontProperties.__index UpdateMyFontProperties)
(set UpdateMyFontProperties.className "UpdateMyFontProperties")
(set UpdateMyFontProperties.javaClassName "org.allbinary.game.paint.help.UpdateMyFontProperties")
(fn UpdateMyFontProperties._init_fields [self]
  (set self.actionStringArray (: (StringUtil.getInstance) "getArrayInstance"))
  (set self.keymappingBeginWidthArray (. (NullUtil.getInstance) "NULL_INT_ARRAY"))
  (set self.actionStringDeltaXArray (. (NullUtil.getInstance) "NULL_INT_ARRAY"))
  (set self.inputDeltaXArray (. (NullUtil.getInstance) "NULL_INT_ARRAY_ARRAY"))
  (set self.sepArray (. (StringUtil.getInstance) "ONE_EMPTY_STRING_ARRAY_OF_ARRAYS"))
  (set self.sepWidthArray (. (NullUtil.getInstance) "NULL_INT_ARRAY_ARRAY"))
  (if (= self.charHeight nil)
    (do
      (set self.charHeight 0))))
(fn UpdateMyFontProperties._jinit [self]
  (UpdateMyFontProperties._init_fields self)
  self)
(fn UpdateMyFontProperties.new []
  (UpdateMyFontProperties._jinit (setmetatable {} UpdateMyFontProperties)))
UpdateMyFontProperties

