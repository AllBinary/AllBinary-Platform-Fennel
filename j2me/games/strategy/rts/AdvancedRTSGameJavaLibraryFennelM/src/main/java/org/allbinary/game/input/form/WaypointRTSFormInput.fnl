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
;; package org.allbinary.game.input.form
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var WaypointRTSFormInput {})
(tset package.loaded "org.allbinary.game.input.form.WaypointRTSFormInput" WaypointRTSFormInput)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var RTSPlayerGameInput (java_lazy "org.allbinary.game.input.RTSPlayerGameInput"))
(var AdvancedRTSGameLayer (java_lazy "org.allbinary.game.layer.AdvancedRTSGameLayer"))
(var AdvancedRTSPlayerLayerInterface (java_lazy "org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface"))
(var RTSGameStrings (java_lazy "org.allbinary.game.layer.RTSGameStrings"))
(var RTSLayer (java_lazy "org.allbinary.game.layer.RTSLayer"))
(var RTSLayerEvent (java_lazy "org.allbinary.game.layer.RTSLayerEvent"))
(var RTSLayerUtil (java_lazy "org.allbinary.game.layer.RTSLayerUtil"))
(var RTSPlayerLayerInterface (java_lazy "org.allbinary.game.layer.RTSPlayerLayerInterface"))
(var Capital (java_lazy "org.allbinary.game.layer.capital.Capital"))
(var WaypointCellPositionHistory (java_lazy "org.allbinary.game.layer.waypoint.WaypointCellPositionHistory"))
(var WaypointLayer (java_lazy "org.allbinary.game.layer.waypoint.WaypointLayer"))
(var WaypointEventHandlerFactory (java_lazy "org.allbinary.game.layer.waypoint.event.WaypointEventHandlerFactory"))
(var ABCustomItem (java_lazy "org.allbinary.graphics.form.item.ABCustomItem"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
(var Group (java_lazy "org.allbinary.game.identification.Group"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var AllBinaryTiledLayer (java_lazy "org.allbinary.game.layer.AllBinaryTiledLayer"))
(var GeographicMapCellPositionAreaBase (java_lazy "org.allbinary.game.layer.GeographicMapCellPositionAreaBase"))
(var NullPathFindingLayer (java_lazy "org.allbinary.game.layer.NullPathFindingLayer"))
(var NullRTSLayer (java_lazy "org.allbinary.game.layer.NullRTSLayer"))
(var PathFindingLayerInterface (java_lazy "org.allbinary.game.layer.PathFindingLayerInterface"))
(var GameNotificationEvent (java_lazy "org.allbinary.game.layer.hud.event.GameNotificationEvent"))
(var GameNotificationEventHandler (java_lazy "org.allbinary.game.layer.hud.event.GameNotificationEventHandler"))
(var CollidableDestroyableDamageableLayer (java_lazy "org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var Layer (java_lazy "org.allbinary.layer.Layer"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var ErrorSound (java_lazy "org.allbinary.media.audio.ErrorSound"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellType"))
(var GeographicMapCompositeInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface"))
(var DropCellPositionHistory (java_lazy "org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory"))
(var RaceTrackGeographicMapCellTypeFactory (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory"))
(var RTSFormInput (require "org.allbinary.game.input.form.RTSFormInput"))
(var PrimaryWaypointHelper (java_lazy "org.allbinary.game.input.form.PrimaryWaypointHelper"))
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
(set WaypointRTSFormInput.__index WaypointRTSFormInput)
(set WaypointRTSFormInput.className "WaypointRTSFormInput")
(set WaypointRTSFormInput.javaClassName "org.allbinary.game.input.form.WaypointRTSFormInput")
(setmetatable WaypointRTSFormInput {"__index" RTSFormInput})
(fn WaypointRTSFormInput._init_fields [self]
  (set self.WAYPOINT_EVENT_pWaypointRTSFormInput (RTSLayerEvent.new NullRTSLayer.NULL_RTS_LAYER))
  (if (= self.dragToSpotGameNotificationEvent nil)
    (do
      (set self.dragToSpotGameNotificationEvent nil)))
  (if (= self.spotTakenGameNotificationEvent nil)
    (do
      (set self.spotTakenGameNotificationEvent nil)))
  (if (= self.buildingCollisionGameNotificationEvent nil)
    (do
      (set self.buildingCollisionGameNotificationEvent nil)))
  (if (= self.roadCollisionGameNotificationEvent nil)
    (do
      (set self.roadCollisionGameNotificationEvent nil)))
  (if (= self.newWaypointGameNotificationEvent nil)
    (do
      (set self.newWaypointGameNotificationEvent nil)))
  (if (= self.noMoneyGameNotificationEvent nil)
    (do
      (set self.noMoneyGameNotificationEvent nil)))
  (if (= self.isPrimaryWaypointCreator_pWaypointRTSFormInput nil)
    (do
      (set self.isPrimaryWaypointCreator_pWaypointRTSFormInput false)))
  (set self.stickyAssociatedRtsLayer_pWaypointRTSFormInput NullPathFindingLayer.NULL_PATH_FINDING_LAYER))
(fn WaypointRTSFormInput._jinit [self groupInterface isPrimaryWaypointCreator]
  (java_super_init RTSFormInput self groupInterface)
  (WaypointRTSFormInput._init_fields self)
  (set self.isPrimaryWaypointCreator_pWaypointRTSFormInput isPrimaryWaypointCreator)
  (var smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
  (var basicColorFactory (BasicColorFactory.getInstance))
  (set self.dragToSpotGameNotificationEvent (GameNotificationEvent.new self (. (RTSGameStrings.getInstance) "DRAG_TO_SPOT") (smallIntegerSingletonFactory:getAt 2) basicColorFactory.WHITE (. (BooleanFactory.getInstance) "FALSE")))
  (set self.spotTakenGameNotificationEvent (GameNotificationEvent.new self (. (RTSGameStrings.getInstance) "SPOT_TAKEN") (smallIntegerSingletonFactory:getAt 2) basicColorFactory.WHITE (. (BooleanFactory.getInstance) "FALSE")))
  (set self.buildingCollisionGameNotificationEvent (GameNotificationEvent.new self (. (RTSGameStrings.getInstance) "BUILDING_COLLISION") (smallIntegerSingletonFactory:getAt 2) basicColorFactory.WHITE (. (BooleanFactory.getInstance) "FALSE")))
  (set self.roadCollisionGameNotificationEvent (GameNotificationEvent.new self (. (RTSGameStrings.getInstance) "ROAD_COLLISION") (smallIntegerSingletonFactory:getAt 2) basicColorFactory.WHITE (. (BooleanFactory.getInstance) "FALSE")))
  (set self.newWaypointGameNotificationEvent (GameNotificationEvent.new self (. (RTSGameStrings.getInstance) "NEW_WAYPOINT") (smallIntegerSingletonFactory:getAt 2) basicColorFactory.WHITE (. (BooleanFactory.getInstance) "FALSE")))
  (set self.noMoneyGameNotificationEvent (GameNotificationEvent.new self (. (RTSGameStrings.getInstance) "NO_MONEY") (smallIntegerSingletonFactory:getAt 2) basicColorFactory.WHITE (. (BooleanFactory.getInstance) "FALSE")))
  self)
(fn WaypointRTSFormInput.new [...]
  (var self (setmetatable {} WaypointRTSFormInput))
  (WaypointRTSFormInput._jinit self ...)
  self)
(fn WaypointRTSFormInput.setAllBinaryGameLayerManager [self allBinaryGameLayerManager]
  ((java_super RTSFormInput "setAllBinaryGameLayerManager" 1) self allBinaryGameLayerManager)
  (var geographicMapCompositeInterface allBinaryGameLayerManager)
  (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
  (self.dragToSpotGameNotificationEvent:setBasicColorP (geographicMapInterface:getForegroundBasicColor))
  (self.spotTakenGameNotificationEvent:setBasicColorP (geographicMapInterface:getForegroundBasicColor))
  (self.buildingCollisionGameNotificationEvent:setBasicColorP (geographicMapInterface:getForegroundBasicColor))
  (self.roadCollisionGameNotificationEvent:setBasicColorP (geographicMapInterface:getForegroundBasicColor))
  (self.newWaypointGameNotificationEvent:setBasicColorP (geographicMapInterface:getForegroundBasicColor))
  (self.noMoneyGameNotificationEvent:setBasicColorP (geographicMapInterface:getForegroundBasicColor))
  (values))
(do
  (java_overload WaypointRTSFormInput "setAllBinaryGameLayerManager" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameLayerManager")))) "ClassOrInterfaceType:AllBinaryGameLayerManager"))
(fn WaypointRTSFormInput.processAtPoint [self associatedRtsLayer rtsPlayerLayerInterface layerManager point]
  ((java_super RTSFormInput "process" 1) self layerManager)
  (if (or (self:isStickyItemSelected) (rawequal associatedRtsLayer (CollidableDestroyableDamageableLayer.getNullInstance)))
    (do
      (if (and (self:isStickyItemSelected) (rawequal associatedRtsLayer (CollidableDestroyableDamageableLayer.getNullInstance)))
        (do
          (var geographicMapCompositeInterface layerManager)
          (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
          (var allBinaryTiledLayer (geographicMapInterface:getAllBinaryTiledLayer))
          (var x (- (band (+ (+ (point:getX) (allBinaryTiledLayer:getXP)) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (var y (- (band (+ (+ (point:getY) (allBinaryTiledLayer:getYP)) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (var geographicMapCellPosition (geographicMapInterface:getCellPositionAtXY x y))
          (self:processCellPosition rtsPlayerLayerInterface layerManager geographicMapCellPosition))
        (do
          (if (not (pick-values 1 (rtsPlayerLayerInterface:implmentsArtificialIntelligenceCompositeInterface)))
            (do
              (: (GameNotificationEventHandler.getInstance) "fireEvent" self.dragToSpotGameNotificationEvent))))))
    (do
      (if (not (pick-values 1 (rtsPlayerLayerInterface:implmentsArtificialIntelligenceCompositeInterface)))
        (do
          (: (GameNotificationEventHandler.getInstance) "fireEvent" self.spotTakenGameNotificationEvent))))))
(do
  (java_overload WaypointRTSFormInput "processAtPoint" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "CollidableDestroyableDamageableLayer"))) (or (= java_a2 nil) (java_is java_a2 "RTSPlayerLayerInterface"))) (or (= java_a3 nil) (java_is java_a3 "AllBinaryLayerManager"))) (or (= java_a4 nil) (java_is java_a4 "GPoint")))) "ClassOrInterfaceType:CollidableDestroyableDamageableLayer,ClassOrInterfaceType:RTSPlayerLayerInterface,ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GPoint"))
(fn WaypointRTSFormInput.processCellPosition [self rtsPlayerLayerInterface layerManager geographicMapCellPosition]
  (var itemIndex (self:getSelectedStickyItemIndex))
  (if (rawequal (. self.newUnconstructedRTSLayerInterfaceArray (+ itemIndex 1)) (CollidableDestroyableDamageableLayer.getNullInstance))
    (do
      (tset self.newUnconstructedRTSLayerInterfaceArray (+ itemIndex 1) (self:getInstance layerManager (self:getSelectedStickyItem) geographicMapCellPosition)))
    (do
      (var cellPoint (geographicMapCellPosition:getPoint))
      (var rtsLayer (. self.newUnconstructedRTSLayerInterfaceArray (+ itemIndex 1)))
      (rtsLayer:setPosition (cellPoint:getX) (cellPoint:getY) (rtsLayer:getZP))
      (var geographicMapCompositeInterface rtsLayer.allBinaryGameLayerManagerP)
      (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
      (rtsLayer.geographicMapCellPositionAreaBase:update geographicMapInterface)))
  (self:attemptBuild rtsPlayerLayerInterface layerManager (. self.newUnconstructedRTSLayerInterfaceArray (+ itemIndex 1)) itemIndex)
  (values))
(do
  (java_overload WaypointRTSFormInput "processCellPosition" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "RTSPlayerLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "AllBinaryLayerManager"))) (or (= java_a3 nil) (java_is java_a3 "GeographicMapCellPosition")))) "ClassOrInterfaceType:RTSPlayerLayerInterface,ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GeographicMapCellPosition"))
(fn WaypointRTSFormInput.processStickyGameSpecific [self associatedRtsLayer rtsPlayerLayerInterface layerManager item index]
  (self.logUtil:putF (.. "Set Sticking Item: " ((. (require "allbinary_java") "to_string") item)) self "processSticky")
  (self:setSelectedStickyItem item)
  (self:setSelectedStickyItemIndex index)
  (self:setStickyItemSelected true)
  (set self.stickyAssociatedRtsLayer_pWaypointRTSFormInput associatedRtsLayer)
  (: (self:getHashtable) "put" Layer.ID associatedRtsLayer)
  (values))
(do
  (java_overload WaypointRTSFormInput "processStickyGameSpecific" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "CollidableDestroyableDamageableLayer"))) (or (= java_a2 nil) (java_is java_a2 "RTSPlayerLayerInterface"))) (or (= java_a3 nil) (java_is java_a3 "AllBinaryLayerManager"))) (or (= java_a4 nil) (java_is java_a4 "ABCustomItem"))) (= (type java_a5) "number"))) "ClassOrInterfaceType:CollidableDestroyableDamageableLayer,ClassOrInterfaceType:RTSPlayerLayerInterface,ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:ABCustomItem,INT:"))
(fn WaypointRTSFormInput.attemptBuild [self rtsPlayerLayerInterface layerManager layerInterface itemIndex]
  (var jf_ret_50 false)
  (var jf_val_50 nil)
  (self.logUtil:putF (.. "Layer: " ((. (require "allbinary_java") "to_string") layerInterface)) self "attemptBuild")
  (if (rawequal layerInterface nil)
    (do
      (self.logUtil:put "Layer was null" self "attemptBuild" ((. (require "java.lang.Exception") "new")))
      false)
    (do
      (var geographicMapCellPositionArea layerInterface.geographicMapCellPositionAreaBase)
      (var list_jf (geographicMapCellPositionArea:getOccupyingGeographicMapCellPositionList))
      (if (or (: (DropCellPositionHistory.getInstance) "anyCellPositionWithDrop" list_jf) (: (WaypointCellPositionHistory.getInstance) "anyCellPositionWithDrop" list_jf))
        (do
          (rtsPlayerLayerInterface:add (ErrorSound.getInstance))
          (if (not (pick-values 1 (rtsPlayerLayerInterface:implmentsArtificialIntelligenceCompositeInterface)))
            (do
              (: (GameNotificationEventHandler.getInstance) "fireEvent" self.buildingCollisionGameNotificationEvent)))
          false)
        (do
          (var geographicMapCompositeInterface layerManager)
          (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
          (var raceTrackGeographicMapCellTypeFactory (geographicMapInterface:getGeographicMapCellTypeFactory))
          (var geographicMapCellType nil)
          (do
            (var index (list_jf:size))
            (while (and (not jf_ret_50) (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0))
              (set geographicMapCellType (geographicMapInterface:getCellTypeAt (list_jf:get index)))
              (if (raceTrackGeographicMapCellTypeFactory:isPath geographicMapCellType)
                (do
                  (rtsPlayerLayerInterface:add (ErrorSound.getInstance))
                  (if (not (pick-values 1 (rtsPlayerLayerInterface:implmentsArtificialIntelligenceCompositeInterface)))
                    (do
                      (: (GameNotificationEventHandler.getInstance) "fireEvent" self.roadCollisionGameNotificationEvent)))
                  (set jf_ret_50 true) (set jf_val_50 false)))))
          (if jf_ret_50 jf_val_50
            (do
            (var cost (layerInterface:getCost))
            (var capital (rtsPlayerLayerInterface:getCapital))
            (var stringBuffer (StringMaker.new))
            (stringBuffer:append "Trying to Build: ")
            (stringBuffer:append (layerInterface:getName))
            (stringBuffer:append " for: $")
            (stringBuffer:appendint cost)
            (stringBuffer:append " with ")
            (stringBuffer:appendint (capital:getTotalMoney))
            (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "attemptBuild")
            (if (<= cost (capital:getTotalMoney))
              (do
                (layerInterface:construct rtsPlayerLayerInterface)
                (tset self.newUnconstructedRTSLayerInterfaceArray (+ itemIndex 1) (CollidableDestroyableDamageableLayer.getNullInstance))
                (capital:removeMoney cost)
                (: (WaypointCellPositionHistory.getInstance) "addList" list_jf layerInterface)
                (var geographicMapCellPosition (geographicMapInterface:getCellPositionAtXY (layerInterface:getXP) (layerInterface:getYP)))
                (var waypointLayer layerInterface)
                (self:addWayPoint waypointLayer)
                (var rtsPlayerGameInput (rtsPlayerLayerInterface:getPlayerGameInput))
                (rtsPlayerGameInput:setSelectedRTSLayer layerInterface geographicMapCellPosition)
                (var advancedRTSPlayerLayerInterface rtsPlayerLayerInterface)
                (: (advancedRTSPlayerLayerInterface:getAdvancedPlayerOwnedRTSLayers) "addWaypoint" layerInterface)
                (layerManager:append layerInterface)
                (var waypointAvancedRTSGameLayer waypointLayer)
                (rtsPlayerLayerInterface:add (: (: (waypointAvancedRTSGameLayer:getWaypointBehavior) "getWaypoint") "getSound"))
                (if (not (pick-values 1 (rtsPlayerLayerInterface:implmentsArtificialIntelligenceCompositeInterface)))
                  (do
                    (: (GameNotificationEventHandler.getInstance) "fireEvent" self.newWaypointGameNotificationEvent)))
                true)
              (do
                (rtsPlayerLayerInterface:add (ErrorSound.getInstance))
                (if (not (pick-values 1 (rtsPlayerLayerInterface:implmentsArtificialIntelligenceCompositeInterface)))
                  (do
                    (: (GameNotificationEventHandler.getInstance) "fireEvent" self.noMoneyGameNotificationEvent)))
                false)))))))))
(do
  (java_overload WaypointRTSFormInput "attemptBuild" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "RTSPlayerLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "AllBinaryLayerManager"))) (or (= java_a3 nil) (java_is java_a3 "RTSLayer"))) (= (type java_a4) "number"))) "ClassOrInterfaceType:RTSPlayerLayerInterface,ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:RTSLayer,INT:"))
(fn WaypointRTSFormInput.addWayPoint [self layerInterface]
  (var stickyAssociatedAdvandedRtsLayer self.stickyAssociatedRtsLayer_pWaypointRTSFormInput)
  (var list_jf (: (stickyAssociatedAdvandedRtsLayer:getWaypointBehavior) "getOwnedWaypointList"))
  (: (RTSLayerUtil.getInstance) "destroyAndClear" list_jf)
  (list_jf:add layerInterface)
  (if self.isPrimaryWaypointCreator_pWaypointRTSFormInput
    (do
      (: (PrimaryWaypointHelper.getInstance) "setWaypointLayer" layerInterface)))
  (self.WAYPOINT_EVENT_pWaypointRTSFormInput:setRtsLayer layerInterface)
  (: (WaypointEventHandlerFactory.getInstance (. (layerInterface:getGroupInterface) 1)) "fireEvent" self.WAYPOINT_EVENT_pWaypointRTSFormInput)
  (values))
(do
  (java_overload WaypointRTSFormInput "addWayPoint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "WaypointLayer")))) "ClassOrInterfaceType:WaypointLayer"))
WaypointRTSFormInput

