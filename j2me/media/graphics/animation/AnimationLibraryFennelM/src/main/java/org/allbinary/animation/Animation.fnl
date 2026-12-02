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
(var GL (java_lazy "javax.microedition.khronos.opengles.GL"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var BasicColorSetUtil (java_lazy "org.allbinary.graphics.color.BasicColorSetUtil"))
(var OpenGLSurfaceChangedInterface (java_lazy "org.allbinary.image.opengles.OpenGLSurfaceChangedInterface"))
(var AnimationInterface (require "org.allbinary.animation.AnimationInterface"))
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
(fn Animation.setScale [self scaleX scaleY] nil)
(fn Animation.setMaxScale [self maxScaleX maxScaleY] nil)
(tset Animation "set" (fn [self gl] nil))
(fn Animation.setDx [self dx] nil)
(fn Animation.getDx [self]
  0)
(fn Animation.setDy [self dy] nil)
(fn Animation.getDy [self]
  0)
Animation

