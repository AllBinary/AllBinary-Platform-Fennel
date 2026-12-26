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
(fn java_is_interface [interface name depth]
  (var jf_ret_10 false)
  (var jf_val_10 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_10]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_10 true) (set jf_val_10 true))))))
          (if jf_ret_10 jf_val_10
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var class class)
  (while (and (not jf_ret_12) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_12 true) (set jf_val_12 true)))
    (when (not jf_ret_12)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_12 true) (set jf_val_12 true)))
      (when (not jf_ret_12)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_12]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_12 true) (set jf_val_12 true))))))
        (when (not jf_ret_12)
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
  (if jf_ret_12 jf_val_12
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
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_19 false)
        (var jf_val_19 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_20 false)
                (while (and (not (or jf_brk_20 jf_ret_19)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_19 true) (set jf_val_19 false)))
                      (when (not jf_ret_19)
                        (set jf_brk_20 true))))
                  (when (not (or jf_brk_20 jf_ret_19))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_19 jf_val_19
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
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
(var java_super_found (setmetatable {} {"__mode" "k"}))
(fn java_super [class name count]
  (var byName (. java_super_found class))
  (var byCount (and byName (. byName name)))
  (var found (and byCount (. byCount count)))
  (if (not= found nil)
    (do
      found)
    (do
      (var mangled (.. name (.. "_j" count)))
      (var current class)
      (var jf_brk_24 false)
      (while (and (not jf_brk_24) (= (type current) "table"))
        (var method (rawget current mangled))
        (if (= method nil)
          (do
            (set method (rawget current name))
            (if (and (not= method nil) (= method (rawget current (.. name "__jdispatcher"))))
              (do
                (set method nil)))))
        (if (not= method nil)
          (do
            (set found method)
            (set jf_brk_24 true)))
        (when (not jf_brk_24)
          (var parent (getmetatable current))
          (var index (and parent parent.__index))
          (if (= index current)
            (do
              (set index nil)))
          (set current index)))
      (if (= found nil)
        (do
          (. class name))
        (do
          (if (= byName nil)
            (do
              (set byName {})
              (tset java_super_found class byName)))
          (if (= byCount nil)
            (do
              (set byCount {})
              (tset byName name byCount)))
          (tset byCount count found)
          found)))))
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
(set VectorAnimation.__index VectorAnimation)
(set VectorAnimation.className "VectorAnimation")
(set VectorAnimation.javaClassName "org.allbinary.animation.VectorAnimation")
(setmetatable VectorAnimation {"__index" IndexedAnimation})
(set VectorAnimation.java_implements " VectorAnimationInterface ")
(do
  (set VectorAnimation.java_interfaces (fn []
      [VectorAnimationInterface])))
(fn VectorAnimation._init_fields [self]
  (set self.currentPoints_pVectorAnimation (. (NullUtil.getInstance) "NULL_INT_ARRAY_ARRAY_ARRAY"))
  (set self.circularIndexUtil_pVectorAnimation (CircularIndexUtil.createInstance 0)))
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
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicColor")))) "ClassOrInterfaceType:BasicColor"))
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
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicColor")))) "ClassOrInterfaceType:BasicColor"))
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
      (and true (= (type java_a1) "number"))) "INT:"))
(fn VectorAnimation.setScale [self scaleX scaleY]
  (var scaleX scaleX)
  (var scaleY scaleY)
  (set scaleX (+ scaleX 0.0))
  (set scaleY (+ scaleY 0.0)))
(do
  (java_overload VectorAnimation "setScale" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "FLOAT:,FLOAT:"))
(fn VectorAnimation.setMaxScale [self maxScaleX maxScaleY]
  (var maxScaleX maxScaleX)
  (var maxScaleY maxScaleY)
  (set maxScaleX (+ maxScaleX 0.0))
  (set maxScaleY (+ maxScaleY 0.0)))
(do
  (java_overload VectorAnimation "setMaxScale" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "FLOAT:,FLOAT:"))
(fn VectorAnimation.updateModifiers [self] nil)
(java_overload VectorAnimation "updateModifiers" 0 nil "")
(fn VectorAnimation.getAnimationSize [self]
  (self:getSize))
(java_overload VectorAnimation "getAnimationSize" 0 nil "")
(fn VectorAnimation.getSize [self]
  (or self.currentPoints_pVectorAnimation.n (length self.currentPoints_pVectorAnimation)))
(java_overload VectorAnimation "getSize" 0 nil "")
(fn VectorAnimation.setSequence [self sequence_jf] nil)
(do
  (java_overload VectorAnimation "setSequence" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (or (= java_a1.jt nil) (= java_a1.jt "I"))) (or (= (. java_a1 1) nil) (= (math.type (. java_a1 1)) "integer")))))) "ArrayType:[INT:"))
(fn VectorAnimation.getSequence [self]
  (PrimitiveIntUtil.getArrayInstance))
(java_overload VectorAnimation "getSequence" 0 nil "")
(fn VectorAnimation.nextFrame [self]
  (self.circularIndexUtil_pVectorAnimation:next)
  (values))
(java_overload VectorAnimation "nextFrame" 0 nil "")
(fn VectorAnimation.previousFrame [self]
  (self.circularIndexUtil_pVectorAnimation:previous)
  (values))
(java_overload VectorAnimation "previousFrame" 0 nil "")
(fn VectorAnimation.paintVectors [self graphics x y]
  (var (try_ok try_error try_value) (pcall (fn []
      (var nextPointX 0)
      (var nextPointY 0)
      (var nextPoint nil)
      (var point nil)
      (var currentPointsFrame (. self.currentPoints_pVectorAnimation (+ (self.circularIndexUtil_pVectorAnimation:getIndex) 1)))
      (var size (or currentPointsFrame.n (length currentPointsFrame)))
      (var index (- size 2))
      (var jf_brk_67 false)
      (while (and (not jf_brk_67) true)
        (set index (- index 1))
        (if (not (>= index 0))
          (do
            (set jf_brk_67 true)))
        (when (not jf_brk_67)
          (set nextPoint (. currentPointsFrame (+ index 1)))
          (set point (. currentPointsFrame (+ (+ index 1) 1)))
          (set nextPointX (. nextPoint 1))
          (set nextPointY (. nextPoint 2))
          (if (not (rawequal nextPointX 1000))
            (do
              (graphics:drawLine (- (band (+ (+ (. point 1) x) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ (. point 2) y) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ nextPointX x) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ nextPointY y) 0x80000000) 0xFFFFFFFF) 0x80000000)))
            (do
              (set index (- index 1)))))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self "paintVectors" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload VectorAnimation "paintVectors" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number"))) "ClassOrInterfaceType:Graphics,INT:,INT:"))
(fn VectorAnimation.paintXY [self graphics x y]
  (self.basicSetColorUtil:setBasicColorP graphics self.basicColor)
  (self:paintVectors graphics x y)
  (values))
(do
  (java_overload VectorAnimation "paintXY" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number"))) "ClassOrInterfaceType:Graphics,INT:,INT:"))
(fn VectorAnimation.getFrame [self]
  (self.circularIndexUtil_pVectorAnimation:getIndex))
(java_overload VectorAnimation "getFrame" 0 nil "")
(fn VectorAnimation.setFrame [self index]
  (self.circularIndexUtil_pVectorAnimation:setIndex index)
  (values))
(do
  (java_overload VectorAnimation "setFrame" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn VectorAnimation.getPoints [self frame]
  (. self.currentPoints_pVectorAnimation (+ frame 1)))
(do
  (java_overload VectorAnimation "getPoints" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn VectorAnimation.setPoints [self currentPoints]
  (set self.currentPoints_pVectorAnimation currentPoints)
  (set self.circularIndexUtil_pVectorAnimation (CircularIndexUtil.createInstance (or currentPoints.n (length currentPoints)))))
(do
  (java_overload VectorAnimation "setPoints" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table")))))) "ArrayType:[ArrayType:"))
(fn VectorAnimation.getBasicColorP [self]
  ((java_super IndexedAnimation "getBasicColorP" 0) self))
(java_overload VectorAnimation "getBasicColorP" 0 nil "")
VectorAnimation

