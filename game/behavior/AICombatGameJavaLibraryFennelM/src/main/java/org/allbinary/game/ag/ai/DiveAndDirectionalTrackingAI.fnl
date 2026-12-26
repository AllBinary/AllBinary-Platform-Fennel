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
(var java_super_found (setmetatable {} {"__mode" "k"}))
(fn java_super [class name count]
  (var byName (. java_super_found class))
  (var byCount (and byName (. byName name)))
  (var found (and byCount (. byCount count)))
  (if (not= found nil)
    (do
      found)
    (do
      (var mangled (.. name (.. "_j" count)))
      (var current class)
      (var jf_brk_20 false)
      (while (and (not jf_brk_20) (= (type current) "table"))
        (var method (rawget current mangled))
        (if (= method nil)
          (do
            (set method (rawget current name))
            (if (and (not= method nil) (= method (rawget current (.. name "__jdispatcher"))))
              (do
                (set method nil)))))
        (if (not= method nil)
          (do
            (set found method)
            (set jf_brk_20 true)))
        (when (not jf_brk_20)
          (var parent (getmetatable current))
          (var index (and parent parent.__index))
          (if (= index current)
            (do
              (set index nil)))
          (set current index)))
      (if (= found nil)
        (do
          (. class name))
        (do
          (if (= byName nil)
            (do
              (set byName {})
              (tset java_super_found class byName)))
          (if (= byCount nil)
            (do
              (set byCount {})
              (tset byName name byCount)))
          (tset byCount count found)
          found)))))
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
(set DiveAndDirectionalTrackingAI.__index DiveAndDirectionalTrackingAI)
(set DiveAndDirectionalTrackingAI.className "DiveAndDirectionalTrackingAI")
(set DiveAndDirectionalTrackingAI.javaClassName "org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI")
(setmetatable DiveAndDirectionalTrackingAI {"__index" BasicAI})
(set DiveAndDirectionalTrackingAI.java_implements " TrackingEventListenerInterface DestroyedEventListenerInterface ")
(do
  (set DiveAndDirectionalTrackingAI.java_interfaces (fn []
      [TrackingEventListenerInterface DestroyedEventListenerInterface])))
(fn DiveAndDirectionalTrackingAI._init_fields [self]
  (set self.mathUtil_pDiveAndDirectionalTrackingAI (MathUtil.getInstance))
  (set self.directionFactory_pDiveAndDirectionalTrackingAI (DirectionFactory.getInstance))
  (set self.gameTickTimeDelayHelper_pDiveAndDirectionalTrackingAI (GameTickTimeDelayHelperFactory.getInstance))
  (set self.timeDelayHelper_pDiveAndDirectionalTrackingAI (TimeDelayHelper.new 500))
  (set self.list_pDiveAndDirectionalTrackingAI (BasicArrayListD.new))
  (if (= self.directionalInterface_pDiveAndDirectionalTrackingAI nil)
    (do
      (set self.directionalInterface_pDiveAndDirectionalTrackingAI nil)))
  (if (= self.velocityInterface_pDiveAndDirectionalTrackingAI nil)
    (do
      (set self.velocityInterface_pDiveAndDirectionalTrackingAI nil)))
  (set self.directionToKeyMap_pDiveAndDirectionalTrackingAI {"jt" "I" 1 Canvas.LEFT 2 Canvas.DOWN 3 Canvas.UP 4 Canvas.RIGHT})
  (if (= self.initialDropped_pDiveAndDirectionalTrackingAI nil)
    (do
      (set self.initialDropped_pDiveAndDirectionalTrackingAI false)))
  (if (= self.diveP_pDiveAndDirectionalTrackingAI nil)
    (do
      (set self.diveP_pDiveAndDirectionalTrackingAI false)))
  (set self.directionOfTarget_pDiveAndDirectionalTrackingAI (Direction.getInstance 0))
  (set self.MIN_DISTANCE_pDiveAndDirectionalTrackingAI 40)
  (set self.lastTrackingLayerInterface_pDiveAndDirectionalTrackingAI AllBinaryLayer.NULL_ALLBINARY_LAYER)
  (if (= self.artificialIntelligenceInterface_pDiveAndDirectionalTrackingAI nil)
    (do
      (set self.artificialIntelligenceInterface_pDiveAndDirectionalTrackingAI nil)))
  (if (= self.aiVistor_pDiveAndDirectionalTrackingAI nil)
    (do
      (set self.aiVistor_pDiveAndDirectionalTrackingAI nil)))
  (set self.lastDirection_pDiveAndDirectionalTrackingAI (. (DirectionFactory.getInstance) "NO_DIRECTION")))
(fn DiveAndDirectionalTrackingAI._jinit [self ownerLayerInterface artificialIntelligenceInterface gameInput visitor]
  (java_super_init BasicAI self ownerLayerInterface gameInput)
  (DiveAndDirectionalTrackingAI._init_fields self)
  (set self.aiVistor_pDiveAndDirectionalTrackingAI visitor)
  (set self.artificialIntelligenceInterface_pDiveAndDirectionalTrackingAI artificialIntelligenceInterface)
  (var directionalCompositeInterface (self:getOwnerLayerInterface))
  (set self.directionalInterface_pDiveAndDirectionalTrackingAI (directionalCompositeInterface:getDirectionalInterface))
  (var velocityInterfaceCompositeInterface (self:getOwnerLayerInterface))
  (set self.velocityInterface_pDiveAndDirectionalTrackingAI (velocityInterfaceCompositeInterface:getVelocityProperties))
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
      (self.velocityInterface_pDiveAndDirectionalTrackingAI:zero)))
  (if (not self.diveP_pDiveAndDirectionalTrackingAI)
    (do
      (self:target allBinaryLayerManager))
    (do
      (self:dive)
      (self:attack)))
  (self.list_pDiveAndDirectionalTrackingAI:clear)
  (values))
(do
  (java_overload DiveAndDirectionalTrackingAI "processAI" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager")))) "ClassOrInterfaceType:AllBinaryLayerManager"))
(fn DiveAndDirectionalTrackingAI.init [self]
  (set self.diveP_pDiveAndDirectionalTrackingAI false)
  (set self.directionOfTarget_pDiveAndDirectionalTrackingAI (. (DirectionFactory.getInstance) "NOT_BORDERED_WITH"))
  (: (TrackingEventHandler.getInstance) "addListenerInterface" self)
  (values))
(java_overload DiveAndDirectionalTrackingAI "init" 0 nil "")
(fn DiveAndDirectionalTrackingAI.target [self allBinaryLayerManager]
  (if (rawequal (self.list_pDiveAndDirectionalTrackingAI:size) 0)
    (do
      (values))
    (do
      (var lastTrackingEvent (self.list_pDiveAndDirectionalTrackingAI:removeAt 0))
      (set self.lastTrackingLayerInterface_pDiveAndDirectionalTrackingAI (lastTrackingEvent:getLayerInterface))
      (var layerInterface self.lastTrackingLayerInterface_pDiveAndDirectionalTrackingAI)
      (var ownerLayerInterface (self:getOwnerLayerInterface))
      (var groupArray (layerInterface:getGroupInterface))
      (var ownerGroupArray (ownerLayerInterface:getGroupInterface))
      (if (rawequal groupArray ownerGroupArray)
        (do
          (values))
        (do
          (var x (self.lastTrackingLayerInterface_pDiveAndDirectionalTrackingAI:getXP))
          (var y (self.lastTrackingLayerInterface_pDiveAndDirectionalTrackingAI:getYP))
          (var yDistance (- (band (+ (- (- (ownerLayerInterface:getYP) y) (ownerLayerInterface:getHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (var xDistance (- (band (+ (- (- (ownerLayerInterface:getXP) x) (ownerLayerInterface:getWidth)) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (var directionFactory (DirectionFactory.getInstance))
          (if (> (self.mathUtil_pDiveAndDirectionalTrackingAI:abs yDistance) (self.mathUtil_pDiveAndDirectionalTrackingAI:abs xDistance))
            (do
              (if (> yDistance self.MIN_DISTANCE_pDiveAndDirectionalTrackingAI)
                (do
                  (set self.directionOfTarget_pDiveAndDirectionalTrackingAI directionFactory.UP)) (< yDistance (- (band (+ (- self.MIN_DISTANCE_pDiveAndDirectionalTrackingAI) 0x80000000) 0xFFFFFFFF) 0x80000000))
                (do
                  (set self.directionOfTarget_pDiveAndDirectionalTrackingAI directionFactory.DOWN))))
            (do
              (if (> xDistance self.MIN_DISTANCE_pDiveAndDirectionalTrackingAI)
                (do
                  (set self.directionOfTarget_pDiveAndDirectionalTrackingAI directionFactory.LEFT)) (< xDistance (- (band (+ (- self.MIN_DISTANCE_pDiveAndDirectionalTrackingAI) 0x80000000) 0xFFFFFFFF) 0x80000000))
                (do
                  (set self.directionOfTarget_pDiveAndDirectionalTrackingAI directionFactory.RIGHT)))))
          (if (and (not self.initialDropped_pDiveAndDirectionalTrackingAI) (not (rawequal self.directionOfTarget_pDiveAndDirectionalTrackingAI directionFactory.NOT_BORDERED_WITH)))
            (do
              (self:drop)))
          (if self.initialDropped_pDiveAndDirectionalTrackingAI
            (do
              (if (or (rawequal self.directionOfTarget_pDiveAndDirectionalTrackingAI directionFactory.UP) (rawequal self.directionOfTarget_pDiveAndDirectionalTrackingAI directionFactory.DOWN))
                (do
                  (self:verticalTargeting x)) (or (rawequal self.directionOfTarget_pDiveAndDirectionalTrackingAI directionFactory.LEFT) (rawequal self.directionOfTarget_pDiveAndDirectionalTrackingAI directionFactory.RIGHT))
                (do
                  (self:horizontalTargeting y))
                (do
                  (self.artificialIntelligenceInterface_pDiveAndDirectionalTrackingAI:processAI allBinaryLayerManager))))))))))
(do
  (java_overload DiveAndDirectionalTrackingAI "target" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager")))) "ClassOrInterfaceType:AllBinaryLayerManager"))
(fn DiveAndDirectionalTrackingAI.verticalTargeting [self x]
  (var ownerLayerInterface (self:getOwnerLayerInterface))
  (if (< (ownerLayerInterface:getXP) x)
    (do
      (self:moveRight)))
  (if (> (ownerLayerInterface:getXP) x)
    (do
      (self:moveLeft)))
  (if (and (> (ownerLayerInterface:getXP) (- (band (+ (- x 3) 0x80000000) 0xFFFFFFFF) 0x80000000)) (< (ownerLayerInterface:getXP) (- (band (+ (+ x 3) 0x80000000) 0xFFFFFFFF) 0x80000000)))
    (do
      (self:setDive))))
(do
  (java_overload DiveAndDirectionalTrackingAI "verticalTargeting" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn DiveAndDirectionalTrackingAI.horizontalTargeting [self y]
  (var ownerLayerInterface (self:getOwnerLayerInterface))
  (if (< (ownerLayerInterface:getYP) y)
    (do
      (self:moveDown)))
  (if (> (ownerLayerInterface:getYP) y)
    (do
      (self:moveUp)))
  (if (and (> (ownerLayerInterface:getYP) (- (band (+ (- y 3) 0x80000000) 0xFFFFFFFF) 0x80000000)) (< (ownerLayerInterface:getYP) (- (band (+ (+ y 3) 0x80000000) 0xFFFFFFFF) 0x80000000)))
    (do
      (self:setDive))))
(do
  (java_overload DiveAndDirectionalTrackingAI "horizontalTargeting" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn DiveAndDirectionalTrackingAI.setDive [self]
  (set self.diveP_pDiveAndDirectionalTrackingAI true)
  (self.velocityInterface_pDiveAndDirectionalTrackingAI:zero)
  (: (TrackingEventHandler.getInstance) "removeListener" self)
  (values))
(java_overload DiveAndDirectionalTrackingAI "setDive" 0 nil "")
(fn DiveAndDirectionalTrackingAI.moveRight [self]
  (self:setLastDirection self.directionFactory_pDiveAndDirectionalTrackingAI.RIGHT)
  (self.directionalInterface_pDiveAndDirectionalTrackingAI:setFrameByDirection self.lastDirection_pDiveAndDirectionalTrackingAI)
  (self.aiVistor_pDiveAndDirectionalTrackingAI:visit self)
  (values))
(java_overload DiveAndDirectionalTrackingAI "moveRight" 0 nil "")
(fn DiveAndDirectionalTrackingAI.moveLeft [self]
  (self:setLastDirection self.directionFactory_pDiveAndDirectionalTrackingAI.LEFT)
  (self.directionalInterface_pDiveAndDirectionalTrackingAI:setFrameByDirection self.lastDirection_pDiveAndDirectionalTrackingAI)
  (self.aiVistor_pDiveAndDirectionalTrackingAI:visit self)
  (values))
(java_overload DiveAndDirectionalTrackingAI "moveLeft" 0 nil "")
(fn DiveAndDirectionalTrackingAI.moveDown [self]
  (self:setLastDirection self.directionFactory_pDiveAndDirectionalTrackingAI.DOWN)
  (self.directionalInterface_pDiveAndDirectionalTrackingAI:setFrameByDirection self.lastDirection_pDiveAndDirectionalTrackingAI)
  (self.aiVistor_pDiveAndDirectionalTrackingAI:visit self)
  (values))
(java_overload DiveAndDirectionalTrackingAI "moveDown" 0 nil "")
(fn DiveAndDirectionalTrackingAI.moveUp [self]
  (self:setLastDirection self.directionFactory_pDiveAndDirectionalTrackingAI.UP)
  (self.directionalInterface_pDiveAndDirectionalTrackingAI:setFrameByDirection self.lastDirection_pDiveAndDirectionalTrackingAI)
  (self.aiVistor_pDiveAndDirectionalTrackingAI:visit self)
  (values))
(java_overload DiveAndDirectionalTrackingAI "moveUp" 0 nil "")
(fn DiveAndDirectionalTrackingAI.dive [self]
  (self.directionalInterface_pDiveAndDirectionalTrackingAI:setFrameByDirection self.directionOfTarget_pDiveAndDirectionalTrackingAI)
  (self.aiVistor_pDiveAndDirectionalTrackingAI:visit self)
  (values))
(java_overload DiveAndDirectionalTrackingAI "dive" 0 nil "")
(fn DiveAndDirectionalTrackingAI.attack [self]
  ((java_super BasicAI "processKeyAI" 1) self Canvas.KEY_NUM1)
  (values))
(java_overload DiveAndDirectionalTrackingAI "attack" 0 nil "")
(fn DiveAndDirectionalTrackingAI.drop [self]
  (if (self.timeDelayHelper_pDiveAndDirectionalTrackingAI:isTime self.gameTickTimeDelayHelper_pDiveAndDirectionalTrackingAI.startTime)
    (do
      (set self.initialDropped_pDiveAndDirectionalTrackingAI true)
      (self.aiVistor_pDiveAndDirectionalTrackingAI:visit self))))
(java_overload DiveAndDirectionalTrackingAI "drop" 0 nil "")
(fn DiveAndDirectionalTrackingAI.isBeyondTarget [self]
  (if (rawequal self.directionOfTarget_pDiveAndDirectionalTrackingAI self.directionFactory_pDiveAndDirectionalTrackingAI.DOWN)
    (do
      (if (> (: (self:getOwnerLayerInterface) "getYP") (- (band (+ (+ (self.lastTrackingLayerInterface_pDiveAndDirectionalTrackingAI:getYP) self.MIN_DISTANCE_pDiveAndDirectionalTrackingAI) 0x80000000) 0xFFFFFFFF) 0x80000000))
        (do
          true)
        (do
          false))) (rawequal self.directionOfTarget_pDiveAndDirectionalTrackingAI self.directionFactory_pDiveAndDirectionalTrackingAI.UP)
    (do
      (if (< (: (self:getOwnerLayerInterface) "getYP") (- (band (+ (+ (self.lastTrackingLayerInterface_pDiveAndDirectionalTrackingAI:getYP) self.MIN_DISTANCE_pDiveAndDirectionalTrackingAI) 0x80000000) 0xFFFFFFFF) 0x80000000))
        (do
          true)
        (do
          false))) (rawequal self.directionOfTarget_pDiveAndDirectionalTrackingAI self.directionFactory_pDiveAndDirectionalTrackingAI.RIGHT)
    (do
      (if (> (: (self:getOwnerLayerInterface) "getXP") (- (band (+ (+ (self.lastTrackingLayerInterface_pDiveAndDirectionalTrackingAI:getXP) self.MIN_DISTANCE_pDiveAndDirectionalTrackingAI) 0x80000000) 0xFFFFFFFF) 0x80000000))
        (do
          true)
        (do
          false))) (rawequal self.directionOfTarget_pDiveAndDirectionalTrackingAI self.directionFactory_pDiveAndDirectionalTrackingAI.LEFT)
    (do
      (if (< (: (self:getOwnerLayerInterface) "getXP") (- (band (+ (+ (self.lastTrackingLayerInterface_pDiveAndDirectionalTrackingAI:getXP) self.MIN_DISTANCE_pDiveAndDirectionalTrackingAI) 0x80000000) 0xFFFFFFFF) 0x80000000))
        (do
          true)
        (do
          false)))
    (do
      false)))
(java_overload DiveAndDirectionalTrackingAI "isBeyondTarget" 0 nil "")
(fn DiveAndDirectionalTrackingAI.onEvent [self eventObject]
  (ForcedLogUtil.log (. (EventStrings.getInstance) "PERFORMANCE_MESSAGE") self)
  (values))
(do
  (java_overload DiveAndDirectionalTrackingAI "onEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryEventObject")))) "ClassOrInterfaceType:AllBinaryEventObject"))
(fn DiveAndDirectionalTrackingAI.onMovement [self trackingEvent]
  (self.list_pDiveAndDirectionalTrackingAI:add trackingEvent)
  (values))
(do
  (java_overload DiveAndDirectionalTrackingAI "onMovement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "TrackingEvent")))) "ClassOrInterfaceType:TrackingEvent"))
(fn DiveAndDirectionalTrackingAI.onDestroyed [self destroyedEvent]
  (if (rawequal (self:getOwnerLayerInterface) (destroyedEvent:getLayerInterface))
    (do
      (: (TrackingEventHandler.getInstance) "removeListener" self)
      (: (DestroyedEventHandler.getInstance) "removeListener" self)
      (self.list_pDiveAndDirectionalTrackingAI:clear))))
(do
  (java_overload DiveAndDirectionalTrackingAI "onDestroyed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "DestroyedEvent")))) "ClassOrInterfaceType:DestroyedEvent"))
(fn DiveAndDirectionalTrackingAI.setLastDirection [self lastDirection]
  (set self.lastDirection_pDiveAndDirectionalTrackingAI lastDirection)
  (var value (: (self:getLastDirection) "getValue"))
  (if (< value 4)
    (do
      ((java_super BasicAI "setLastKey" 1) self (. self.directionToKeyMap_pDiveAndDirectionalTrackingAI (+ value 1))))))
(do
  (java_overload DiveAndDirectionalTrackingAI "setLastDirection" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Direction")))) "ClassOrInterfaceType:Direction"))
(fn DiveAndDirectionalTrackingAI.setLastKey [self lastKey]
  ((java_super BasicAI "setLastKey" 1) self lastKey)
  (if (rawequal (self:getLastKey) Canvas.LEFT)
    (do
      (set self.lastDirection_pDiveAndDirectionalTrackingAI (. (DirectionFactory.getInstance) "LEFT"))) (rawequal (self:getLastKey) Canvas.DOWN)
    (do
      (set self.lastDirection_pDiveAndDirectionalTrackingAI (. (DirectionFactory.getInstance) "DOWN"))) (rawequal (self:getLastKey) Canvas.UP)
    (do
      (set self.lastDirection_pDiveAndDirectionalTrackingAI (. (DirectionFactory.getInstance) "UP"))) (rawequal (self:getLastKey) Canvas.RIGHT)
    (do
      (set self.lastDirection_pDiveAndDirectionalTrackingAI (. (DirectionFactory.getInstance) "RIGHT")))))
(do
  (java_overload DiveAndDirectionalTrackingAI "setLastKey" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn DiveAndDirectionalTrackingAI.getLastDirection [self]
  self.lastDirection_pDiveAndDirectionalTrackingAI)
(java_overload DiveAndDirectionalTrackingAI "getLastDirection" 0 nil "")
(fn DiveAndDirectionalTrackingAI.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (tostring BasicAI))
  (stringBuffer:append " LastDirection: ")
  (stringBuffer:append (: (StringUtil.getInstance) "toString" (self:getLastDirection)))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(java_overload DiveAndDirectionalTrackingAI "toString" 0 nil "")
(do
  (set DiveAndDirectionalTrackingAI.__tostring (fn [self]
      (self:toString))))
DiveAndDirectionalTrackingAI

