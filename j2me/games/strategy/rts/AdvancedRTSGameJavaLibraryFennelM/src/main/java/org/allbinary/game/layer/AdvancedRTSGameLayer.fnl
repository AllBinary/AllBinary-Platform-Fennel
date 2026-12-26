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
;; package org.allbinary.game.layer
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var AdvancedRTSGameLayer {})
(tset package.loaded "org.allbinary.game.layer.AdvancedRTSGameLayer" AdvancedRTSGameLayer)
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
(var AnimationInterfaceFactoryInterface (java_lazy "org.allbinary.animation.AnimationInterfaceFactoryInterface"))
(var NullAnimationFactory (java_lazy "org.allbinary.animation.NullAnimationFactory"))
(var NullIndexedAnimationFactory (java_lazy "org.allbinary.animation.NullIndexedAnimationFactory"))
(var ProceduralAnimationInterfaceFactoryInterface (java_lazy "org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface"))
(var ShakeAnimationListener (java_lazy "org.allbinary.animation.transition.shake.ShakeAnimationListener"))
(var Direction (java_lazy "org.allbinary.direction.Direction"))
(var DirectionFactory (java_lazy "org.allbinary.direction.DirectionFactory"))
(var GameTypeFactory (java_lazy "org.allbinary.game.GameTypeFactory"))
(var DestroyedEvent (java_lazy "org.allbinary.game.combat.destroy.event.DestroyedEvent"))
(var DestroyedEventHandler (java_lazy "org.allbinary.game.combat.destroy.event.DestroyedEventHandler"))
(var DestroyedEventListenerInterface (java_lazy "org.allbinary.game.combat.destroy.event.DestroyedEventListenerInterface"))
(var Health (java_lazy "org.allbinary.game.health.Health"))
(var Group (java_lazy "org.allbinary.game.identification.Group"))
(var GroupFactory (java_lazy "org.allbinary.game.identification.GroupFactory"))
(var GameKeyEventFactory (java_lazy "org.allbinary.game.input.event.GameKeyEventFactory"))
(var NullRTSFormInputFactory (java_lazy "org.allbinary.game.input.form.NullRTSFormInputFactory"))
(var RTSFormInput (java_lazy "org.allbinary.game.input.form.RTSFormInput"))
(var BuildingEventHandler (java_lazy "org.allbinary.game.layer.building.event.BuildingEventHandler"))
(var Waypoint2LogHelper (java_lazy "org.allbinary.game.layer.waypoint.Waypoint2LogHelper"))
(var Waypoint2SelectedLogHelper (java_lazy "org.allbinary.game.layer.waypoint.Waypoint2SelectedLogHelper"))
(var WaypointBase (java_lazy "org.allbinary.game.layer.waypoint.WaypointBase"))
(var WaypointLogHelper (java_lazy "org.allbinary.game.layer.waypoint.WaypointLogHelper"))
(var WaypointRunnableLogHelper (java_lazy "org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper"))
(var WaypointRunnableSelectedLogHelper (java_lazy "org.allbinary.game.layer.waypoint.WaypointRunnableSelectedLogHelper"))
(var WaypointSelectedLogHelper (java_lazy "org.allbinary.game.layer.waypoint.WaypointSelectedLogHelper"))
(var RemoteInfo (java_lazy "org.allbinary.game.multiplayer.layer.RemoteInfo"))
(var NullTickable (java_lazy "org.allbinary.game.tick.NullTickable"))
(var TickableInterface (java_lazy "org.allbinary.game.tick.TickableInterface"))
(var TileLayerPositionIntoViewPosition (java_lazy "org.allbinary.game.view.TileLayerPositionIntoViewPosition"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var RectangleFactory (java_lazy "org.allbinary.graphics.RectangleFactory"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var AngleInfo (java_lazy "org.allbinary.math.AngleInfo"))
(var FrameUtil (java_lazy "org.allbinary.math.FrameUtil"))
(var AllBinaryVibrationME (java_lazy "org.allbinary.media.AllBinaryVibrationME"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCompositeInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface"))
(var GeographicMapDirectionUtil (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var ViewPositionBase (java_lazy "org.allbinary.view.ViewPositionBase"))
(var RTSLayer (require "org.allbinary.game.layer.RTSLayer"))
(var AdvancedRTSPlayerLayerInterface (java_lazy "org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface"))
(var AdvancedRTSProperties (java_lazy "org.allbinary.game.layer.AdvancedRTSProperties"))
(var NullPathFindingLayer (java_lazy "org.allbinary.game.layer.NullPathFindingLayer"))
(var PathFindingLayerInterface (java_lazy "org.allbinary.game.layer.PathFindingLayerInterface"))
(var RTSLayerUtil (java_lazy "org.allbinary.game.layer.RTSLayerUtil"))
(var RTSPlayerLayerInterface (java_lazy "org.allbinary.game.layer.RTSPlayerLayerInterface"))
(var WaypointBehaviorBase (java_lazy "org.allbinary.game.layer.WaypointBehaviorBase"))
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
(set AdvancedRTSGameLayer.__index AdvancedRTSGameLayer)
(set AdvancedRTSGameLayer.className "AdvancedRTSGameLayer")
(set AdvancedRTSGameLayer.javaClassName "org.allbinary.game.layer.AdvancedRTSGameLayer")
(setmetatable AdvancedRTSGameLayer {"__index" RTSLayer})
(set AdvancedRTSGameLayer.java_implements " DestroyedEventListenerInterface ")
(do
  (set AdvancedRTSGameLayer.java_interfaces (fn []
      [DestroyedEventListenerInterface])))
(fn AdvancedRTSGameLayer._init_fields [self]
  (if (= self.shakeListener nil)
    (do
      (set self.shakeListener nil)))
  (if (= self.vibration nil)
    (do
      (set self.vibration nil)))
  (if (= self.duration nil)
    (do
      (set self.duration 0)))
  (set self.parentLayer_pAdvancedRTSGameLayer NullPathFindingLayer.NULL_PATH_FINDING_LAYER)
  (set self.waypointBehaviorBase (NullTickable.getInstance)))
(fn AdvancedRTSGameLayer.createSimulated []
  (var nullAnimationInterfaceFactoryInterface (NullAnimationFactory.getFactoryInstance))
  (var nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.getFactoryInstance))
  (AdvancedRTSGameLayer.new RemoteInfo.REMOTE_INFO NullPathFindingLayer.NULL_PATH_FINDING_LAYER (AdvancedRTSProperties.createPropertiesSimulated) (. (GroupFactory.getInstance) "NULL_GROUP_ARRAY") (. (StringUtil.getInstance) "EMPTY_STRING") (. (StringUtil.getInstance) "EMPTY_STRING") Health.NULL_HEALTH (NullRTSFormInputFactory.getInstance) nullAnimationInterfaceFactoryInterface nullIndexedAnimationInterfaceFactoryInterface nullAnimationInterfaceFactoryInterface nullAnimationInterfaceFactoryInterface nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.getFactoryInstance) RectangleFactory.SINGLETON 0 0 (TileLayerPositionIntoViewPosition.new)))
(fn AdvancedRTSGameLayer._jinit [self remoteInfo parentLayer advancedRTSProperties groupInterface rootName name healthInterface rtsFormInput animationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface rectangle x y viewPosition]
  (java_super_init RTSLayer self remoteInfo groupInterface rootName name healthInterface rtsFormInput animationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface rectangle x y viewPosition)
  (AdvancedRTSGameLayer._init_fields self)
  (self:setVisible false)
  (self:setWaypointBehavior (WaypointBehaviorBase.new))
  (set self.shakeListener advancedRTSProperties.shakeListener)
  (set self.vibration advancedRTSProperties.vibration)
  (set self.duration advancedRTSProperties.duration)
  (self:setParentLayer parentLayer)
  self)
(fn AdvancedRTSGameLayer.new [...]
  (var self (setmetatable {} AdvancedRTSGameLayer))
  (AdvancedRTSGameLayer._jinit self ...)
  self)
(fn AdvancedRTSGameLayer.updateWaypointBehavior [self geographicMapInterface]
  ((java_super RTSLayer "updateWaypointBehavior" 1) self geographicMapInterface)
  (: (: (self:getWaypointBehavior) "getWaypoint") "setAllBinaryGameLayerManager" self.allBinaryGameLayerManagerP)
  (values))
(do
  (java_overload AdvancedRTSGameLayer "updateWaypointBehavior" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicGeographicMap")))) "ClassOrInterfaceType:BasicGeographicMap"))
(fn AdvancedRTSGameLayer.initVisibility [self rtsPlayerLayerInterface]
  (var advancedRTSPlayerLayerInterface rtsPlayerLayerInterface)
  (if (or (advancedRTSPlayerLayerInterface:isLocalPlayer) (rawequal (advancedRTSPlayerLayerInterface:getGameType) (. (GameTypeFactory.getInstance) "BOT")))
    (do
      (self:setVisible true))
    (do
      (self:setVisible false))))
(do
  (java_overload AdvancedRTSGameLayer "initVisibility" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RTSPlayerLayerInterface")))) "ClassOrInterfaceType:RTSPlayerLayerInterface"))
(fn AdvancedRTSGameLayer.construct [self rtsPlayerLayerInterface]
  ((java_super RTSLayer "construct" 1) self rtsPlayerLayerInterface)
  (self:initVisibility rtsPlayerLayerInterface)
  (: (BuildingEventHandler.getInstance) "addListenerInterface" (: (self:getWaypointBehavior) "getWaypoint"))
  (values))
(do
  (java_overload AdvancedRTSGameLayer "construct" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RTSPlayerLayerInterface")))) "ClassOrInterfaceType:RTSPlayerLayerInterface"))
(fn AdvancedRTSGameLayer.setDestroyed [self destroyed]
  ((java_super RTSLayer "setDestroyed" 1) self destroyed)
  (if (self:isDestroyed)
    (do
      (: (BuildingEventHandler.getInstance) "removeListener" (: (self:getWaypointBehavior) "getWaypoint"))
      (: (BuildingEventHandler.getInstance) "removeListener" self)
      (: (DestroyedEventHandler.getInstance) "addListener" self)
      (: (RTSLayerUtil.getInstance) "destroyAndClear" (: (self:getWaypointBehavior) "getOwnedWaypointList")))))
(do
  (java_overload AdvancedRTSGameLayer "setDestroyed" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn AdvancedRTSGameLayer.getParentLayer [self]
  self.parentLayer_pAdvancedRTSGameLayer)
(java_overload AdvancedRTSGameLayer "getParentLayer" 0 nil "")
(fn AdvancedRTSGameLayer.setParentLayer [self parentLayer]
  (set self.parentLayer_pAdvancedRTSGameLayer parentLayer))
(do
  (java_overload AdvancedRTSGameLayer "setParentLayer" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface")))) "ClassOrInterfaceType:PathFindingLayerInterface"))
(fn AdvancedRTSGameLayer.getWaypointBehavior [self]
  self.waypointBehaviorBase)
(java_overload AdvancedRTSGameLayer "getWaypointBehavior" 0 nil "")
(fn AdvancedRTSGameLayer.setWaypointBehavior [self unitWaypointHelper]
  (set self.waypointBehaviorBase unitWaypointHelper))
(do
  (java_overload AdvancedRTSGameLayer "setWaypointBehavior" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "WaypointBehaviorBase")))) "ClassOrInterfaceType:WaypointBehaviorBase"))
(fn AdvancedRTSGameLayer.getWaypointLogHelper [self]
  self.waypointLogHelperP)
(java_overload AdvancedRTSGameLayer "getWaypointLogHelper" 0 nil "")
(fn AdvancedRTSGameLayer.getWaypoint2LogHelper [self]
  self.waypoint2LogHelperP)
(java_overload AdvancedRTSGameLayer "getWaypoint2LogHelper" 0 nil "")
(fn AdvancedRTSGameLayer.getWaypointRunnableLogHelper [self]
  self.waypointRunnableLogHelperP)
(java_overload AdvancedRTSGameLayer "getWaypointRunnableLogHelper" 0 nil "")
(fn AdvancedRTSGameLayer.shouldAddWaypointFromBuilding [self]
  (var jf_ret_59 false)
  (var jf_val_59 nil)
  (if (not (rawequal self.parentLayer_pAdvancedRTSGameLayer NullPathFindingLayer.NULL_PATH_FINDING_LAYER))
    (do
      (var parentAdvancedRTSGameLayer self.parentLayer_pAdvancedRTSGameLayer)
      (if (not (rawequal (parentAdvancedRTSGameLayer:getType) 1))
        (do
          (set jf_ret_59 true) (set jf_val_59 true)))))
  (if jf_ret_59 jf_val_59
    (do
    false)))
(java_overload AdvancedRTSGameLayer "shouldAddWaypointFromBuilding" 0 nil "")
(fn AdvancedRTSGameLayer.isWaypointListEmptyOrOnlyTargets [self]
  (if (not (rawequal (self:getType) 1))
    (do
      true)
    (do
      false)))
(java_overload AdvancedRTSGameLayer "isWaypointListEmptyOrOnlyTargets" 0 nil "")
(fn AdvancedRTSGameLayer.buildingChase [self allbinaryLayer cellPosition]
  (var jf_ret_61 false)
  (var jf_val_61 nil)
  (var geographicMapCellPosition (self:getCurrentGeographicMapCellPosition))
  (var buildingDirection (: (GeographicMapDirectionUtil.getInstance) "getDirectionFromCellPositionToAdjacentCellPosition" geographicMapCellPosition cellPosition))
  (var angleInfo (: (self:getRotationAnimationInterface) "getAngleInfoP"))
  (var angle (: (FrameUtil.getInstance) "adjustAngleToFrameAngle" (+ (angleInfo:getAngle) 90)))
  (var gameKeyEventFactory (GameKeyEventFactory.getInstance))
  (if (rawequal buildingDirection (. (DirectionFactory.getInstance) "UP"))
    (do
      (self.rtsLayer2LogHelper:buildingAbove self)
      (if (and (> angle 180) (< angle 360))
        (do
          (self.rtsLayer2LogHelper:buildingChaseLeft self angle)
          (: (self:getGameKeyEventList) "add" (gameKeyEventFactory:getInstanceForKey self Canvas.LEFT))
          (if (<= angle 190)
            (do
              (set jf_ret_61 true) (set jf_val_61 true))))
        (do
          (self.rtsLayer2LogHelper:buildingChaseRight self angle)
          (: (self:getGameKeyEventList) "add" (gameKeyEventFactory:getInstanceForKey self Canvas.RIGHT))
          (if (>= angle 170)
            (do
              (set jf_ret_61 true) (set jf_val_61 true)))))) (rawequal buildingDirection (. (DirectionFactory.getInstance) "DOWN"))
    (do
      (self.rtsLayer2LogHelper:buildingDown self)
      (if (and (> angle 180) (< angle 360))
        (do
          (self.rtsLayer2LogHelper:buildingChaseLeft self angle)
          (: (self:getGameKeyEventList) "add" (gameKeyEventFactory:getInstanceForKey self Canvas.RIGHT))
          (if (> angle 315)
            (do
              (set jf_ret_61 true) (set jf_val_61 true))))
        (do
          (self.rtsLayer2LogHelper:buildingChaseRight self angle)
          (: (self:getGameKeyEventList) "add" (gameKeyEventFactory:getInstanceForKey self Canvas.LEFT))
          (if (< angle 45)
            (do
              (set jf_ret_61 true) (set jf_val_61 true)))))) (rawequal buildingDirection (. (DirectionFactory.getInstance) "LEFT"))
    (do
      (self.rtsLayer2LogHelper:buildingLeft)
      (if (and (> angle 90) (< angle 270))
        (do
          (self.rtsLayer2LogHelper:buildingChaseDown self angle)
          (: (self:getGameKeyEventList) "add" (gameKeyEventFactory:getInstanceForKey self Canvas.LEFT))
          (if (< angle 135)
            (do
              (set jf_ret_61 true) (set jf_val_61 true))))
        (do
          (self.rtsLayer2LogHelper:buildingChaseUp self angle)
          (: (self:getGameKeyEventList) "add" (gameKeyEventFactory:getInstanceForKey self Canvas.RIGHT))
          (if (> angle 45)
            (do
              (set jf_ret_61 true) (set jf_val_61 true)))))) (rawequal buildingDirection (. (DirectionFactory.getInstance) "RIGHT"))
    (do
      (self.rtsLayer2LogHelper:buildingRight)
      (if (and (> angle 90) (< angle 270))
        (do
          (self.rtsLayer2LogHelper:buildingChaseDown self angle)
          (: (self:getGameKeyEventList) "add" (gameKeyEventFactory:getInstanceForKey self Canvas.RIGHT))
          (if (> angle 225)
            (do
              (set jf_ret_61 true) (set jf_val_61 true))))
        (do
          (self.rtsLayer2LogHelper:buildingChaseUp self angle)
          (: (self:getGameKeyEventList) "add" (gameKeyEventFactory:getInstanceForKey self Canvas.LEFT))
          (if (and (< angle 315) (> angle 180))
            (do
              (set jf_ret_61 true) (set jf_val_61 true))))))
    (do
      (set jf_ret_61 true) (set jf_val_61 true)))
  (if jf_ret_61 jf_val_61
    (do
    false)))
(do
  (java_overload AdvancedRTSGameLayer "buildingChase" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayer"))) (or (= java_a2 nil) (java_is java_a2 "GeographicMapCellPosition")))) "ClassOrInterfaceType:AllBinaryLayer,ClassOrInterfaceType:GeographicMapCellPosition"))
(fn AdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList [self]
  (var geographicMapCompositeInterface self.allBinaryGameLayerManagerP)
  (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
  (self.geographicMapCellPositionAreaBase:update geographicMapInterface)
  (self.geographicMapCellPositionAreaBase:getSurroundingGeographicMapCellPositionList))
(java_overload AdvancedRTSGameLayer "getSurroundingGeographicMapCellPositionList" 0 nil "")
(fn AdvancedRTSGameLayer.setSelected [self selected]
  ((java_super RTSLayer "setSelected" 1) self selected)
  (if self.debug_f
    (do
      (if selected
        (do
          (set self.waypointLogHelperP (WaypointSelectedLogHelper.getInstance))
          (set self.waypoint2LogHelperP (Waypoint2SelectedLogHelper.getInstance))
          (set self.waypointRunnableLogHelperP (WaypointRunnableSelectedLogHelper.getInstance)))
        (do
          (set self.waypointLogHelperP (WaypointLogHelper.getInstance))
          (set self.waypoint2LogHelperP (Waypoint2LogHelper.getInstance))
          (set self.waypointRunnableLogHelperP (WaypointRunnableLogHelper.getInstance)))))))
(do
  (java_overload AdvancedRTSGameLayer "setSelected" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn AdvancedRTSGameLayer.onDestroyed [self destroyedEvent]
  (var (try_ok try_error try_value) (pcall (fn []
      (var layerInterface (destroyedEvent:getLayerInterface))
      (if (rawequal layerInterface self)
        (do
          (: (DestroyedEventHandler.getInstance) "removeListener" self)
          (var waypoint (: (self:getWaypointBehavior) "getWaypoint"))
          (waypoint:reset))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self "onDestroyed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload AdvancedRTSGameLayer "onDestroyed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "DestroyedEvent")))) "ClassOrInterfaceType:DestroyedEvent"))
AdvancedRTSGameLayer

