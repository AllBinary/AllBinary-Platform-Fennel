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
;; package org.allbinary.game.layer.unit
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var UnitLayer {})
(tset package.loaded "org.allbinary.game.layer.unit.UnitLayer" UnitLayer)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var J2MEUtil (java_lazy "org.allbinary.J2MEUtil"))
(var ExplosionBasicSound (java_lazy "org.allbinary.ag.weapon.media.audio.ExplosionBasicSound"))
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var AnimationInterfaceFactoryInterface (java_lazy "org.allbinary.animation.AnimationInterfaceFactoryInterface"))
(var FeaturedAnimationInterfaceFactoryInterfaceFactory (java_lazy "org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory"))
(var IndexedAnimation (java_lazy "org.allbinary.animation.IndexedAnimation"))
(var NullAnimationFactory (java_lazy "org.allbinary.animation.NullAnimationFactory"))
(var NullIndexedAnimationFactory (java_lazy "org.allbinary.animation.NullIndexedAnimationFactory"))
(var ProceduralAnimationInterfaceFactoryInterface (java_lazy "org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface"))
(var RotationAnimation (java_lazy "org.allbinary.animation.RotationAnimation"))
(var CaptionAnimationHelper (java_lazy "org.allbinary.animation.caption.CaptionAnimationHelper"))
(var CaptionAnimationHelperBase (java_lazy "org.allbinary.animation.caption.CaptionAnimationHelperBase"))
(var AdjustedCircleAnimation (java_lazy "org.allbinary.animation.vector.AdjustedCircleAnimation"))
(var Direction (java_lazy "org.allbinary.direction.Direction"))
(var DamageFloaters (java_lazy "org.allbinary.game.combat.damage.DamageFloaters"))
(var PtsDamageFloaters (java_lazy "org.allbinary.game.combat.damage.PtsDamageFloaters"))
(var WeaponProperties (java_lazy "org.allbinary.game.combat.weapon.WeaponProperties"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var GameFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.GameFeatureFactory"))
(var BasicHudFactory (java_lazy "org.allbinary.game.graphics.hud.BasicHudFactory"))
(var Health (java_lazy "org.allbinary.game.health.Health"))
(var HealthBar (java_lazy "org.allbinary.game.health.HealthBar"))
(var HealthBarTwodAnimation (java_lazy "org.allbinary.game.health.HealthBarTwodAnimation"))
(var Group (java_lazy "org.allbinary.game.identification.Group"))
(var GroupCommonFactory (java_lazy "org.allbinary.game.identification.GroupCommonFactory"))
(var GameKeyEvent (java_lazy "org.allbinary.game.input.event.GameKeyEvent"))
(var GameKeyEventFactory (java_lazy "org.allbinary.game.input.event.GameKeyEventFactory"))
(var GameKeyEventUtil (java_lazy "org.allbinary.game.input.event.GameKeyEventUtil"))
(var VisibleCellPositionsSingleton (java_lazy "org.allbinary.game.input.form.VisibleCellPositionsSingleton"))
(var WaypointRTSFormInput (java_lazy "org.allbinary.game.input.form.WaypointRTSFormInput"))
(var AdvancedRTSGameLayer (require "org.allbinary.game.layer.AdvancedRTSGameLayer"))
(var AdvancedRTSProperties (java_lazy "org.allbinary.game.layer.AdvancedRTSProperties"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var AllBinaryTiledLayer (java_lazy "org.allbinary.game.layer.AllBinaryTiledLayer"))
(var LayerCaptionResources (java_lazy "org.allbinary.game.layer.LayerCaptionResources"))
(var LinePathRelativeAnimation (java_lazy "org.allbinary.game.layer.LinePathRelativeAnimation"))
(var PathAnimation (java_lazy "org.allbinary.game.layer.PathAnimation"))
(var PathFindingLayerInterface (java_lazy "org.allbinary.game.layer.PathFindingLayerInterface"))
(var RTSLayer2LogHelper (java_lazy "org.allbinary.game.layer.RTSLayer2LogHelper"))
(var RTSLayer2SelectedLogHelper (java_lazy "org.allbinary.game.layer.RTSLayer2SelectedLogHelper"))
(var RTSLayerEvent (java_lazy "org.allbinary.game.layer.RTSLayerEvent"))
(var RTSLayerHudPaintable (java_lazy "org.allbinary.game.layer.RTSLayerHudPaintable"))
(var RTSLayerLogHelper (java_lazy "org.allbinary.game.layer.RTSLayerLogHelper"))
(var RTSLayerSelectedLogHelper (java_lazy "org.allbinary.game.layer.RTSLayerSelectedLogHelper"))
(var RTSPlayerLayerInterface (java_lazy "org.allbinary.game.layer.RTSPlayerLayerInterface"))
(var SelectionHudPaintable (java_lazy "org.allbinary.game.layer.SelectionHudPaintable"))
(var SensorActionFactory (java_lazy "org.allbinary.game.layer.SensorActionFactory"))
(var SteeringVisitor (java_lazy "org.allbinary.game.layer.SteeringVisitor"))
(var TiledLayerUtil (java_lazy "org.allbinary.game.layer.TiledLayerUtil"))
(var VehicleFrictionProperties (java_lazy "org.allbinary.game.layer.VehicleFrictionProperties"))
(var VehicleProperties (java_lazy "org.allbinary.game.layer.VehicleProperties"))
(var WaypointBehaviorBase (java_lazy "org.allbinary.game.layer.WaypointBehaviorBase"))
(var BuildingLayer (java_lazy "org.allbinary.game.layer.building.BuildingLayer"))
(var BuildingEventHandler (java_lazy "org.allbinary.game.layer.building.event.BuildingEventHandler"))
(var BuildingEventListenerInterface (java_lazy "org.allbinary.game.layer.building.event.BuildingEventListenerInterface"))
(var CapitalEvent (java_lazy "org.allbinary.game.layer.capital.event.CapitalEvent"))
(var CapitalEventHandlerFactory (java_lazy "org.allbinary.game.layer.capital.event.CapitalEventHandlerFactory"))
(var LayerPartialCellPositionsUtil (java_lazy "org.allbinary.game.layer.geographic.map.LayerPartialCellPositionsUtil"))
(var SpecialDownGameInputProcessor (java_lazy "org.allbinary.game.layer.special.SpecialDownGameInputProcessor"))
(var SpecialFireGameInputProcessor (java_lazy "org.allbinary.game.layer.special.SpecialFireGameInputProcessor"))
(var SpecialLeftGameInputProcessor (java_lazy "org.allbinary.game.layer.special.SpecialLeftGameInputProcessor"))
(var SpecialRightGameInputProcessor (java_lazy "org.allbinary.game.layer.special.SpecialRightGameInputProcessor"))
(var SpecialUpGameInputProcessor (java_lazy "org.allbinary.game.layer.special.SpecialUpGameInputProcessor"))
(var MultipassNoCacheWaypoint (java_lazy "org.allbinary.game.layer.waypoint.MultipassNoCacheWaypoint"))
(var NoCacheWaypoint (java_lazy "org.allbinary.game.layer.waypoint.NoCacheWaypoint"))
(var WaypointBase (java_lazy "org.allbinary.game.layer.waypoint.WaypointBase"))
(var WaypointEventHandlerFactory (java_lazy "org.allbinary.game.layer.waypoint.event.WaypointEventHandlerFactory"))
(var RemoteInfo (java_lazy "org.allbinary.game.multiplayer.layer.RemoteInfo"))
(var BasicWeaponPart (java_lazy "org.allbinary.game.part.weapon.BasicWeaponPart"))
(var SalvoInterface (java_lazy "org.allbinary.game.part.weapon.SalvoInterface"))
(var VelocityProperties (java_lazy "org.allbinary.game.physics.velocity.VelocityProperties"))
(var TrackingEvent (java_lazy "org.allbinary.game.tracking.TrackingEvent"))
(var TrackingEventHandler (java_lazy "org.allbinary.game.tracking.TrackingEventHandler"))
(var TrackingEventListenerInterface (java_lazy "org.allbinary.game.tracking.TrackingEventListenerInterface"))
(var CellPositionFactory (java_lazy "org.allbinary.graphics.CellPositionFactory"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var NullPaintable (java_lazy "org.allbinary.graphics.paint.NullPaintable"))
(var Paintable (java_lazy "org.allbinary.graphics.paint.Paintable"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var Layer (java_lazy "org.allbinary.layer.Layer"))
(var LayerInterfaceFactoryInterface (java_lazy "org.allbinary.layer.LayerInterfaceFactoryInterface"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var BasicDecimal (java_lazy "org.allbinary.logic.math.BasicDecimal"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var AngleFactory (java_lazy "org.allbinary.math.AngleFactory"))
(var AngleInfo (java_lazy "org.allbinary.math.AngleInfo"))
(var FrameUtil (java_lazy "org.allbinary.math.FrameUtil"))
(var LayerDistanceUtil (java_lazy "org.allbinary.math.LayerDistanceUtil"))
(var NamedAngle (java_lazy "org.allbinary.math.NamedAngle"))
(var AttackSound (java_lazy "org.allbinary.media.audio.AttackSound"))
(var SecondaryPlayerQueueFactory (java_lazy "org.allbinary.media.audio.SecondaryPlayerQueueFactory"))
(var Sound (java_lazy "org.allbinary.media.audio.Sound"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var BasicGeographicMapCellPositionFactory (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory"))
(var GeographicMapCellHistory (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellHistory"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCompositeInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface"))
(var SimpleGeographicMapCellPositionFactory (java_lazy "org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory"))
(var DropCellPositionHistory (java_lazy "org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory"))
(var RaceTrackGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var BasicArrayListS (java_lazy "org.allbinary.util.BasicArrayListS"))
(var ViewPositionBase (java_lazy "org.allbinary.view.ViewPositionBase"))
(var CollidableUnitBehavior (java_lazy "org.allbinary.game.layer.unit.CollidableUnitBehavior"))
(var UnitWaypointBehavior (java_lazy "org.allbinary.game.layer.unit.UnitWaypointBehavior"))
(var UnitWaypointBehavior2 (java_lazy "org.allbinary.game.layer.unit.UnitWaypointBehavior2"))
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
        (var jf_ret_20 false)
        (var jf_val_20 nil)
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
                (var jf_brk_21 false)
                (while (and (not (or jf_brk_21 jf_ret_20)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_20 true) (set jf_val_20 false)))
                      (when (not jf_ret_20)
                        (set jf_brk_21 true))))
                  (when (not (or jf_brk_21 jf_ret_20))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_20 jf_val_20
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
      (var jf_brk_25 false)
      (while (and (not jf_brk_25) (= (type current) "table"))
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
            (set jf_brk_25 true)))
        (when (not jf_brk_25)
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
(set UnitLayer.__index UnitLayer)
(set UnitLayer.className "UnitLayer")
(set UnitLayer.javaClassName "org.allbinary.game.layer.unit.UnitLayer")
(setmetatable UnitLayer {"__index" AdvancedRTSGameLayer})
(set UnitLayer.java_implements " BuildingEventListenerInterface TrackingEventListenerInterface ")
(do
  (set UnitLayer.java_interfaces (fn []
      [BuildingEventListenerInterface TrackingEventListenerInterface])))
(fn UnitLayer._init_fields [self]
  (set self.basicColorFactory_pUnitLayer (BasicColorFactory.getInstance))
  (set self.groupCommonFactory_pUnitLayer (GroupCommonFactory.getInstance))
  (set self.layerPartialCellPositionsUtil_pUnitLayer (LayerPartialCellPositionsUtil.getInstance))
  (set self.layerDistanceUtil_pUnitLayer (LayerDistanceUtil.getInstance))
  (set self.angleFactory_pUnitLayer (AngleFactory.getInstance))
  (set self.cellPositionFactory_pUnitLayer (CellPositionFactory.getInstance))
  (if (= self.maxResourceLoad_pUnitLayer nil)
    (do
      (set self.maxResourceLoad_pUnitLayer 0)))
  (if (= self.vehicleProperties_pUnitLayer nil)
    (do
      (set self.vehicleProperties_pUnitLayer nil)))
  (set self.accelerationBasicDecimal (BasicDecimal.new 1600))
  (set self.decelerationBasicDecimal (BasicDecimal.new (- 1000)))
  (if (= self.trackingEvent_pUnitLayer nil)
    (do
      (set self.trackingEvent_pUnitLayer nil)))
  (if (= self.damageFloaters_pUnitLayer nil)
    (do
      (set self.damageFloaters_pUnitLayer nil)))
  (if (= self.damageFloatersPaintableInterface_pUnitLayer nil)
    (do
      (set self.damageFloatersPaintableInterface_pUnitLayer nil)))
  (if (= self.healthBar_pUnitLayer nil)
    (do
      (set self.healthBar_pUnitLayer nil)))
  (if (= self.moveSoundInterface_pUnitLayer nil)
    (do
      (set self.moveSoundInterface_pUnitLayer nil)))
  (if (= self.initResourceAnimation_pUnitLayer nil)
    (do
      (set self.initResourceAnimation_pUnitLayer nil)))
  (set self.resourceAnimation_pUnitLayer (: (NullIndexedAnimationFactory.getFactoryInstance) "getInstance" 0))
  (if (= self.initPathAnimation_pUnitLayer nil)
    (do
      (set self.initPathAnimation_pUnitLayer nil)))
  (set self.pathAnimation_pUnitLayer (: (NullAnimationFactory.getFactoryInstance) "getInstance" 0))
  (set self.captionAnimationHelper_pUnitLayer (CaptionAnimationHelper.new (: (: (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance) "get" (. (LayerCaptionResources.getInstance) "RESOURCE")) "getInstance" 0) (- 23) (- 25) 6 0))
  (if (= self.decalAnimation_pUnitLayer nil)
    (do
      (set self.decalAnimation_pUnitLayer nil)))
  (if (= self.waypointLayerInterfaceFactoryInterface_pUnitLayer nil)
    (do
      (set self.waypointLayerInterfaceFactoryInterface_pUnitLayer nil)))
  (set self.resourceLoad_pUnitLayer 0)
  (if (= self.weaponRange_pUnitLayer nil)
    (do
      (set self.weaponRange_pUnitLayer 0)))
  (set self.rtsLogHelper (RTSLayerLogHelper.getInstance))
  (if (= self.rotationAnimationInterfaceP nil)
    (do
      (set self.rotationAnimationInterfaceP nil)))
  (set self.movementAngle_pUnitLayer self.angleFactory_pUnitLayer.NOT_ANGLE)
  (set self.steeringInsideGeographicMapCellPosition_pUnitLayer SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
  (set self.sensorGeographicMapCellPositionList_pUnitLayer (BasicArrayListD.new))
  (set self.CAPITAL_EVENT_pUnitLayer (CapitalEvent.new self)))
(fn UnitLayer._jinit [self remoteInfo parentLayer advancedRTSProperties groupInterface rootName name vehicleProperties healthInterface maxResourceLoad moveSoundInterface waypointLayerInterfaceFactoryInterface animationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface decalAnimationInterfaceFactoryInterface resourceAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface rectangle direction x y z viewPosition]
  (java_super_init AdvancedRTSGameLayer self remoteInfo parentLayer advancedRTSProperties groupInterface rootName name healthInterface (WaypointRTSFormInput.new groupInterface true) animationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface rectangle x y viewPosition)
  (UnitLayer._init_fields self)
  (self:setCollidableInferface (CollidableUnitBehavior.new true))
  (set self.waypointLayerInterfaceFactoryInterface_pUnitLayer waypointLayerInterfaceFactoryInterface)
  (set self.maxResourceLoad_pUnitLayer ((. (require "allbinary_java") "number_value") maxResourceLoad "shortValue"))
  (set self.moveSoundInterface_pUnitLayer moveSoundInterface)
  (if (: (Features.getInstance) "isFeature" (. (GameFeatureFactory.getInstance) "DAMAGE_FLOATERS"))
    (do
      (set self.damageFloaters_pUnitLayer (PtsDamageFloaters.new self))
      (set self.damageFloatersPaintableInterface_pUnitLayer self.damageFloaters_pUnitLayer))
    (do
      (set self.damageFloatersPaintableInterface_pUnitLayer (NullPaintable.getInstance))
      (set self.damageFloaters_pUnitLayer (DamageFloaters.new))))
  (if (: (Features.getInstance) "isFeature" (. (GameFeatureFactory.getInstance) "HEALTH_BARS"))
    (do
      (set self.healthBar_pUnitLayer (HealthBar.new self (self:getHealthInterface) (HealthBarTwodAnimation.new self (. (BasicHudFactory.getInstance) "BOTTOMLEFT")) (- 1))))
    (do
      (set self.healthBar_pUnitLayer (NullPaintable.getInstance))))
  (set self.decalAnimation_pUnitLayer (decalAnimationInterfaceFactoryInterface:getInstance 0))
  (set self.initResourceAnimation_pUnitLayer (resourceAnimationInterfaceFactoryInterface:getInstance 0))
  (self.initResourceAnimation_pUnitLayer:setFrameByDirection direction)
  (self.decalAnimation_pUnitLayer:setFrameByDirection direction)
  (set self.rotationAnimationInterfaceP self.indexedButShouldBeRotationAnimationInterface)
  (self.rotationAnimationInterfaceP:setFrameByDirection direction)
  (self:setMaxLevel 12)
  (set self.vehicleProperties_pUnitLayer vehicleProperties)
  (set self.trackingEvent_pUnitLayer (TrackingEvent.new self))
  (set self.initPathAnimation_pUnitLayer (PathAnimation.new self (LinePathRelativeAnimation.getInstance)))
  self)
(fn UnitLayer.new [...]
  (var self (setmetatable {} UnitLayer))
  (UnitLayer._jinit self ...)
  self)
(fn UnitLayer.setAllBinaryGameLayerManager [self allBinaryGameLayerManager]
  ((java_super AdvancedRTSGameLayer "setAllBinaryGameLayerManager" 1) self allBinaryGameLayerManager)
  (self.initPathAnimation_pUnitLayer:setAllBinaryGameLayerManager allBinaryGameLayerManager)
  (values))
(do
  (java_overload UnitLayer "setAllBinaryGameLayerManager" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameLayerManager")))) "ClassOrInterfaceType:AllBinaryGameLayerManager"))
(fn UnitLayer.updateWaypointBehavior [self geographicMapInterface]
  (var hashtable (: (StdUtil.getInstance) "createHashtable"))
  (hashtable:put self.groupCommonFactory_pUnitLayer.ID (self:getGroupInterface))
  (hashtable:put Layer.ID self)
  (hashtable:put AllBinaryGameLayerManager.ID self.allBinaryGameLayerManagerP)
  (self:setWaypointBehavior (UnitWaypointBehavior2.new self (self.waypointLayerInterfaceFactoryInterface_pUnitLayer:getNextInstance hashtable self.x self.y self.z)))
  (var features (Features.getInstance))
  (var waypoint ((fn []
      (if (J2MEUtil.isHTML)
        (do
          (MultipassNoCacheWaypoint.new self (AttackSound.getInstance)))
        (do
          (NoCacheWaypoint.new self (AttackSound.getInstance)))))))
  (: (self:getWaypointBehavior) "setWaypoint" waypoint)
  ((java_super AdvancedRTSGameLayer "updateWaypointBehavior" 1) self geographicMapInterface)
  (self:initRangeHack)
  (values))
(do
  (java_overload UnitLayer "updateWaypointBehavior" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicGeographicMap")))) "ClassOrInterfaceType:BasicGeographicMap"))
(fn UnitLayer.construct [self rtsPlayerLayerInterface]
  ((java_super AdvancedRTSGameLayer "construct" 1) self rtsPlayerLayerInterface)
  (: (TrackingEventHandler.getInstance) "addListenerInterface" self)
  (: (WaypointEventHandlerFactory.getInstance (. (self:getGroupInterface) 1)) "addListenerInterface" (self:getUnitWaypointBehavior))
  (: (BuildingEventHandler.getInstance) "addListenerInterface" self)
  (: (self:getUnitWaypointBehavior) "setCurrentPathGeographicMapCellPosition" (self:getCurrentGeographicMapCellPosition))
  (self:updateSensorGeographicMapCellPositionList)
  (: (self:getUnitWaypointBehavior) "setLastPathGeographicMapCellPosition" (: (self:getUnitWaypointBehavior) "getCurrentPathGeographicMapCellPosition"))
  (values))
(do
  (java_overload UnitLayer "construct" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RTSPlayerLayerInterface")))) "ClassOrInterfaceType:RTSPlayerLayerInterface"))
(fn UnitLayer.updateSensorGeographicMapCellPositionList [self]
  (if (: (VisibleCellPositionsSingleton.getInstance) "shouldProcess")
    (do
      (var currentGeographicMapCellPosition (self:getCurrentGeographicMapCellPosition))
      (self.sensorGeographicMapCellPositionList_pUnitLayer:clear)
      (self.sensorGeographicMapCellPositionList_pUnitLayer:add currentGeographicMapCellPosition)
      (var sensorRange (- (band (+ (* self.weaponRange_pUnitLayer UnitLayer.SENSOR_RANGE_MULTIPLIER) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (var geographicMapCompositeInterface self.allBinaryGameLayerManagerP)
      (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
      (var tiledLayer (geographicMapInterface:getAllBinaryTiledLayer))
      (var totalCells (java_idiv (pick-values 1 (java_idiv sensorRange (tiledLayer:getCellHeight))) 2))
      (var geographicMapCellPositionFactory (geographicMapInterface:getGeographicMapCellPositionFactory))
      (var column (currentGeographicMapCellPosition:getColumn))
      (var row (currentGeographicMapCellPosition:getRow))
      (var lastColumn (- (band (+ (+ column totalCells) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (var lastRow (- (band (+ (+ row totalCells) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (if (> lastColumn (tiledLayer:getColumns))
        (do
          (set lastColumn (tiledLayer:getColumns))))
      (if (> lastRow (tiledLayer:getRows))
        (do
          (set lastRow (tiledLayer:getRows))))
      (var firstColumn (- (band (+ (- column totalCells) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (var firstRow (- (band (+ (- row totalCells) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (if (< firstColumn 0)
        (do
          (set firstColumn 0)))
      (if (< firstRow 0)
        (do
          (set firstRow 0)))
      (for [index (- (band (+ (- lastColumn 1) 0x80000000) 0xFFFFFFFF) 0x80000000) firstColumn (- 1)]
        (for [index2 (- (band (+ (- lastRow 1) 0x80000000) 0xFFFFFFFF) 0x80000000) firstRow (- 1)]
          (var geographicMapCellPosition (geographicMapCellPositionFactory:getAt index index2))
          (if (not (pick-values 1 (self.sensorGeographicMapCellPositionList_pUnitLayer:contains geographicMapCellPosition)))
            (do
              (self.sensorGeographicMapCellPositionList_pUnitLayer:add geographicMapCellPosition))))))))
(java_overload UnitLayer "updateSensorGeographicMapCellPositionList" 0 nil "")
(fn UnitLayer.getSensorGeographicMapCellPositionList [self]
  self.sensorGeographicMapCellPositionList_pUnitLayer)
(java_overload UnitLayer "getSensorGeographicMapCellPositionList" 0 nil "")
(fn UnitLayer.select [self]
  (set self.pathAnimation_pUnitLayer self.initPathAnimation_pUnitLayer)
  ((java_super AdvancedRTSGameLayer "select" 0) self)
  (values))
(java_overload UnitLayer "select" 0 nil "")
(fn UnitLayer.deselect [self]
  (set self.pathAnimation_pUnitLayer (: (NullAnimationFactory.getFactoryInstance) "getInstance" 0))
  ((java_super AdvancedRTSGameLayer "deselect" 0) self)
  (values))
(java_overload UnitLayer "deselect" 0 nil "")
(fn UnitLayer.setSelected [self selected]
  ((java_super AdvancedRTSGameLayer "setSelected" 1) self selected)
  (if selected
    (do
      (if self.debug_f
        (do
          (set self.rtsLogHelper (RTSLayerSelectedLogHelper.getInstance))))
      (set self.rtsLayer2LogHelper (RTSLayer2SelectedLogHelper.getInstance)))
    (do
      (if self.debug_f
        (do
          (set self.rtsLogHelper (RTSLayerLogHelper.getInstance))))
      (set self.rtsLayer2LogHelper (RTSLayer2LogHelper.getInstance)))))
(do
  (java_overload UnitLayer "setSelected" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn UnitLayer.setClosestGeographicMapCellHistory [self pathsList]
  (self.rtsLogHelper:setClosestGeographicMapCellHistory self pathsList)
  (var closestIndex (- 1))
  (var shortestDistance (. (require "java.lang.Integer") "MAX_VALUE"))
  (var currentDistance (. (require "java.lang.Integer") "MAX_VALUE"))
  (for [index (- (pathsList:size) 1) 0 (- 1)]
    (var geographicMapCellPositionBasicArrayList (pathsList:get index))
    (var geographicMapCellPosition (geographicMapCellPositionBasicArrayList:get (- (geographicMapCellPositionBasicArrayList:size) 1)))
    (set currentDistance (self.layerDistanceUtil_pUnitLayer:getDistanceAt self (geographicMapCellPosition:getMidPoint)))
    (if (< currentDistance shortestDistance)
      (do
        (set shortestDistance currentDistance)
        (set closestIndex index))))
  (if (>= closestIndex 0)
    (do
      (var geographicMapCellPositionBasicArrayList (pathsList:get closestIndex))
      (var geographicMapCellPosition (geographicMapCellPositionBasicArrayList:get 0))
      (self:teleportTo geographicMapCellPosition))))
(do
  (java_overload UnitLayer "setClosestGeographicMapCellHistory" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList")))) "ClassOrInterfaceType:BasicArrayList"))
(fn UnitLayer.init [self geographicMapCellHistory geographicMapCellPositionBasicArrayList]
  (geographicMapCellHistory:trackAll geographicMapCellPositionBasicArrayList)
  (values))
(do
  (java_overload UnitLayer "init" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellHistory"))) (or (= java_a2 nil) (java_is java_a2 "BasicArrayList")))) "ClassOrInterfaceType:GeographicMapCellHistory,ClassOrInterfaceType:BasicArrayList"))
(fn UnitLayer.onMovement [self trackingEvent]
  (var (try_ok try_error try_value) (pcall (fn []
      (var layerInterface (trackingEvent:getLayerInterface))
      (if (not (rawequal (. (layerInterface:getGroupInterface) 1) (. (self:getGroupInterface) 1)))
        (do
          (: (: (self:getUnitWaypointBehavior) "getPossibleTargetList") "add" layerInterface)
          (layerInterface:onMovementFound (self:getTrackingEvent)))))))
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
  (java_overload UnitLayer "onMovement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "TrackingEvent")))) "ClassOrInterfaceType:TrackingEvent"))
(fn UnitLayer.onMovementFound [self trackingEvent]
  (var layerInterface (trackingEvent:getLayerInterface))
  (if (not (rawequal (. (layerInterface:getGroupInterface) 1) (. (self:getGroupInterface) 1)))
    (do
      (: (: (self:getUnitWaypointBehavior) "getPossibleTargetList") "add" layerInterface))))
(do
  (java_overload UnitLayer "onMovementFound" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "TrackingEvent")))) "ClassOrInterfaceType:TrackingEvent"))
(fn UnitLayer.initRangeHack [self]
  (var basicWeaponPart (. (self:getPartInterfaceArray) 1))
  (var weaponProperties (basicWeaponPart:getWeaponProperties))
  (set self.weaponRange_pUnitLayer (weaponProperties:getRange))
  (set self.initRangeAnimation (AdjustedCircleAnimation.createW self.weaponRange_pUnitLayer self.weaponRange_pUnitLayer (self:getWidth) self.basicColorFactory_pUnitLayer.GREEN))
  (var sensorRange (- (band (+ (* self.weaponRange_pUnitLayer UnitLayer.SENSOR_RANGE_MULTIPLIER) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (set self.initSensorRangeAnimation (AdjustedCircleAnimation.createW sensorRange sensorRange (self:getWidth) self.basicColorFactory_pUnitLayer.RED))
  (: (self:getUnitWaypointBehavior) "initRange" self.weaponRange_pUnitLayer)
  (set self.fireTimeHelper.delay (- (band (+ (pick-values 1 (weaponProperties:getReloadTime)) 0x80000000) 0xFFFFFFFF) 0x80000000)))
(java_overload UnitLayer "initRangeHack" 0 nil "")
(fn UnitLayer.processBuiltTick [self allBinaryLayerManager]
  (if (not (pick-values 1 (: (self:getHealthInterface) "isAlive")))
    (do
      (if (self:isReadyForExplosion)
        (do
          (var currentFrame (self.destroyAnimationInterface:getFrame))
          (var size (- (band (+ (- (self.destroyAnimationInterface:getSize) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (if (rawequal currentFrame size)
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
          (self:setReadyForExplosion true))))
    (do
      ((java_super AdvancedRTSGameLayer "processBuiltTick" 1) self allBinaryLayerManager)))
  (self.captionAnimationHelper_pUnitLayer:tick)
  (: (self:getUnitWaypointBehavior) "processTick" allBinaryLayerManager)
  (values))
(do
  (java_overload UnitLayer "processBuiltTick" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager")))) "ClassOrInterfaceType:AllBinaryLayerManager"))
(fn UnitLayer.teleportTo [self geographicMapCellPosition]
  (var point (geographicMapCellPosition:getMidPoint))
  (self:setPosition (- (band (+ (- (point:getX) (self:getHalfWidth)) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- (point:getY) (self:getHalfHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000) self.z)
  (values))
(do
  (java_overload UnitLayer "teleportTo" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPosition")))) "ClassOrInterfaceType:GeographicMapCellPosition"))
(fn UnitLayer.getCurrentGeographicMapCellPosition [self]
  (var geographicMapCompositeInterface self.allBinaryGameLayerManagerP)
  (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
  (var geographicMapCellPosition (geographicMapInterface:getCellPositionAtXY (+ self.x (self:getHalfWidth)) (+ self.y (self:getHalfHeight))))
  (var raceTrackGeographicMap geographicMapInterface)
  (if (not (pick-values 1 (raceTrackGeographicMap:isValid geographicMapCellPosition)))
    (do
      (error ((. (require "java.lang.Exception") "new") (.. "Position is not really on the map: " ((. (require "allbinary_java") "to_string") geographicMapCellPosition))) 0)))
  geographicMapCellPosition)
(java_overload UnitLayer "getCurrentGeographicMapCellPosition" 0 nil "")
(fn UnitLayer.fire [self layerManager gameKeyEvent]
  (if (self.fireTimeHelper:isTimeTNT)
    (do
      (self:fireAll layerManager))
    (do
      (self:reload))))
(do
  (java_overload UnitLayer "fire" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))) (or (= java_a2 nil) (java_is java_a2 "GameKeyEvent")))) "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent"))
(fn UnitLayer.left [self]
  (self.initResourceAnimation_pUnitLayer:previousRotation)
  (self.decalAnimation_pUnitLayer:previousRotation)
  (self.rotationAnimationInterfaceP:previousRotation)
  (values))
(java_overload UnitLayer "left" 0 nil "")
(fn UnitLayer.right [self]
  (self.initResourceAnimation_pUnitLayer:nextRotation)
  (self.decalAnimation_pUnitLayer:nextRotation)
  (self.rotationAnimationInterfaceP:nextRotation)
  (values))
(java_overload UnitLayer "right" 0 nil "")
(fn UnitLayer.down [self]
  (var velocityProperties (: (self:getVehicleProperties) "getVelocityProperties"))
  (if (not (pick-values 1 (velocityProperties:isOverXYMaxForwardVelocity)))
    (do
      (self:accelerate self.decelerationBasicDecimal))))
(java_overload UnitLayer "down" 0 nil "")
(fn UnitLayer.up [self]
  (var velocityProperties (: (self:getVehicleProperties) "getVelocityProperties"))
  (if (not (pick-values 1 (velocityProperties:isOverXYMaxForwardVelocity)))
    (do
      (self:accelerate self.accelerationBasicDecimal))))
(java_overload UnitLayer "up" 0 nil "")
(fn UnitLayer.initInputProcessors [self]
  (tset self.inputProcessorArray (+ Canvas.RIGHT 1) (SpecialRightGameInputProcessor.new self))
  (tset self.inputProcessorArray (+ Canvas.LEFT 1) (SpecialLeftGameInputProcessor.new self))
  (tset self.inputProcessorArray (+ Canvas.KEY_NUM0 1) (SpecialFireGameInputProcessor.new self))
  (tset self.inputProcessorArray (+ Canvas.KEY_POUND 1) (. self.inputProcessorArray (+ Canvas.KEY_NUM0 1)))
  (tset self.inputProcessorArray (+ Canvas.DOWN 1) (SpecialDownGameInputProcessor.new self))
  (tset self.inputProcessorArray (+ Canvas.UP 1) (SpecialUpGameInputProcessor.new self))
  ((java_super AdvancedRTSGameLayer "initInputProcessors" 0) self)
  (values))
(java_overload UnitLayer "initInputProcessors" 0 nil "")
(fn UnitLayer.processInput [self layerManager]
  (var list_jf (self:getGameKeyEventList))
  (var size (list_jf:size))
  (for [index 0 (- size 1)]
    (var anyType (list_jf:get index))
    (var key (GameKeyEventUtil.getKey anyType))
    (: (. self.inputProcessorArray (+ key 1)) "processEvent" layerManager GameKeyEvent.NONE))
  (list_jf:clear)
  (self:groundFriction)
  (self:move)
  (values))
(do
  (java_overload UnitLayer "processInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager")))) "ClassOrInterfaceType:AllBinaryLayerManager"))
(fn UnitLayer.accelerate [self accelerate]
  (: (: (self:getVehicleProperties) "getVelocityProperties") "addVelocityi" (accelerate:getUnscaled) (: (self.rotationAnimationInterfaceP:getAngleInfoP) "getAngle") 90)
  (values))
(do
  (java_overload UnitLayer "accelerate" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicDecimal")))) "ClassOrInterfaceType:BasicDecimal"))
(fn UnitLayer.fireAll [self layerManager]
  (var angleInfo (self.rotationAnimationInterfaceP:getAngleInfoP))
  (var angle (- (band (+ (+ (angleInfo:getAngle) self.slightAngle) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (self.hashtable:put (: (SmallIntegerSingletonFactory.getInstance) "getAt" 1) (: (SmallIntegerSingletonFactory.getInstance) "getAt" (: (: (AngleFactory.getInstance) "getAt" angle) "getValue")))
  (var salvoInterface (. (self:getPartInterfaceArray) 1))
  (salvoInterface:process layerManager (- (band (+ angle 0x8000) 0xFFFF) 0x8000) (- (band (+ 90 0x8000) 0xFFFF) 0x8000))
  (values))
(do
  (java_overload UnitLayer "fireAll" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager")))) "ClassOrInterfaceType:AllBinaryLayerManager"))
(fn UnitLayer.downgrade [self]
  (if (> (self:getLevel) 1)
    (do
      ((java_super AdvancedRTSGameLayer "downgrade" 0) self))))
(java_overload UnitLayer "downgrade" 0 nil "")
(fn UnitLayer.upgrade [self]
  ((java_super AdvancedRTSGameLayer "upgrade" 0) self)
  (self:initRangeHack)
  (values))
(java_overload UnitLayer "upgrade" 0 nil "")
(fn UnitLayer.groundFriction [self]
  (var vehicleFrictionProperties (: (self:getVehicleProperties) "getVehicleFrictionProperties"))
  (: (: (self:getVehicleProperties) "getVehicleFrictionProperties") "friction" (: (self:getVehicleProperties) "getVelocityProperties") (vehicleFrictionProperties:getTireFrictionNominator))
  (values))
(java_overload UnitLayer "groundFriction" 0 nil "")
(fn UnitLayer.trackTo [self reason]
  (var waypointBehaviorBase self.waypointBehaviorBase)
  (var nextUnvisitedPathGeographicMapCellPosition (waypointBehaviorBase:getNextUnvisitedPathGeographicMapCellPosition))
  (var point (nextUnvisitedPathGeographicMapCellPosition:getMidPoint))
  (var dx (- (band (+ (- (+ (self:getXP) (self:getHalfWidth)) (point:getX)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var dy (- (band (+ (- (+ (self:getYP) (self:getHalfHeight)) (point:getY)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (self.rtsLogHelper:trackTo self nextUnvisitedPathGeographicMapCellPosition dx dy reason)
  (self:trackToDXY dx dy)
  (values))
(do
  (java_overload UnitLayer "trackTo" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn UnitLayer.trackToDXY [self dx dy]
  (var angleOfTarget 0)
  (self:trackToDXYTargetAngle dx dy angleOfTarget)
  (values))
(do
  (java_overload UnitLayer "trackToDXY" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn UnitLayer.turnTo [self dx dy targetAngle]
  (var targetAngle targetAngle)
  (var waypointBehaviorBase self.waypointBehaviorBase)
  (var nextUnvisitedPathGeographicMapCellPosition (waypointBehaviorBase:getNextUnvisitedPathGeographicMapCellPosition))
  (var evading false)
  (if (rawequal (: (self:getUnitWaypointBehavior) "getSensorAction") (. (SensorActionFactory.getInstance) "EVADE"))
    (do
      (self.rtsLogHelper:evade self)
      (set evading true)
      (set targetAngle (- (band (+ (+ targetAngle 180) 0x80000000) 0xFFFFFFFF) 0x80000000))))
  (var angleInfo (self.rotationAnimationInterfaceP:getAngleInfoP))
  (var angle (: (FrameUtil.getInstance) "adjustAngleToFrameAngle" (- (angleInfo:getAngle) 270)))
  (self.rtsLogHelper:turnTo self dx dy angleInfo angle self.movementAngle_pUnitLayer evading targetAngle)
  (var gameKeyEventFactory (GameKeyEventFactory.getInstance))
  (if (and (rawequal dx 0) (rawequal dy 0))
    (do
      (self.rtsLogHelper:doneMoving self)
      true) (rawequal (pick-values 1 (self.movementAngle_pUnitLayer:getValue)) angle)
    (do
      (if (and (> dx 0) (rawequal self.movementAngle_pUnitLayer self.angleFactory_pUnitLayer.LEFT))
        (do
          (self.rtsLogHelper:movingLeft self)
          false)
        (do
          (if (and (< dx 0) (rawequal self.movementAngle_pUnitLayer self.angleFactory_pUnitLayer.RIGHT))
            (do
              (self.rtsLogHelper:movingRight self)
              false)
            (do
              (if (and (> dy 0) (rawequal self.movementAngle_pUnitLayer self.angleFactory_pUnitLayer.UP))
                (do
                  (self.rtsLogHelper:movingUp self)
                  false)
                (do
                  (if (and (< dy 0) (rawequal self.movementAngle_pUnitLayer self.angleFactory_pUnitLayer.DOWN))
                    (do
                      (self.rtsLogHelper:movingDown self)
                      false)
                    (do
                      (self.rtsLogHelper:currentMoveEnded self)
                      (if (or (rawequal self.movementAngle_pUnitLayer self.angleFactory_pUnitLayer.LEFT) (rawequal self.movementAngle_pUnitLayer self.angleFactory_pUnitLayer.RIGHT))
                        (do
                          (self:handleDeltalY dx dy)) (or (rawequal self.movementAngle_pUnitLayer self.angleFactory_pUnitLayer.UP) (rawequal self.movementAngle_pUnitLayer self.angleFactory_pUnitLayer.DOWN))
                        (do
                          (self:handleDeltalX dx dy)))
                      true)))))))))
    (do
      (if (not (rawequal nextUnvisitedPathGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (do
          (if (not (rawequal self.steeringInsideGeographicMapCellPosition_pUnitLayer nextUnvisitedPathGeographicMapCellPosition))
            (do
              (if (and (> (- (band (+ (pick-values 1 (math.abs dx)) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (pick-values 1 (math.abs dy)) 0x80000000) 0xFFFFFFFF) 0x80000000)) (not (rawequal dy 0)))
                (do
                  (self:handleDeltalY dx dy)) (not (rawequal dx 0))
                (do
                  (self:handleDeltalX dx dy))
                (do
                  (self:handleDeltalY dx dy)))))
          (var deltaAngle2 (- (band (+ (- (self.movementAngle_pUnitLayer:getValue) angle) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (if (> deltaAngle2 0)
            (do
              (self.rtsLogHelper:rotateRight self)
              (: (self:getGameKeyEventList) "add" (gameKeyEventFactory:getInstanceForKey self Canvas.RIGHT)))
            (do
              (self.rtsLogHelper:rotateLeft self)
              (: (self:getGameKeyEventList) "add" (gameKeyEventFactory:getInstanceForKey self Canvas.LEFT))))
          true)
        (do
          (self.rtsLogHelper:noRotation self)
          false)))))
(do
  (java_overload UnitLayer "turnTo" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number"))) "INT:,INT:,INT:"))
(fn UnitLayer.handleDeltalX [self dx dy]
  (var waypointBehaviorBase self.waypointBehaviorBase)
  (var nextUnvisitedPathGeographicMapCellPosition (waypointBehaviorBase:getNextUnvisitedPathGeographicMapCellPosition))
  (if (> dx 0)
    (do
      (set self.movementAngle_pUnitLayer self.angleFactory_pUnitLayer.LEFT)
      (set self.steeringInsideGeographicMapCellPosition_pUnitLayer nextUnvisitedPathGeographicMapCellPosition))
    (do
      (set self.movementAngle_pUnitLayer self.angleFactory_pUnitLayer.RIGHT)
      (set self.steeringInsideGeographicMapCellPosition_pUnitLayer nextUnvisitedPathGeographicMapCellPosition)))
  (self.rtsLogHelper:handle self self.movementAngle_pUnitLayer)
  (values))
(do
  (java_overload UnitLayer "handleDeltalX" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn UnitLayer.handleDeltalY [self dx dy]
  (var waypointBehaviorBase self.waypointBehaviorBase)
  (var nextUnvisitedPathGeographicMapCellPosition (waypointBehaviorBase:getNextUnvisitedPathGeographicMapCellPosition))
  (if (> dy 0)
    (do
      (set self.movementAngle_pUnitLayer self.angleFactory_pUnitLayer.UP)
      (set self.steeringInsideGeographicMapCellPosition_pUnitLayer nextUnvisitedPathGeographicMapCellPosition))
    (do
      (set self.movementAngle_pUnitLayer self.angleFactory_pUnitLayer.DOWN)
      (set self.steeringInsideGeographicMapCellPosition_pUnitLayer nextUnvisitedPathGeographicMapCellPosition)))
  (self.rtsLogHelper:handle self self.movementAngle_pUnitLayer)
  (values))
(do
  (java_overload UnitLayer "handleDeltalY" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn UnitLayer.trackToDXYTargetAngle [self dx dy targetAngle]
  (var list_jf (: (self:getUnitWaypointBehavior) "getSteeringVisitorList"))
  (if (> (list_jf:size) 0)
    (do
      (for [index (- (list_jf:size) 1) 0 (- 1)]
        (var steeringVisitor (list_jf:get index))
        (var anyType (steeringVisitor:visit self))
        (if (rawequal anyType nil)
          (do
            (list_jf:removeAt index))))
      (self:fireOrMove)) (not (pick-values 1 (self:turnTo dx dy targetAngle)))
    (do
      (self:fireOrMove))))
(do
  (java_overload UnitLayer "trackToDXYTargetAngle" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number"))) "INT:,INT:,INT:"))
(fn UnitLayer.fireOrMove [self]
  (var gameKeyEventFactory (GameKeyEventFactory.getInstance))
  (if (: (self:getUnitWaypointBehavior) "needToMove")
    (do
      (self.rtsLayer2LogHelper:steeringUp self)
      (if (and self.showMoreCaptionStates (not (pick-values 1 (self.captionAnimationHelper_pUnitLayer:isShowing))))
        (do
          (self.captionAnimationHelper_pUnitLayer:update UnitLayer.MOVE self.basicColorFactory_pUnitLayer.GREEN)))
      (: (self:getGameKeyEventList) "add" (gameKeyEventFactory:getInstanceForKey self Canvas.UP)))
    (do
      (self.captionAnimationHelper_pUnitLayer:update (. (CommonPhoneStrings.getInstance) "FIRE") self.basicColorFactory_pUnitLayer.RED)
      (self.rtsLayer2LogHelper:steeringFireOrStop self)
      (self:allStop)
      (: (self:getGameKeyEventList) "add" (gameKeyEventFactory:getInstanceForKey self Canvas.KEY_NUM0))
      (: (TrackingEventHandler.getInstance) "fireEvent" (self:getTrackingEvent)))))
(java_overload UnitLayer "fireOrMove" 0 nil "")
(fn UnitLayer.move [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var velocityProperties (: (self:getVehicleProperties) "getVelocityProperties"))
      (var velocityXScaled (: (velocityProperties:getVelocityXBasicDecimalP) "getScaled"))
      (var velocityYScaled (: (velocityProperties:getVelocityYBasicDecimalP) "getScaled"))
      (: (self:getUnitWaypointBehavior) "move")
      (if (or (not (rawequal velocityXScaled 0)) (not (rawequal velocityYScaled 0)))
        (do
          (: (self:getUnitWaypointBehavior) "setMoving" true)
          (var geographicMapCompositeInterface self.allBinaryGameLayerManagerP)
          (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
          (self.layerPartialCellPositionsUtil_pUnitLayer:getAllDXY geographicMapInterface self (- (band (+ velocityXScaled 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ velocityYScaled 0x80000000) 0xFFFFFFFF) 0x80000000) (UnitLayer.getPartialpositionlist))
          (var cellPosition (: (DropCellPositionHistory.getInstance) "getCellPositionWithDrop" (UnitLayer.getPartialpositionlist)))
          (if (rawequal cellPosition self.cellPositionFactory_pUnitLayer.NONE)
            (do
              (var tiledLayer (geographicMapInterface:getAllBinaryTiledLayer))
              (var tiledLayerUtil (TiledLayerUtil.getInstance))
              (var x (- (band (+ (+ self.x (- (band (+ velocityXScaled 0x80000000) 0xFFFFFFFF) 0x80000000)) 0x80000000) 0xFFFFFFFF) 0x80000000))
              (var y (- (band (+ (+ self.y (- (band (+ velocityYScaled 0x80000000) 0xFFFFFFFF) 0x80000000)) 0x80000000) 0xFFFFFFFF) 0x80000000))
              (set x (tiledLayerUtil:keepOnMapX tiledLayer x (self:getWidth)))
              (set y (tiledLayerUtil:keepOnMapY tiledLayer y (self:getHeight)))
              (self:setPosition x y self.z))
            (do
              (var allbinaryLayer (: (DropCellPositionHistory.getInstance) "getLayerInterface" cellPosition))
              (: (self:getUnitWaypointBehavior) "setMovingFromStopped" false)
              (: (self:getUnitWaypointBehavior) "addBuildingChase" allbinaryLayer cellPosition)))))
      (if (: (self:getUnitWaypointBehavior) "isMoving")
        (do
          (: (TrackingEventHandler.getInstance) "fireEvent" (self:getTrackingEvent)))
        (do
          (: (self:getUnitWaypointBehavior) "setMovingFromStopped" false)))
      (if (and (: (self:getUnitWaypointBehavior) "isMovingFromStopped") (self:isVisible))
        (do
          (: (SecondaryPlayerQueueFactory.getInstance) "add" self.moveSoundInterface_pUnitLayer))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self "move" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload UnitLayer "move" 0 nil "")
(fn UnitLayer.allStop [self]
  (var velocityProperties (: (self:getVehicleProperties) "getVelocityProperties"))
  (: (velocityProperties:getVelocityXBasicDecimalP) "setint" 0)
  (: (velocityProperties:getVelocityYBasicDecimalP) "setint" 0)
  (values))
(java_overload UnitLayer "allStop" 0 nil "")
(fn UnitLayer.paint [self graphics]
  (if (self:isVisible)
    (do
      ((java_super AdvancedRTSGameLayer "paint" 1) self graphics)
      (var viewPosition (self:getViewPosition))
      (var viewX (viewPosition:getX))
      (var viewY (viewPosition:getY))
      (self.decalAnimation_pUnitLayer:paintXY graphics viewX viewY)
      (self.rangeAnimation:paintXY graphics viewX viewY)
      (self.sensorRangeAnimation:paintXY graphics viewX viewY)
      (self.damageFloatersPaintableInterface_pUnitLayer:paint graphics)
      (self.healthBar_pUnitLayer:paint graphics)
      (self.captionAnimationHelper_pUnitLayer:paintXY graphics viewX viewY)
      (self.pathAnimation_pUnitLayer:paintXY graphics viewX viewY)
      (self.resourceAnimation_pUnitLayer:paintXY graphics viewX viewY))))
(do
  (java_overload UnitLayer "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn UnitLayer.onBuildingEvent [self event]
  (var buildingLayer (event:getRtsLayer))
  (: (self:getUnitWaypointBehavior) "moveAwayFromBuilding" buildingLayer)
  (values))
(do
  (java_overload UnitLayer "onBuildingEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RTSLayerEvent")))) "ClassOrInterfaceType:RTSLayerEvent"))
(fn UnitLayer.getVehicleProperties [self]
  self.vehicleProperties_pUnitLayer)
(java_overload UnitLayer "getVehicleProperties" 0 nil "")
(fn UnitLayer.damage [self damage damageType]
  ((java_super AdvancedRTSGameLayer "damage" 2) self damage damageType)
  (self.damageFloaters_pUnitLayer:add damage)
  (if (> damage 0)
    (do
      (: (self:getHealthInterface) "damage" damage))))
(do
  (java_overload UnitLayer "damage" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn UnitLayer.getDamage [self damageType]
  0)
(do
  (java_overload UnitLayer "getDamage" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn UnitLayer.setDestroyed [self destroyed]
  (self.logUtil:putF self.commonStrings.START self "setDestroyed")
  ((java_super AdvancedRTSGameLayer "setDestroyed" 1) self destroyed)
  (if (self:isDestroyed)
    (do
      (: (WaypointEventHandlerFactory.getInstance (. (self:getGroupInterface) 1)) "removeListener" (self:getUnitWaypointBehavior))
      (: (TrackingEventHandler.getInstance) "removeListener" self)
      (: (BuildingEventHandler.getInstance) "removeListener" self)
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
  (java_overload UnitLayer "setDestroyed" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn UnitLayer.getLoad [self]
  self.resourceLoad_pUnitLayer)
(java_overload UnitLayer "getLoad" 0 nil "")
(fn UnitLayer.clearResourceAnimation [self]
  (set self.resourceAnimation_pUnitLayer (: (NullIndexedAnimationFactory.getFactoryInstance) "getInstance" 0)))
(java_overload UnitLayer "clearResourceAnimation" 0 nil "")
(fn UnitLayer.setLoad [self resource]
  (if (> resource 0)
    (do
      (set self.resourceAnimation_pUnitLayer self.initResourceAnimation_pUnitLayer))
    (do
      (self:clearResourceAnimation)))
  (set self.resourceLoad_pUnitLayer resource))
(do
  (java_overload UnitLayer "setLoad" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn UnitLayer.addLoad [self resource]
  (set self.resourceLoad_pUnitLayer (- (band (+ (+ self.resourceLoad_pUnitLayer resource) 0x80000000) 0xFFFFFFFF) 0x80000000)))
(do
  (java_overload UnitLayer "addLoad" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn UnitLayer.handleCost [self ownerLayer]
  (if (> (self:getLoad) 0)
    (do
      (self.CAPITAL_EVENT_pUnitLayer:setValue (self:getLoad))
      (: (CapitalEventHandlerFactory.getInstance (. (ownerLayer:getGroupInterface) 1)) "fireEvent" self.CAPITAL_EVENT_pUnitLayer)
      (self:setLoad 0))))
(do
  (java_overload UnitLayer "handleCost" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface")))) "ClassOrInterfaceType:PathFindingLayerInterface"))
(fn UnitLayer.createHudPaintable [self]
  (var rtsLayerHudPaintable (RTSLayerHudPaintable.getInstance))
  (rtsLayerHudPaintable:setBasicColorP (self.allBinaryGameLayerManagerP:getForegroundBasicColor))
  (rtsLayerHudPaintable:setRtsLayer self)
  rtsLayerHudPaintable)
(java_overload UnitLayer "createHudPaintable" 0 nil "")
(fn UnitLayer.getHudPaintable [self]
  (var rtsLayerHudPaintable (RTSLayerHudPaintable.getInstance))
  rtsLayerHudPaintable)
(java_overload UnitLayer "getHudPaintable" 0 nil "")
(fn UnitLayer.getType [self]
  1)
(java_overload UnitLayer "getType" 0 nil "")
(fn UnitLayer.getStaticType []
  1)
(fn UnitLayer.getUnitWaypointBehavior [self]
  (self:getWaypointBehavior))
(java_overload UnitLayer "getUnitWaypointBehavior" 0 nil "")
(fn UnitLayer.getTrackingEvent [self]
  self.trackingEvent_pUnitLayer)
(java_overload UnitLayer "getTrackingEvent" 0 nil "")
(fn UnitLayer.getCaptionAnimationHelper [self]
  self.captionAnimationHelper_pUnitLayer)
(java_overload UnitLayer "getCaptionAnimationHelper" 0 nil "")
(fn UnitLayer.isSelfUpgradeable [self]
  false)
(java_overload UnitLayer "isSelfUpgradeable" 0 nil "")
(fn UnitLayer.getMaxResourceLoad [self]
  self.maxResourceLoad_pUnitLayer)
(java_overload UnitLayer "getMaxResourceLoad" 0 nil "")
(fn UnitLayer.getPartialpositionlist []
  UnitLayer.partialPositionList)
(set UnitLayer.partialPositionList (BasicArrayListS.new 4))
(set UnitLayer.SENSOR_RANGE_MULTIPLIER 6)
(set UnitLayer.MOVE "Moving")
UnitLayer

