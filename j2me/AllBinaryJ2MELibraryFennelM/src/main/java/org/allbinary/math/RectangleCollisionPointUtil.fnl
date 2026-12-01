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
(var RectangleCollisionUtil (java_lazy "org.allbinary.math.RectangleCollisionUtil"))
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
  (var jf_ret_10 false)
  (var jf_val_10 nil)
  (var rectangleCollisionUtil (RectangleCollisionUtil.getInstance))
  (var point nil)
  (do
    (var index (list_jf:size))
    (while (and (not jf_ret_10) (>= ((fn []
      (set index (- index 1))
      index)) 0))
      (set point (. list_jf.objectArray (+ index 1)))
      (if (not (pick-values 1 (rectangleCollisionUtil:isInside rectX1 rectY1 rectX2 rectY2 (point:getX) (point:getY))))
        (do
          (set jf_ret_10 true) (set jf_val_10 false)))))
  (if jf_ret_10 jf_val_10
    (do
    true)))
(fn RectangleCollisionPointUtil.allPointsInsideCell [rectX1 rectY1 rectX2 rectY2 list_jf xCellSize yCellSize]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var rectangleCollisionUtil (RectangleCollisionUtil.getInstance))
  (var point nil)
  (do
    (var index (list_jf:size))
    (while (and (not jf_ret_13) (>= ((fn []
      (set index (- index 1))
      index)) 0))
      (set point (. list_jf.objectArray (+ index 1)))
      (if (not (pick-values 1 (rectangleCollisionUtil:isInside rectX1 rectY1 rectX2 rectY2 (* (point:getX) xCellSize) (* (point:getY) yCellSize))))
        (do
          (set jf_ret_13 true) (set jf_val_13 false)))))
  (if jf_ret_13 jf_val_13
    (do
    true)))
RectangleCollisionPointUtil

