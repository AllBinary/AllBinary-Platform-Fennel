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
(var BuildingAdvancedRTSFormInput {})
(tset package.loaded "org.allbinary.game.input.form.BuildingAdvancedRTSFormInput" BuildingAdvancedRTSFormInput)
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
(var AdvancedPlayerOwnedRTSLayers (java_lazy "org.allbinary.game.layer.AdvancedPlayerOwnedRTSLayers"))
(var AdvancedRTSPlayerLayerInterface (java_lazy "org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface"))
(var RTSLayer (java_lazy "org.allbinary.game.layer.RTSLayer"))
(var RTSLayerEvent (java_lazy "org.allbinary.game.layer.RTSLayerEvent"))
(var RTSPlayerLayerInterface (java_lazy "org.allbinary.game.layer.RTSPlayerLayerInterface"))
(var BuildingEventHandler (java_lazy "org.allbinary.game.layer.building.event.BuildingEventHandler"))
(var LocalPlayerBuildingEventHandler (java_lazy "org.allbinary.game.layer.building.event.LocalPlayerBuildingEventHandler"))
(var WaypointCellPositionHistory (java_lazy "org.allbinary.game.layer.waypoint.WaypointCellPositionHistory"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
(var Group (java_lazy "org.allbinary.game.identification.Group"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var NullPathFindingLayer (java_lazy "org.allbinary.game.layer.NullPathFindingLayer"))
(var GameNotificationEvent (java_lazy "org.allbinary.game.layer.hud.event.GameNotificationEvent"))
(var GameNotificationEventHandler (java_lazy "org.allbinary.game.layer.hud.event.GameNotificationEventHandler"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var ErrorSound (java_lazy "org.allbinary.media.audio.ErrorSound"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCompositeInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface"))
(var DropCellPositionHistory (java_lazy "org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory"))
(var BuildingRTSFormInput (require "org.allbinary.game.input.form.BuildingRTSFormInput"))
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
(set BuildingAdvancedRTSFormInput.__index BuildingAdvancedRTSFormInput)
(set BuildingAdvancedRTSFormInput.className "BuildingAdvancedRTSFormInput")
(set BuildingAdvancedRTSFormInput.javaClassName "org.allbinary.game.input.form.BuildingAdvancedRTSFormInput")
(setmetatable BuildingAdvancedRTSFormInput {"__index" BuildingRTSFormInput})
(fn BuildingAdvancedRTSFormInput._init_fields [self]
  (if (= self.atLeastOneHouseGameNotificationEvent nil)
    (do
      (set self.atLeastOneHouseGameNotificationEvent nil)))
  (set self.BUILD_BUILDING_RTS_LAYER_EVENT (RTSLayerEvent.new NullPathFindingLayer.NULL_PATH_FINDING_LAYER)))
(fn BuildingAdvancedRTSFormInput._jinit [self groupInterface isUnitProducer]
  (java_super_init BuildingRTSFormInput self groupInterface isUnitProducer)
  (BuildingAdvancedRTSFormInput._init_fields self)
  (var basicColorFactory (BasicColorFactory.getInstance))
  (set self.atLeastOneHouseGameNotificationEvent (GameNotificationEvent.new self "Build At Least One House First" (: (SmallIntegerSingletonFactory.getInstance) "getAt" 2) basicColorFactory.WHITE (. (BooleanFactory.getInstance) "FALSE")))
  self)
(fn BuildingAdvancedRTSFormInput.new [...]
  (var self (setmetatable {} BuildingAdvancedRTSFormInput))
  (BuildingAdvancedRTSFormInput._jinit self ...)
  self)
(fn BuildingAdvancedRTSFormInput.setAllBinaryGameLayerManager [self allBinaryGameLayerManager]
  ((java_super BuildingRTSFormInput "setAllBinaryGameLayerManager" 1) self allBinaryGameLayerManager)
  (var geographicMapCompositeInterface allBinaryGameLayerManager)
  (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
  (self.atLeastOneHouseGameNotificationEvent:setBasicColorP (geographicMapInterface:getForegroundBasicColor))
  (values))
(do
  (java_overload BuildingAdvancedRTSFormInput "setAllBinaryGameLayerManager" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameLayerManager"))))))
(fn BuildingAdvancedRTSFormInput.isPositionBlocked [self]
  (if (or (: (DropCellPositionHistory.getInstance) "isCellPositionWithDrop" (self:getSelectedGeographicCellPosition)) (: (WaypointCellPositionHistory.getInstance) "isCellPositionWithDrop" (self:getSelectedGeographicCellPosition)))
    (do
      true)
    (do
      false)))
(java_overload BuildingAdvancedRTSFormInput "isPositionBlocked" 0)
(fn BuildingAdvancedRTSFormInput.isBuildAttemptValid [self rtsPlayerLayerInterface layerInterface]
  (var advancedRTSPlayerLayerInterface rtsPlayerLayerInterface)
  (var advancedPlayerOwnedRTSLayers (advancedRTSPlayerLayerInterface:getAdvancedPlayerOwnedRTSLayers))
  (var totalHouses (: (advancedPlayerOwnedRTSLayers:getHouseList) "size"))
  (if (and (< totalHouses 1) (< (: (layerInterface:getName) "indexOf" " House") 0))
    (do
      (rtsPlayerLayerInterface:add (ErrorSound.getInstance))
      (if (not (pick-values 1 (rtsPlayerLayerInterface:implmentsArtificialIntelligenceCompositeInterface)))
        (do
          (: (GameNotificationEventHandler.getInstance) "fireEvent" self.atLeastOneHouseGameNotificationEvent)))
      false)
    (do
      ((java_super BuildingRTSFormInput "isBuildAttemptValid" 2) self rtsPlayerLayerInterface layerInterface))))
(do
  (java_overload BuildingAdvancedRTSFormInput "isBuildAttemptValid" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "RTSPlayerLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "RTSLayer"))))))
(fn BuildingAdvancedRTSFormInput.add [self rtsPlayerLayerInterface layerManager layerInterface]
  (self.BUILD_BUILDING_RTS_LAYER_EVENT:setRtsLayer layerInterface)
  (: (BuildingEventHandler.getInstance) "fireEvent" self.BUILD_BUILDING_RTS_LAYER_EVENT)
  (if (: rtsPlayerLayerInterface "isLocalPlayer")
    (do
      (: (LocalPlayerBuildingEventHandler.getInstance) "fireEvent" self.BUILD_BUILDING_RTS_LAYER_EVENT)))
  ((java_super BuildingRTSFormInput "add" 3) self rtsPlayerLayerInterface layerManager layerInterface)
  (values))
(do
  (java_overload BuildingAdvancedRTSFormInput "add" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "RTSPlayerLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "AllBinaryLayerManager"))) (or (= java_a3 nil) (java_is java_a3 "RTSLayer"))))))
BuildingAdvancedRTSFormInput

