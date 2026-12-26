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
;; package org.allbinary.animation.compound
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var CompoundRotationAnimation {})
(tset package.loaded "org.allbinary.animation.compound.CompoundRotationAnimation" CompoundRotationAnimation)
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
(var GL (java_lazy "javax.microedition.khronos.opengles.GL"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var AnimationBehavior (java_lazy "org.allbinary.animation.AnimationBehavior"))
(var IndexedAnimation (java_lazy "org.allbinary.animation.IndexedAnimation"))
(var RotationAnimation (require "org.allbinary.animation.RotationAnimation"))
(var Direction (java_lazy "org.allbinary.direction.Direction"))
(var PrimitiveIntUtil (java_lazy "org.allbinary.logic.math.PrimitiveIntUtil"))
(var Angle (java_lazy "org.allbinary.math.Angle"))
(var AngleFactory (java_lazy "org.allbinary.math.AngleFactory"))
(var AngleInfo (java_lazy "org.allbinary.math.AngleInfo"))
(var CircularIndexUtil (java_lazy "org.allbinary.util.CircularIndexUtil"))
(var CompoundAnimationInterface (require "org.allbinary.animation.compound.CompoundAnimationInterface"))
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
        (var jf_ret_15 false)
        (var jf_val_15 nil)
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
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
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
(set CompoundRotationAnimation.__index CompoundRotationAnimation)
(set CompoundRotationAnimation.className "CompoundRotationAnimation")
(set CompoundRotationAnimation.javaClassName "org.allbinary.animation.compound.CompoundRotationAnimation")
(setmetatable CompoundRotationAnimation {"__index" RotationAnimation})
(set CompoundRotationAnimation.java_implements " CompoundAnimationInterface ")
(do
  (set CompoundRotationAnimation.java_interfaces (fn []
      [CompoundAnimationInterface])))
(fn CompoundRotationAnimation._init_fields [self]
  (if (= self.animationInterfaceArray_pCompoundRotationAnimation nil)
    (do
      (set self.animationInterfaceArray_pCompoundRotationAnimation nil))))
(fn CompoundRotationAnimation._jinit [self animationInterfaceArray animationBehavior]
  (java_super_init RotationAnimation self (AngleInfo.getInstance (. (AngleFactory.getInstance) "QUARTER_TOTAL_ANGLE")) (CircularIndexUtil.createInstance 4) animationBehavior)
  (CompoundRotationAnimation._init_fields self)
  (set self.animationInterfaceArray_pCompoundRotationAnimation animationInterfaceArray)
  (set self.circularIndexUtil (CircularIndexUtil.createInstance (or self.animationInterfaceArray_pCompoundRotationAnimation.n (length self.animationInterfaceArray_pCompoundRotationAnimation))))
  self)
(fn CompoundRotationAnimation.new [...]
  (var self (setmetatable {} CompoundRotationAnimation))
  (CompoundRotationAnimation._jinit self ...)
  self)
(fn CompoundRotationAnimation.setFrame [self index]
  (: (. self.animationInterfaceArray_pCompoundRotationAnimation (+ (self.circularIndexUtil:getIndex) 1)) "setFrame" index)
  (values))
(do
  (java_overload CompoundRotationAnimation "setFrame" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn CompoundRotationAnimation.getFrame [self]
  (: (. self.animationInterfaceArray_pCompoundRotationAnimation (+ (self.circularIndexUtil:getIndex) 1)) "getFrame"))
(java_overload CompoundRotationAnimation "getFrame" 0 nil "")
(fn CompoundRotationAnimation.getAnimationSize [self]
  (: (. self.animationInterfaceArray_pCompoundRotationAnimation (+ (self.circularIndexUtil:getIndex) 1)) "getAnimationSize"))
(java_overload CompoundRotationAnimation "getAnimationSize" 0 nil "")
(fn CompoundRotationAnimation.getSize [self]
  (: (. self.animationInterfaceArray_pCompoundRotationAnimation (+ (self.circularIndexUtil:getIndex) 1)) "getSize"))
(java_overload CompoundRotationAnimation "getSize" 0 nil "")
(fn CompoundRotationAnimation.previousFrame [self]
  (: (. self.animationInterfaceArray_pCompoundRotationAnimation (+ (self.circularIndexUtil:getIndex) 1)) "previousFrame")
  (values))
(java_overload CompoundRotationAnimation "previousFrame" 0 nil "")
(fn CompoundRotationAnimation.nextFrame [self]
  (: (. self.animationInterfaceArray_pCompoundRotationAnimation (+ (self.circularIndexUtil:getIndex) 1)) "nextFrame")
  (values))
(java_overload CompoundRotationAnimation "nextFrame" 0 nil "")
(fn CompoundRotationAnimation.previousRotation [self]
  (: (. self.animationInterfaceArray_pCompoundRotationAnimation (+ (self.circularIndexUtil:getIndex) 1)) "previousRotation")
  (values))
(java_overload CompoundRotationAnimation "previousRotation" 0 nil "")
(fn CompoundRotationAnimation.nextRotation [self]
  (: (. self.animationInterfaceArray_pCompoundRotationAnimation (+ (self.circularIndexUtil:getIndex) 1)) "nextRotation")
  (values))
(java_overload CompoundRotationAnimation "nextRotation" 0 nil "")
(fn CompoundRotationAnimation.setSequence [self sequence_jf] nil)
(do
  (java_overload CompoundRotationAnimation "setSequence" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (or (= java_a1.jt nil) (= java_a1.jt "I"))) (or (= (. java_a1 1) nil) (= (math.type (. java_a1 1)) "integer")))))) "ArrayType:[INT:"))
(fn CompoundRotationAnimation.getSequence [self]
  (PrimitiveIntUtil.getArrayInstance))
(java_overload CompoundRotationAnimation "getSequence" 0 nil "")
(fn CompoundRotationAnimation.paintXY [self graphics x y]
  (: (. self.animationInterfaceArray_pCompoundRotationAnimation (+ (self.circularIndexUtil:getIndex) 1)) "paintXY" graphics x y)
  (values))
(do
  (java_overload CompoundRotationAnimation "paintXY" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number"))) "ClassOrInterfaceType:Graphics,INT:,INT:"))
(fn CompoundRotationAnimation.paintThreedXYZ [self graphics x y z]
  (: (. self.animationInterfaceArray_pCompoundRotationAnimation (+ (self.circularIndexUtil:getIndex) 1)) "paintThreedXYZ" graphics x y z)
  (values))
(do
  (java_overload CompoundRotationAnimation "paintThreedXYZ" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number"))) "ClassOrInterfaceType:Graphics,INT:,INT:,INT:"))
(fn CompoundRotationAnimation.getCurrentAnimation [self]
  (. self.animationInterfaceArray_pCompoundRotationAnimation (+ (self.circularIndexUtil:getIndex) 1)))
(java_overload CompoundRotationAnimation "getCurrentAnimation" 0 nil "")
(fn CompoundRotationAnimation.nextAnimation [self]
  (var frame (self:getFrame))
  (self.circularIndexUtil:next)
  (self:setFrame frame)
  (values))
(java_overload CompoundRotationAnimation "nextAnimation" 0 nil "")
(fn CompoundRotationAnimation.previousAnimation [self]
  (var frame (self:getFrame))
  (self.circularIndexUtil:previous)
  (self:setFrame frame)
  (values))
(java_overload CompoundRotationAnimation "previousAnimation" 0 nil "")
(fn CompoundRotationAnimation.setAnimation [self index]
  (var frame (self:getFrame))
  (self.circularIndexUtil:setIndex index)
  (self:setFrame frame)
  (values))
(do
  (java_overload CompoundRotationAnimation "setAnimation" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn CompoundRotationAnimation.setFrameByDirection [self direction]
  (: (. self.animationInterfaceArray_pCompoundRotationAnimation (+ (self.circularIndexUtil:getIndex) 1)) "setFrameByDirection" direction)
  (values))
(do
  (java_overload CompoundRotationAnimation "setFrameByDirection" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Direction")))) "ClassOrInterfaceType:Direction"))
(fn CompoundRotationAnimation.setFrameToAngle [self angle]
  (: (. self.animationInterfaceArray_pCompoundRotationAnimation (+ (self.circularIndexUtil:getIndex) 1)) "setFrameToAngle" angle)
  (values))
(do
  (java_overload CompoundRotationAnimation "setFrameToAngle" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Angle")))) "ClassOrInterfaceType:Angle"))
(fn CompoundRotationAnimation.adjustFrameToAngle [self newAngle]
  (self:adjustFrame (newAngle:getValue))
  (values))
(do
  (java_overload CompoundRotationAnimation "adjustFrameToAngle" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Angle")))) "ClassOrInterfaceType:Angle"))
(fn CompoundRotationAnimation.adjustFrame [self angle]
  (: (. self.animationInterfaceArray_pCompoundRotationAnimation (+ (self.circularIndexUtil:getIndex) 1)) "adjustFrame" angle)
  (values))
(do
  (java_overload CompoundRotationAnimation "adjustFrame" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "SHORT:"))
(fn CompoundRotationAnimation.getAngleInfoP [self]
  (: (. self.animationInterfaceArray_pCompoundRotationAnimation (+ (self.circularIndexUtil:getIndex) 1)) "getAngleInfoP"))
(java_overload CompoundRotationAnimation "getAngleInfoP" 0 nil "")
(fn CompoundRotationAnimation.getAnimationInterfaceArray [self]
  self.animationInterfaceArray_pCompoundRotationAnimation)
(java_overload CompoundRotationAnimation "getAnimationInterfaceArray" 0 nil "")
(fn CompoundRotationAnimation.setAnimationInterfaceArray [self animationInterfaceArray]
  (set self.animationInterfaceArray_pCompoundRotationAnimation animationInterfaceArray))
(do
  (java_overload CompoundRotationAnimation "setAnimationInterfaceArray" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table")))))) "ArrayType:[ClassOrInterfaceType:RotationAnimation"))
(tset CompoundRotationAnimation "set" (fn [self gl]
  (do
    (var index (or self.animationInterfaceArray_pCompoundRotationAnimation.n (length self.animationInterfaceArray_pCompoundRotationAnimation)))
    (while (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0)
      (: (. self.animationInterfaceArray_pCompoundRotationAnimation (+ index 1)) "set" gl)))))
(do
  (java_overload CompoundRotationAnimation "set" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GL")))) "ClassOrInterfaceType:GL"))
CompoundRotationAnimation

