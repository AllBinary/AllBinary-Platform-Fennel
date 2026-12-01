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
;; package org.allbinary.game.ag.ai.scroller
(var BasePatrolAI {})
(tset package.loaded "org.allbinary.game.ag.ai.scroller.BasePatrolAI" BasePatrolAI)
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
(var Canvas (java_lazy "javax.microedition.lcdui.Canvas"))
(var BasicAI (require "org.allbinary.game.ai.BasicAI"))
(var GameInput (java_lazy "org.allbinary.game.input.GameInput"))
(var BasicVelocityProperties (java_lazy "org.allbinary.game.physics.velocity.BasicVelocityProperties"))
(var VelocityInterfaceCompositeInterface (java_lazy "org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var MathUtil (java_lazy "org.allbinary.logic.math.MathUtil"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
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
(set BasePatrolAI.__index BasePatrolAI)
(set BasePatrolAI.className "BasePatrolAI")
(set BasePatrolAI.javaClassName "org.allbinary.game.ag.ai.scroller.BasePatrolAI")
(setmetatable BasePatrolAI {"__index" BasicAI})
(fn BasePatrolAI._init_fields [self]
  (if (= self.maxDistance nil)
    (do
      (set self.maxDistance nil)))
  (if (= self.currentDistance nil)
    (do
      (set self.currentDistance 0)))
  (if (= self.xTotalDistance nil)
    (do
      (set self.xTotalDistance 0)))
  (set self.lastKeyDirection Canvas.RIGHT)
  (set self.keyDirection Canvas.RIGHT))
(fn BasePatrolAI._jinit [self hashtable ownerLayerInterface gameInput]
  (java_super_init BasicAI self ownerLayerInterface gameInput)
  (BasePatrolAI._init_fields self)
  (set self.maxDistance (hashtable:get BasePatrolAI.MAX_DISTANCE))
  (set self.currentDistance ((. (require "allbinary_java") "number_value") self.maxDistance "intValue"))
  self)
(fn BasePatrolAI.new [...]
  (var self (setmetatable {} BasePatrolAI))
  (BasePatrolAI._jinit self ...)
  self)
(fn BasePatrolAI.update [self]
  (self:updateTotalDistance)
  (self:changeDirectionIfReachedPacingAreaMax)
  (values))
(java_overload BasePatrolAI "update" 0)
(fn BasePatrolAI.updateTotalDistance [self]
  (var velocityInterfaceCompositeInterface (self:getOwnerLayerInterface))
  (var velocityProperties (velocityInterfaceCompositeInterface:getVelocityProperties))
  (set self.xTotalDistance (+ self.xTotalDistance (pick-values 1 (: (velocityProperties:getVelocityXBasicDecimalP) "getScaled")))))
(java_overload BasePatrolAI "updateTotalDistance" 0)
(fn BasePatrolAI.changeDirectionIfReachedPacingAreaMax [self]
  (var mathUtil (MathUtil.getInstance))
  (var totalDistance (mathUtil:abs self.xTotalDistance))
  (if (> totalDistance self.currentDistance)
    (do
      (self:nextDirection))))
(java_overload BasePatrolAI "changeDirectionIfReachedPacingAreaMax" 0)
(fn BasePatrolAI.nextDirection [self]
  (if (rawequal self.lastKeyDirection Canvas.LEFT)
    (do
      (set self.keyDirection Canvas.RIGHT)
      (set self.lastKeyDirection self.keyDirection)
      (set self.xTotalDistance 0)) (rawequal self.lastKeyDirection Canvas.RIGHT)
    (do
      (set self.keyDirection Canvas.LEFT)
      (set self.lastKeyDirection self.keyDirection)
      (set self.xTotalDistance 0))))
(java_overload BasePatrolAI "nextDirection" 0)
(fn BasePatrolAI.disable [self] nil)
(java_overload BasePatrolAI "disable" 0)
(set BasePatrolAI.MAX_DISTANCE (: (SmallIntegerSingletonFactory.getInstance) "getAt" 2))
(set BasePatrolAI.DIRECTION_ARRAY (: (SmallIntegerSingletonFactory.getInstance) "getAt" 3))
(set BasePatrolAI.FIRING_DISTANCE (: (SmallIntegerSingletonFactory.getInstance) "getAt" 4))
(set BasePatrolAI.SPEED (: (SmallIntegerSingletonFactory.getInstance) "getAt" 5))
BasePatrolAI

