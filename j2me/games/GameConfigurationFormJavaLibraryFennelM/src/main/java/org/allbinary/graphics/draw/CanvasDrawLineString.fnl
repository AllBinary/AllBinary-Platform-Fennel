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
;; package org.allbinary.graphics.draw
(var CanvasDrawLineString {})
(tset package.loaded "org.allbinary.graphics.draw.CanvasDrawLineString" CanvasDrawLineString)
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
(var MyFontProcessor (java_lazy "org.allbinary.graphics.font.MyFontProcessor"))
(var UpdateMyFontInterface (java_lazy "org.allbinary.graphics.font.UpdateMyFontInterface"))
(var UpdateMyFontProcessor (java_lazy "org.allbinary.graphics.font.UpdateMyFontProcessor"))
(var DrawStringUtil (java_lazy "org.allbinary.graphics.draw.DrawStringUtil"))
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
(set CanvasDrawLineString.__index CanvasDrawLineString)
(set CanvasDrawLineString.className "CanvasDrawLineString")
(set CanvasDrawLineString.javaClassName "org.allbinary.graphics.draw.CanvasDrawLineString")
(set CanvasDrawLineString.java_implements " UpdateMyFontInterface ")
(do
  (set CanvasDrawLineString.java_interfaces (fn []
      [UpdateMyFontInterface])))
(fn CanvasDrawLineString._init_fields [self]
  (set self.drawStringUtil (DrawStringUtil.getInstance))
  (set self.myFontProcessor (UpdateMyFontProcessor.new self))
  (if (= self.x nil)
    (do
      (set self.x 0)))
  (if (= self.y nil)
    (do
      (set self.y 0)))
  (set self.fontHeight 0))
(fn CanvasDrawLineString._jinit [self x y]
  (CanvasDrawLineString._init_fields self)
  (set self.x x)
  (set self.y y)
  self)
(fn CanvasDrawLineString.new [...]
  (var self (setmetatable {} CanvasDrawLineString))
  (CanvasDrawLineString._jinit self ...)
  self)
(fn CanvasDrawLineString.updateMeasurement [self graphics]
  (var font (graphics:getFont))
  (set self.fontHeight (font:getHeight))
  (set self.myFontProcessor (MyFontProcessor.getInstance)))
(fn CanvasDrawLineString.paint [self graphics string_ line]
  (self.myFontProcessor:process graphics)
  (self.drawStringUtil:drawCenterString graphics string_ 0 (length string_) self.x (+ self.y (* line self.fontHeight)))
  (values))
(set CanvasDrawLineString.NULL_CANVAS_DRAW_LINE_STRING (CanvasDrawLineString.new 0 0))
CanvasDrawLineString

