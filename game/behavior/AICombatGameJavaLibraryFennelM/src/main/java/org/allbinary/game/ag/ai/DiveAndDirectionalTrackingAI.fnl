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
;; package org.allbinary.game.ag.ai
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var DiveAndDirectionalTrackingAI {})
(tset package.loaded "org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI" DiveAndDirectionalTrackingAI)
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
(var ArtificialIntelligenceInterface (java_lazy "org.allbinary.ai.ArtificialIntelligenceInterface"))
(var Direction (java_lazy "org.allbinary.direction.Direction"))
(var DirectionFactory (java_lazy "org.allbinary.direction.DirectionFactory"))
(var DirectionalCompositeInterface (java_lazy "org.allbinary.direction.DirectionalCompositeInterface"))
(var DirectionalInterface (java_lazy "org.allbinary.direction.DirectionalInterface"))
(var BasicAI (require "org.allbinary.game.ai.BasicAI"))
(var DestroyedEvent (java_lazy "org.allbinary.game.combat.destroy.event.DestroyedEvent"))
(var DestroyedEventHandler (java_lazy "org.allbinary.game.combat.destroy.event.DestroyedEventHandler"))
(var DestroyedEventListenerInterface (java_lazy "org.allbinary.game.combat.destroy.event.DestroyedEventListenerInterface"))
(var Group (java_lazy "org.allbinary.game.identification.Group"))
(var GameInput (java_lazy "org.allbinary.game.input.GameInput"))
(var BasicVelocityProperties (java_lazy "org.allbinary.game.physics.velocity.BasicVelocityProperties"))
(var VelocityInterfaceCompositeInterface (java_lazy "org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface"))
(var TrackingEvent (java_lazy "org.allbinary.game.tracking.TrackingEvent"))
(var TrackingEventHandler (java_lazy "org.allbinary.game.tracking.TrackingEventHandler"))
(var TrackingEventListenerInterface (java_lazy "org.allbinary.game.tracking.TrackingEventListenerInterface"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var MathUtil (java_lazy "org.allbinary.logic.math.MathUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var EventStrings (java_lazy "org.allbinary.logic.util.event.EventStrings"))
(var Visitor (java_lazy "org.allbinary.logic.util.visitor.Visitor"))
(var GameTickTimeDelayHelper (java_lazy "org.allbinary.time.GameTickTimeDelayHelper"))
(var GameTickTimeDelayHelperFactory (java_lazy "org.allbinary.time.GameTickTimeDelayHelperFactory"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(fn java_super [class name count]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
    (do
    (. class name))))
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
(set DiveAndDirectionalTrackingAI.__index DiveAndDirectionalTrackingAI)
(set DiveAndDirectionalTrackingAI.className "DiveAndDirectionalTrackingAI")
(set DiveAndDirectionalTrackingAI.javaClassName "org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI")
(setmetatable DiveAndDirectionalTrackingAI {"__index" BasicAI})
(set DiveAndDirectionalTrackingAI.java_implements " TrackingEventListenerInterface DestroyedEventListenerInterface ")
(do
  (set DiveAndDirectionalTrackingAI.java_interfaces (fn []
      [TrackingEventListenerInterface DestroyedEventListenerInterface])))
(fn DiveAndDirectionalTrackingAI._init_fields [self]
  (set self.mathUtil (MathUtil.getInstance))
  (set self.directionFactory (DirectionFactory.getInstance))
  (set self.gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory.getInstance))
  (set self.timeDelayHelper (TimeDelayHelper.new 500))
  (tset self "list" (BasicArrayListD.new))
  (if (= self.directionalInterface nil)
    (do
      (set self.directionalInterface nil)))
  (if (= self.velocityInterface nil)
    (do
      (set self.velocityInterface nil)))
  (set self.directionToKeyMap {"jt" "I" 1 Canvas.LEFT 2 Canvas.DOWN 3 Canvas.UP 4 Canvas.RIGHT})
  (if (= self.initialDropped nil)
    (do
      (set self.initialDropped false)))
  (if (= self.diveP nil)
    (do
      (set self.diveP false)))
  (set self.directionOfTarget (Direction.getInstance 0))
  (set self.MIN_DISTANCE 40)
  (set self.lastTrackingLayerInterface AllBinaryLayer.NULL_ALLBINARY_LAYER)
  (if (= self.artificialIntelligenceInterface nil)
    (do
      (set self.artificialIntelligenceInterface nil)))
  (if (= self.aiVistor nil)
    (do
      (set self.aiVistor nil)))
  (set self.lastDirection (. (DirectionFactory.getInstance) "NO_DIRECTION")))
(fn DiveAndDirectionalTrackingAI._jinit [self ownerLayerInterface artificialIntelligenceInterface gameInput visitor]
  (java_super_init BasicAI self ownerLayerInterface gameInput)
  (DiveAndDirectionalTrackingAI._init_fields self)
  (set self.aiVistor visitor)
  (set self.artificialIntelligenceInterface artificialIntelligenceInterface)
  (var directionalCompositeInterface (self:getOwnerLayerInterface))
  (set self.directionalInterface (directionalCompositeInterface:getDirectionalInterface))
  (var velocityInterfaceCompositeInterface (self:getOwnerLayerInterface))
  (set self.velocityInterface (velocityInterfaceCompositeInterface:getVelocityProperties))
  (: (DestroyedEventHandler.getInstance) "addListenerInterface" self)
  (self:init)
  self)
(fn DiveAndDirectionalTrackingAI.new [...]
  (var self (setmetatable {} DiveAndDirectionalTrackingAI))
  (DiveAndDirectionalTrackingAI._jinit self ...)
  self)
(fn DiveAndDirectionalTrackingAI.processAI [self allBinaryLayerManager]
  (if (self:isBeyondTarget)
    (do
      (self:init)
      (self.velocityInterface:zero)))
  (if (not self.diveP)
    (do
      (self:target allBinaryLayerManager))
    (do
      (self:dive)
      (self:attack)))
  (: (. self "list") "clear")
  (values))
(do
  (java_overload DiveAndDirectionalTrackingAI "processAI" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))))))
(fn DiveAndDirectionalTrackingAI.init [self]
  (set self.diveP false)
  (set self.directionOfTarget (. (DirectionFactory.getInstance) "NOT_BORDERED_WITH"))
  (: (TrackingEventHandler.getInstance) "addListenerInterface" self)
  (values))
(java_overload DiveAndDirectionalTrackingAI "init" 0)
(fn DiveAndDirectionalTrackingAI.target [self allBinaryLayerManager]
  (if (rawequal (: (. self "list") "size") 0)
    (do
      (values))
    (do
      (var lastTrackingEvent (: (. self "list") "removeAt" 0))
      (set self.lastTrackingLayerInterface (lastTrackingEvent:getLayerInterface))
      (var layerInterface self.lastTrackingLayerInterface)
      (var ownerLayerInterface (self:getOwnerLayerInterface))
      (var groupArray (layerInterface:getGroupInterface))
      (var ownerGroupArray (ownerLayerInterface:getGroupInterface))
      (if (rawequal groupArray ownerGroupArray)
        (do
          (values))
        (do
          (var x (self.lastTrackingLayerInterface:getXP))
          (var y (self.lastTrackingLayerInterface:getYP))
          (var yDistance (- (- (ownerLayerInterface:getYP) y) (ownerLayerInterface:getHeight)))
          (var xDistance (- (- (ownerLayerInterface:getXP) x) (ownerLayerInterface:getWidth)))
          (var directionFactory (DirectionFactory.getInstance))
          (if (> (self.mathUtil:abs yDistance) (self.mathUtil:abs xDistance))
            (do
              (if (> yDistance self.MIN_DISTANCE)
                (do
                  (set self.directionOfTarget directionFactory.UP)) (< yDistance (- self.MIN_DISTANCE))
                (do
                  (set self.directionOfTarget directionFactory.DOWN))))
            (do
              (if (> xDistance self.MIN_DISTANCE)
                (do
                  (set self.directionOfTarget directionFactory.LEFT)) (< xDistance (- self.MIN_DISTANCE))
                (do
                  (set self.directionOfTarget directionFactory.RIGHT)))))
          (if (and (not self.initialDropped) (not (rawequal self.directionOfTarget directionFactory.NOT_BORDERED_WITH)))
            (do
              (self:drop)))
          (if self.initialDropped
            (do
              (if (or (rawequal self.directionOfTarget directionFactory.UP) (rawequal self.directionOfTarget directionFactory.DOWN))
                (do
                  (self:verticalTargeting x)) (or (rawequal self.directionOfTarget directionFactory.LEFT) (rawequal self.directionOfTarget directionFactory.RIGHT))
                (do
                  (self:horizontalTargeting y))
                (do
                  (self.artificialIntelligenceInterface:processAI allBinaryLayerManager))))))))))
(do
  (java_overload DiveAndDirectionalTrackingAI "target" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))))))
(fn DiveAndDirectionalTrackingAI.verticalTargeting [self x]
  (var ownerLayerInterface (self:getOwnerLayerInterface))
  (if (< (ownerLayerInterface:getXP) x)
    (do
      (self:moveRight)))
  (if (> (ownerLayerInterface:getXP) x)
    (do
      (self:moveLeft)))
  (if (and (> (ownerLayerInterface:getXP) (- x 3)) (< (ownerLayerInterface:getXP) (+ x 3)))
    (do
      (self:setDive))))
(do
  (java_overload DiveAndDirectionalTrackingAI "verticalTargeting" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn DiveAndDirectionalTrackingAI.horizontalTargeting [self y]
  (var ownerLayerInterface (self:getOwnerLayerInterface))
  (if (< (ownerLayerInterface:getYP) y)
    (do
      (self:moveDown)))
  (if (> (ownerLayerInterface:getYP) y)
    (do
      (self:moveUp)))
  (if (and (> (ownerLayerInterface:getYP) (- y 3)) (< (ownerLayerInterface:getYP) (+ y 3)))
    (do
      (self:setDive))))
(do
  (java_overload DiveAndDirectionalTrackingAI "horizontalTargeting" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn DiveAndDirectionalTrackingAI.setDive [self]
  (set self.diveP true)
  (self.velocityInterface:zero)
  (: (TrackingEventHandler.getInstance) "removeListener" self)
  (values))
(java_overload DiveAndDirectionalTrackingAI "setDive" 0)
(fn DiveAndDirectionalTrackingAI.moveRight [self]
  (self:setLastDirection self.directionFactory.RIGHT)
  (self.directionalInterface:setFrameByDirection self.lastDirection)
  (self.aiVistor:visit self)
  (values))
(java_overload DiveAndDirectionalTrackingAI "moveRight" 0)
(fn DiveAndDirectionalTrackingAI.moveLeft [self]
  (self:setLastDirection self.directionFactory.LEFT)
  (self.directionalInterface:setFrameByDirection self.lastDirection)
  (self.aiVistor:visit self)
  (values))
(java_overload DiveAndDirectionalTrackingAI "moveLeft" 0)
(fn DiveAndDirectionalTrackingAI.moveDown [self]
  (self:setLastDirection self.directionFactory.DOWN)
  (self.directionalInterface:setFrameByDirection self.lastDirection)
  (self.aiVistor:visit self)
  (values))
(java_overload DiveAndDirectionalTrackingAI "moveDown" 0)
(fn DiveAndDirectionalTrackingAI.moveUp [self]
  (self:setLastDirection self.directionFactory.UP)
  (self.directionalInterface:setFrameByDirection self.lastDirection)
  (self.aiVistor:visit self)
  (values))
(java_overload DiveAndDirectionalTrackingAI "moveUp" 0)
(fn DiveAndDirectionalTrackingAI.dive [self]
  (self.directionalInterface:setFrameByDirection self.directionOfTarget)
  (self.aiVistor:visit self)
  (values))
(java_overload DiveAndDirectionalTrackingAI "dive" 0)
(fn DiveAndDirectionalTrackingAI.attack [self]
  ((java_super BasicAI "processKeyAI" 1) self Canvas.KEY_NUM1)
  (values))
(java_overload DiveAndDirectionalTrackingAI "attack" 0)
(fn DiveAndDirectionalTrackingAI.drop [self]
  (if (self.timeDelayHelper:isTime self.gameTickTimeDelayHelper.startTime)
    (do
      (set self.initialDropped true)
      (self.aiVistor:visit self))))
(java_overload DiveAndDirectionalTrackingAI "drop" 0)
(fn DiveAndDirectionalTrackingAI.isBeyondTarget [self]
  (if (rawequal self.directionOfTarget self.directionFactory.DOWN)
    (do
      (if (> (: (self:getOwnerLayerInterface) "getYP") (+ (self.lastTrackingLayerInterface:getYP) self.MIN_DISTANCE))
        (do
          true)
        (do
          false))) (rawequal self.directionOfTarget self.directionFactory.UP)
    (do
      (if (< (: (self:getOwnerLayerInterface) "getYP") (+ (self.lastTrackingLayerInterface:getYP) self.MIN_DISTANCE))
        (do
          true)
        (do
          false))) (rawequal self.directionOfTarget self.directionFactory.RIGHT)
    (do
      (if (> (: (self:getOwnerLayerInterface) "getXP") (+ (self.lastTrackingLayerInterface:getXP) self.MIN_DISTANCE))
        (do
          true)
        (do
          false))) (rawequal self.directionOfTarget self.directionFactory.LEFT)
    (do
      (if (< (: (self:getOwnerLayerInterface) "getXP") (+ (self.lastTrackingLayerInterface:getXP) self.MIN_DISTANCE))
        (do
          true)
        (do
          false)))
    (do
      false)))
(java_overload DiveAndDirectionalTrackingAI "isBeyondTarget" 0)
(fn DiveAndDirectionalTrackingAI.onEvent [self eventObject]
  (ForcedLogUtil.log (. (EventStrings.getInstance) "PERFORMANCE_MESSAGE") self)
  (values))
(do
  (java_overload DiveAndDirectionalTrackingAI "onEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryEventObject"))))))
(fn DiveAndDirectionalTrackingAI.onMovement [self trackingEvent]
  (: (. self "list") "add" trackingEvent)
  (values))
(do
  (java_overload DiveAndDirectionalTrackingAI "onMovement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "TrackingEvent"))))))
(fn DiveAndDirectionalTrackingAI.onDestroyed [self destroyedEvent]
  (if (rawequal (self:getOwnerLayerInterface) (destroyedEvent:getLayerInterface))
    (do
      (: (TrackingEventHandler.getInstance) "removeListener" self)
      (: (DestroyedEventHandler.getInstance) "removeListener" self))))
(do
  (java_overload DiveAndDirectionalTrackingAI "onDestroyed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "DestroyedEvent"))))))
(fn DiveAndDirectionalTrackingAI.setLastDirection [self lastDirection]
  (set self.lastDirection lastDirection)
  (var value (: (self:getLastDirection) "getValue"))
  (if (< value 4)
    (do
      ((java_super BasicAI "setLastKey" 1) self (. self.directionToKeyMap (+ value 1))))))
(do
  (java_overload DiveAndDirectionalTrackingAI "setLastDirection" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Direction"))))))
(fn DiveAndDirectionalTrackingAI.setLastKey [self lastKey]
  ((java_super BasicAI "setLastKey" 1) self lastKey)
  (if (rawequal (self:getLastKey) Canvas.LEFT)
    (do
      (set self.lastDirection (. (DirectionFactory.getInstance) "LEFT"))) (rawequal (self:getLastKey) Canvas.DOWN)
    (do
      (set self.lastDirection (. (DirectionFactory.getInstance) "DOWN"))) (rawequal (self:getLastKey) Canvas.UP)
    (do
      (set self.lastDirection (. (DirectionFactory.getInstance) "UP"))) (rawequal (self:getLastKey) Canvas.RIGHT)
    (do
      (set self.lastDirection (. (DirectionFactory.getInstance) "RIGHT")))))
(do
  (java_overload DiveAndDirectionalTrackingAI "setLastKey" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn DiveAndDirectionalTrackingAI.getLastDirection [self]
  self.lastDirection)
(java_overload DiveAndDirectionalTrackingAI "getLastDirection" 0)
(fn DiveAndDirectionalTrackingAI.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (tostring BasicAI))
  (stringBuffer:append " LastDirection: ")
  (stringBuffer:append (: (StringUtil.getInstance) "toString" (self:getLastDirection)))
  (tostring stringBuffer))
(java_overload DiveAndDirectionalTrackingAI "toString" 0)
(do
  (set DiveAndDirectionalTrackingAI.__tostring (fn [self]
      (self:toString))))
DiveAndDirectionalTrackingAI

