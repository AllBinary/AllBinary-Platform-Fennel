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
;; package org.allbinary.animation.image.sprite
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var SpriteIndexedAnimation {})
(tset package.loaded "org.allbinary.animation.image.sprite.SpriteIndexedAnimation" SpriteIndexedAnimation)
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
(var Sprite (java_lazy "javax.microedition.lcdui.game.Sprite"))
(var AnimationBehavior (java_lazy "org.allbinary.animation.AnimationBehavior"))
(var IndexedAnimation (require "org.allbinary.animation.IndexedAnimation"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var ColorCompositeInterface (java_lazy "org.allbinary.graphics.color.ColorCompositeInterface"))
(var PrimitiveIntUtil (java_lazy "org.allbinary.logic.math.PrimitiveIntUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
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
  (if jf_ret_13 jf_val_13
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
(set SpriteIndexedAnimation.__index SpriteIndexedAnimation)
(set SpriteIndexedAnimation.className "SpriteIndexedAnimation")
(set SpriteIndexedAnimation.javaClassName "org.allbinary.animation.image.sprite.SpriteIndexedAnimation")
(setmetatable SpriteIndexedAnimation {"__index" IndexedAnimation})
(set SpriteIndexedAnimation.java_implements " ColorCompositeInterface ")
(do
  (set SpriteIndexedAnimation.java_interfaces (fn []
      [ColorCompositeInterface])))
(fn SpriteIndexedAnimation._init_fields [self]
  (if (= self.sprite nil)
    (do
      (set self.sprite nil)))
  (if (= self.image nil)
    (do
      (set self.image nil)))
  (if (= self.basicColorArray nil)
    (do
      (set self.basicColorArray nil))))
(fn SpriteIndexedAnimation._jinit [self sprite image basicColorArray animationBehavior]
  (java_super_init IndexedAnimation self animationBehavior)
  (SpriteIndexedAnimation._init_fields self)
  (set self.sprite sprite)
  (set self.image image)
  (set self.basicColorArray basicColorArray)
  (if (and (not (rawequal (or self.basicColorArray.n (length self.basicColorArray)) 0)) (not (rawequal (self:getSize) (or self.basicColorArray.n (length self.basicColorArray)))))
    (do
      (error ((. (require "java.lang.Exception") "new") (tostring (: (: (: (: (StringMaker.new) "append" (. (CommonLabels.getInstance) "TOTAL_LABEL")) "appendint" (self:getSize)) "append" "!=") "appendint" (or self.basicColorArray.n (length self.basicColorArray))))) 0)))
  self)
(fn SpriteIndexedAnimation.new [...]
  (var self (setmetatable {} SpriteIndexedAnimation))
  (SpriteIndexedAnimation._jinit self ...)
  self)
(fn SpriteIndexedAnimation.getAnimationSize [self]
  (self:getSize))
(java_overload SpriteIndexedAnimation "getAnimationSize" 0)
(fn SpriteIndexedAnimation.setBasicColorP [self basicColor]
  (var jf_brk_31 false)
  (for [index 0 (- (or self.basicColorArray.n (length self.basicColorArray)) 1) &until jf_brk_31]
    (if (rawequal basicColor (. self.basicColorArray (+ index 1)))
      (do
        (self:setFrame index)
        (set jf_brk_31 true)))))
(do
  (java_overload SpriteIndexedAnimation "setBasicColorP" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicColor"))))))
(fn SpriteIndexedAnimation.getBasicColorP [self]
  (if (< (or self.basicColorArray.n (length self.basicColorArray)) (self:getFrame))
    (do
      (. self.basicColorArray (+ (self:getFrame) 1)))
    (do
      (. (BasicColorFactory.getInstance) "WHITE"))))
(java_overload SpriteIndexedAnimation "getBasicColorP" 0)
(fn SpriteIndexedAnimation.paintFrame [self graphics frame x y]
  (self:setFrame frame)
  (self.sprite:setPosition x y)
  (self.sprite:paint graphics)
  (values))
(do
  (java_overload SpriteIndexedAnimation "paintFrame" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number")))))
(fn SpriteIndexedAnimation.paintXY [self graphics x y]
  (self.sprite:setPosition x y)
  (self.sprite:paint graphics)
  (values))
(do
  (java_overload SpriteIndexedAnimation "paintXY" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(fn SpriteIndexedAnimation.paint [self graphics]
  (self.sprite:paint graphics)
  (values))
(do
  (java_overload SpriteIndexedAnimation "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn SpriteIndexedAnimation.nextFrame [self]
  (self.sprite:nextFrame)
  (values))
(java_overload SpriteIndexedAnimation "nextFrame" 0)
(fn SpriteIndexedAnimation.previousFrame [self]
  (self.sprite:prevFrame)
  (values))
(java_overload SpriteIndexedAnimation "previousFrame" 0)
(fn SpriteIndexedAnimation.getSize [self]
  (self.sprite:getRawFrameCount))
(java_overload SpriteIndexedAnimation "getSize" 0)
(fn SpriteIndexedAnimation.setFrame [self frame]
  (self.sprite:setFrame frame)
  (values))
(do
  (java_overload SpriteIndexedAnimation "setFrame" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn SpriteIndexedAnimation.getFrame [self]
  (self.sprite:getFrame))
(java_overload SpriteIndexedAnimation "getFrame" 0)
(fn SpriteIndexedAnimation.isLastFrame [self]
  (if (rawequal (self.sprite:getFrame) (- (self:getSize) 1))
    (do
      true)
    (do
      false)))
(java_overload SpriteIndexedAnimation "isLastFrame" 0)
(fn SpriteIndexedAnimation.getLastFrame [self]
  (self:getSize))
(java_overload SpriteIndexedAnimation "getLastFrame" 0)
(fn SpriteIndexedAnimation.setSequence [self sequence_jf] nil)
(do
  (java_overload SpriteIndexedAnimation "setSequence" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (or (= java_a1.jt nil) (= java_a1.jt "I"))) (or (= (. java_a1 1) nil) (= (math.type (. java_a1 1)) "integer"))))))))
(fn SpriteIndexedAnimation.getSequence [self]
  (PrimitiveIntUtil.getArrayInstance))
(java_overload SpriteIndexedAnimation "getSequence" 0)
(fn SpriteIndexedAnimation.close [self] nil)
(java_overload SpriteIndexedAnimation "close" 0)
(fn SpriteIndexedAnimation.finalize [self] nil)
(java_overload SpriteIndexedAnimation "finalize" 0)
SpriteIndexedAnimation

