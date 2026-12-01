;; Generated Code Do Not Modify
;; package org.allbinary.graphics.font
(var FontDebugBase {})
(tset package.loaded "org.allbinary.graphics.font.FontDebugBase" FontDebugBase)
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
(var Font (java_lazy "javax.microedition.lcdui.Font"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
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
(set FontDebugBase.__index FontDebugBase)
(set FontDebugBase.className "FontDebugBase")
(set FontDebugBase.javaClassName "org.allbinary.graphics.font.FontDebugBase")
(fn FontDebugBase._init_fields [self]
  (set self.SET_FONT "setFont"))
(fn FontDebugBase._jinit [self]
  (FontDebugBase._init_fields self)
  self)
(fn FontDebugBase.new []
  (FontDebugBase._jinit (setmetatable {} FontDebugBase)))
(fn FontDebugBase.getInstance []
  FontDebugBase.instanceBase)
(fn FontDebugBase.debugMetrics [self currentFont convertedTextSize displayMetrics stringBuffer] nil)
(fn FontDebugBase.debugDpi [self densityDpi stringBuffer] nil)
(fn FontDebugBase.debugDimension [self currentFont convertedTextSize longestDimensionTotalPixels stringBuffer] nil)
(set FontDebugBase.instanceBase (FontDebugBase.new))
FontDebugBase

