;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2002 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;; Generated Code Do Not Modify
;; package org.allbinary.game.input.form
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var UnitRTSFormInput {})
(tset package.loaded "org.allbinary.game.input.form.UnitRTSFormInput" UnitRTSFormInput)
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
(var ABCustomItem (java_lazy "org.allbinary.graphics.form.item.ABCustomItem"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AdvancedPlayerOwnedRTSLayers (java_lazy "org.allbinary.game.layer.AdvancedPlayerOwnedRTSLayers"))
(var AdvancedRTSGameLayer (java_lazy "org.allbinary.game.layer.AdvancedRTSGameLayer"))
(var AdvancedRTSPlayerLayerInterface (java_lazy "org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface"))
(var RTSGameStrings (java_lazy "org.allbinary.game.layer.RTSGameStrings"))
(var RTSLayer (java_lazy "org.allbinary.game.layer.RTSLayer"))
(var RTSPlayerLayerInterface (java_lazy "org.allbinary.game.layer.RTSPlayerLayerInterface"))
(var Capital (java_lazy "org.allbinary.game.layer.capital.Capital"))
(var UnitLayer (java_lazy "org.allbinary.game.layer.unit.UnitLayer"))
(var WorkWaypoint (java_lazy "org.allbinary.game.layer.waypoint.WorkWaypoint"))
(var BuildingSound (java_lazy "org.allbinary.media.audio.BuildingSound"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
(var Group (java_lazy "org.allbinary.game.identification.Group"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var GeographicMapCellPositionAreaBase (java_lazy "org.allbinary.game.layer.GeographicMapCellPositionAreaBase"))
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
(var GeographicMapCompositeInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface"))
(var RTSFormInput (require "org.allbinary.game.input.form.RTSFormInput"))
(var AssignWaypointsUtil (java_lazy "org.allbinary.game.input.form.AssignWaypointsUtil"))
(var PlayersSingletonFactory (java_lazy "org.allbinary.game.input.form.PlayersSingletonFactory"))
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
(set UnitRTSFormInput.__index UnitRTSFormInput)
(set UnitRTSFormInput.className "UnitRTSFormInput")
(set UnitRTSFormInput.javaClassName "org.allbinary.game.input.form.UnitRTSFormInput")
(setmetatable UnitRTSFormInput {"__index" RTSFormInput})
(fn UnitRTSFormInput._init_fields [self]
  (if (= self.noMoneyGameNotificationEvent nil)
    (do
      (set self.noMoneyGameNotificationEvent nil)))
  (if (= self.newUnitGameNotificationEvent nil)
    (do
      (set self.newUnitGameNotificationEvent nil))))
(fn UnitRTSFormInput._jinit [self groupInterface]
  (java_super_init RTSFormInput self groupInterface)
  (UnitRTSFormInput._init_fields self)
  (var smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
  (var basicColorFactory (BasicColorFactory.getInstance))
  (set self.noMoneyGameNotificationEvent (GameNotificationEvent.new self (. (RTSGameStrings.getInstance) "NO_MONEY") (smallIntegerSingletonFactory:getAt 2) basicColorFactory.WHITE (. (BooleanFactory.getInstance) "FALSE")))
  (set self.newUnitGameNotificationEvent (GameNotificationEvent.new self (. (RTSGameStrings.getInstance) "NEW_UNIT") (smallIntegerSingletonFactory:getAt 2) basicColorFactory.WHITE (. (BooleanFactory.getInstance) "FALSE")))
  (: (self:getHashtable) "put" WorkWaypoint.ID (smallIntegerSingletonFactory:getAt 50))
  self)
(fn UnitRTSFormInput.new [...]
  (var self (setmetatable {} UnitRTSFormInput))
  (UnitRTSFormInput._jinit self ...)
  self)
(fn UnitRTSFormInput.setAllBinaryGameLayerManager [self allBinaryGameLayerManager]
  ((java_super RTSFormInput "setAllBinaryGameLayerManager" 1) self allBinaryGameLayerManager)
  (var geographicMapCompositeInterface allBinaryGameLayerManager)
  (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
  (self.noMoneyGameNotificationEvent:setBasicColorP (geographicMapInterface:getForegroundBasicColor))
  (self.newUnitGameNotificationEvent:setBasicColorP (geographicMapInterface:getForegroundBasicColor))
  (values))
(do
  (java_overload UnitRTSFormInput "setAllBinaryGameLayerManager" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameLayerManager"))))))
(fn UnitRTSFormInput.processGameSpecific [self associatedRtsLayer rtsPlayerLayerInterface layerManager item itemIndex]
  ((java_super RTSFormInput "process" 1) self layerManager)
  (var associatedRtsLayer2 associatedRtsLayer)
  (var geographicMapCellPositionArea associatedRtsLayer2.geographicMapCellPositionAreaBase)
  (var geographicMapCellPosition (geographicMapCellPositionArea:getNextSurroundingGeographicMapCellPosition))
  (: (self:getHashtable) "put" Layer.ID associatedRtsLayer)
  (: (self:getHashtable) "put" UnitRTSFormInput.DECAL_ID (: rtsPlayerLayerInterface "getDecalBasicColor"))
  (if (rawequal (. self.newUnconstructedRTSLayerInterfaceArray (+ itemIndex 1)) (CollidableDestroyableDamageableLayer.getNullInstance))
    (do
      (tset self.newUnconstructedRTSLayerInterfaceArray (+ itemIndex 1) (self:getInstance layerManager item geographicMapCellPosition)))
    (do
      (var selectedCellPoint (geographicMapCellPosition:getPoint))
      (var positionedLayer (. self.newUnconstructedRTSLayerInterfaceArray (+ itemIndex 1)))
      (positionedLayer:setPosition (selectedCellPoint:getX) (selectedCellPoint:getY) (positionedLayer:getZP))
      (var geographicMapCompositeInterface positionedLayer.allBinaryGameLayerManagerP)
      (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
      (positionedLayer.geographicMapCellPositionAreaBase:update geographicMapInterface)))
  (var cellPoint (geographicMapCellPosition:getMidPoint))
  (var rtsLayer (. self.newUnconstructedRTSLayerInterfaceArray (+ itemIndex 1)))
  (rtsLayer:setPosition (- (cellPoint:getX) (rtsLayer:getHalfWidth)) (- (cellPoint:getY) (rtsLayer:getHalfHeight)) (rtsLayer:getZP))
  (self:attemptBuild associatedRtsLayer2 rtsPlayerLayerInterface layerManager rtsLayer itemIndex)
  (values))
(do
  (java_overload UnitRTSFormInput "processGameSpecific" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "CollidableDestroyableDamageableLayer"))) (or (= java_a2 nil) (java_is java_a2 "RTSPlayerLayerInterface"))) (or (= java_a3 nil) (java_is java_a3 "AllBinaryLayerManager"))) (or (= java_a4 nil) (java_is java_a4 "ABCustomItem"))) (= (type java_a5) "number")))))
(fn UnitRTSFormInput.attemptBuild [self associatedRtsLayer rtsPlayerLayerInterface layerManager layerInterface itemIndex]
  (var cost (layerInterface:getCost))
  (var capital (rtsPlayerLayerInterface:getCapital))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "Trying to Build: ")
  (stringBuffer:append (layerInterface:getName))
  (stringBuffer:append " for: $")
  (stringBuffer:appendint cost)
  (stringBuffer:append " with ")
  (stringBuffer:appendint (java_int (capital:getTotalMoney)))
  (self.logUtil:putF (tostring stringBuffer) self "attemptBuild")
  (if (<= cost (capital:getTotalMoney))
    (do
      (layerInterface:construct rtsPlayerLayerInterface)
      (tset self.newUnconstructedRTSLayerInterfaceArray (+ itemIndex 1) (CollidableDestroyableDamageableLayer.getNullInstance))
      (rtsPlayerLayerInterface:add (BuildingSound.getInstance))
      (capital:removeMoney cost)
      (: (AssignWaypointsUtil.getInstance) "set" layerInterface associatedRtsLayer)
      (layerManager:appendAt layerInterface PlayersSingletonFactory.total)
      (var advancedRTSPlayerLayerInterface rtsPlayerLayerInterface)
      (var advancedPlayerOwnedRTSLayers (advancedRTSPlayerLayerInterface:getAdvancedPlayerOwnedRTSLayers))
      (advancedPlayerOwnedRTSLayers:addUnit layerInterface)
      (if (not (pick-values 1 (rtsPlayerLayerInterface:implmentsArtificialIntelligenceCompositeInterface)))
        (do
          (: (GameNotificationEventHandler.getInstance) "fireEvent" self.newUnitGameNotificationEvent))))
    (do
      (rtsPlayerLayerInterface:add (ErrorSound.getInstance))
      (if (not (pick-values 1 (rtsPlayerLayerInterface:implmentsArtificialIntelligenceCompositeInterface)))
        (do
          (: (GameNotificationEventHandler.getInstance) "fireEvent" self.noMoneyGameNotificationEvent))))))
(do
  (java_overload UnitRTSFormInput "attemptBuild" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "RTSLayer"))) (or (= java_a2 nil) (java_is java_a2 "RTSPlayerLayerInterface"))) (or (= java_a3 nil) (java_is java_a3 "AllBinaryLayerManager"))) (or (= java_a4 nil) (java_is java_a4 "RTSLayer"))) (= (type java_a5) "number")))))
(set UnitRTSFormInput.DECAL_ID (: (SmallIntegerSingletonFactory.getInstance) "getAt" 23))
UnitRTSFormInput

