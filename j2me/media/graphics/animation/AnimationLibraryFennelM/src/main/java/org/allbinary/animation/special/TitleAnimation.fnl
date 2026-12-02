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
;; package org.allbinary.animation.special
(var TitleAnimation {})
(tset package.loaded "org.allbinary.animation.special.TitleAnimation" TitleAnimation)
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
(var AnimationBehavior (java_lazy "org.allbinary.animation.AnimationBehavior"))
(var IndexedAnimation (java_lazy "org.allbinary.animation.IndexedAnimation"))
(var IndexedAnimationBehavior (java_lazy "org.allbinary.animation.IndexedAnimationBehavior"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var ABSystemWrapper (java_lazy "org.allbinary.logic.ABSystemWrapper"))
(var PrimitiveIntUtil (java_lazy "org.allbinary.logic.math.PrimitiveIntUtil"))
(var SpecialAnimation (require "org.allbinary.animation.special.SpecialAnimation"))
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
(set TitleAnimation.__index TitleAnimation)
(set TitleAnimation.className "TitleAnimation")
(set TitleAnimation.javaClassName "org.allbinary.animation.special.TitleAnimation")
(setmetatable TitleAnimation {"__index" SpecialAnimation})
(fn TitleAnimation._init_fields [self]
  (set self.systemWrapper (ABSystemWrapper.getInstance))
  (if (= self.deltaX nil)
    (do
      (set self.deltaX 0.0)))
  (if (= self.deltaY nil)
    (do
      (set self.deltaY 0.0)))
  (if (= self.deltaZ nil)
    (do
      (set self.deltaZ 0.0)))
  (if (= self.basicColorArray nil)
    (do
      (set self.basicColorArray nil)))
  (if (= self.dxArray nil)
    (do
      (set self.dxArray nil)))
  (if (= self.dyArray nil)
    (do
      (set self.dyArray nil)))
  (if (= self.widthP nil)
    (do
      (set self.widthP 0)))
  (if (= self.animationInterfaceArray nil)
    (do
      (set self.animationInterfaceArray nil)))
  (if (= self.sizeP nil)
    (do
      (set self.sizeP 0)))
  (if (= self.y nil)
    (do
      (set self.y 0)))
  (if (= self.lastFrameStartTime nil)
    (do
      (set self.lastFrameStartTime 0)))
  (set self.displayInfoSingleton (DisplayInfoSingleton.getInstance))
  (set self.CLEAR_COLOR (. (BasicColorFactory.getInstance) "CLEAR_COLOR")))
(fn TitleAnimation.createAnimation [animationInterfaceArray basicColorArray dxArray dyArray y width]
  (TitleAnimation.new animationInterfaceArray basicColorArray dxArray dyArray y width (IndexedAnimationBehavior.new 1 250)))
(fn TitleAnimation._jinit [self animationInterfaceArray basicColorArray dxArray dyArray y width animationBehavior]
  (java_super_init SpecialAnimation self animationBehavior)
  (TitleAnimation._init_fields self)
  (set self.lastFrameStartTime (self.systemWrapper:currentTimeMillis))
  (set self.animationInterfaceArray animationInterfaceArray)
  (set self.sizeP (or self.animationInterfaceArray.n (length self.animationInterfaceArray)))
  (set self.basicColorArray basicColorArray)
  (set self.dxArray dxArray)
  (set self.dyArray dyArray)
  (set self.y y)
  (set self.widthP width)
  (self:reset)
  self)
(fn TitleAnimation.new [...]
  (var self (setmetatable {} TitleAnimation))
  (TitleAnimation._jinit self ...)
  self)
(fn TitleAnimation.nextFrame [self]
  (var currentTime (self.systemWrapper:currentTimeMillis))
  (var totalTimeElapsed (- currentTime self.lastFrameStartTime))
  (var indexedAnimationBehavior (self:getAnimationBehavior))
  (if (> totalTimeElapsed indexedAnimationBehavior.frameDelayTime)
    (do
      (self:previousFrame)
      (set self.lastFrameStartTime currentTime)))
  (if (rawequal (: (. self.animationInterfaceArray 1) "getFrame") 0)
    (do
      (set indexedAnimationBehavior.loopIndex (+ indexedAnimationBehavior.loopIndex 1)))))
(java_overload TitleAnimation "nextFrame" 0)
(fn TitleAnimation.isComplete [self]
  (var indexedAnimationBehavior (self:getAnimationBehavior))
  (if (or (or (rawequal indexedAnimationBehavior.loopTotal (- 1)) (< indexedAnimationBehavior.loopIndex indexedAnimationBehavior.loopTotal)) (not (rawequal (self:getFrame) 0)))
    (do
      false)
    (do
      true)))
(java_overload TitleAnimation "isComplete" 0)
(fn TitleAnimation.setSequence [self sequence_jf] nil)
(do
  (java_overload TitleAnimation "setSequence" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (or (= java_a1.jt nil) (= java_a1.jt "I"))) (or (= (. java_a1 1) nil) (= (math.type (. java_a1 1)) "integer"))))))))
(fn TitleAnimation.getSequence [self]
  (PrimitiveIntUtil.getArrayInstance))
(java_overload TitleAnimation "getSequence" 0)
(fn TitleAnimation.getSize [self]
  (: (. self.animationInterfaceArray 1) "getSize"))
(java_overload TitleAnimation "getSize" 0)
(fn TitleAnimation.getFrame [self]
  (: (. self.animationInterfaceArray 1) "getFrame"))
(java_overload TitleAnimation "getFrame" 0)
(fn TitleAnimation.setFrame [self frame]
  (for [index 0 (- self.sizeP 1)]
    (: (. self.animationInterfaceArray (+ index 1)) "setFrame" frame)))
(do
  (java_overload TitleAnimation "setFrame" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn TitleAnimation.setLastFrame [self]
  (self:setFrame (- (self:getSize) 1))
  (values))
(java_overload TitleAnimation "setLastFrame" 0)
(fn TitleAnimation.reset [self]
  (self:setLastFrame)
  (var indexedAnimationBehavior (pick-values 1 (self:getAnimationBehavior)))
  (indexedAnimationBehavior:reset)
  (values))
(java_overload TitleAnimation "reset" 0)
(fn TitleAnimation.previousFrame [self]
  (for [index 0 (- self.sizeP 1)]
    (: (. self.animationInterfaceArray (+ index 1)) "previousFrame")))
(java_overload TitleAnimation "previousFrame" 0)
(fn TitleAnimation.paintFrameXY [self graphics frame x y]
  (self:setFrame frame)
  (self:paintXY graphics x y)
  (values))
(do
  (java_overload TitleAnimation "paintFrameXY" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number")))))
(fn TitleAnimation.paintXY [self graphics ax ay]
  (var x 0)
  (if (not (rawequal self.widthP (. (require "java.lang.Integer") "MIN_VALUE")))
    (do
      (set x (/ (- (self.displayInfoSingleton:getLastWidth) self.widthP) 2))))
  (var deltaX 0)
  (var deltaY 0)
  (for [index 0 (- self.sizeP 1)]
    (set deltaX (+ (. self.dxArray (+ index 1)) x))
    (set deltaY (+ (. self.dyArray (+ index 1)) self.y))
    (if (not (rawequal (. self.basicColorArray (+ index 1)) self.CLEAR_COLOR))
      (do
        (self.basicSetColorUtil:setBasicColorP graphics (. self.basicColorArray (+ index 1)))))
    (: (. self.animationInterfaceArray (+ index 1)) "paintXY" graphics deltaX deltaY)))
(do
  (java_overload TitleAnimation "paintXY" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
TitleAnimation

