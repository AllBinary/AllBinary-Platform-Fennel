;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2003 AllBinary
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
(var RTSLayer {})
(tset package.loaded "org.allbinary.game.layer.RTSLayer" RTSLayer)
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
(var RTSFormInput (java_lazy "org.allbinary.game.input.form.RTSFormInput"))
(var MultiPlayerGameLayer (require "org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer"))
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var AnimationInterfaceFactoryInterface (java_lazy "org.allbinary.animation.AnimationInterfaceFactoryInterface"))
(var IndexedAnimation (java_lazy "org.allbinary.animation.IndexedAnimation"))
(var NullAnimationFactory (java_lazy "org.allbinary.animation.NullAnimationFactory"))
(var NullIndexedAnimationFactory (java_lazy "org.allbinary.animation.NullIndexedAnimationFactory"))
(var ProceduralAnimationInterfaceFactoryInterface (java_lazy "org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface"))
(var RotationAnimation (java_lazy "org.allbinary.animation.RotationAnimation"))
(var CaptionAnimationHelperBase (java_lazy "org.allbinary.animation.caption.CaptionAnimationHelperBase"))
(var DestroyedLayerProcessor (java_lazy "org.allbinary.game.combat.destroy.DestroyedLayerProcessor"))
(var Health (java_lazy "org.allbinary.game.health.Health"))
(var Group (java_lazy "org.allbinary.game.identification.Group"))
(var GroupFactory (java_lazy "org.allbinary.game.identification.GroupFactory"))
(var GameInputInterface (java_lazy "org.allbinary.game.input.GameInputInterface"))
(var GameInputProcessor (java_lazy "org.allbinary.game.input.GameInputProcessor"))
(var GameInputProcessorUtil (java_lazy "org.allbinary.game.input.GameInputProcessorUtil"))
(var GameKeyEventSourceInterface (java_lazy "org.allbinary.game.input.GameKeyEventSourceInterface"))
(var InputFactory (java_lazy "org.allbinary.game.input.InputFactory"))
(var NullRTSFormInputFactory (java_lazy "org.allbinary.game.input.form.NullRTSFormInputFactory"))
(var Waypoint2LogHelper (java_lazy "org.allbinary.game.layer.waypoint.Waypoint2LogHelper"))
(var WaypointLogHelper (java_lazy "org.allbinary.game.layer.waypoint.WaypointLogHelper"))
(var WaypointRunnableLogHelper (java_lazy "org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper"))
(var TickableInterface (java_lazy "org.allbinary.game.tick.TickableInterface"))
(var TrackingEvent (java_lazy "org.allbinary.game.tracking.TrackingEvent"))
(var TileLayerPositionIntoViewPosition (java_lazy "org.allbinary.game.view.TileLayerPositionIntoViewPosition"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var RectangleFactory (java_lazy "org.allbinary.graphics.RectangleFactory"))
(var ScrollSelectionForm (java_lazy "org.allbinary.graphics.form.ScrollSelectionForm"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var ViewPositionEventHandler (java_lazy "org.allbinary.view.event.ViewPositionEventHandler"))
(var RemoteInfo (java_lazy "org.allbinary.game.multiplayer.layer.RemoteInfo"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var LayerDistanceUtil (java_lazy "org.allbinary.math.LayerDistanceUtil"))
(var GeographicMapCellHistory (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellHistory"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCompositeInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var ViewPositionBase (java_lazy "org.allbinary.view.ViewPositionBase"))
(var RTSInterface (require "org.allbinary.game.layer.RTSInterface"))
(var PathFindingLayerInterface (require "org.allbinary.game.layer.PathFindingLayerInterface"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var AllBinaryTiledLayer (java_lazy "org.allbinary.game.layer.AllBinaryTiledLayer"))
(var GeographicMapCellPositionArea (java_lazy "org.allbinary.game.layer.GeographicMapCellPositionArea"))
(var GeographicMapCellPositionAreaBase (java_lazy "org.allbinary.game.layer.GeographicMapCellPositionAreaBase"))
(var RTSLayer2LogHelper (java_lazy "org.allbinary.game.layer.RTSLayer2LogHelper"))
(var RTSLayerUtil (java_lazy "org.allbinary.game.layer.RTSLayerUtil"))
(var RTSPlayerLayerInterface (java_lazy "org.allbinary.game.layer.RTSPlayerLayerInterface"))
(var SelectionHudPaintable (java_lazy "org.allbinary.game.layer.SelectionHudPaintable"))
(var WaypointBehaviorBase (java_lazy "org.allbinary.game.layer.WaypointBehaviorBase"))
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
(fn java_new_array [default size ...]
  (var array {"n" size})
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_15 false)
  (var jf_val_15 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_15]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_15 true) (set jf_val_15 true))))))
          (if jf_ret_15 jf_val_15
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var class class)
  (while (and (not jf_ret_17) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_17 true) (set jf_val_17 true)))
    (when (not jf_ret_17)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_17 true) (set jf_val_17 true)))
      (when (not jf_ret_17)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_17]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_17 true) (set jf_val_17 true))))))
        (when (not jf_ret_17)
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
  (if jf_ret_17 jf_val_17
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
        (var jf_ret_24 false)
        (var jf_val_24 nil)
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
                (var jf_brk_25 false)
                (while (and (not (or jf_brk_25 jf_ret_24)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_24 true) (set jf_val_24 false)))
                      (when (not jf_ret_24)
                        (set jf_brk_25 true))))
                  (when (not (or jf_brk_25 jf_ret_24))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_24 jf_val_24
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
      (var jf_brk_29 false)
      (while (and (not jf_brk_29) (= (type current) "table"))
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
            (set jf_brk_29 true)))
        (when (not jf_brk_29)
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
(set RTSLayer.__index RTSLayer)
(set RTSLayer.className "RTSLayer")
(set RTSLayer.javaClassName "org.allbinary.game.layer.RTSLayer")
(setmetatable RTSLayer {"__index" MultiPlayerGameLayer})
(set RTSLayer.java_implements " TickableInterface GameInputInterface GameKeyEventSourceInterface RTSInterface PathFindingLayerInterface ")
(do
  (set RTSLayer.java_interfaces (fn []
      [TickableInterface GameInputInterface GameKeyEventSourceInterface RTSInterface PathFindingLayerInterface])))
(fn RTSLayer._init_fields [self]
  (set self.debug_f true)
  (set self.showMoreCaptionStates self.debug_f)
  (set self.inputProcessorArray (java_new_array nil (. (InputFactory.getInstance) "MAX")))
  (set self.rtsLayer2LogHelper (RTSLayer2LogHelper.getInstance))
  (set self.waypointLogHelperP (WaypointLogHelper.getInstance))
  (set self.waypoint2LogHelperP (Waypoint2LogHelper.getInstance))
  (set self.waypointRunnableLogHelperP (WaypointRunnableLogHelper.getInstance))
  (if (= self.rtsFormInput_pRTSLayer nil)
    (do
      (set self.rtsFormInput_pRTSLayer nil)))
  (if (= self.verticleBuildAnimationInterface_pRTSLayer nil)
    (do
      (set self.verticleBuildAnimationInterface_pRTSLayer nil)))
  (if (= self.rangeAnimation nil)
    (do
      (set self.rangeAnimation nil)))
  (if (= self.initRangeAnimation nil)
    (do
      (set self.initRangeAnimation nil)))
  (if (= self.sensorRangeAnimation nil)
    (do
      (set self.sensorRangeAnimation nil)))
  (if (= self.initSensorRangeAnimation nil)
    (do
      (set self.initSensorRangeAnimation nil)))
  (if (= self.baseAnimationInterface nil)
    (do
      (set self.baseAnimationInterface nil)))
  (set self.buildFrameTimeHelper_pRTSLayer (TimeDelayHelper.new 50))
  (if (= self.buildAnimationInterface_pRTSLayer nil)
    (do
      (set self.buildAnimationInterface_pRTSLayer nil)))
  (if (= self.animationInterface_pRTSLayer nil)
    (do
      (set self.animationInterface_pRTSLayer nil)))
  (if (= self.initAnimationInterface nil)
    (do
      (set self.initAnimationInterface nil)))
  (if (= self.indexedButShouldBeRotationAnimationInterface nil)
    (do
      (set self.indexedButShouldBeRotationAnimationInterface nil)))
  (if (= self.emptyAnimationInterface nil)
    (do
      (set self.emptyAnimationInterface nil)))
  (if (= self.destroyAnimationInterface nil)
    (do
      (set self.destroyAnimationInterface nil)))
  (set self.fireTimeHelper (TimeDelayHelper.new 700))
  (if (= self.rootName_pRTSLayer nil)
    (do
      (set self.rootName_pRTSLayer nil)))
  (set self.hashtable (: (StdUtil.getInstance) "createHashtable"))
  (set self.BUILD_VALUE_pRTSLayer 63)
  (if (= self.geographicMapCellPositionAreaBase nil)
    (do
      (set self.geographicMapCellPositionAreaBase nil)))
  (set self.healthInterface_pRTSLayer Health.NULL_HEALTH)
  (set self.level_pRTSLayer 1)
  (set self.maxLevel_pRTSLayer 1)
  (set self.hackVerticleBuild_pRTSLayer self.BUILD_VALUE_pRTSLayer)
  (set self.slightAngle 0)
  (if (= self.percentCompleteP nil)
    (do
      (set self.percentCompleteP 0)))
  (set self.destroyed_pRTSLayer false)
  (set self.selected_pRTSLayer false)
  (set self.rtsLayerUtil_pRTSLayer (RTSLayerUtil.getInstance))
  (set self.layerDistanceUtil_pRTSLayer (LayerDistanceUtil.getInstance)))
(fn RTSLayer.createSimulatedInstance [remoteInfo]
  (var nullAnimationInterfaceFactoryInterface (NullAnimationFactory.getFactoryInstance))
  (var nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.getFactoryInstance))
  (RTSLayer.new RemoteInfo.REMOTE_INFO (. (GroupFactory.getInstance) "NULL_GROUP_ARRAY") (. (StringUtil.getInstance) "EMPTY_STRING") (. (StringUtil.getInstance) "EMPTY_STRING") Health.NULL_HEALTH (NullRTSFormInputFactory.getInstance) nullAnimationInterfaceFactoryInterface nullIndexedAnimationInterfaceFactoryInterface nullAnimationInterfaceFactoryInterface nullAnimationInterfaceFactoryInterface nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.getFactoryInstance) RectangleFactory.SINGLETON 0 0 (TileLayerPositionIntoViewPosition.new)))
(fn RTSLayer._jinit [self remoteInfo groupInterface rootName name healthInterface rtsFormInput animationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface rectangle x y viewPosition]
  (java_super_init MultiPlayerGameLayer self remoteInfo groupInterface name rectangle viewPosition)
  (RTSLayer._init_fields self)
  (self:initInputProcessors)
  (set self.rootName_pRTSLayer rootName)
  (set self.healthInterface_pRTSLayer healthInterface)
  (set self.rtsFormInput_pRTSLayer rtsFormInput)
  (self:setPosition x y self.z)
  (set self.verticleBuildAnimationInterface_pRTSLayer (verticleBuildAnimationInterfaceFactoryInterface:getInstance 0))
  (set self.buildAnimationInterface_pRTSLayer (buildAnimationInterfaceFactoryInterface:getInstance 0))
  (set self.baseAnimationInterface (baseAnimationInterfaceFactoryInterface:getInstance 0))
  (set self.emptyAnimationInterface (emptyAnimationInterfaceFactoryInterface:getInstance 0))
  (set self.indexedButShouldBeRotationAnimationInterface (animationInterfaceFactoryInterface:getInstance 0))
  (set self.initAnimationInterface self.indexedButShouldBeRotationAnimationInterface)
  (set self.destroyAnimationInterface (proceduralAnimationInterfaceFactoryInterface:getInstanceAnimation self.indexedButShouldBeRotationAnimationInterface))
  (var animation (: (NullAnimationFactory.getFactoryInstance) "getInstance" 0))
  (set self.rangeAnimation animation)
  (set self.initRangeAnimation animation)
  (set self.sensorRangeAnimation animation)
  (set self.initSensorRangeAnimation animation)
  (set self.animationInterface_pRTSLayer self.initAnimationInterface)
  (set self.geographicMapCellPositionAreaBase (GeographicMapCellPositionArea.new self))
  self)
(fn RTSLayer.new [...]
  (var self (setmetatable {} RTSLayer))
  (RTSLayer._jinit self ...)
  self)
(fn RTSLayer.setAllBinaryGameLayerManager [self allBinaryGameLayerManager]
  ((java_super MultiPlayerGameLayer "setAllBinaryGameLayerManager" 1) self allBinaryGameLayerManager)
  (var geographicMapCompositeInterface self.allBinaryGameLayerManagerP)
  (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
  (var tiledLayer (geographicMapInterface:getAllBinaryTiledLayer))
  (var viewPosition2 (self:getViewPosition))
  (viewPosition2:setTiledLayer tiledLayer)
  (self:updateWaypointBehavior geographicMapInterface)
  (values))
(do
  (java_overload RTSLayer "setAllBinaryGameLayerManager" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameLayerManager")))) "ClassOrInterfaceType:AllBinaryGameLayerManager"))
(fn RTSLayer.updateWaypointBehavior [self geographicMapInterface]
  (self.geographicMapCellPositionAreaBase:update geographicMapInterface)
  (values))
(do
  (java_overload RTSLayer "updateWaypointBehavior" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicGeographicMap")))) "ClassOrInterfaceType:BasicGeographicMap"))
(fn RTSLayer.construct [self rtsPlayerLayerInterface]
  (: (ViewPositionEventHandler.getInstance) "addListener" self)
  (set self.animationInterface_pRTSLayer self.buildAnimationInterface_pRTSLayer)
  (set self.hackVerticleBuild_pRTSLayer 0))
(do
  (java_overload RTSLayer "construct" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RTSPlayerLayerInterface")))) "ClassOrInterfaceType:RTSPlayerLayerInterface"))
(fn RTSLayer.select [self]
  (set self.rangeAnimation self.initRangeAnimation)
  (set self.sensorRangeAnimation self.initSensorRangeAnimation)
  (self:setSelected true)
  (values))
(java_overload RTSLayer "select" 0 nil "")
(fn RTSLayer.deselect [self]
  (var animation (: (NullAnimationFactory.getFactoryInstance) "getInstance" 0))
  (set self.rangeAnimation animation)
  (set self.sensorRangeAnimation animation)
  (self:setSelected false)
  (values))
(java_overload RTSLayer "deselect" 0 nil "")
(fn RTSLayer.setSelected [self selected]
  (set self.selected_pRTSLayer selected))
(do
  (java_overload RTSLayer "setSelected" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn RTSLayer.isSelected [self]
  self.selected_pRTSLayer)
(java_overload RTSLayer "isSelected" 0 nil "")
(fn RTSLayer.getPercentComplete [self]
  self.percentCompleteP)
(java_overload RTSLayer "getPercentComplete" 0 nil "")
(fn RTSLayer.getScrollSelectionForm [self]
  (ScrollSelectionForm.getNullScrollSelectionForm))
(java_overload RTSLayer "getScrollSelectionForm" 0 nil "")
(fn RTSLayer.initInputProcessors [self]
  (GameInputProcessorUtil.init self.inputProcessorArray)
  (values))
(java_overload RTSLayer "initInputProcessors" 0 nil "")
(fn RTSLayer.processBuiltTick [self allBinaryLayerManager]
  (set self.animationInterface_pRTSLayer self.indexedButShouldBeRotationAnimationInterface))
(do
  (java_overload RTSLayer "processBuiltTick" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager")))) "ClassOrInterfaceType:AllBinaryLayerManager"))
(fn RTSLayer.processTick [self allBinaryLayerManager]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (self:isCompleted)
        (do
          (self:processBuiltTick allBinaryLayerManager))
        (do
          (self:build))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self "processTick" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload RTSLayer "processTick" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager")))) "ClassOrInterfaceType:AllBinaryLayerManager"))
(fn RTSLayer.processInput [self layerManager] nil)
(do
  (java_overload RTSLayer "processInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager")))) "ClassOrInterfaceType:AllBinaryLayerManager"))
(fn RTSLayer.reload [self] nil)
(java_overload RTSLayer "reload" 0 nil "")
(fn RTSLayer.onMovement [self trackingEvent] nil)
(do
  (java_overload RTSLayer "onMovement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "TrackingEvent")))) "ClassOrInterfaceType:TrackingEvent"))
(fn RTSLayer.onMovementFound [self trackingEvent] nil)
(do
  (java_overload RTSLayer "onMovementFound" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "TrackingEvent")))) "ClassOrInterfaceType:TrackingEvent"))
(fn RTSLayer.paint [self graphics]
  ((java_super MultiPlayerGameLayer "paintFirst" 1) self graphics)
  (var viewPosition (self:getViewPosition))
  (var viewX (viewPosition:getX))
  (var viewY (viewPosition:getY))
  (: (self:getAnimationInterface) "paintXY" graphics viewX viewY)
  (values))
(do
  (java_overload RTSLayer "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn RTSLayer.damage [self damage damageType] nil)
(do
  (java_overload RTSLayer "damage" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn RTSLayer.getSourceId [self]
  RTSLayer.id)
(java_overload RTSLayer "getSourceId" 0 nil "")
(fn RTSLayer.downgrade [self]
  (self.rtsLayerUtil_pRTSLayer:downgrade self)
  (values))
(java_overload RTSLayer "downgrade" 0 nil "")
(fn RTSLayer.upgrade [self]
  (self.rtsLayerUtil_pRTSLayer:upgrade self)
  (values))
(java_overload RTSLayer "upgrade" 0 nil "")
(fn RTSLayer.isCompleted [self]
  (if (< self.hackVerticleBuild_pRTSLayer self.BUILD_VALUE_pRTSLayer)
    (do
      false)
    (do
      true)))
(java_overload RTSLayer "isCompleted" 0 nil "")
(fn RTSLayer.build [self]
  (if (self.buildFrameTimeHelper_pRTSLayer:isTimeTNT)
    (do
      (set self.animationInterface_pRTSLayer self.buildAnimationInterface_pRTSLayer)
      (self.verticleBuildAnimationInterface_pRTSLayer:nextFrame)
      (set self.hackVerticleBuild_pRTSLayer (- (band (+ (+ self.hackVerticleBuild_pRTSLayer 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
  (set self.percentCompleteP (java_idiv (- (band (+ (* 100 self.hackVerticleBuild_pRTSLayer) 0x80000000) 0xFFFFFFFF) 0x80000000) self.BUILD_VALUE_pRTSLayer))
  (: (self:getHudPaintable) "updateInfo")
  (values))
(java_overload RTSLayer "build" 0 nil "")
(fn RTSLayer.isSelfUpgradeable [self]
  true)
(java_overload RTSLayer "isSelfUpgradeable" 0 nil "")
(fn RTSLayer.getCost [self]
  (self.rtsLayerUtil_pRTSLayer:getCost self))
(java_overload RTSLayer "getCost" 0 nil "")
(fn RTSLayer.getDowngradeCost [self]
  (self.rtsLayerUtil_pRTSLayer:getDowngradeCost self))
(java_overload RTSLayer "getDowngradeCost" 0 nil "")
(fn RTSLayer.getUpgradeCost [self]
  (self.rtsLayerUtil_pRTSLayer:getUpgradeCost self))
(java_overload RTSLayer "getUpgradeCost" 0 nil "")
(fn RTSLayer.isUpgradeable [self]
  (if (< (self:getLevel) (self:getMaxLevel))
    (do
      true)
    (do
      false)))
(java_overload RTSLayer "isUpgradeable" 0 nil "")
(fn RTSLayer.isDowngradeable [self]
  (if (> (self:getLevel) 1)
    (do
      true)
    (do
      false)))
(java_overload RTSLayer "isDowngradeable" 0 nil "")
(fn RTSLayer.getLevel [self]
  self.level_pRTSLayer)
(java_overload RTSLayer "getLevel" 0 nil "")
(fn RTSLayer.setLevel [self level]
  (set self.level_pRTSLayer level))
(do
  (java_overload RTSLayer "setLevel" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn RTSLayer.getVerticleBuildAnimationInterface [self]
  self.verticleBuildAnimationInterface_pRTSLayer)
(java_overload RTSLayer "getVerticleBuildAnimationInterface" 0 nil "")
(fn RTSLayer.getAnimationInterface [self]
  self.animationInterface_pRTSLayer)
(java_overload RTSLayer "getAnimationInterface" 0 nil "")
(fn RTSLayer.setAnimationInterface [self animationInterface]
  (set self.animationInterface_pRTSLayer animationInterface))
(do
  (java_overload RTSLayer "setAnimationInterface" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Animation")))) "ClassOrInterfaceType:Animation"))
(fn RTSLayer.setTarget [self targetGameLayer]
  (var anotherTargetDistance (self.layerDistanceUtil_pRTSLayer:getDistance self targetGameLayer))
  (var waypointBehaviorBase (self:getWaypointBehavior))
  (waypointBehaviorBase:setTargetWithDistance targetGameLayer anotherTargetDistance)
  (values))
(do
  (java_overload RTSLayer "setTarget" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface")))) "ClassOrInterfaceType:PathFindingLayerInterface"))
(fn RTSLayer.createHudPaintable [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(java_overload RTSLayer "createHudPaintable" 0 nil "")
(fn RTSLayer.getHudPaintable [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(java_overload RTSLayer "getHudPaintable" 0 nil "")
(fn RTSLayer.getMaxLevel [self]
  self.maxLevel_pRTSLayer)
(java_overload RTSLayer "getMaxLevel" 0 nil "")
(fn RTSLayer.setMaxLevel [self maxLevel]
  (set self.maxLevel_pRTSLayer maxLevel))
(do
  (java_overload RTSLayer "setMaxLevel" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn RTSLayer.getHealthInterface [self]
  self.healthInterface_pRTSLayer)
(java_overload RTSLayer "getHealthInterface" 0 nil "")
(fn RTSLayer.setHealthInterface [self healthInterface]
  (set self.healthInterface_pRTSLayer healthInterface))
(do
  (java_overload RTSLayer "setHealthInterface" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Health")))) "ClassOrInterfaceType:Health"))
(fn RTSLayer.getRTSFormInput [self]
  self.rtsFormInput_pRTSLayer)
(java_overload RTSLayer "getRTSFormInput" 0 nil "")
(fn RTSLayer.isDestroyed [self]
  self.destroyed_pRTSLayer)
(java_overload RTSLayer "isDestroyed" 0 nil "")
(fn RTSLayer.setDestroyed [self destroyed]
  (set self.destroyed_pRTSLayer destroyed)
  (if (self:isDestroyed)
    (do
      (: (DestroyedLayerProcessor.getInstance) "add" self)
      (: (ViewPositionEventHandler.getInstance) "removeListener" self))))
(do
  (java_overload RTSLayer "setDestroyed" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn RTSLayer.getEndGeographicMapCellPositionList [self]
  (self.geographicMapCellPositionAreaBase:getOccupyingGeographicMapCellPositionList))
(java_overload RTSLayer "getEndGeographicMapCellPositionList" 0 nil "")
(fn RTSLayer.getGeographicMapCellPositionArea [self]
  self.geographicMapCellPositionAreaBase)
(java_overload RTSLayer "getGeographicMapCellPositionArea" 0 nil "")
(fn RTSLayer.shouldHandleStartSameAsEnd [self]
  true)
(java_overload RTSLayer "shouldHandleStartSameAsEnd" 0 nil "")
(fn RTSLayer.handleCost [self ownerLayer] nil)
(do
  (java_overload RTSLayer "handleCost" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface")))) "ClassOrInterfaceType:PathFindingLayerInterface"))
(fn RTSLayer.getWaypointBehavior [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(java_overload RTSLayer "getWaypointBehavior" 0 nil "")
(fn RTSLayer.getParentLayer [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(java_overload RTSLayer "getParentLayer" 0 nil "")
(fn RTSLayer.getRTSLayer2LogHelper [self]
  self.rtsLayer2LogHelper)
(java_overload RTSLayer "getRTSLayer2LogHelper" 0 nil "")
(fn RTSLayer.getWaypointLogHelper [self]
  self.waypointLogHelperP)
(java_overload RTSLayer "getWaypointLogHelper" 0 nil "")
(fn RTSLayer.getWaypoint2LogHelper [self]
  self.waypoint2LogHelperP)
(java_overload RTSLayer "getWaypoint2LogHelper" 0 nil "")
(fn RTSLayer.getWaypointRunnableLogHelper [self]
  self.waypointRunnableLogHelperP)
(java_overload RTSLayer "getWaypointRunnableLogHelper" 0 nil "")
(fn RTSLayer.shouldAddWaypointFromBuilding [self]
  false)
(java_overload RTSLayer "shouldAddWaypointFromBuilding" 0 nil "")
(fn RTSLayer.getCaptionAnimationHelper [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(java_overload RTSLayer "getCaptionAnimationHelper" 0 nil "")
(fn RTSLayer.isShowMoreCaptionStates [self]
  self.showMoreCaptionStates)
(java_overload RTSLayer "isShowMoreCaptionStates" 0 nil "")
(fn RTSLayer.init [self geographicMapCellHistory geographicMapCellPositionBasicArrayList] nil)
(do
  (java_overload RTSLayer "init" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellHistory"))) (or (= java_a2 nil) (java_is java_a2 "BasicArrayList")))) "ClassOrInterfaceType:GeographicMapCellHistory,ClassOrInterfaceType:BasicArrayList"))
(fn RTSLayer.getCurrentGeographicMapCellPosition [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(java_overload RTSLayer "getCurrentGeographicMapCellPosition" 0 nil "")
(fn RTSLayer.getTopLeftGeographicMapCellPosition [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(java_overload RTSLayer "getTopLeftGeographicMapCellPosition" 0 nil "")
(fn RTSLayer.getMoveOutOfBuildAreaPath [self geographicMapCellPosition]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(do
  (java_overload RTSLayer "getMoveOutOfBuildAreaPath" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPosition")))) "ClassOrInterfaceType:GeographicMapCellPosition"))
(fn RTSLayer.setClosestGeographicMapCellHistory [self pathsList] nil)
(do
  (java_overload RTSLayer "setClosestGeographicMapCellHistory" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList")))) "ClassOrInterfaceType:BasicArrayList"))
(fn RTSLayer.teleportTo [self geographicMapCellPosition] nil)
(do
  (java_overload RTSLayer "teleportTo" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPosition")))) "ClassOrInterfaceType:GeographicMapCellPosition"))
(fn RTSLayer.setLoad [self resource] nil)
(do
  (java_overload RTSLayer "setLoad" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn RTSLayer.getSurroundingGeographicMapCellPositionList [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(java_overload RTSLayer "getSurroundingGeographicMapCellPositionList" 0 nil "")
(fn RTSLayer.trackTo [self reason] nil)
(do
  (java_overload RTSLayer "trackTo" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn RTSLayer.trackToDXY [self dx dy] nil)
(do
  (java_overload RTSLayer "trackToDXY" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn RTSLayer.isWaypointListEmptyOrOnlyTargets [self]
  false)
(java_overload RTSLayer "isWaypointListEmptyOrOnlyTargets" 0 nil "")
(fn RTSLayer.getTrackingEvent [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(java_overload RTSLayer "getTrackingEvent" 0 nil "")
(fn RTSLayer.buildingChase [self allbinaryLayer cellPosition]
  false)
(do
  (java_overload RTSLayer "buildingChase" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayer"))) (or (= java_a2 nil) (java_is java_a2 "GeographicMapCellPosition")))) "ClassOrInterfaceType:AllBinaryLayer,ClassOrInterfaceType:GeographicMapCellPosition"))
(fn RTSLayer.allStop [self] nil)
(java_overload RTSLayer "allStop" 0 nil "")
(fn RTSLayer.getMinStaticType []
  1)
(fn RTSLayer.getMaxStaticType []
  4)
(fn RTSLayer.isRTSLayer [layerInterface]
  (if (and (>= (layerInterface:getType) (RTSLayer.getMinStaticType)) (<= (layerInterface:getType) (RTSLayer.getMaxStaticType)))
    (do
      true)
    (do
      false)))
(fn RTSLayer.implmentsTickableInterface [self]
  true)
(java_overload RTSLayer "implmentsTickableInterface" 0 nil "")
(fn RTSLayer.implmentsGameInputInterface [self]
  true)
(java_overload RTSLayer "implmentsGameInputInterface" 0 nil "")
(fn RTSLayer.getRootName [self]
  self.rootName_pRTSLayer)
(java_overload RTSLayer "getRootName" 0 nil "")
(fn RTSLayer.getRotationAnimationInterface [self]
  self.indexedButShouldBeRotationAnimationInterface)
(java_overload RTSLayer "getRotationAnimationInterface" 0 nil "")
(fn RTSLayer.setFrame [self index]
  (: (self:getRotationAnimationInterface) "setFrame" index)
  (values))
(do
  (java_overload RTSLayer "setFrame" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn RTSLayer.setRotationAnimationInterface [self rotationAnimationInterface]
  (set self.indexedButShouldBeRotationAnimationInterface rotationAnimationInterface))
(do
  (java_overload RTSLayer "setRotationAnimationInterface" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RotationAnimation")))) "ClassOrInterfaceType:RotationAnimation"))
(set RTSLayer.id 0)
(set RTSLayer.MAIN_INDEX 0)
(set RTSLayer.SECONDARY_INDEX 1)
RTSLayer

