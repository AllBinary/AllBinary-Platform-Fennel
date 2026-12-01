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
;; package org.allbinary.animation.image
(var ImageArrayRotationAnimationInfo {})
(tset package.loaded "org.allbinary.animation.image.ImageArrayRotationAnimationInfo" ImageArrayRotationAnimationInfo)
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
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var AngleInfo (java_lazy "org.allbinary.math.AngleInfo"))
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
(set ImageArrayRotationAnimationInfo.__index ImageArrayRotationAnimationInfo)
(set ImageArrayRotationAnimationInfo.className "ImageArrayRotationAnimationInfo")
(set ImageArrayRotationAnimationInfo.javaClassName "org.allbinary.animation.image.ImageArrayRotationAnimationInfo")
(fn ImageArrayRotationAnimationInfo._init_fields [self]
  (if (= self.imageArray nil)
    (do
      (set self.imageArray nil)))
  (if (= self.angleIncrement nil)
    (do
      (set self.angleIncrement 0)))
  (if (= self.totalAngle nil)
    (do
      (set self.totalAngle 0)))
  (if (= self.dx nil)
    (do
      (set self.dx 0)))
  (if (= self.dy nil)
    (do
      (set self.dy 0))))
(fn ImageArrayRotationAnimationInfo._jinit [self imageArray angleIncrement totalAngle dx dy]
  (ImageArrayRotationAnimationInfo._init_fields self)
  (set self.imageArray imageArray)
  (set self.angleIncrement angleIncrement)
  (set self.totalAngle totalAngle)
  (set self.dx dx)
  (set self.dy dy)
  self)
(fn ImageArrayRotationAnimationInfo.new [...]
  (var self (setmetatable {} ImageArrayRotationAnimationInfo))
  (ImageArrayRotationAnimationInfo._jinit self ...)
  self)
(fn ImageArrayRotationAnimationInfo.setImageArray [self imageArray]
  (set self.imageArray imageArray))
(fn ImageArrayRotationAnimationInfo.getImageArray [self]
  self.imageArray)
(fn ImageArrayRotationAnimationInfo.getAngleInfoP [self]
  (AngleInfo.getInstance self.angleIncrement))
(fn ImageArrayRotationAnimationInfo.setTotalAngle [self totalAngle]
  (set self.totalAngle totalAngle))
(fn ImageArrayRotationAnimationInfo.getTotalAngle [self]
  self.totalAngle)
(fn ImageArrayRotationAnimationInfo.setDx [self dx]
  (set self.dx dx))
(fn ImageArrayRotationAnimationInfo.getDx [self]
  self.dx)
(fn ImageArrayRotationAnimationInfo.setDy [self dy]
  (set self.dy dy))
(fn ImageArrayRotationAnimationInfo.getDy [self]
  self.dy)
ImageArrayRotationAnimationInfo

