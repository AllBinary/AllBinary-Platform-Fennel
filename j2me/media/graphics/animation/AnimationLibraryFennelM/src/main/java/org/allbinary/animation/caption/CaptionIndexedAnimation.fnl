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
;; package org.allbinary.animation.caption
(var CaptionIndexedAnimation {})
(tset package.loaded "org.allbinary.animation.caption.CaptionIndexedAnimation" CaptionIndexedAnimation)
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
(var Player (java_lazy "javax.microedition.media.Player"))
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var AnimationBehavior (java_lazy "org.allbinary.animation.AnimationBehavior"))
(var AnimationEventHandler (java_lazy "org.allbinary.animation.AnimationEventHandler"))
(var IndexedAnimation (require "org.allbinary.animation.IndexedAnimation"))
(var PrimitiveIntUtil (java_lazy "org.allbinary.logic.math.PrimitiveIntUtil"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var GameTickTimeDelayHelperFactory (java_lazy "org.allbinary.time.GameTickTimeDelayHelperFactory"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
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
(set CaptionIndexedAnimation.__index CaptionIndexedAnimation)
(set CaptionIndexedAnimation.className "CaptionIndexedAnimation")
(set CaptionIndexedAnimation.javaClassName "org.allbinary.animation.caption.CaptionIndexedAnimation")
(setmetatable CaptionIndexedAnimation {"__index" IndexedAnimation})
(fn CaptionIndexedAnimation._init_fields [self]
  (if (= self.animationInterface nil)
    (do
      (set self.animationInterface nil)))
  (if (= self.movieIndexedAnimationInterface nil)
    (do
      (set self.movieIndexedAnimationInterface nil)))
  (if (= self.captionDx nil)
    (do
      (set self.captionDx 0)))
  (if (= self.captionDy nil)
    (do
      (set self.captionDy 0)))
  (if (= self.dx nil)
    (do
      (set self.dx 0)))
  (if (= self.dy nil)
    (do
      (set self.dy 0)))
  (if (= self.time nil)
    (do
      (set self.time 0)))
  (if (= self.END_EVENT nil)
    (do
      (set self.END_EVENT nil)))
  (if (= self.timeDelayHelper nil)
    (do
      (set self.timeDelayHelper nil)))
  (if (= self.player nil)
    (do
      (set self.player nil))))
(fn CaptionIndexedAnimation._jinit [self animationInterface movieIndexedAnimationInterface player captionDx captionDy dx dy time animationBehavior]
  (java_super_init IndexedAnimation self animationBehavior)
  (CaptionIndexedAnimation._init_fields self)
  (set self.animationInterface animationInterface)
  (set self.movieIndexedAnimationInterface movieIndexedAnimationInterface)
  (set self.captionDx captionDx)
  (set self.captionDy captionDy)
  (set self.dx dx)
  (set self.dy dy)
  (set self.time time)
  (set self.END_EVENT (AllBinaryEventObject.new self))
  (var timePerFrame (java_idiv self.time (self:getSize)))
  (set self.timeDelayHelper (TimeDelayHelper.new timePerFrame))
  (set self.player player)
  (self.player:start)
  self)
(fn CaptionIndexedAnimation.new [...]
  (var self (setmetatable {} CaptionIndexedAnimation))
  (CaptionIndexedAnimation._jinit self ...)
  self)
(fn CaptionIndexedAnimation.nextFrame [self]
  (if (self.timeDelayHelper:isTime (. (GameTickTimeDelayHelperFactory.getInstance) "startTime"))
    (do
      (self.movieIndexedAnimationInterface:nextFrame)))
  (if (self:isLastFrame)
    (do
      (: (AnimationEventHandler.getInstance) "fireEvent" self.END_EVENT))))
(java_overload CaptionIndexedAnimation "nextFrame" 0)
(fn CaptionIndexedAnimation.isLastFrame [self]
  (if (rawequal (self.movieIndexedAnimationInterface:getFrame) (- (self:getSize) 1))
    (do
      true)
    (do
      false)))
(java_overload CaptionIndexedAnimation "isLastFrame" 0)
(fn CaptionIndexedAnimation.previousFrame [self]
  (self.movieIndexedAnimationInterface:previousFrame)
  (values))
(java_overload CaptionIndexedAnimation "previousFrame" 0)
(fn CaptionIndexedAnimation.setFrame [self index]
  (self.movieIndexedAnimationInterface:setFrame index)
  (values))
(do
  (java_overload CaptionIndexedAnimation "setFrame" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn CaptionIndexedAnimation.getFrame [self]
  (self.movieIndexedAnimationInterface:getFrame))
(java_overload CaptionIndexedAnimation "getFrame" 0)
(fn CaptionIndexedAnimation.getSize [self]
  (self.movieIndexedAnimationInterface:getSize))
(java_overload CaptionIndexedAnimation "getSize" 0)
(fn CaptionIndexedAnimation.setSequence [self sequence_jf] nil)
(do
  (java_overload CaptionIndexedAnimation "setSequence" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (or (= java_a1.jt nil) (= java_a1.jt "I"))) (or (= (. java_a1 1) nil) (= (math.type (. java_a1 1)) "integer"))))))))
(fn CaptionIndexedAnimation.getSequence [self]
  (PrimitiveIntUtil.getArrayInstance))
(java_overload CaptionIndexedAnimation "getSequence" 0)
(fn CaptionIndexedAnimation.paintXY [self graphics x y]
  (self.animationInterface:paintXY graphics (+ x self.captionDx) (+ y self.captionDy))
  (self.movieIndexedAnimationInterface:paintXY graphics (+ (+ x self.captionDx) self.dx) (+ (+ y self.captionDy) self.dy))
  (values))
(do
  (java_overload CaptionIndexedAnimation "paintXY" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(fn CaptionIndexedAnimation.paintThreedXYZ [self graphics x y z]
  (self.animationInterface:paintThreedXYZ graphics (+ x self.captionDx) (+ y self.captionDy) z)
  (self.movieIndexedAnimationInterface:paintThreedXYZ graphics (+ (+ x self.captionDx) self.dx) (+ (+ y self.captionDy) self.dy) z)
  (values))
(do
  (java_overload CaptionIndexedAnimation "paintThreedXYZ" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number")))))
CaptionIndexedAnimation

