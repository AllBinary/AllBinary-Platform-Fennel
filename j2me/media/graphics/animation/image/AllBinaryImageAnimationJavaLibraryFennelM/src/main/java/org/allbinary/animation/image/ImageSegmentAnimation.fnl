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
;; package org.allbinary.animation.image
(var ImageSegmentAnimation {})
(tset package.loaded "org.allbinary.animation.image.ImageSegmentAnimation" ImageSegmentAnimation)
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
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var AnimationBehavior (java_lazy "org.allbinary.animation.AnimationBehavior"))
(var CircularIndexUtil (java_lazy "org.allbinary.util.CircularIndexUtil"))
(var ImageAnimation (require "org.allbinary.animation.image.ImageAnimation"))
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
(set ImageSegmentAnimation.__index ImageSegmentAnimation)
(set ImageSegmentAnimation.className "ImageSegmentAnimation")
(set ImageSegmentAnimation.javaClassName "org.allbinary.animation.image.ImageSegmentAnimation")
(setmetatable ImageSegmentAnimation {"__index" ImageAnimation})
(fn ImageSegmentAnimation._init_fields [self]
  (if (= self.startX nil)
    (do
      (set self.startX 0)))
  (if (= self.startY nil)
    (do
      (set self.startY 0)))
  (if (= self.drawWidth nil)
    (do
      (set self.drawWidth 0)))
  (if (= self.drawHeight nil)
    (do
      (set self.drawHeight 0)))
  (if (= self.circularIndexUtil nil)
    (do
      (set self.circularIndexUtil nil)))
  (if (= self.sequenceArray nil)
    (do
      (set self.sequenceArray nil))))
(fn ImageSegmentAnimation._jinit [self image sequenceArray animationBehavior]
  (java_super_init ImageAnimation self image animationBehavior)
  (ImageSegmentAnimation._init_fields self)
  (set self.startX 0)
  (set self.startY 0)
  (set self.drawWidth (: (self:getImage) "getWidth"))
  (set self.drawHeight (: (self:getImage) "getHeight"))
  (set self.circularIndexUtil (CircularIndexUtil.createInstance self.drawHeight))
  (set self.sequenceArray sequenceArray)
  self)
(fn ImageSegmentAnimation.new [...]
  (var self (setmetatable {} ImageSegmentAnimation))
  (ImageSegmentAnimation._jinit self ...)
  self)
(fn ImageSegmentAnimation.nextFrame [self]
  (self.circularIndexUtil:next)
  (values))
(java_overload ImageSegmentAnimation "nextFrame" 0)
(fn ImageSegmentAnimation.previousFrame [self]
  (self.circularIndexUtil:previous)
  (values))
(java_overload ImageSegmentAnimation "previousFrame" 0)
(fn ImageSegmentAnimation.setFrame [self index]
  (self.circularIndexUtil:setIndex index)
  (values))
(do
  (java_overload ImageSegmentAnimation "setFrame" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn ImageSegmentAnimation.getFrame [self]
  (self.circularIndexUtil:getIndex))
(java_overload ImageSegmentAnimation "getFrame" 0)
(fn ImageSegmentAnimation.getSize [self]
  (self.circularIndexUtil:getSize))
(java_overload ImageSegmentAnimation "getSize" 0)
(fn ImageSegmentAnimation.setSequence [self sequenceArray]
  (set self.sequenceArray sequenceArray))
(do
  (java_overload ImageSegmentAnimation "setSequence" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (or (= java_a1.jt nil) (= java_a1.jt "I"))) (or (= (. java_a1 1) nil) (= (math.type (. java_a1 1)) "integer"))))))))
(fn ImageSegmentAnimation.getSequence [self]
  self.sequenceArray)
(java_overload ImageSegmentAnimation "getSequence" 0)
(fn ImageSegmentAnimation.paintXY [self graphics x y] nil)
(do
  (java_overload ImageSegmentAnimation "paintXY" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(fn ImageSegmentAnimation.getStartX [self]
  self.startX)
(java_overload ImageSegmentAnimation "getStartX" 0)
(fn ImageSegmentAnimation.setStartX [self startX]
  (set self.startX startX))
(do
  (java_overload ImageSegmentAnimation "setStartX" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn ImageSegmentAnimation.getStartY [self]
  self.startY)
(java_overload ImageSegmentAnimation "getStartY" 0)
(fn ImageSegmentAnimation.setStartY [self startY]
  (set self.startY startY))
(do
  (java_overload ImageSegmentAnimation "setStartY" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn ImageSegmentAnimation.getDrawWidth [self]
  self.drawWidth)
(java_overload ImageSegmentAnimation "getDrawWidth" 0)
(fn ImageSegmentAnimation.setDrawWidth [self drawWidth]
  (set self.drawWidth drawWidth))
(do
  (java_overload ImageSegmentAnimation "setDrawWidth" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn ImageSegmentAnimation.getDrawHeight [self]
  self.drawHeight)
(java_overload ImageSegmentAnimation "getDrawHeight" 0)
(fn ImageSegmentAnimation.setDrawHeight [self drawHeight]
  (set self.drawHeight drawHeight))
(do
  (java_overload ImageSegmentAnimation "setDrawHeight" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
ImageSegmentAnimation

