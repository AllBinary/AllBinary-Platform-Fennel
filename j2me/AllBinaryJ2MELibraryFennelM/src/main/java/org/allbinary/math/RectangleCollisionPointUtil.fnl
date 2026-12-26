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
;; package org.allbinary.math
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var RectangleCollisionPointUtil {})
(tset package.loaded "org.allbinary.math.RectangleCollisionPointUtil" RectangleCollisionPointUtil)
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
(var RectangleCollisionUtil (java_lazy "org.allbinary.math.RectangleCollisionUtil"))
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
(set RectangleCollisionPointUtil.__index RectangleCollisionPointUtil)
(set RectangleCollisionPointUtil.className "RectangleCollisionPointUtil")
(set RectangleCollisionPointUtil.javaClassName "org.allbinary.math.RectangleCollisionPointUtil")
(fn RectangleCollisionPointUtil._jinit [self]
  self)
(fn RectangleCollisionPointUtil.new [...]
  (var self (setmetatable {} RectangleCollisionPointUtil))
  (RectangleCollisionPointUtil._jinit self ...)
  self)
(fn RectangleCollisionPointUtil.allPointsInside [rectX1 rectY1 rectX2 rectY2 list_jf]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var rectangleCollisionUtil (RectangleCollisionUtil.getInstance))
  (var point nil)
  (do
    (var index (list_jf:size))
    (while (and (not jf_ret_17) (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0))
      (set point (. list_jf.objectArray (+ index 1)))
      (if (not (pick-values 1 (rectangleCollisionUtil:isInside rectX1 rectY1 rectX2 rectY2 (point:getX) (point:getY))))
        (do
          (set jf_ret_17 true) (set jf_val_17 false)))))
  (if jf_ret_17 jf_val_17
    (do
    true)))
(fn RectangleCollisionPointUtil.allPointsInsideCell [rectX1 rectY1 rectX2 rectY2 list_jf xCellSize yCellSize]
  (var jf_ret_20 false)
  (var jf_val_20 nil)
  (var rectangleCollisionUtil (RectangleCollisionUtil.getInstance))
  (var point nil)
  (do
    (var index (list_jf:size))
    (while (and (not jf_ret_20) (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0))
      (set point (. list_jf.objectArray (+ index 1)))
      (if (not (pick-values 1 (rectangleCollisionUtil:isInside rectX1 rectY1 rectX2 rectY2 (- (band (+ (* (point:getX) xCellSize) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (* (point:getY) yCellSize) 0x80000000) 0xFFFFFFFF) 0x80000000))))
        (do
          (set jf_ret_20 true) (set jf_val_20 false)))))
  (if jf_ret_20 jf_val_20
    (do
    true)))
RectangleCollisionPointUtil

