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
(set MotionRectangleConstraints.__index MotionRectangleConstraints)
(set MotionRectangleConstraints.className "MotionRectangleConstraints")
(set MotionRectangleConstraints.javaClassName "org.allbinary.input.automation.module.MotionRectangleConstraints")
(set MotionRectangleConstraints.java_implements " MotionRectangleConstraintsInterface ")
(do
  (set MotionRectangleConstraints.java_interfaces (fn []
      [MotionRectangleConstraintsInterface])))
(fn MotionRectangleConstraints._init_fields [self]
  (if (= self.minDimension_pMotionRectangleConstraints nil)
    (do
      (set self.minDimension_pMotionRectangleConstraints nil)))
  (if (= self.maxDimension_pMotionRectangleConstraints nil)
    (do
      (set self.maxDimension_pMotionRectangleConstraints nil)))
  (if (= self.maxMotionRectangles_pMotionRectangleConstraints nil)
    (do
      (set self.maxMotionRectangles_pMotionRectangleConstraints 0)))
  (if (= self.minArea_pMotionRectangleConstraints nil)
    (do
      (set self.minArea_pMotionRectangleConstraints 0))))
(fn MotionRectangleConstraints._jinit [self]
  (MotionRectangleConstraints._init_fields self)
  self)
(fn MotionRectangleConstraints.new [...]
  (var self (setmetatable {} MotionRectangleConstraints))
  (MotionRectangleConstraints._jinit self ...)
  self)
(fn MotionRectangleConstraints.getMinDimension [self]
  self.minDimension_pMotionRectangleConstraints)
(fn MotionRectangleConstraints.getMaxDimension [self]
  self.maxDimension_pMotionRectangleConstraints)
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
  (set self.minDimension_pMotionRectangleConstraints minDimension))
(fn MotionRectangleConstraints.setMaxDimension [self maxDimension]
  (set self.maxDimension_pMotionRectangleConstraints maxDimension))
(fn MotionRectangleConstraints.getMaxMotionRectangles [self]
  self.maxMotionRectangles_pMotionRectangleConstraints)
(fn MotionRectangleConstraints.setMaxMotionRectangles [self maxMotionRectangles]
  (set self.maxMotionRectangles_pMotionRectangleConstraints maxMotionRectangles))
(fn MotionRectangleConstraints.getMinArea [self]
  self.minArea_pMotionRectangleConstraints)
(fn MotionRectangleConstraints.setMinArea [self minArea]
  (set self.minArea_pMotionRectangleConstraints minArea))
MotionRectangleConstraints

