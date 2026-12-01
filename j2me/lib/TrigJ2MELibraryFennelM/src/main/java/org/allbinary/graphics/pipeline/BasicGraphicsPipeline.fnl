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
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
(var Angle (java_lazy "org.allbinary.math.Angle"))
(var NoDecimalTrigTable (java_lazy "org.allbinary.math.NoDecimalTrigTable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set BasicGraphicsPipeline.__index BasicGraphicsPipeline)
(set BasicGraphicsPipeline.className "BasicGraphicsPipeline")
(set BasicGraphicsPipeline.javaClassName "org.allbinary.graphics.pipeline.BasicGraphicsPipeline")
(fn BasicGraphicsPipeline._init_fields [self]
  (if (= self.pointBasicArrayList nil)
    (do
      (set self.pointBasicArrayList nil)))
  (set self.noDecimalTrigTable (NoDecimalTrigTable.getInstance)))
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
        (newBasicArrayList:add (pointFactory:createXY (+ (secondPoint:getX) x) (+ (secondPoint:getY) y))))
      (do
        (newBasicArrayList:add secondPoint))))
  (set self.pointBasicArrayList newBasicArrayList))
(fn BasicGraphicsPipeline.rotateToAngle [self angle]
  (self:rotate (java_int (angle:getValue)))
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
        (set sin (self.noDecimalTrigTable:sin angle))
        (set cos (self.noDecimalTrigTable:cos angle))
        (set y (* (secondPoint:getY) sin))
        (set secondX (- (* (secondPoint:getX) cos) y))
        (set secondY (+ (* (secondPoint:getX) sin) (* (secondPoint:getY) cos)))
        (set point (pointFactory:createXY (java_idiv secondX 10000) (java_idiv secondY 10000)))
        (newBasicArrayList:add point))
      (do
        (newBasicArrayList:add secondPoint))))
  (set self.pointBasicArrayList newBasicArrayList))
(fn BasicGraphicsPipeline.mirror [self width]
  (var pointFactory (PointFactory.getInstance))
  (var halfWidth (// width (lshift 1 1)))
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
            (set newX (- halfWidth (- (secondPoint:getX) halfWidth))))
          (do
            (set newX (+ halfWidth (- halfWidth (secondPoint:getX))))))
        (set point (pointFactory:createXY newX (secondPoint:getY)))
        (newBasicArrayList:add point))
      (do
        (newBasicArrayList:add secondPoint))))
  (set self.pointBasicArrayList newBasicArrayList))
(fn BasicGraphicsPipeline.getMatrix [self]
  self.pointBasicArrayList)
BasicGraphicsPipeline

