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
;; package org.allbinary.graphics.color
(var BasicColor {})
(tset package.loaded "org.allbinary.graphics.color.BasicColor" BasicColor)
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
(var JsConstructor (java_lazy "jsinterop.annotations.JsConstructor"))
(var JsProperty (java_lazy "jsinterop.annotations.JsProperty"))
(var BasicColorUtil (java_lazy "org.allbinary.graphics.color.BasicColorUtil"))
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
(set BasicColor.__index BasicColor)
(set BasicColor.className "BasicColor")
(set BasicColor.javaClassName "org.allbinary.graphics.color.BasicColor")
(fn BasicColor._init_fields [self]
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.value nil)
    (do
      (set self.value 0)))
  (if (= self.redComponent nil)
    (do
      (set self.redComponent 0.0)))
  (if (= self.greenComponent nil)
    (do
      (set self.greenComponent 0.0)))
  (if (= self.blueComponent nil)
    (do
      (set self.blueComponent 0.0)))
  (if (= self.alphaComponent nil)
    (do
      (set self.alphaComponent 0.0)))
  (if (= self.red nil)
    (do
      (set self.red 0)))
  (if (= self.green nil)
    (do
      (set self.green 0)))
  (if (= self.blue nil)
    (do
      (set self.blue 0)))
  (if (= self.alpha nil)
    (do
      (set self.alpha 0))))
(fn BasicColor._jinit [self alphaValue value name]
  (BasicColor._init_fields self)
  (set self.name_f name)
  (var tempValue 0)
  (var basicColorUtil (BasicColorUtil.getInstance))
  (if basicColorUtil.isAlpha
    (do
      (if basicColorUtil.ffOpaque
        (do
          (set tempValue (bor alphaValue value)))
        (do
          (set tempValue (bor 0x00000000 value)))))
    (do
      (set tempValue value)))
  (var alphaInt (band (// tempValue (lshift 1 24)) 255))
  (set self.alpha alphaInt)
  (set self.alphaComponent (/ (+ alphaInt 0.0) 255.0))
  (var redInt (band (// tempValue (lshift 1 16)) 255))
  (set self.red redInt)
  (set self.redComponent (/ (+ redInt 0.0) 255.0))
  (var greenInt (band (// tempValue (lshift 1 8)) 255))
  (set self.green greenInt)
  (set self.greenComponent (/ (+ greenInt 0.0) 255.0))
  (var blueInt (band tempValue 255))
  (set self.blue blueInt)
  (set self.blueComponent (/ (+ blueInt 0.0) 255.0))
  (set self.value tempValue)
  self)
(fn BasicColor.new [...]
  (var self (setmetatable {} BasicColor))
  (BasicColor._jinit self ...)
  self)
(fn BasicColor.intValue [self]
  self.value)
(fn BasicColor.toInt [self]
  self.value)
(fn BasicColor.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "BasicColor: ")
  (stringBuffer:append "Alpha: ")
  (stringBuffer:appendshort self.alpha)
  (stringBuffer:append " Red: ")
  (stringBuffer:appendshort self.red)
  (stringBuffer:append " Green: ")
  (stringBuffer:appendshort self.green)
  (stringBuffer:append " Blue: ")
  (stringBuffer:appendshort self.blue)
  (stringBuffer:append " Value: ")
  (stringBuffer:appendint self.value)
  (tostring stringBuffer))
(do
  (set BasicColor.__tostring (fn [self]
      (self:toString))))
(fn BasicColor.getName [self]
  self.name_f)
(fn BasicColor.getRedComponent [self]
  self.redComponent)
(fn BasicColor.getGreenComponent [self]
  self.greenComponent)
(fn BasicColor.getBlueComponent [self]
  self.blueComponent)
(fn BasicColor.getAlphaComponent [self]
  self.alphaComponent)
BasicColor

