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
(var CompoundIndexedAnimation {})
(tset package.loaded "org.allbinary.animation.compound.CompoundIndexedAnimation" CompoundIndexedAnimation)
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
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var AnimationBehavior (java_lazy "org.allbinary.animation.AnimationBehavior"))
(var IndexedAnimation (require "org.allbinary.animation.IndexedAnimation"))
(var PrimitiveIntUtil (java_lazy "org.allbinary.logic.math.PrimitiveIntUtil"))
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
(set CompoundIndexedAnimation.__index CompoundIndexedAnimation)
(set CompoundIndexedAnimation.className "CompoundIndexedAnimation")
(set CompoundIndexedAnimation.javaClassName "org.allbinary.animation.compound.CompoundIndexedAnimation")
(setmetatable CompoundIndexedAnimation {"__index" IndexedAnimation})
(set CompoundIndexedAnimation.java_implements " CompoundAnimationInterface ")
(do
  (set CompoundIndexedAnimation.java_interfaces (fn []
      [CompoundAnimationInterface])))
(fn CompoundIndexedAnimation._init_fields [self]
  (if (= self.circularIndexUtil_pCompoundIndexedAnimation nil)
    (do
      (set self.circularIndexUtil_pCompoundIndexedAnimation nil)))
  (if (= self.animationInterfaceArray_pCompoundIndexedAnimation nil)
    (do
      (set self.animationInterfaceArray_pCompoundIndexedAnimation nil))))
(fn CompoundIndexedAnimation._jinit [self animationInterfaceArray animationBehavior]
  (java_super_init IndexedAnimation self animationBehavior)
  (CompoundIndexedAnimation._init_fields self)
  (set self.animationInterfaceArray_pCompoundIndexedAnimation animationInterfaceArray)
  (set self.circularIndexUtil_pCompoundIndexedAnimation (CircularIndexUtil.createInstance (or self.animationInterfaceArray_pCompoundIndexedAnimation.n (length self.animationInterfaceArray_pCompoundIndexedAnimation))))
  self)
(fn CompoundIndexedAnimation.new [...]
  (var self (setmetatable {} CompoundIndexedAnimation))
  (CompoundIndexedAnimation._jinit self ...)
  self)
(fn CompoundIndexedAnimation.setFrame [self index]
  (var indexedAnimation (. self.animationInterfaceArray_pCompoundIndexedAnimation (+ (self.circularIndexUtil_pCompoundIndexedAnimation:getIndex) 1)))
  (indexedAnimation:setFrame index)
  (values))
(do
  (java_overload CompoundIndexedAnimation "setFrame" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn CompoundIndexedAnimation.getFrame [self]
  (var indexedAnimation (. self.animationInterfaceArray_pCompoundIndexedAnimation (+ (self.circularIndexUtil_pCompoundIndexedAnimation:getIndex) 1)))
  (indexedAnimation:getFrame))
(java_overload CompoundIndexedAnimation "getFrame" 0 nil "")
(fn CompoundIndexedAnimation.getSize [self]
  (var indexedAnimation (. self.animationInterfaceArray_pCompoundIndexedAnimation (+ (self.circularIndexUtil_pCompoundIndexedAnimation:getIndex) 1)))
  (indexedAnimation:getSize))
(java_overload CompoundIndexedAnimation "getSize" 0 nil "")
(fn CompoundIndexedAnimation.previousFrame [self]
  (var indexedAnimation (. self.animationInterfaceArray_pCompoundIndexedAnimation (+ (self.circularIndexUtil_pCompoundIndexedAnimation:getIndex) 1)))
  (indexedAnimation:previousFrame)
  (values))
(java_overload CompoundIndexedAnimation "previousFrame" 0 nil "")
(fn CompoundIndexedAnimation.setSequence [self sequence_jf] nil)
(do
  (java_overload CompoundIndexedAnimation "setSequence" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (or (= java_a1.jt nil) (= java_a1.jt "I"))) (or (= (. java_a1 1) nil) (= (math.type (. java_a1 1)) "integer")))))) "ArrayType:[INT:"))
(fn CompoundIndexedAnimation.getSequence [self]
  (PrimitiveIntUtil.getArrayInstance))
(java_overload CompoundIndexedAnimation "getSequence" 0 nil "")
(fn CompoundIndexedAnimation.nextFrame [self]
  (: (. self.animationInterfaceArray_pCompoundIndexedAnimation (+ (self.circularIndexUtil_pCompoundIndexedAnimation:getIndex) 1)) "nextFrame")
  (values))
(java_overload CompoundIndexedAnimation "nextFrame" 0 nil "")
(fn CompoundIndexedAnimation.paintXY [self graphics x y]
  (: (. self.animationInterfaceArray_pCompoundIndexedAnimation (+ (self.circularIndexUtil_pCompoundIndexedAnimation:getIndex) 1)) "paintXY" graphics x y)
  (values))
(do
  (java_overload CompoundIndexedAnimation "paintXY" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number"))) "ClassOrInterfaceType:Graphics,INT:,INT:"))
(fn CompoundIndexedAnimation.paintThreedXYZ [self graphics x y z]
  (: (. self.animationInterfaceArray_pCompoundIndexedAnimation (+ (self.circularIndexUtil_pCompoundIndexedAnimation:getIndex) 1)) "paintThreedXYZ" graphics x y z)
  (values))
(do
  (java_overload CompoundIndexedAnimation "paintThreedXYZ" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number"))) "ClassOrInterfaceType:Graphics,INT:,INT:,INT:"))
(fn CompoundIndexedAnimation.getCurrentAnimation [self]
  (. self.animationInterfaceArray_pCompoundIndexedAnimation (+ (self.circularIndexUtil_pCompoundIndexedAnimation:getIndex) 1)))
(java_overload CompoundIndexedAnimation "getCurrentAnimation" 0 nil "")
(fn CompoundIndexedAnimation.nextAnimation [self]
  (var frame (self:getFrame))
  (self.circularIndexUtil_pCompoundIndexedAnimation:next)
  (self:setFrame frame)
  (values))
(java_overload CompoundIndexedAnimation "nextAnimation" 0 nil "")
(fn CompoundIndexedAnimation.previousAnimation [self]
  (var frame (self:getFrame))
  (self.circularIndexUtil_pCompoundIndexedAnimation:previous)
  (self:setFrame frame)
  (values))
(java_overload CompoundIndexedAnimation "previousAnimation" 0 nil "")
(fn CompoundIndexedAnimation.setAnimation [self index]
  (var frame (self:getFrame))
  (self.circularIndexUtil_pCompoundIndexedAnimation:setIndex index)
  (self:setFrame frame)
  (values))
(do
  (java_overload CompoundIndexedAnimation "setAnimation" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn CompoundIndexedAnimation.getAnimationInterfaceArray [self]
  self.animationInterfaceArray_pCompoundIndexedAnimation)
(java_overload CompoundIndexedAnimation "getAnimationInterfaceArray" 0 nil "")
(fn CompoundIndexedAnimation.setAnimationInterfaceArray [self animationInterfaceArray]
  (set self.animationInterfaceArray_pCompoundIndexedAnimation animationInterfaceArray))
(do
  (java_overload CompoundIndexedAnimation "setAnimationInterfaceArray" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table")))))) "ArrayType:[ClassOrInterfaceType:Animation"))
(tset CompoundIndexedAnimation "set" (fn [self gl]
  (do
    (var index (or self.animationInterfaceArray_pCompoundIndexedAnimation.n (length self.animationInterfaceArray_pCompoundIndexedAnimation)))
    (while (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0)
      (: (. self.animationInterfaceArray_pCompoundIndexedAnimation (+ index 1)) "set" gl)))))
(do
  (java_overload CompoundIndexedAnimation "set" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GL")))) "ClassOrInterfaceType:GL"))
CompoundIndexedAnimation

