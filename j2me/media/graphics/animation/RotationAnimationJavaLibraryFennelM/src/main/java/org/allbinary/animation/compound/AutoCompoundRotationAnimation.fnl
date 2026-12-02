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
(var AutoCompoundRotationAnimation {})
(tset package.loaded "org.allbinary.animation.compound.AutoCompoundRotationAnimation" AutoCompoundRotationAnimation)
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
(set AutoCompoundRotationAnimation.__index AutoCompoundRotationAnimation)
(set AutoCompoundRotationAnimation.className "AutoCompoundRotationAnimation")
(set AutoCompoundRotationAnimation.javaClassName "org.allbinary.animation.compound.AutoCompoundRotationAnimation")
(setmetatable AutoCompoundRotationAnimation {"__index" RotationAnimation})
(set AutoCompoundRotationAnimation.java_implements " CompoundAnimationInterface ")
(do
  (set AutoCompoundRotationAnimation.java_interfaces (fn []
      [CompoundAnimationInterface])))
(fn AutoCompoundRotationAnimation._init_fields [self]
  (if (= self.animationInterfaceArray nil)
    (do
      (set self.animationInterfaceArray nil))))
(fn AutoCompoundRotationAnimation._jinit [self animationInterfaceArray animationBehavior]
  (java_super_init RotationAnimation self (AngleInfo.getInstance (. (AngleFactory.getInstance) "QUARTER_TOTAL_ANGLE")) (CircularIndexUtil.createInstance 4) animationBehavior)
  (AutoCompoundRotationAnimation._init_fields self)
  (set self.animationInterfaceArray animationInterfaceArray)
  (set self.circularIndexUtil (CircularIndexUtil.createInstance (or self.animationInterfaceArray.n (length self.animationInterfaceArray))))
  self)
(fn AutoCompoundRotationAnimation.new [...]
  (var self (setmetatable {} AutoCompoundRotationAnimation))
  (AutoCompoundRotationAnimation._jinit self ...)
  self)
(fn AutoCompoundRotationAnimation.setFrame [self index]
  (: (. self.animationInterfaceArray (+ (self.circularIndexUtil:getIndex) 1)) "setFrame" index)
  (values))
(do
  (java_overload AutoCompoundRotationAnimation "setFrame" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn AutoCompoundRotationAnimation.getFrame [self]
  (: (. self.animationInterfaceArray (+ (self.circularIndexUtil:getIndex) 1)) "getFrame"))
(java_overload AutoCompoundRotationAnimation "getFrame" 0)
(fn AutoCompoundRotationAnimation.getAnimationSize [self]
  (: (. self.animationInterfaceArray (+ (self.circularIndexUtil:getIndex) 1)) "getAnimationSize"))
(java_overload AutoCompoundRotationAnimation "getAnimationSize" 0)
(fn AutoCompoundRotationAnimation.getSize [self]
  (: (. self.animationInterfaceArray (+ (self.circularIndexUtil:getIndex) 1)) "getSize"))
(java_overload AutoCompoundRotationAnimation "getSize" 0)
(fn AutoCompoundRotationAnimation.previousFrame [self]
  (self.circularIndexUtil:previous)
  (: (. self.animationInterfaceArray (+ (self.circularIndexUtil:getIndex) 1)) "previousFrame")
  (values))
(java_overload AutoCompoundRotationAnimation "previousFrame" 0)
(fn AutoCompoundRotationAnimation.nextFrame [self]
  (self.circularIndexUtil:next)
  (: (. self.animationInterfaceArray (+ (self.circularIndexUtil:getIndex) 1)) "nextFrame")
  (values))
(java_overload AutoCompoundRotationAnimation "nextFrame" 0)
(fn AutoCompoundRotationAnimation.previousRotation [self]
  (: (. self.animationInterfaceArray (+ (self.circularIndexUtil:getIndex) 1)) "previousRotation")
  (values))
(java_overload AutoCompoundRotationAnimation "previousRotation" 0)
(fn AutoCompoundRotationAnimation.nextRotation [self]
  (: (. self.animationInterfaceArray (+ (self.circularIndexUtil:getIndex) 1)) "nextRotation")
  (values))
(java_overload AutoCompoundRotationAnimation "nextRotation" 0)
(fn AutoCompoundRotationAnimation.setSequence [self sequence_jf] nil)
(do
  (java_overload AutoCompoundRotationAnimation "setSequence" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (or (= java_a1.jt nil) (= java_a1.jt "I"))) (or (= (. java_a1 1) nil) (= (math.type (. java_a1 1)) "integer"))))))))
(fn AutoCompoundRotationAnimation.getSequence [self]
  (PrimitiveIntUtil.getArrayInstance))
(java_overload AutoCompoundRotationAnimation "getSequence" 0)
(fn AutoCompoundRotationAnimation.paintXY [self graphics x y]
  (: (. self.animationInterfaceArray (+ (self.circularIndexUtil:getIndex) 1)) "paintXY" graphics x y)
  (values))
(do
  (java_overload AutoCompoundRotationAnimation "paintXY" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(fn AutoCompoundRotationAnimation.paintThreedXYZ [self graphics x y z]
  (: (. self.animationInterfaceArray (+ (self.circularIndexUtil:getIndex) 1)) "paintThreedXYZ" graphics x y z)
  (values))
(do
  (java_overload AutoCompoundRotationAnimation "paintThreedXYZ" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number")))))
(fn AutoCompoundRotationAnimation.getCurrentAnimation [self]
  (. self.animationInterfaceArray (+ (self.circularIndexUtil:getIndex) 1)))
(java_overload AutoCompoundRotationAnimation "getCurrentAnimation" 0)
(fn AutoCompoundRotationAnimation.nextAnimation [self]
  (var frame (self:getFrame))
  (self.circularIndexUtil:next)
  (self:setFrame frame)
  (values))
(java_overload AutoCompoundRotationAnimation "nextAnimation" 0)
(fn AutoCompoundRotationAnimation.previousAnimation [self]
  (var frame (self:getFrame))
  (self.circularIndexUtil:previous)
  (self:setFrame frame)
  (values))
(java_overload AutoCompoundRotationAnimation "previousAnimation" 0)
(fn AutoCompoundRotationAnimation.setAnimation [self index]
  (var frame (self:getFrame))
  (self.circularIndexUtil:setIndex index)
  (self:setFrame frame)
  (values))
(do
  (java_overload AutoCompoundRotationAnimation "setAnimation" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn AutoCompoundRotationAnimation.setFrameByDirection [self direction]
  (: (. self.animationInterfaceArray (+ (self.circularIndexUtil:getIndex) 1)) "setFrameByDirection" direction)
  (values))
(do
  (java_overload AutoCompoundRotationAnimation "setFrameByDirection" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Direction"))))))
(fn AutoCompoundRotationAnimation.setFrameToAngle [self angle]
  (: (. self.animationInterfaceArray (+ (self.circularIndexUtil:getIndex) 1)) "setFrameToAngle" angle)
  (values))
(do
  (java_overload AutoCompoundRotationAnimation "setFrameToAngle" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Angle"))))))
(fn AutoCompoundRotationAnimation.adjustFrameToAngle [self newAngle]
  (self:adjustFrame (newAngle:getValue))
  (values))
(do
  (java_overload AutoCompoundRotationAnimation "adjustFrameToAngle" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Angle"))))))
(fn AutoCompoundRotationAnimation.adjustFrame [self angle]
  (: (. self.animationInterfaceArray (+ (self.circularIndexUtil:getIndex) 1)) "adjustFrame" angle)
  (values))
(do
  (java_overload AutoCompoundRotationAnimation "adjustFrame" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn AutoCompoundRotationAnimation.getAngleInfoP [self]
  (: (. self.animationInterfaceArray (+ (self.circularIndexUtil:getIndex) 1)) "getAngleInfoP"))
(java_overload AutoCompoundRotationAnimation "getAngleInfoP" 0)
(fn AutoCompoundRotationAnimation.getAnimationInterfaceArray [self]
  self.animationInterfaceArray)
(java_overload AutoCompoundRotationAnimation "getAnimationInterfaceArray" 0)
(fn AutoCompoundRotationAnimation.setAnimationInterfaceArray [self animationInterfaceArray]
  (set self.animationInterfaceArray animationInterfaceArray))
(do
  (java_overload AutoCompoundRotationAnimation "setAnimationInterfaceArray" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))))))
(tset AutoCompoundRotationAnimation "set" (fn [self gl]
  (do
    (var index (or self.animationInterfaceArray.n (length self.animationInterfaceArray)))
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (: (. self.animationInterfaceArray (+ index 1)) "set" gl)))))
(do
  (java_overload AutoCompoundRotationAnimation "set" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GL"))))))
AutoCompoundRotationAnimation

