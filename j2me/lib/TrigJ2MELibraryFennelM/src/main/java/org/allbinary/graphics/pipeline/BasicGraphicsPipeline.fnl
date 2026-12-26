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
;; package org.allbinary.graphics.pipeline
(var BasicGraphicsPipeline {})
(tset package.loaded "org.allbinary.graphics.pipeline.BasicGraphicsPipeline" BasicGraphicsPipeline)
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
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
(var Angle (java_lazy "org.allbinary.math.Angle"))
(var NoDecimalTrigTable (java_lazy "org.allbinary.math.NoDecimalTrigTable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set BasicGraphicsPipeline.__index BasicGraphicsPipeline)
(set BasicGraphicsPipeline.className "BasicGraphicsPipeline")
(set BasicGraphicsPipeline.javaClassName "org.allbinary.graphics.pipeline.BasicGraphicsPipeline")
(fn BasicGraphicsPipeline._init_fields [self]
  (if (= self.pointBasicArrayList nil)
    (do
      (set self.pointBasicArrayList nil)))
  (set self.noDecimalTrigTable_pBasicGraphicsPipeline (NoDecimalTrigTable.getInstance)))
(fn BasicGraphicsPipeline._jinit [self points]
  (BasicGraphicsPipeline._init_fields self)
  (set self.pointBasicArrayList points)
  self)
(fn BasicGraphicsPipeline.new [...]
  (var self (setmetatable {} BasicGraphicsPipeline))
  (BasicGraphicsPipeline._jinit self ...)
  self)
(fn BasicGraphicsPipeline.setInitMatrix [self points]
  (set self.pointBasicArrayList points))
(fn BasicGraphicsPipeline.createMatrix [self] nil)
(fn BasicGraphicsPipeline.translate [self x y]
  (var newBasicArrayList (BasicArrayListD.new))
  (var size (self.pointBasicArrayList:size))
  (var pointFactory (PointFactory.getInstance))
  (var secondPoint nil)
  (for [index 0 (- size 1)]
    (set secondPoint (. self.pointBasicArrayList.objectArray (+ index 1)))
    (if (not (rawequal (secondPoint:getX) 1000))
      (do
        (newBasicArrayList:add (pointFactory:createXY (- (band (+ (+ (secondPoint:getX) x) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ (secondPoint:getY) y) 0x80000000) 0xFFFFFFFF) 0x80000000))))
      (do
        (newBasicArrayList:add secondPoint))))
  (set self.pointBasicArrayList newBasicArrayList))
(fn BasicGraphicsPipeline.rotateToAngle [self angle]
  (self:rotate (angle:getValue))
  (values))
(fn BasicGraphicsPipeline.rotate [self angle]
  (var newBasicArrayList (BasicArrayListD.new))
  (var secondPoint nil)
  (var y 0)
  (var secondX 0)
  (var secondY 0)
  (var point nil)
  (var pointFactory (PointFactory.getInstance))
  (var size (self.pointBasicArrayList:size))
  (var sin 0)
  (var cos 0)
  (for [index 0 (- size 1)]
    (set secondPoint (. self.pointBasicArrayList.objectArray (+ index 1)))
    (if (not (rawequal (secondPoint:getX) 1000))
      (do
        (set sin (self.noDecimalTrigTable_pBasicGraphicsPipeline:sin angle))
        (set cos (self.noDecimalTrigTable_pBasicGraphicsPipeline:cos angle))
        (set y (* (secondPoint:getY) sin))
        (set secondX (- (* (secondPoint:getX) cos) y))
        (set secondY (+ (* (secondPoint:getX) sin) (* (secondPoint:getY) cos)))
        (set point (pointFactory:createXY (java_idiv (- (band (+ secondX 0x80000000) 0xFFFFFFFF) 0x80000000) 10000) (java_idiv (- (band (+ secondY 0x80000000) 0xFFFFFFFF) 0x80000000) 10000)))
        (newBasicArrayList:add point))
      (do
        (newBasicArrayList:add secondPoint))))
  (set self.pointBasicArrayList newBasicArrayList))
(fn BasicGraphicsPipeline.mirror [self width]
  (var pointFactory (PointFactory.getInstance))
  (var halfWidth (// width (lshift 1 (band 1 31))))
  (var newBasicArrayList (BasicArrayListD.new))
  (var secondPoint nil)
  (var newX 0)
  (var point nil)
  (var size (self.pointBasicArrayList:size))
  (for [index 0 (- size 1)]
    (set secondPoint (. self.pointBasicArrayList.objectArray (+ index 1)))
    (if (not (rawequal (secondPoint:getX) 1000))
      (do
        (set newX 0)
        (if (> (secondPoint:getX) halfWidth)
          (do
            (set newX (- (band (+ (- halfWidth (- (secondPoint:getX) halfWidth)) 0x80000000) 0xFFFFFFFF) 0x80000000)))
          (do
            (set newX (- (band (+ (+ halfWidth (- halfWidth (secondPoint:getX))) 0x80000000) 0xFFFFFFFF) 0x80000000))))
        (set point (pointFactory:createXY newX (secondPoint:getY)))
        (newBasicArrayList:add point))
      (do
        (newBasicArrayList:add secondPoint))))
  (set self.pointBasicArrayList newBasicArrayList))
(fn BasicGraphicsPipeline.getMatrix [self]
  self.pointBasicArrayList)
BasicGraphicsPipeline

