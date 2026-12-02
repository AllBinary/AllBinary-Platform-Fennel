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
(var SimultaneousCompoundIndexAnimation {})
(tset package.loaded "org.allbinary.animation.compound.SimultaneousCompoundIndexAnimation" SimultaneousCompoundIndexAnimation)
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
(var IndexedAnimation (require "org.allbinary.animation.IndexedAnimation"))
(var PrimitiveIntUtil (java_lazy "org.allbinary.logic.math.PrimitiveIntUtil"))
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
(set SimultaneousCompoundIndexAnimation.__index SimultaneousCompoundIndexAnimation)
(set SimultaneousCompoundIndexAnimation.className "SimultaneousCompoundIndexAnimation")
(set SimultaneousCompoundIndexAnimation.javaClassName "org.allbinary.animation.compound.SimultaneousCompoundIndexAnimation")
(setmetatable SimultaneousCompoundIndexAnimation {"__index" IndexedAnimation})
(fn SimultaneousCompoundIndexAnimation._init_fields [self]
  (if (= self.animationInterfaceArray nil)
    (do
      (set self.animationInterfaceArray nil))))
(fn SimultaneousCompoundIndexAnimation._jinit [self animationInterfaceArray animationBehavior]
  (java_super_init IndexedAnimation self animationBehavior)
  (SimultaneousCompoundIndexAnimation._init_fields self)
  (set self.animationInterfaceArray animationInterfaceArray)
  self)
(fn SimultaneousCompoundIndexAnimation.new [...]
  (var self (setmetatable {} SimultaneousCompoundIndexAnimation))
  (SimultaneousCompoundIndexAnimation._jinit self ...)
  self)
(fn SimultaneousCompoundIndexAnimation.setFrame [self frameIndex]
  (do
    (var index (or self.animationInterfaceArray.n (length self.animationInterfaceArray)))
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (: (. self.animationInterfaceArray (+ index 1)) "setFrame" frameIndex))))
(do
  (java_overload SimultaneousCompoundIndexAnimation "setFrame" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn SimultaneousCompoundIndexAnimation.getFrame [self]
  (: (. self.animationInterfaceArray 1) "getFrame"))
(java_overload SimultaneousCompoundIndexAnimation "getFrame" 0)
(fn SimultaneousCompoundIndexAnimation.getAnimationSize [self]
  (: (. self.animationInterfaceArray 1) "getAnimationSize"))
(java_overload SimultaneousCompoundIndexAnimation "getAnimationSize" 0)
(fn SimultaneousCompoundIndexAnimation.getSize [self]
  (: (. self.animationInterfaceArray 1) "getSize"))
(java_overload SimultaneousCompoundIndexAnimation "getSize" 0)
(fn SimultaneousCompoundIndexAnimation.previousFrame [self]
  (do
    (var index (or self.animationInterfaceArray.n (length self.animationInterfaceArray)))
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (: (. self.animationInterfaceArray (+ index 1)) "previousFrame"))))
(java_overload SimultaneousCompoundIndexAnimation "previousFrame" 0)
(fn SimultaneousCompoundIndexAnimation.nextFrame [self]
  (do
    (var index (or self.animationInterfaceArray.n (length self.animationInterfaceArray)))
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (: (. self.animationInterfaceArray (+ index 1)) "nextFrame"))))
(java_overload SimultaneousCompoundIndexAnimation "nextFrame" 0)
(fn SimultaneousCompoundIndexAnimation.setSequence [self sequence_jf] nil)
(do
  (java_overload SimultaneousCompoundIndexAnimation "setSequence" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (or (= java_a1.jt nil) (= java_a1.jt "I"))) (or (= (. java_a1 1) nil) (= (math.type (. java_a1 1)) "integer"))))))))
(fn SimultaneousCompoundIndexAnimation.getSequence [self]
  (PrimitiveIntUtil.getArrayInstance))
(java_overload SimultaneousCompoundIndexAnimation "getSequence" 0)
(fn SimultaneousCompoundIndexAnimation.paintXY [self graphics x y]
  (do
    (var index (or self.animationInterfaceArray.n (length self.animationInterfaceArray)))
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (: (. self.animationInterfaceArray (+ index 1)) "paintXY" graphics x y))))
(do
  (java_overload SimultaneousCompoundIndexAnimation "paintXY" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(fn SimultaneousCompoundIndexAnimation.paintThreedXYZ [self graphics x y z]
  (do
    (var index (or self.animationInterfaceArray.n (length self.animationInterfaceArray)))
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (: (. self.animationInterfaceArray (+ index 1)) "paintThreedXYZ" graphics x y z))))
(do
  (java_overload SimultaneousCompoundIndexAnimation "paintThreedXYZ" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number")))))
(tset SimultaneousCompoundIndexAnimation "set" (fn [self gl]
  (do
    (var index (or self.animationInterfaceArray.n (length self.animationInterfaceArray)))
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (: (. self.animationInterfaceArray (+ index 1)) "set" gl)))))
(do
  (java_overload SimultaneousCompoundIndexAnimation "set" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GL"))))))
(fn SimultaneousCompoundIndexAnimation.getAnimationInterfaceArray [self]
  self.animationInterfaceArray)
(java_overload SimultaneousCompoundIndexAnimation "getAnimationInterfaceArray" 0)
(fn SimultaneousCompoundIndexAnimation.setAnimationInterfaceArray [self animationInterfaceArray]
  (set self.animationInterfaceArray animationInterfaceArray))
(do
  (java_overload SimultaneousCompoundIndexAnimation "setAnimationInterfaceArray" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))))))
SimultaneousCompoundIndexAnimation

