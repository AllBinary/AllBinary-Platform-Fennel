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
(var AdvancedPlayerOwnedRTSLayers {})
(tset package.loaded "org.allbinary.game.layer.AdvancedPlayerOwnedRTSLayers" AdvancedPlayerOwnedRTSLayers)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var PlayerOwnedRTSLayers (require "org.allbinary.game.layer.PlayerOwnedRTSLayers"))
(var AllBinaryGameLayer (java_lazy "org.allbinary.game.layer.AllBinaryGameLayer"))
(var RTSLayer (java_lazy "org.allbinary.game.layer.RTSLayer"))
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
(set AdvancedPlayerOwnedRTSLayers.__index AdvancedPlayerOwnedRTSLayers)
(set AdvancedPlayerOwnedRTSLayers.className "AdvancedPlayerOwnedRTSLayers")
(set AdvancedPlayerOwnedRTSLayers.javaClassName "org.allbinary.game.layer.AdvancedPlayerOwnedRTSLayers")
(setmetatable AdvancedPlayerOwnedRTSLayers {"__index" PlayerOwnedRTSLayers})
(fn AdvancedPlayerOwnedRTSLayers._init_fields [self]
  (set self.unitsList (BasicArrayListD.new))
  (set self.waypointsList (BasicArrayListD.new))
  (set self.buildingList (BasicArrayListD.new))
  (set self.baseList (BasicArrayListD.new))
  (set self.garrisonList (BasicArrayListD.new))
  (set self.houseList (BasicArrayListD.new))
  (set self.labList (BasicArrayListD.new))
  (set self.factoryList (BasicArrayListD.new)))
(fn AdvancedPlayerOwnedRTSLayers._jinit [self]
  (java_super_init PlayerOwnedRTSLayers self)
  (AdvancedPlayerOwnedRTSLayers._init_fields self)
  self)
(fn AdvancedPlayerOwnedRTSLayers.new []
  (AdvancedPlayerOwnedRTSLayers._jinit (setmetatable {} AdvancedPlayerOwnedRTSLayers)))
(fn AdvancedPlayerOwnedRTSLayers.addUnit [self rtsLayer]
  (self.unitsList:add rtsLayer)
  (self.rtsLayerList:add rtsLayer)
  (values))
(do
  (java_overload AdvancedPlayerOwnedRTSLayers "addUnit" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RTSLayer"))))))
(fn AdvancedPlayerOwnedRTSLayers.addWaypoint [self rtsLayer]
  (self.waypointsList:add rtsLayer)
  (self.rtsLayerList:add rtsLayer)
  (values))
(do
  (java_overload AdvancedPlayerOwnedRTSLayers "addWaypoint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RTSLayer"))))))
(fn AdvancedPlayerOwnedRTSLayers.addBase [self rtsLayer]
  (self.baseList:add rtsLayer)
  (self.buildingList:add rtsLayer)
  (self.rtsLayerList:add rtsLayer)
  (values))
(do
  (java_overload AdvancedPlayerOwnedRTSLayers "addBase" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RTSLayer"))))))
(fn AdvancedPlayerOwnedRTSLayers.addGarrison [self rtsLayer]
  (self.garrisonList:add rtsLayer)
  (self.buildingList:add rtsLayer)
  (self.rtsLayerList:add rtsLayer)
  (values))
(do
  (java_overload AdvancedPlayerOwnedRTSLayers "addGarrison" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RTSLayer"))))))
(fn AdvancedPlayerOwnedRTSLayers.addHouse [self rtsLayer]
  (self.houseList:add rtsLayer)
  (self.buildingList:add rtsLayer)
  (self.rtsLayerList:add rtsLayer)
  (values))
(do
  (java_overload AdvancedPlayerOwnedRTSLayers "addHouse" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RTSLayer"))))))
(fn AdvancedPlayerOwnedRTSLayers.addLab [self rtsLayer]
  (self.labList:add rtsLayer)
  (self.buildingList:add rtsLayer)
  (self.rtsLayerList:add rtsLayer)
  (values))
(do
  (java_overload AdvancedPlayerOwnedRTSLayers "addLab" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RTSLayer"))))))
(fn AdvancedPlayerOwnedRTSLayers.addFactory [self rtsLayer]
  (self.factoryList:add rtsLayer)
  (self.buildingList:add rtsLayer)
  (self.rtsLayerList:add rtsLayer)
  (values))
(do
  (java_overload AdvancedPlayerOwnedRTSLayers "addFactory" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RTSLayer"))))))
(fn AdvancedPlayerOwnedRTSLayers.removeUnit [self gameLayer]
  (self.unitsList:remove gameLayer)
  (self.rtsLayerList:remove gameLayer)
  (values))
(do
  (java_overload AdvancedPlayerOwnedRTSLayers "removeUnit" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameLayer"))))))
(fn AdvancedPlayerOwnedRTSLayers.removeWaypoint [self gameLayer]
  (self.waypointsList:remove gameLayer)
  (self.rtsLayerList:remove gameLayer)
  (values))
(do
  (java_overload AdvancedPlayerOwnedRTSLayers "removeWaypoint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameLayer"))))))
(fn AdvancedPlayerOwnedRTSLayers.getUnitsList [self]
  self.unitsList)
(java_overload AdvancedPlayerOwnedRTSLayers "getUnitsList" 0)
(fn AdvancedPlayerOwnedRTSLayers.getWaypointsList [self]
  self.waypointsList)
(java_overload AdvancedPlayerOwnedRTSLayers "getWaypointsList" 0)
(fn AdvancedPlayerOwnedRTSLayers.getBaseList [self]
  self.baseList)
(java_overload AdvancedPlayerOwnedRTSLayers "getBaseList" 0)
(fn AdvancedPlayerOwnedRTSLayers.getGarrisonList [self]
  self.garrisonList)
(java_overload AdvancedPlayerOwnedRTSLayers "getGarrisonList" 0)
(fn AdvancedPlayerOwnedRTSLayers.getHouseList [self]
  self.houseList)
(java_overload AdvancedPlayerOwnedRTSLayers "getHouseList" 0)
(fn AdvancedPlayerOwnedRTSLayers.getLabList [self]
  self.labList)
(java_overload AdvancedPlayerOwnedRTSLayers "getLabList" 0)
(fn AdvancedPlayerOwnedRTSLayers.getFactoryList [self]
  self.factoryList)
(java_overload AdvancedPlayerOwnedRTSLayers "getFactoryList" 0)
(fn AdvancedPlayerOwnedRTSLayers.getTotalBuildings [self]
  (+ (+ (+ (+ (self.baseList:size) (self.garrisonList:size)) (self.houseList:size)) (self.labList:size)) (self.factoryList:size)))
(java_overload AdvancedPlayerOwnedRTSLayers "getTotalBuildings" 0)
(fn AdvancedPlayerOwnedRTSLayers.removeBuilding [self layerInterface]
  (self.buildingList:add layerInterface)
  (if (: (self:getBaseList) "remove" layerInterface)
    (do
      (self.rtsLayerList:remove layerInterface)) (: (self:getFactoryList) "remove" layerInterface)
    (do
      (self.rtsLayerList:remove layerInterface)) (: (self:getGarrisonList) "remove" layerInterface)
    (do
      (self.rtsLayerList:remove layerInterface)) (: (self:getLabList) "remove" layerInterface)
    (do
      (self.rtsLayerList:remove layerInterface)) (: (self:getHouseList) "remove" layerInterface)
    (do
      (self.rtsLayerList:remove layerInterface))))
(do
  (java_overload AdvancedPlayerOwnedRTSLayers "removeBuilding" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameLayer"))))))
(fn AdvancedPlayerOwnedRTSLayers.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (tostring PlayerOwnedRTSLayers))
  (stringBuffer:append " Bases: ")
  (stringBuffer:appendint (: (self:getBaseList) "size"))
  (stringBuffer:append " Factory: ")
  (stringBuffer:appendint (: (self:getFactoryList) "size"))
  (stringBuffer:append " Garrison: ")
  (stringBuffer:appendint (: (self:getGarrisonList) "size"))
  (stringBuffer:append " Labs: ")
  (stringBuffer:appendint (: (self:getLabList) "size"))
  (stringBuffer:append " Houses: ")
  (stringBuffer:appendint (: (self:getHouseList) "size"))
  (stringBuffer:append " Waypoints: ")
  (stringBuffer:appendint (: (self:getWaypointsList) "size"))
  (stringBuffer:append " Units: ")
  (stringBuffer:appendint (: (self:getUnitsList) "size"))
  (tostring stringBuffer))
(java_overload AdvancedPlayerOwnedRTSLayers "toString" 0)
(do
  (set AdvancedPlayerOwnedRTSLayers.__tostring (fn [self]
      (self:toString))))
(fn AdvancedPlayerOwnedRTSLayers.getBuildingList [self]
  self.buildingList)
(java_overload AdvancedPlayerOwnedRTSLayers "getBuildingList" 0)
AdvancedPlayerOwnedRTSLayers

