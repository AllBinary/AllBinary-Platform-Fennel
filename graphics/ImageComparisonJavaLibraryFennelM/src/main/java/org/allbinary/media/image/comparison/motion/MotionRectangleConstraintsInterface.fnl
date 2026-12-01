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
;; package org.allbinary.media.image.comparison.motion
(var MotionRectangleConstraintsInterface {})
(tset package.loaded "org.allbinary.media.image.comparison.motion.MotionRectangleConstraintsInterface" MotionRectangleConstraintsInterface)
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
(var Dimension (java_lazy "java.awt.Dimension"))
(var Rectangle (java_lazy "java.awt.Rectangle"))
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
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
(set MotionRectangleConstraintsInterface.__index MotionRectangleConstraintsInterface)
(set MotionRectangleConstraintsInterface.className "MotionRectangleConstraintsInterface")
(set MotionRectangleConstraintsInterface.javaClassName "org.allbinary.media.image.comparison.motion.MotionRectangleConstraintsInterface")
(fn MotionRectangleConstraintsInterface.getMaxMotionRectangles [self]
  (error "abstract method getMaxMotionRectangles")
  (values))
(fn MotionRectangleConstraintsInterface.getMinDimension [self]
  (error "abstract method getMinDimension")
  (values))
(fn MotionRectangleConstraintsInterface.getMinArea [self]
  (error "abstract method getMinArea")
  (values))
(fn MotionRectangleConstraintsInterface.getMaxDimension [self]
  (error "abstract method getMaxDimension")
  (values))
(fn MotionRectangleConstraintsInterface.isTooSmall [self rectangle]
  (error "abstract method isTooSmall")
  (values))
(fn MotionRectangleConstraintsInterface.isAreaTooSmall [self rectangle]
  (error "abstract method isAreaTooSmall")
  (values))
(fn MotionRectangleConstraintsInterface.isTooBig [self rectangle]
  (error "abstract method isTooBig")
  (values))
(fn MotionRectangleConstraintsInterface.isValid [self frame bufferedImage rectangle]
  (error "abstract method isValid")
  (values))
MotionRectangleConstraintsInterface

