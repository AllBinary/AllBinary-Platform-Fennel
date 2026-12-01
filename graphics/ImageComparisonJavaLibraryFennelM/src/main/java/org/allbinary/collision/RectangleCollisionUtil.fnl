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
;; package org.allbinary.collision
(var RectangleCollisionUtil {})
(tset package.loaded "org.allbinary.collision.RectangleCollisionUtil" RectangleCollisionUtil)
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
(var Rectangle (java_lazy "java.awt.Rectangle"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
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
(set RectangleCollisionUtil.__index RectangleCollisionUtil)
(set RectangleCollisionUtil.className "RectangleCollisionUtil")
(set RectangleCollisionUtil.javaClassName "org.allbinary.collision.RectangleCollisionUtil")
(fn RectangleCollisionUtil._jinit [self]
  self)
(fn RectangleCollisionUtil.new [...]
  (var self (setmetatable {} RectangleCollisionUtil))
  (RectangleCollisionUtil._jinit self ...)
  self)
(fn RectangleCollisionUtil.isCollision_j2_1 [rectangle point]
  (if (or (or (or (> (point:getX) (+ (java_int rectangle.x) (rectangle:getWidth))) (> (point:getY) (+ (java_int rectangle.y) (rectangle:getHeight)))) (< (point:getX) rectangle.x)) (< (point:getY) rectangle.y))
    (do
      false)
    (do
      true)))
(fn RectangleCollisionUtil.isCollision_j2_2 [rectangle1 rectangle2]
  (RectangleCollisionUtil.isCollision rectangle1.x rectangle1.y (+ rectangle1.x rectangle1.width) (+ rectangle1.y rectangle1.height) rectangle2.x rectangle2.y (+ rectangle2.x rectangle2.width) (+ rectangle2.y rectangle2.height)))
(fn RectangleCollisionUtil.isCollision_j8 [rectX1 rectY1 rectX2 rectY2 rect2X1 rect2Y1 rect2X2 rect2Y2]
  (if (or (or (or (>= rect2X1 rectX2) (>= rect2Y1 rectY2)) (<= rect2X2 rectX1)) (<= rect2Y2 rectY1))
    (do
      false)
    (do
      true)))
(fn RectangleCollisionUtil.isCollision [...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (RectangleCollisionUtil.isCollision_j2 ...))
    (do
      (if (= count 8)
        (do
          (RectangleCollisionUtil.isCollision_j8 ...))
        (do
          (error (.. "No method isCollision takes " (.. count " arguments")))
          (values))))))
(set RectangleCollisionUtil.isCollision__jdispatcher RectangleCollisionUtil.isCollision)
(fn RectangleCollisionUtil.isCollision_j2 [...]
  (var (java_a1 java_a2) ...)
  (if (and (and true (or (= java_a1 nil) (java_is java_a1 "Rectangle"))) (or (= java_a2 nil) (java_is java_a2 "GPoint")))
    (do
      (RectangleCollisionUtil.isCollision_j2_1 ...))
    (do
      (RectangleCollisionUtil.isCollision_j2_2 ...))))
RectangleCollisionUtil

