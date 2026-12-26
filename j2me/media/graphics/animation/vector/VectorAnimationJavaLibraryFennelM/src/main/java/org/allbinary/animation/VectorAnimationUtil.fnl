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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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

