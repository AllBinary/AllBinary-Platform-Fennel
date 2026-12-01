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
(var VectorAnimationUtil {})
(tset package.loaded "org.allbinary.animation.VectorAnimationUtil" VectorAnimationUtil)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set VectorAnimationUtil.__index VectorAnimationUtil)
(set VectorAnimationUtil.className "VectorAnimationUtil")
(set VectorAnimationUtil.javaClassName "org.allbinary.animation.VectorAnimationUtil")
(fn VectorAnimationUtil.getInstance []
  VectorAnimationUtil.instance_f)
(fn VectorAnimationUtil._jinit [self]
  self)
(fn VectorAnimationUtil.new [...]
  (var self (setmetatable {} VectorAnimationUtil))
  (VectorAnimationUtil._jinit self ...)
  self)
(fn VectorAnimationUtil.toAnimationArrayFromListOfPointListWithPointsPerFrame [self vector pointsPerFrame]
  (var size (vector:size))
  (var points (java_new_array 0 size pointsPerFrame 2))
  (var nextBasicArrayList nil)
  (var framePoints nil)
  (for [index 0 (- size 1)]
    (set nextBasicArrayList (. vector.objectArray (+ index 1)))
    (set framePoints (self:toFrameArrayFromPointBasicArrayList nextBasicArrayList))
    (for [pointIndex 0 (- (or framePoints.n (length framePoints)) 1)]
      (tset (. (. points (+ index 1)) (+ pointIndex 1)) 1 (. (. framePoints (+ pointIndex 1)) 1))
      (tset (. (. points (+ index 1)) (+ pointIndex 1)) 2 (. (. framePoints (+ pointIndex 1)) 2))))
  points)
(fn VectorAnimationUtil.toAnimationArrayFromListOfPointList [self vector]
  (var size (vector:size))
  (var points (java_new_array 0 size 0 0))
  (var nextBasicArrayList nil)
  (var framePoints nil)
  (for [index 0 (- size 1)]
    (set nextBasicArrayList (. vector.objectArray (+ index 1)))
    (set framePoints (self:toFrameArrayFromPointBasicArrayList nextBasicArrayList))
    (tset points (+ index 1) (java_new_array 0 (or framePoints.n (length framePoints)) 2))
    (for [pointIndex 0 (- (or framePoints.n (length framePoints)) 1)]
      (tset (. (. points (+ index 1)) (+ pointIndex 1)) 1 (. (. framePoints (+ pointIndex 1)) 1))
      (tset (. (. points (+ index 1)) (+ pointIndex 1)) 2 (. (. framePoints (+ pointIndex 1)) 2))))
  points)
(fn VectorAnimationUtil.toFrameArrayFromPointBasicArrayList [self list_jf]
  (var points (java_new_array 0 (list_jf:size) 2))
  (var size (list_jf:size))
  (for [index 0 (- size 1)]
    (var nextPoint (. list_jf.objectArray (+ index 1)))
    (tset (. points (+ index 1)) 1 (nextPoint:getX))
    (tset (. points (+ index 1)) 2 (nextPoint:getY)))
  points)
(set VectorAnimationUtil.instance_f (VectorAnimationUtil.new))
VectorAnimationUtil

