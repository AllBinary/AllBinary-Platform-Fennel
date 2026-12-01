;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
;; package org.allbinary.graphics.font
(var MyFontProcessor {})
(tset package.loaded "org.allbinary.graphics.font.MyFontProcessor" MyFontProcessor)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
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
(set MyFontProcessor.__index MyFontProcessor)
(set MyFontProcessor.className "MyFontProcessor")
(set MyFontProcessor.javaClassName "org.allbinary.graphics.font.MyFontProcessor")
(fn MyFontProcessor._jinit [self]
  self)
(fn MyFontProcessor.new []
  (MyFontProcessor._jinit (setmetatable {} MyFontProcessor)))
(fn MyFontProcessor.defaultCharWidth [font]
  (font:charWidth "C"))
(fn MyFontProcessor.defaultStringWidth [font size]
  (* (MyFontProcessor.defaultCharWidth font) size))
(fn MyFontProcessor.getInstance []
  MyFontProcessor.instance_f)
(fn MyFontProcessor.process [self graphics] nil)
(set MyFontProcessor.instance_f (MyFontProcessor.new))
MyFontProcessor

