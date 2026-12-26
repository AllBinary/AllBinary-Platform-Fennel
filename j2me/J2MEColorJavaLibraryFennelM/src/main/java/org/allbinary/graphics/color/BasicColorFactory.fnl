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
(var BasicColorFactory {})
(tset package.loaded "org.allbinary.graphics.color.BasicColorFactory" BasicColorFactory)
(require "java.lang.String")
(fn java_lazy [name]
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
(fn java_real [class]
  (var metatable (and (= (type class) "table") (getmetatable class)))
  (if (and metatable (rawget metatable "__jmodule"))
    (do
      (require metatable.__jmodule))
    (do
      class)))
(var JsType (java_lazy "jsinterop.annotations.JsType"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var JsMethod (java_lazy "jsinterop.annotations.JsMethod"))
(var JsProperty (java_lazy "jsinterop.annotations.JsProperty"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorUtil (java_lazy "org.allbinary.graphics.color.BasicColorUtil"))
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set BasicColorFactory.__index BasicColorFactory)
(set BasicColorFactory.className "BasicColorFactory")
(set BasicColorFactory.javaClassName "org.allbinary.graphics.color.BasicColorFactory")
(fn BasicColorFactory._init_fields [self]
  (set self.NULL_COLOR (self:createInstanceARGB 255 255 255 255 "null color"))
  (set self.TAN (self:createInstance 0xE9D8B5))
  (set self.SKIN_PINK (self:createInstance 0xFDCECE))
  (set self.RED (self:createInstanceAN (. (BasicColorUtil.getInstance) "ALPHA") 0xFF0000 "red"))
  (set self.LIGHT_RED (self:createInstanceAN (. (BasicColorUtil.getInstance) "ALPHA") 0xFFA0A0 "light red"))
  (set self.DARK_GREEN (self:createInstance 0x00FF00))
  (set self.GREEN (self:createInstanceAN (. (BasicColorUtil.getInstance) "ALPHA") 0x00DD00 "green"))
  (set self.LIGHT_GREEN (self:createInstance 0x007700))
  (set self.PURPLE (self:createInstanceAN (. (BasicColorUtil.getInstance) "ALPHA") 0x400040 "purple"))
  (set self.BLUE (self:createInstanceAN (. (BasicColorUtil.getInstance) "ALPHA") 0x0000FF "blue"))
  (set self.LIGHT_BLUE (self:createInstance 0x00aaff))
  (set self.VERY_LIGHT_BLUE (self:createInstance 0x000033))
  (set self.PUCE (self:createInstance 0xFF00AA))
  (set self.AQUA (self:createInstance 0x00FFFF))
  (set self.YELLOW (self:createInstanceAN (. (BasicColorUtil.getInstance) "ALPHA") 0xFFFF00 "yellow"))
  (set self.PINK (self:createInstance 0xFF00FF))
  (set self.BLACK (self:createInstanceAN (. (BasicColorUtil.getInstance) "ALPHA") 0x000000 "black"))
  (set self.GREY (self:createInstanceAN (. (BasicColorUtil.getInstance) "ALPHA") 0xAAAAAA "grey"))
  (set self.LIGHT_GREY (self:createInstance 0xC0C0C0))
  (set self.DARK_GREY (self:createInstance 0x404040))
  (set self.ORANGE (self:createInstance 0xe07718))
  (set self.BROWN (self:createInstance 0x956B00))
  (set self.WHITE (self:createInstance 0xFFFFFF))
  (set self.TRANSPARENT_COLOR (self:createInstanceAN 0x00000000 0x000000 (. (StringUtil.getInstance) "EMPTY_STRING")))
  (set self.TRANSPARENT_GREY (self:createInstanceAN 0x52000000 0xECECEC (. (StringUtil.getInstance) "EMPTY_STRING")))
  (set self.TRANSPARENT_BLACK (self:createInstanceAN 0x52000000 0x000000 (. (StringUtil.getInstance) "EMPTY_STRING")))
  (set self.TRANSPARENT_RED (self:createInstanceAN 0x52000000 0xFF0000 (. (StringUtil.getInstance) "EMPTY_STRING")))
  (set self.CLEAR_COLOR self.BLACK)
  (set self.BORDER_COLOR self.WHITE))
(fn BasicColorFactory._jinit [self]
  (BasicColorFactory._init_fields self)
  self)
(fn BasicColorFactory.new []
  (BasicColorFactory._jinit (setmetatable {} BasicColorFactory)))
(fn BasicColorFactory.getInstance []
  BasicColorFactory.instance_f)
(fn BasicColorFactory.createInstance [self value]
  (BasicColor.new (. (BasicColorUtil.getInstance) "ALPHA") value (. (StringUtil.getInstance) "EMPTY_STRING")))
(fn BasicColorFactory.createInstanceA [self alphaValue value]
  (BasicColor.new alphaValue value (. (StringUtil.getInstance) "EMPTY_STRING")))
(fn BasicColorFactory.createInstanceAN [self alphaValue value name]
  (BasicColor.new alphaValue value name))
(fn BasicColorFactory.createInstanceARGB [self alphaValue r g b name]
  (var ALPHA_MASK (- 0xFF000000 0x100000000))
  (BasicColor.new alphaValue (- (band (+ (+ (+ (+ (band (- (band (+ (lshift alphaValue (band 24 31)) 0x80000000) 0xffffffff) 0x80000000) ALPHA_MASK) (band (- (band (+ (lshift r (band 16 31)) 0x80000000) 0xffffffff) 0x80000000) 0x00FF0000)) (band (- (band (+ (lshift g (band 8 31)) 0x80000000) 0xffffffff) 0x80000000) 0x0000FF00)) (band b 0x000000FF)) 0x80000000) 0xFFFFFFFF) 0x80000000) (. (StringUtil.getInstance) "EMPTY_STRING")))
(set BasicColorFactory.instance_f (BasicColorFactory.new))
BasicColorFactory

