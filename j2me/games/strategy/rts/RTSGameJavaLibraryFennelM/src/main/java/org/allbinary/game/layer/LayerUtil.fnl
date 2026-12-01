;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2003 AllBinary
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
;; package org.allbinary.game.layer
(var LayerUtil {})
(tset package.loaded "org.allbinary.game.layer.LayerUtil" LayerUtil)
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
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var PositionStrings (java_lazy "org.allbinary.math.PositionStrings"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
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
(set LayerUtil.__index LayerUtil)
(set LayerUtil.className "LayerUtil")
(set LayerUtil.javaClassName "org.allbinary.game.layer.LayerUtil")
(fn LayerUtil._jinit [self]
  self)
(fn LayerUtil.new []
  (LayerUtil._jinit (setmetatable {} LayerUtil)))
(fn LayerUtil.toString [hashtable x y z]
  (var commonSeps (CommonSeps.getInstance))
  (var positionStrings (PositionStrings.getInstance))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append LayerUtil.HASHTABLE)
  (stringBuffer:append (: (StringUtil.getInstance) "toString" hashtable))
  (stringBuffer:append commonSeps.SPACE)
  (stringBuffer:append positionStrings.X_LABEL)
  (stringBuffer:appendint x)
  (stringBuffer:append commonSeps.SPACE)
  (stringBuffer:append positionStrings.Y_LABEL)
  (stringBuffer:appendint y)
  (stringBuffer:append commonSeps.SPACE)
  (stringBuffer:append positionStrings.Z_LABEL)
  (stringBuffer:appendint z)
  (tostring stringBuffer))
(set LayerUtil.HASHTABLE "Hashtable: ")
LayerUtil

