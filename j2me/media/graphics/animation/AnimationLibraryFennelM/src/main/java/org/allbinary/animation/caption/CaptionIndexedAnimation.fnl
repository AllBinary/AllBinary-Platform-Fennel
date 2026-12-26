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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var CaptionIndexedAnimation {})
(tset package.loaded "org.allbinary.animation.caption.CaptionIndexedAnimation" CaptionIndexedAnimation)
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
(set CaptionIndexedAnimation.__index CaptionIndexedAnimation)
(set CaptionIndexedAnimation.className "CaptionIndexedAnimation")
(set CaptionIndexedAnimation.javaClassName "org.allbinary.animation.caption.CaptionIndexedAnimation")
(setmetatable CaptionIndexedAnimation {"__index" IndexedAnimation})
(fn CaptionIndexedAnimation._init_fields [self]
  (if (= self.animationInterface_pCaptionIndexedAnimation nil)
    (do
      (set self.animationInterface_pCaptionIndexedAnimation nil)))
  (if (= self.movieIndexedAnimationInterface_pCaptionIndexedAnimation nil)
    (do
      (set self.movieIndexedAnimationInterface_pCaptionIndexedAnimation nil)))
  (if (= self.captionDx_pCaptionIndexedAnimation nil)
    (do
      (set self.captionDx_pCaptionIndexedAnimation 0)))
  (if (= self.captionDy_pCaptionIndexedAnimation nil)
    (do
      (set self.captionDy_pCaptionIndexedAnimation 0)))
  (if (= self.dx_pCaptionIndexedAnimation nil)
    (do
      (set self.dx_pCaptionIndexedAnimation 0)))
  (if (= self.dy_pCaptionIndexedAnimation nil)
    (do
      (set self.dy_pCaptionIndexedAnimation 0)))
  (if (= self.time_pCaptionIndexedAnimation nil)
    (do
      (set self.time_pCaptionIndexedAnimation 0)))
  (if (= self.END_EVENT_pCaptionIndexedAnimation nil)
    (do
      (set self.END_EVENT_pCaptionIndexedAnimation nil)))
  (if (= self.timeDelayHelper_pCaptionIndexedAnimation nil)
    (do
      (set self.timeDelayHelper_pCaptionIndexedAnimation nil)))
  (if (= self.player_pCaptionIndexedAnimation nil)
    (do
      (set self.player_pCaptionIndexedAnimation nil))))
(fn CaptionIndexedAnimation._jinit [self animationInterface movieIndexedAnimationInterface player captionDx captionDy dx dy time animationBehavior]
  (java_super_init IndexedAnimation self animationBehavior)
  (CaptionIndexedAnimation._init_fields self)
  (set self.animationInterface_pCaptionIndexedAnimation animationInterface)
  (set self.movieIndexedAnimationInterface_pCaptionIndexedAnimation movieIndexedAnimationInterface)
  (set self.captionDx_pCaptionIndexedAnimation captionDx)
  (set self.captionDy_pCaptionIndexedAnimation captionDy)
  (set self.dx_pCaptionIndexedAnimation dx)
  (set self.dy_pCaptionIndexedAnimation dy)
  (set self.time_pCaptionIndexedAnimation time)
  (set self.END_EVENT_pCaptionIndexedAnimation (AllBinaryEventObject.new self))
  (var timePerFrame (java_idiv self.time_pCaptionIndexedAnimation (self:getSize)))
  (set self.timeDelayHelper_pCaptionIndexedAnimation (TimeDelayHelper.new timePerFrame))
  (set self.player_pCaptionIndexedAnimation player)
  (self.player_pCaptionIndexedAnimation:start)
  self)
(fn CaptionIndexedAnimation.new [...]
  (var self (setmetatable {} CaptionIndexedAnimation))
  (CaptionIndexedAnimation._jinit self ...)
  self)
(fn CaptionIndexedAnimation.nextFrame [self]
  (if (self.timeDelayHelper_pCaptionIndexedAnimation:isTime (. (GameTickTimeDelayHelperFactory.getInstance) "startTime"))
    (do
      (self.movieIndexedAnimationInterface_pCaptionIndexedAnimation:nextFrame)))
  (if (self:isLastFrame)
    (do
      (: (AnimationEventHandler.getInstance) "fireEvent" self.END_EVENT_pCaptionIndexedAnimation))))
(java_overload CaptionIndexedAnimation "nextFrame" 0 nil "")
(fn CaptionIndexedAnimation.isLastFrame [self]
  (if (rawequal (self.movieIndexedAnimationInterface_pCaptionIndexedAnimation:getFrame) (- (band (+ (- (self:getSize) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      true)
    (do
      false)))
(java_overload CaptionIndexedAnimation "isLastFrame" 0 nil "")
(fn CaptionIndexedAnimation.previousFrame [self]
  (self.movieIndexedAnimationInterface_pCaptionIndexedAnimation:previousFrame)
  (values))
(java_overload CaptionIndexedAnimation "previousFrame" 0 nil "")
(fn CaptionIndexedAnimation.setFrame [self index]
  (self.movieIndexedAnimationInterface_pCaptionIndexedAnimation:setFrame index)
  (values))
(do
  (java_overload CaptionIndexedAnimation "setFrame" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn CaptionIndexedAnimation.getFrame [self]
  (self.movieIndexedAnimationInterface_pCaptionIndexedAnimation:getFrame))
(java_overload CaptionIndexedAnimation "getFrame" 0 nil "")
(fn CaptionIndexedAnimation.getSize [self]
  (self.movieIndexedAnimationInterface_pCaptionIndexedAnimation:getSize))
(java_overload CaptionIndexedAnimation "getSize" 0 nil "")
(fn CaptionIndexedAnimation.setSequence [self sequence_jf] nil)
(do
  (java_overload CaptionIndexedAnimation "setSequence" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (or (= java_a1.jt nil) (= java_a1.jt "I"))) (or (= (. java_a1 1) nil) (= (math.type (. java_a1 1)) "integer")))))) "ArrayType:[INT:"))
(fn CaptionIndexedAnimation.getSequence [self]
  (PrimitiveIntUtil.getArrayInstance))
(java_overload CaptionIndexedAnimation "getSequence" 0 nil "")
(fn CaptionIndexedAnimation.paintXY [self graphics x y]
  (self.animationInterface_pCaptionIndexedAnimation:paintXY graphics (- (band (+ (+ x self.captionDx_pCaptionIndexedAnimation) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ y self.captionDy_pCaptionIndexedAnimation) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (self.movieIndexedAnimationInterface_pCaptionIndexedAnimation:paintXY graphics (- (band (+ (+ (+ x self.captionDx_pCaptionIndexedAnimation) self.dx_pCaptionIndexedAnimation) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ (+ y self.captionDy_pCaptionIndexedAnimation) self.dy_pCaptionIndexedAnimation) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (values))
(do
  (java_overload CaptionIndexedAnimation "paintXY" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number"))) "ClassOrInterfaceType:Graphics,INT:,INT:"))
(fn CaptionIndexedAnimation.paintThreedXYZ [self graphics x y z]
  (self.animationInterface_pCaptionIndexedAnimation:paintThreedXYZ graphics (- (band (+ (+ x self.captionDx_pCaptionIndexedAnimation) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ y self.captionDy_pCaptionIndexedAnimation) 0x80000000) 0xFFFFFFFF) 0x80000000) z)
  (self.movieIndexedAnimationInterface_pCaptionIndexedAnimation:paintThreedXYZ graphics (- (band (+ (+ (+ x self.captionDx_pCaptionIndexedAnimation) self.dx_pCaptionIndexedAnimation) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ (+ y self.captionDy_pCaptionIndexedAnimation) self.dy_pCaptionIndexedAnimation) 0x80000000) 0xFFFFFFFF) 0x80000000) z)
  (values))
(do
  (java_overload CaptionIndexedAnimation "paintThreedXYZ" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number"))) "ClassOrInterfaceType:Graphics,INT:,INT:,INT:"))
CaptionIndexedAnimation

