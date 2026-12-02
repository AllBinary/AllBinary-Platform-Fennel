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
;; package org.allbinary.input.automation.module
(var MotionRectangleConstraints {})
(tset package.loaded "org.allbinary.input.automation.module.MotionRectangleConstraints" MotionRectangleConstraints)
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
(var MotionRectangleConstraintsInterface (java_lazy "org.allbinary.media.image.comparison.motion.MotionRectangleConstraintsInterface"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set MotionRectangleConstraints.__index MotionRectangleConstraints)
(set MotionRectangleConstraints.className "MotionRectangleConstraints")
(set MotionRectangleConstraints.javaClassName "org.allbinary.input.automation.module.MotionRectangleConstraints")
(set MotionRectangleConstraints.java_implements " MotionRectangleConstraintsInterface ")
(do
  (set MotionRectangleConstraints.java_interfaces (fn []
      [MotionRectangleConstraintsInterface])))
(fn MotionRectangleConstraints._init_fields [self]
  (if (= self.minDimension nil)
    (do
      (set self.minDimension nil)))
  (if (= self.maxDimension nil)
    (do
      (set self.maxDimension nil)))
  (if (= self.maxMotionRectangles nil)
    (do
      (set self.maxMotionRectangles 0)))
  (if (= self.minArea nil)
    (do
      (set self.minArea 0))))
(fn MotionRectangleConstraints._jinit [self]
  (MotionRectangleConstraints._init_fields self)
  self)
(fn MotionRectangleConstraints.new [...]
  (var self (setmetatable {} MotionRectangleConstraints))
  (MotionRectangleConstraints._jinit self ...)
  self)
(fn MotionRectangleConstraints.getMinDimension [self]
  self.minDimension)
(fn MotionRectangleConstraints.getMaxDimension [self]
  self.maxDimension)
(fn MotionRectangleConstraints.isTooSmall [self rectangle]
  (if (or (< rectangle.width (. (self:getMinDimension) "width")) (< rectangle.height (. (self:getMinDimension) "height")))
    (do
      true)
    (do
      false)))
(fn MotionRectangleConstraints.isAreaTooSmall [self rectangle]
  (if (< (* rectangle.width rectangle.height) (self:getMinArea))
    (do
      true)
    (do
      false)))
(fn MotionRectangleConstraints.isTooBig [self rectangle]
  (if (or (> rectangle.width (. (self:getMaxDimension) "width")) (> rectangle.height (. (self:getMaxDimension) "height")))
    (do
      true)
    (do
      false)))
(fn MotionRectangleConstraints.isValid [self frame bufferedImage rectangle]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn MotionRectangleConstraints.setMinDimension [self minDimension]
  (set self.minDimension minDimension))
(fn MotionRectangleConstraints.setMaxDimension [self maxDimension]
  (set self.maxDimension maxDimension))
(fn MotionRectangleConstraints.getMaxMotionRectangles [self]
  self.maxMotionRectangles)
(fn MotionRectangleConstraints.setMaxMotionRectangles [self maxMotionRectangles]
  (set self.maxMotionRectangles maxMotionRectangles))
(fn MotionRectangleConstraints.getMinArea [self]
  self.minArea)
(fn MotionRectangleConstraints.setMinArea [self minArea]
  (set self.minArea minArea))
MotionRectangleConstraints

