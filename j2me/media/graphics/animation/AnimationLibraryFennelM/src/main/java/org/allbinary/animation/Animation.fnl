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
;; package org.allbinary.animation
(var Animation {})
(tset package.loaded "org.allbinary.animation.Animation" Animation)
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
(var GL (java_lazy "javax.microedition.khronos.opengles.GL"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var BasicColorSetUtil (java_lazy "org.allbinary.graphics.color.BasicColorSetUtil"))
(var OpenGLSurfaceChangedInterface (java_lazy "org.allbinary.image.opengles.OpenGLSurfaceChangedInterface"))
(var AnimationInterface (require "org.allbinary.animation.AnimationInterface"))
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
(set Animation.__index Animation)
(set Animation.className "Animation")
(set Animation.javaClassName "org.allbinary.animation.Animation")
(set Animation.java_implements " AnimationInterface OpenGLSurfaceChangedInterface ")
(do
  (set Animation.java_interfaces (fn []
      [AnimationInterface OpenGLSurfaceChangedInterface])))
(fn Animation._init_fields [self]
  (set self.basicSetColorUtil (BasicColorSetUtil.getInstance))
  (set self.basicColor (. (BasicColorFactory.getInstance) "WHITE"))
  (if (= self.colorP nil)
    (do
      (set self.colorP 0)))
  (set self.changeBasicColorP (. (BasicColorFactory.getInstance) "NULL_COLOR"))
  (if (= self.changeColorP nil)
    (do
      (set self.changeColorP 0)))
  (if (= self.alphaP nil)
    (do
      (set self.alphaP 0))))
(fn Animation._jinit [self]
  (Animation._init_fields self)
  self)
(fn Animation.new [...]
  (var self (setmetatable {} Animation))
  (Animation._jinit self ...)
  self)
(fn Animation.setAlpha [self alpha]
  (set self.alphaP alpha))
(fn Animation.nextFrame [self] nil)
(fn Animation.paintXY [self graphics x y]
  (self.basicSetColorUtil:setBasicColorP3 graphics (self:getBasicColorP) (self:getColor))
  (values))
(fn Animation.paintThreedXYZ [self graphics x y z] nil)
(fn Animation.isThreed [self]
  false)
(fn Animation.getBasicColorP [self]
  self.basicColor)
(fn Animation.setBasicColorP [self basicColor]
  (set self.basicColor basicColor)
  (set self.colorP ((. (require "allbinary_java") "number_value") self.basicColor "intValue")))
(fn Animation.setBackgroundBasicColorP [self basicColor] nil)
(fn Animation.getChangeBasicColor [self]
  self.changeBasicColorP)
(fn Animation.changeBasicColor [self basicColor]
  (set self.changeBasicColorP basicColor)
  (set self.changeColorP ((. (require "allbinary_java") "number_value") self.changeBasicColorP "intValue")))
(fn Animation.getChangeColor [self]
  self.changeColorP)
(fn Animation.getColor [self]
  self.colorP)
(fn Animation.setScale [self scaleX scaleY]
  (var scaleX scaleX)
  (var scaleY scaleY)
  (set scaleX (+ scaleX 0.0))
  (set scaleY (+ scaleY 0.0)))
(fn Animation.setMaxScale [self maxScaleX maxScaleY]
  (var maxScaleX maxScaleX)
  (var maxScaleY maxScaleY)
  (set maxScaleX (+ maxScaleX 0.0))
  (set maxScaleY (+ maxScaleY 0.0)))
(tset Animation "set" (fn [self gl] nil))
(fn Animation.setDx [self dx] nil)
(fn Animation.getDx [self]
  0)
(fn Animation.setDy [self dy] nil)
(fn Animation.getDy [self]
  0)
Animation

