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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var VectorAnimation {})
(tset package.loaded "org.allbinary.animation.VectorAnimation" VectorAnimation)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var NullImage (java_lazy "javax.microedition.lcdui.NullImage"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var PrimitiveIntUtil (java_lazy "org.allbinary.logic.math.PrimitiveIntUtil"))
(var CircularIndexUtil (java_lazy "org.allbinary.util.CircularIndexUtil"))
(var IndexedAnimation (require "org.allbinary.animation.IndexedAnimation"))
(var VectorAnimationInterface (require "org.allbinary.animation.VectorAnimationInterface"))
(var AnimationBehavior (java_lazy "org.allbinary.animation.AnimationBehavior"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_9 false)
  (var jf_val_9 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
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
  (if jf_ret_11 jf_val_11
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
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
(fn java_super [class name count]
  (var jf_ret_20 false)
  (var jf_val_20 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_20) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_20 true) (set jf_val_20 method)))
    (when (not jf_ret_20)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_20 true) (set jf_val_20 method)))
      (when (not jf_ret_20)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_20 jf_val_20
    (do
    (. class name))))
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
(set VectorAnimation.__index VectorAnimation)
(set VectorAnimation.className "VectorAnimation")
(set VectorAnimation.javaClassName "org.allbinary.animation.VectorAnimation")
(setmetatable VectorAnimation {"__index" IndexedAnimation})
(set VectorAnimation.java_implements " VectorAnimationInterface ")
(do
  (set VectorAnimation.java_interfaces (fn []
      [VectorAnimationInterface])))
(fn VectorAnimation._init_fields [self]
  (set self.currentPoints (. (NullUtil.getInstance) "NULL_INT_ARRAY_ARRAY_ARRAY"))
  (set self.circularIndexUtil (CircularIndexUtil.createInstance 0)))
(fn VectorAnimation.createVectorAnimation [currentPoints2 basicColor animationBehavior]
  (var currentPoints (java_new_array 0 1 (or currentPoints2.n (length currentPoints2)) 2))
  (var size (or currentPoints2.n (length currentPoints2)))
  (for [index 0 (- size 1)]
    (tset (. (. currentPoints 1) (+ index 1)) 1 (. (. currentPoints2 (+ index 1)) 1))
    (tset (. (. currentPoints 1) (+ index 1)) 2 (. (. currentPoints2 (+ index 1)) 2)))
  (VectorAnimation.new currentPoints basicColor animationBehavior))
(fn VectorAnimation._jinit [self currentPoints basicColor animationBehavior]
  (java_super_init IndexedAnimation self animationBehavior)
  (VectorAnimation._init_fields self)
  (self:setPoints currentPoints)
  (self:setBasicColorP basicColor)
  self)
(fn VectorAnimation.new [...]
  (var self (setmetatable {} VectorAnimation))
  (VectorAnimation._jinit self ...)
  self)
(fn VectorAnimation.setBasicColorP [self basicColor]
  (var changed false)
  (if (or (rawequal (self:getBasicColorP) nil) (not (rawequal ((. (require "allbinary_java") "number_value") (self:getBasicColorP) "intValue") ((. (require "allbinary_java") "number_value") basicColor "intValue"))))
    (do
      (set changed true)))
  ((java_super IndexedAnimation "setBasicColorP" 1) self basicColor)
  (if changed
    (do
      (self:updateModifiers))))
(do
  (java_overload VectorAnimation "setBasicColorP" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicColor"))))))
(fn VectorAnimation.changeBasicColor [self basicColor]
  (var changed false)
  (if (or (rawequal (self:getChangeBasicColor) nil) (not (rawequal ((. (require "allbinary_java") "number_value") (self:getChangeBasicColor) "intValue") ((. (require "allbinary_java") "number_value") basicColor "intValue"))))
    (do
      (set changed true)))
  ((java_super IndexedAnimation "changeBasicColor" 1) self basicColor)
  (if changed
    (do
      (self:updateModifiers))))
(do
  (java_overload VectorAnimation "changeBasicColor" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicColor"))))))
(fn VectorAnimation.setAlpha [self alpha]
  (var changed false)
  (if (not (rawequal self.alphaP alpha))
    (do
      (set changed true)))
  ((java_super IndexedAnimation "setAlpha" 1) self alpha)
  (if changed
    (do
      (self:updateModifiers))))
(do
  (java_overload VectorAnimation "setAlpha" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn VectorAnimation.setScale [self scaleX scaleY] nil)
(do
  (java_overload VectorAnimation "setScale" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn VectorAnimation.setMaxScale [self maxScaleX maxScaleY] nil)
(do
  (java_overload VectorAnimation "setMaxScale" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn VectorAnimation.updateModifiers [self] nil)
(java_overload VectorAnimation "updateModifiers" 0)
(fn VectorAnimation.getAnimationSize [self]
  (self:getSize))
(java_overload VectorAnimation "getAnimationSize" 0)
(fn VectorAnimation.getSize [self]
  (or self.currentPoints.n (length self.currentPoints)))
(java_overload VectorAnimation "getSize" 0)
(fn VectorAnimation.setSequence [self sequence_jf] nil)
(do
  (java_overload VectorAnimation "setSequence" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (or (= java_a1.jt nil) (= java_a1.jt "I"))) (or (= (. java_a1 1) nil) (= (math.type (. java_a1 1)) "integer"))))))))
(fn VectorAnimation.getSequence [self]
  (PrimitiveIntUtil.getArrayInstance))
(java_overload VectorAnimation "getSequence" 0)
(fn VectorAnimation.nextFrame [self]
  (self.circularIndexUtil:next)
  (values))
(java_overload VectorAnimation "nextFrame" 0)
(fn VectorAnimation.previousFrame [self]
  (self.circularIndexUtil:previous)
  (values))
(java_overload VectorAnimation "previousFrame" 0)
(fn VectorAnimation.paintVectors [self graphics x y]
  (var (try_ok try_error try_value) (pcall (fn []
      (var nextPointX 0)
      (var nextPointY 0)
      (var nextPoint nil)
      (var point nil)
      (var currentPointsFrame (. self.currentPoints (+ (self.circularIndexUtil:getIndex) 1)))
      (var size (or currentPointsFrame.n (length currentPointsFrame)))
      (var index (- size 2))
      (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
        (set nextPoint (. currentPointsFrame (+ index 1)))
        (set point (. currentPointsFrame (+ (+ index 1) 1)))
        (set nextPointX (. nextPoint 1))
        (set nextPointY (. nextPoint 2))
        (if (not (rawequal nextPointX 1000))
          (do
            (graphics:drawLine (+ (. point 1) x) (+ (. point 2) y) (+ nextPointX x) (+ nextPointY y)))
          (do
            (set index (- index 1))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "paintVectors" e))))
(do
  (java_overload VectorAnimation "paintVectors" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(fn VectorAnimation.paintXY [self graphics x y]
  (self.basicSetColorUtil:setBasicColorP graphics self.basicColor)
  (self:paintVectors graphics x y)
  (values))
(do
  (java_overload VectorAnimation "paintXY" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(fn VectorAnimation.getFrame [self]
  (self.circularIndexUtil:getIndex))
(java_overload VectorAnimation "getFrame" 0)
(fn VectorAnimation.setFrame [self index]
  (self.circularIndexUtil:setIndex index)
  (values))
(do
  (java_overload VectorAnimation "setFrame" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn VectorAnimation.getPoints [self frame]
  (. self.currentPoints (+ frame 1)))
(do
  (java_overload VectorAnimation "getPoints" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn VectorAnimation.setPoints [self currentPoints]
  (set self.currentPoints currentPoints)
  (set self.circularIndexUtil (CircularIndexUtil.createInstance (or currentPoints.n (length currentPoints)))))
(do
  (java_overload VectorAnimation "setPoints" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))))))
(fn VectorAnimation.getBasicColorP [self]
  ((java_super IndexedAnimation "getBasicColorP" 0) self))
(java_overload VectorAnimation "getBasicColorP" 0)
VectorAnimation

