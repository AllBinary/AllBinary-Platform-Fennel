;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2006 AllBinary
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
;; package org.allbinary.game.layer.building
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var BuildingLayer {})
(tset package.loaded "org.allbinary.game.layer.building.BuildingLayer" BuildingLayer)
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
(var ExplosionBasicSound (java_lazy "org.allbinary.ag.weapon.media.audio.ExplosionBasicSound"))
(var NullAnimationFactory (java_lazy "org.allbinary.animation.NullAnimationFactory"))
(var NullIndexedAnimationFactory (java_lazy "org.allbinary.animation.NullIndexedAnimationFactory"))
(var GroupFactory (java_lazy "org.allbinary.game.identification.GroupFactory"))
(var NullRTSFormInputFactory (java_lazy "org.allbinary.game.input.form.NullRTSFormInputFactory"))
(var RTSFormInput (java_lazy "org.allbinary.game.input.form.RTSFormInput"))
(var VisibleCellPositionsSingleton (java_lazy "org.allbinary.game.input.form.VisibleCellPositionsSingleton"))
(var AdvancedRTSGameLayer (require "org.allbinary.game.layer.AdvancedRTSGameLayer"))
(var AdvancedRTSPlayerLayerInterface (java_lazy "org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface"))
(var AdvancedRTSProperties (java_lazy "org.allbinary.game.layer.AdvancedRTSProperties"))
(var CollidableRTSBehavior (java_lazy "org.allbinary.game.layer.CollidableRTSBehavior"))
(var RTSLayerUtil (java_lazy "org.allbinary.game.layer.RTSLayerUtil"))
(var RTSPlayerLayerInterface (java_lazy "org.allbinary.game.layer.RTSPlayerLayerInterface"))
(var SelectionHudPaintable (java_lazy "org.allbinary.game.layer.SelectionHudPaintable"))
(var Waypoint (java_lazy "org.allbinary.game.layer.waypoint.Waypoint"))
(var TileLayerPositionIntoViewPosition (java_lazy "org.allbinary.game.view.TileLayerPositionIntoViewPosition"))
(var RectangleFactory (java_lazy "org.allbinary.graphics.RectangleFactory"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var AnimationInterfaceFactoryInterface (java_lazy "org.allbinary.animation.AnimationInterfaceFactoryInterface"))
(var ProceduralAnimationInterfaceFactoryInterface (java_lazy "org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface"))
(var RotationAnimationInterfaceCompositeInterface (java_lazy "org.allbinary.animation.RotationAnimationInterfaceCompositeInterface"))
(var Direction (java_lazy "org.allbinary.direction.Direction"))
(var DirectionFactory (java_lazy "org.allbinary.direction.DirectionFactory"))
(var DamageFloaters (java_lazy "org.allbinary.game.combat.damage.DamageFloaters"))
(var Health (java_lazy "org.allbinary.game.health.Health"))
(var Group (java_lazy "org.allbinary.game.identification.Group"))
(var GeographicMapCellPositionAreaBase (java_lazy "org.allbinary.game.layer.GeographicMapCellPositionAreaBase"))
(var NullPathFindingLayer (java_lazy "org.allbinary.game.layer.NullPathFindingLayer"))
(var TrackingEvent (java_lazy "org.allbinary.game.tracking.TrackingEvent"))
(var TrackingEventHandler (java_lazy "org.allbinary.game.tracking.TrackingEventHandler"))
(var TrackingEventListenerInterface (java_lazy "org.allbinary.game.tracking.TrackingEventListenerInterface"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var Paintable (java_lazy "org.allbinary.graphics.paint.Paintable"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var SecondaryPlayerQueueFactory (java_lazy "org.allbinary.media.audio.SecondaryPlayerQueueFactory"))
(var SelectSound (java_lazy "org.allbinary.media.audio.SelectSound"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapDirectionUtil (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil"))
(var DropCellPositionHistory (java_lazy "org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var BasicArrayListS (java_lazy "org.allbinary.util.BasicArrayListS"))
(var RemoteInfo (java_lazy "org.allbinary.game.multiplayer.layer.RemoteInfo"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var RotationAnimation (java_lazy "org.allbinary.animation.RotationAnimation"))
(var BuildingInfoHudPaintable (java_lazy "org.allbinary.game.layer.building.BuildingInfoHudPaintable"))
(var BuildingPropertiesFactory (java_lazy "org.allbinary.game.layer.building.BuildingPropertiesFactory"))
(var SimulatedBuildingPropertiesFactory (java_lazy "org.allbinary.game.layer.building.SimulatedBuildingPropertiesFactory"))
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
(set BuildingLayer.__index BuildingLayer)
(set BuildingLayer.className "BuildingLayer")
(set BuildingLayer.javaClassName "org.allbinary.game.layer.building.BuildingLayer")
(setmetatable BuildingLayer {"__index" AdvancedRTSGameLayer})
(set BuildingLayer.java_implements " RotationAnimationInterfaceCompositeInterface TrackingEventListenerInterface ")
(do
  (set BuildingLayer.java_interfaces (fn []
      [RotationAnimationInterfaceCompositeInterface TrackingEventListenerInterface])))
(fn BuildingLayer._init_fields [self]
  (if (= self.buildingLevelCost_pBuildingLayer nil)
    (do
      (set self.buildingLevelCost_pBuildingLayer 0)))
  (if (= self.productivity_pBuildingLayer nil)
    (do
      (set self.productivity_pBuildingLayer 0)))
  (if (= self.efficiency_pBuildingLayer nil)
    (do
      (set self.efficiency_pBuildingLayer 0)))
  (if (= self.efficiencyPerLevel_pBuildingLayer nil)
    (do
      (set self.efficiencyPerLevel_pBuildingLayer 0)))
  (if (= self.trackingEvent_pBuildingLayer nil)
    (do
      (set self.trackingEvent_pBuildingLayer nil)))
  (if (= self.damageFloaters_pBuildingLayer nil)
    (do
      (set self.damageFloaters_pBuildingLayer nil)))
  (if (= self.damageFloatersPaintableInterface_pBuildingLayer nil)
    (do
      (set self.damageFloatersPaintableInterface_pBuildingLayer nil)))
  (if (= self.healthBar_pBuildingLayer nil)
    (do
      (set self.healthBar_pBuildingLayer nil)))
  (if (= self.pathsHashtable_pBuildingLayer nil)
    (do
      (set self.pathsHashtable_pBuildingLayer nil)))
  (if (= self.local_ nil)
    (do
      (set self.local_ false)))
  (set self.timeDelayHelper (TimeDelayHelper.new 3000)))
(fn BuildingLayer.createSimulated []
  (var nullAnimationInterfaceFactoryInterface (NullAnimationFactory.getFactoryInstance))
  (var nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.getFactoryInstance))
  (BuildingLayer.new RemoteInfo.REMOTE_INFO (SimulatedBuildingPropertiesFactory.getInstance) (AdvancedRTSProperties.createPropertiesSimulated) (. (GroupFactory.getInstance) "NULL_GROUP_ARRAY") (. (StringUtil.getInstance) "EMPTY_STRING") (. (StringUtil.getInstance) "EMPTY_STRING") Health.NULL_HEALTH (NullRTSFormInputFactory.getInstance) nullAnimationInterfaceFactoryInterface nullIndexedAnimationInterfaceFactoryInterface nullAnimationInterfaceFactoryInterface nullAnimationInterfaceFactoryInterface nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.getFactoryInstance) RectangleFactory.SINGLETON 0 0))
(fn BuildingLayer._jinit [self remoteInfo buildingPropertiesFactory advancedRTSProperties groupInterface rootName name healthInterface rtsFormInput animationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface rectangle x y]
  (java_super_init AdvancedRTSGameLayer self remoteInfo NullPathFindingLayer.NULL_PATH_FINDING_LAYER advancedRTSProperties groupInterface rootName name healthInterface rtsFormInput animationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface rectangle x y (TileLayerPositionIntoViewPosition.new))
  (BuildingLayer._init_fields self)
  (self:setCollidableInferface (CollidableRTSBehavior.new true))
  (: (self:getWaypointBehavior) "setWaypoint" (Waypoint.new self (SelectSound.getInstance)))
  (set self.damageFloaters_pBuildingLayer (buildingPropertiesFactory:getDamageFloaters self))
  (set self.damageFloatersPaintableInterface_pBuildingLayer buildingPropertiesFactory.damageFloatersPaintableInterface)
  (set self.healthBar_pBuildingLayer (buildingPropertiesFactory:getHealthBar self))
  (set self.pathsHashtable_pBuildingLayer (buildingPropertiesFactory:getHashtable))
  (self:setMaxLevel 30)
  (self:setProductivity 1)
  (self:setEfficiency (self:calculateEfficiency))
  (set self.efficiencyPerLevel_pBuildingLayer (buildingPropertiesFactory:getEfficiencyPerLevel self))
  (set self.efficiency_pBuildingLayer self.efficiencyPerLevel_pBuildingLayer)
  (self:generateMoveOutOfBuildAreaPaths)
  (set self.trackingEvent_pBuildingLayer (buildingPropertiesFactory:getTrackingEvent self))
  self)
(fn BuildingLayer.new [...]
  (var self (setmetatable {} BuildingLayer))
  (BuildingLayer._jinit self ...)
  self)
(fn BuildingLayer.initVisibility [self rtsPlayerLayerInterface]
  (var advancedRTSPlayerLayerInterface rtsPlayerLayerInterface)
  (if (advancedRTSPlayerLayerInterface:isLocalPlayer)
    (do
      (set self.local_ true)
      (self:addVisibility))
    (do
      (set self.local_ false)))
  ((java_super AdvancedRTSGameLayer "initVisibility" 1) self rtsPlayerLayerInterface)
  (values))
(do
  (java_overload BuildingLayer "initVisibility" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RTSPlayerLayerInterface")))) "ClassOrInterfaceType:RTSPlayerLayerInterface"))
(fn BuildingLayer.construct [self rtsPlayerLayerInterface]
  ((java_super AdvancedRTSGameLayer "construct" 1) self rtsPlayerLayerInterface)
  (: (TrackingEventHandler.getInstance) "addListenerInterface" self)
  (values))
(do
  (java_overload BuildingLayer "construct" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RTSPlayerLayerInterface")))) "ClassOrInterfaceType:RTSPlayerLayerInterface"))
(fn BuildingLayer.onMovement [self trackingEvent]
  (var (try_ok try_error try_value) (pcall (fn []
      (var layerInterface (trackingEvent:getLayerInterface))
      (if (not (rawequal (. (layerInterface:getGroupInterface) 1) (. (self:getGroupInterface) 1)))
        (do
          (layerInterface:onMovementFound self.trackingEvent_pBuildingLayer))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self "onMovement" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload BuildingLayer "onMovement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "TrackingEvent")))) "ClassOrInterfaceType:TrackingEvent"))
(fn BuildingLayer.processBuiltTick [self allBinaryLayerManager]
  (if (: (self:getHealthInterface) "isDamaged")
    (do
      (self:setAnimationInterface self.destroyAnimationInterface)))
  (if (not (pick-values 1 (: (self:getHealthInterface) "isAlive")))
    (do
      (if (self:isReadyForExplosion)
        (do
          (var currentFrame (self.destroyAnimationInterface:getFrame))
          (var size (- (band (+ (- (self.destroyAnimationInterface:getSize) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (if (and (rawequal currentFrame size) (not (pick-values 1 (self.timeDelayHelper:isTimeTNT))))
            (do
              (if (not (pick-values 1 (: (self:getHealthInterface) "isAlive")))
                (do
                  (self:setDestroyed true))))
            (do
              (self.destroyAnimationInterface:nextFrame))))
        (do
          (self:setAnimationInterface self.destroyAnimationInterface)
          (: (SecondaryPlayerQueueFactory.getInstance) "add" (ExplosionBasicSound.getInstance))
          (self.shakeListener:onSmallShakeEvent)
          (self.vibration:vibrate self.duration 0 0)
          (self.timeDelayHelper:setStartTimeTNT)
          (self:setReadyForExplosion true))))
    (do
      ((java_super AdvancedRTSGameLayer "processBuiltTick" 1) self allBinaryLayerManager)))
  (self.indexedButShouldBeRotationAnimationInterface:nextFrame)
  (values))
(do
  (java_overload BuildingLayer "processBuiltTick" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager")))) "ClassOrInterfaceType:AllBinaryLayerManager"))
(fn BuildingLayer.calculateEfficiency [self]
  self.efficiencyPerLevel_pBuildingLayer)
(java_overload BuildingLayer "calculateEfficiency" 0 nil "")
(fn BuildingLayer.getCost [self]
  (var total (: (RTSLayerUtil.getInstance) "getCostExponential" (- (band (+ (* (self:getLevel) (self:getBuildingLevelCost)) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (- (band (+ total 0x80000000) 0xFFFFFFFF) 0x80000000))
(java_overload BuildingLayer "getCost" 0 nil "")
(fn BuildingLayer.getDowngradeCost [self]
  (var downgradeCost (: (RTSLayerUtil.getInstance) "getCostExponential" (- (band (+ (* (- (self:getLevel) 1) (self:getBuildingLevelCost)) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (self.logUtil:putF (.. "Cost: " ((. (require "allbinary_java") "to_string") downgradeCost)) self "getDowngradeCost")
  (java_idiv (- (band (+ (* (- (band (+ downgradeCost 0x80000000) 0xFFFFFFFF) 0x80000000) 9) 0x80000000) 0xFFFFFFFF) 0x80000000) 10))
(java_overload BuildingLayer "getDowngradeCost" 0 nil "")
(fn BuildingLayer.getUpgradeCost [self]
  (var upgradeCost (: (RTSLayerUtil.getInstance) "getCostExponential" (- (band (+ (* (+ (self:getLevel) 1) (self:getBuildingLevelCost)) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (- (band (+ upgradeCost 0x80000000) 0xFFFFFFFF) 0x80000000))
(java_overload BuildingLayer "getUpgradeCost" 0 nil "")
(fn BuildingLayer.downgrade [self]
  ((java_super AdvancedRTSGameLayer "downgrade" 0) self)
  (self:setProductivity (- (band (+ (- (self:getProductivity) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (self:setEfficiency (- (band (+ (- (self:getEfficiency) (self:calculateEfficiency)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (: (self:getHealthInterface) "setMaxHealth" (- (band (+ (- (: (self:getHealthInterface) "getMaxHealth") (* (+ (self:getLevel) 1) 100)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (values))
(java_overload BuildingLayer "downgrade" 0 nil "")
(fn BuildingLayer.upgrade [self]
  ((java_super AdvancedRTSGameLayer "upgrade" 0) self)
  (self:setProductivity (- (band (+ (+ (self:getProductivity) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (self:setEfficiency (- (band (+ (+ (self:getEfficiency) (self:calculateEfficiency)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (: (self:getHealthInterface) "setMaxHealth" (- (band (+ (+ (: (self:getHealthInterface) "getMaxHealth") (* (self:getLevel) 100)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (values))
(java_overload BuildingLayer "upgrade" 0 nil "")
(fn BuildingLayer.getBuildingLevelCost [self]
  self.buildingLevelCost_pBuildingLayer)
(java_overload BuildingLayer "getBuildingLevelCost" 0 nil "")
(fn BuildingLayer.setBuildingLevelCost [self buildingLevelCost]
  (set self.buildingLevelCost_pBuildingLayer buildingLevelCost))
(do
  (java_overload BuildingLayer "setBuildingLevelCost" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn BuildingLayer.getProductivity [self]
  self.productivity_pBuildingLayer)
(java_overload BuildingLayer "getProductivity" 0 nil "")
(fn BuildingLayer.setProductivity [self productivity]
  (set self.productivity_pBuildingLayer productivity))
(do
  (java_overload BuildingLayer "setProductivity" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn BuildingLayer.getEfficiency [self]
  self.efficiency_pBuildingLayer)
(java_overload BuildingLayer "getEfficiency" 0 nil "")
(fn BuildingLayer.setEfficiency [self efficiency]
  (set self.efficiency_pBuildingLayer efficiency))
(do
  (java_overload BuildingLayer "setEfficiency" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn BuildingLayer.generateMoveOutOfBuildAreaPaths [self]
  (var occupyList (self.geographicMapCellPositionAreaBase:getOccupyingGeographicMapCellPositionList))
  (var surroundList (self.geographicMapCellPositionAreaBase:getSurroundingGeographicMapCellPositionList))
  (var NO_DIRECTION (. (DirectionFactory.getInstance) "NO_DIRECTION"))
  (var geographicMapDirectionUtil (GeographicMapDirectionUtil.getInstance))
  (var pathsList nil)
  (var occupyGeographicMapCellPosition nil)
  (var surroundGeographicMapCellPosition nil)
  (var list_jf nil)
  (for [index2 (- (occupyList:size) 1) 0 (- 1)]
    (set pathsList (BasicArrayListD.new))
    (set occupyGeographicMapCellPosition (occupyList:get index2))
    (for [index (- (surroundList:size) 1) 0 (- 1)]
      (set surroundGeographicMapCellPosition (surroundList:get index))
      (if (not (rawequal (geographicMapDirectionUtil:getEightDirectionFromCellPositionToAdjacentCellPosition surroundGeographicMapCellPosition occupyGeographicMapCellPosition) NO_DIRECTION))
        (do
          (set list_jf (BasicArrayListS.new 1))
          (list_jf:add surroundGeographicMapCellPosition)
          (pathsList:add list_jf))))
    (self.pathsHashtable_pBuildingLayer:put occupyGeographicMapCellPosition pathsList)))
(java_overload BuildingLayer "generateMoveOutOfBuildAreaPaths" 0 nil "")
(fn BuildingLayer.getMoveOutOfBuildAreaPath [self geographicMapCellPosition]
  (var pathsList (self.pathsHashtable_pBuildingLayer:get geographicMapCellPosition))
  pathsList)
(do
  (java_overload BuildingLayer "getMoveOutOfBuildAreaPath" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPosition")))) "ClassOrInterfaceType:GeographicMapCellPosition"))
(fn BuildingLayer.getEndGeographicMapCellPositionList [self]
  (self.geographicMapCellPositionAreaBase:getSurroundingGeographicMapCellPositionList))
(java_overload BuildingLayer "getEndGeographicMapCellPositionList" 0 nil "")
(fn BuildingLayer.shouldHandleStartSameAsEnd [self]
  false)
(java_overload BuildingLayer "shouldHandleStartSameAsEnd" 0 nil "")
(fn BuildingLayer.paint [self graphics]
  (if (self:isVisible)
    (do
      ((java_super AdvancedRTSGameLayer "paint" 1) self graphics)
      (self.damageFloatersPaintableInterface_pBuildingLayer:paint graphics)
      (self.healthBar_pBuildingLayer:paint graphics))))
(do
  (java_overload BuildingLayer "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn BuildingLayer.damage [self damage damageType]
  ((java_super AdvancedRTSGameLayer "damage" 2) self damage damageType)
  (self.damageFloaters_pBuildingLayer:add damage)
  (if (> damage 0)
    (do
      (: (self:getHealthInterface) "damage" damage))))
(do
  (java_overload BuildingLayer "damage" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn BuildingLayer.getDamage [self damageType]
  0)
(do
  (java_overload BuildingLayer "getDamage" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn BuildingLayer.addVisibility [self]
  (var geographicMapCellPositionArea self.geographicMapCellPositionAreaBase)
  (var occupyList (geographicMapCellPositionArea:getOccupyingGeographicMapCellPositionList))
  (: (VisibleCellPositionsSingleton.getInstance) "addStationaryCellPositions" occupyList)
  (var surroundList (geographicMapCellPositionArea:getSurroundingGeographicMapCellPositionList))
  (: (VisibleCellPositionsSingleton.getInstance) "addStationaryCellPositions" surroundList)
  (values))
(java_overload BuildingLayer "addVisibility" 0 nil "")
(fn BuildingLayer.removeVisibility [self]
  (var occupyList (self.geographicMapCellPositionAreaBase:getOccupyingGeographicMapCellPositionList))
  (: (VisibleCellPositionsSingleton.getInstance) "removeStationaryCellPositions" occupyList)
  (var surroundList (self.geographicMapCellPositionAreaBase:getSurroundingGeographicMapCellPositionList))
  (: (VisibleCellPositionsSingleton.getInstance) "removeStationaryCellPositions" surroundList)
  (values))
(java_overload BuildingLayer "removeVisibility" 0 nil "")
(fn BuildingLayer.setDestroyed [self destroyed]
  ((java_super AdvancedRTSGameLayer "setDestroyed" 1) self destroyed)
  (if (self:isDestroyed)
    (do
      (: (DropCellPositionHistory.getInstance) "removeAll" self)
      (: (TrackingEventHandler.getInstance) "removeListener" self)
      (if self.local_
        (do
          (self:removeVisibility)))
      (if (not (pick-values 1 (: (self:getHealthInterface) "isAlive")))
        (do
          (var damage (: (self:getHealthInterface) "getMaxHealth"))
          (if (> damage 10)
            (do
              (: (SecondaryPlayerQueueFactory.getInstance) "add" (ExplosionBasicSound.getInstance))
              (if (< damage 100)
                (do
                  (self.shakeListener:onSmallShakeEvent)
                  (self.vibration:vibrate self.duration 0 0)) (< damage 1000)
                (do
                  (self.shakeListener:onMediumShakeEvent)
                  (self.vibration:vibrate (- (band (+ (* self.duration 2) 0x80000000) 0xFFFFFFFF) 0x80000000) 0 0)) (< damage 3000)
                (do
                  (self.shakeListener:onLargeShakeEvent)
                  (self.vibration:vibrate (- (band (+ (* self.duration 4) 0x80000000) 0xFFFFFFFF) 0x80000000) 0 0))))))))))
(do
  (java_overload BuildingLayer "setDestroyed" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn BuildingLayer.createHudPaintable [self]
  (var buildingInfoHudPaintable (BuildingInfoHudPaintable.getInstance))
  (buildingInfoHudPaintable:setBasicColorP (self.allBinaryGameLayerManagerP:getForegroundBasicColor))
  (buildingInfoHudPaintable:setRtsLayer self)
  buildingInfoHudPaintable)
(java_overload BuildingLayer "createHudPaintable" 0 nil "")
(fn BuildingLayer.getHudPaintable [self]
  (var buildingInfoHudPaintable (BuildingInfoHudPaintable.getInstance))
  buildingInfoHudPaintable)
(java_overload BuildingLayer "getHudPaintable" 0 nil "")
(fn BuildingLayer.getType [self]
  (BuildingLayer.getStaticType))
(java_overload BuildingLayer "getType" 0 nil "")
(fn BuildingLayer.getStaticType []
  2)
(fn BuildingLayer.getRotationAnimationInterface [self]
  ((java_super AdvancedRTSGameLayer "getRotationAnimationInterface" 0) self))
(java_overload BuildingLayer "getRotationAnimationInterface" 0 nil "")
(fn BuildingLayer.setFrame [self index]
  ((java_super AdvancedRTSGameLayer "setFrame" 1) self index)
  (values))
(do
  (java_overload BuildingLayer "setFrame" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
BuildingLayer

