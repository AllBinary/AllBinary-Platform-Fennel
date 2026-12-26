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
;; package org.allbinary.game.layer.pickup
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var PickupLayer {})
(tset package.loaded "org.allbinary.game.layer.pickup.PickupLayer" PickupLayer)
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
(var NullAnimationFactory (java_lazy "org.allbinary.animation.NullAnimationFactory"))
(var CollidableAlwaysPickupNeverCollideBehaviorFactory (java_lazy "org.allbinary.game.collision.CollidableAlwaysPickupNeverCollideBehaviorFactory"))
(var DestroyedLayerProcessor (java_lazy "org.allbinary.game.combat.destroy.DestroyedLayerProcessor"))
(var BasicGroupFactory (java_lazy "org.allbinary.game.identification.BasicGroupFactory"))
(var MultiPlayerGameLayer (require "org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer"))
(var RemoteInfo (java_lazy "org.allbinary.game.multiplayer.layer.RemoteInfo"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var OpenGLSurfaceChangedInterface (java_lazy "org.allbinary.image.opengles.OpenGLSurfaceChangedInterface"))
(var ViewPositionBase (java_lazy "org.allbinary.view.ViewPositionBase"))
(var PickedUpLayerInterface (require "org.allbinary.game.layer.pickup.PickedUpLayerInterface"))
(var PickupableInterface (require "org.allbinary.game.layer.pickup.PickupableInterface"))
(var CountedPickedUpLayerInterfaceFactory (java_lazy "org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory"))
(var PickedUpLayerInterfaceFactoryInterface (java_lazy "org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface"))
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
(set PickupLayer.__index PickupLayer)
(set PickupLayer.className "PickupLayer")
(set PickupLayer.javaClassName "org.allbinary.game.layer.pickup.PickupLayer")
(setmetatable PickupLayer {"__index" MultiPlayerGameLayer})
(set PickupLayer.java_implements " PickedUpLayerInterface PickupableInterface ")
(do
  (set PickupLayer.java_interfaces (fn []
      [PickedUpLayerInterface PickupableInterface])))
(fn PickupLayer._init_fields [self]
  (set self.pickedUpLayerInterfaceFactoryInterface_pPickupLayer CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY)
  (if (= self.destroyed_pPickupLayer nil)
    (do
      (set self.destroyed_pPickupLayer false)))
  (set self.animationInterface_pPickupLayer (: (NullAnimationFactory.getFactoryInstance) "getInstance" 0)))
(fn PickupLayer._jinit [self name remoteInfo total pickedUpLayerInterfaceFactoryInterface animationInterface rectangle viewPosition]
  (java_super_init MultiPlayerGameLayer self remoteInfo (. (BasicGroupFactory.getInstance) "NONE_ARRAY") name rectangle viewPosition)
  (PickupLayer._init_fields self)
  (self:setCollidableInferface (: (CollidableAlwaysPickupNeverCollideBehaviorFactory.getInstance) "createBehavior"))
  (self:setLayerWidth 10)
  (self:setLayerHeight 10)
  (self:init pickedUpLayerInterfaceFactoryInterface animationInterface)
  self)
(fn PickupLayer.new [...]
  (var self (setmetatable {} PickupLayer))
  (PickupLayer._jinit self ...)
  self)
(fn PickupLayer.init [self pickedUpLayerInterfaceFactoryInterface animationInterface]
  (set self.pickedUpLayerInterfaceFactoryInterface_pPickupLayer pickedUpLayerInterfaceFactoryInterface)
  (set self.animationInterface_pPickupLayer animationInterface)
  (self:setDestroyed false)
  (values))
(do
  (java_overload PickupLayer "init" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "PickedUpLayerInterfaceFactoryInterface"))) (or (= java_a2 nil) (java_is java_a2 "Animation")))) "ClassOrInterfaceType:PickedUpLayerInterfaceFactoryInterface,ClassOrInterfaceType:Animation"))
(fn PickupLayer.initXYZ [self x y z]
  (self:setPosition x y z)
  (values))
(do
  (java_overload PickupLayer "initXYZ" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number"))) "INT:,INT:,INT:"))
(fn PickupLayer.paint [self graphics]
  (var viewPosition (self:getViewPosition))
  (var viewX (viewPosition:getX))
  (var viewY (viewPosition:getY))
  (self.animationInterface_pPickupLayer:paintXY graphics viewX viewY)
  (values))
(do
  (java_overload PickupLayer "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn PickupLayer.paintThreed [self graphics]
  (var viewPosition (self:getViewPosition))
  (var viewX (viewPosition:getX))
  (var viewY (viewPosition:getY))
  (self.animationInterface_pPickupLayer:paintThreedXYZ graphics viewX viewY 3)
  (values))
(do
  (java_overload PickupLayer "paintThreed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn PickupLayer.getPickedUpLayerInterfaceFactoryInterface [self]
  self.pickedUpLayerInterfaceFactoryInterface_pPickupLayer)
(java_overload PickupLayer "getPickedUpLayerInterfaceFactoryInterface" 0 nil "")
(fn PickupLayer.setPickedUp [self]
  (self:setDestroyed true)
  (values))
(java_overload PickupLayer "setPickedUp" 0 nil "")
(fn PickupLayer.isDestroyed [self]
  self.destroyed_pPickupLayer)
(java_overload PickupLayer "isDestroyed" 0 nil "")
(fn PickupLayer.setDestroyed [self destroyed]
  (set self.destroyed_pPickupLayer destroyed)
  (if (self:isDestroyed)
    (do
      (: (DestroyedLayerProcessor.getInstance) "add" self))))
(do
  (java_overload PickupLayer "setDestroyed" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn PickupLayer.damage [self damage damageType] nil)
(do
  (java_overload PickupLayer "damage" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn PickupLayer.getDamage [self damageType]
  0)
(do
  (java_overload PickupLayer "getDamage" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(tset PickupLayer "set" (fn [self gl]
  (var openGLSurfaceChangedInterface self.animationInterface_pPickupLayer)
  (: openGLSurfaceChangedInterface "set" gl)
  (values)))
(do
  (java_overload PickupLayer "set" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GL")))) "ClassOrInterfaceType:GL"))
PickupLayer

