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
;; package org.allbinary.media.graphics.geography.map.racetrack
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var BaseRaceTrackGeographicMap {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap" BaseRaceTrackGeographicMap)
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
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AllBinaryTiledLayer (java_lazy "org.allbinary.game.layer.AllBinaryTiledLayer"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var BasicGeographicMap (require "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPositionBaseFactory (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory"))
(var GeographicMapCellPositionFactoryInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface"))
(var GeographicMapCellTypeFactory (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellType"))
(var RaceTrackGeographicMapInterface (require "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapInterface"))
(var RaceTrackData (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData"))
(var RaceTrackInfo (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo"))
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
  (var jf_ret_22 false)
  (var jf_val_22 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_22) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_22 true) (set jf_val_22 method)))
    (when (not jf_ret_22)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_22 true) (set jf_val_22 method)))
      (when (not jf_ret_22)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_22 jf_val_22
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
(set BaseRaceTrackGeographicMap.__index BaseRaceTrackGeographicMap)
(set BaseRaceTrackGeographicMap.className "BaseRaceTrackGeographicMap")
(set BaseRaceTrackGeographicMap.javaClassName "org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap")
(setmetatable BaseRaceTrackGeographicMap {"__index" BasicGeographicMap})
(set BaseRaceTrackGeographicMap.java_implements " RaceTrackGeographicMapInterface ")
(do
  (set BaseRaceTrackGeographicMap.java_interfaces (fn []
      [RaceTrackGeographicMapInterface])))
(fn BaseRaceTrackGeographicMap._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.raceTrackInfo nil)
    (do
      (set self.raceTrackInfo nil)))
  (if (= self.raceTrackData nil)
    (do
      (set self.raceTrackData nil)))
  (if (= self.miniGeographicMap nil)
    (do
      (set self.miniGeographicMap nil))))
(fn BaseRaceTrackGeographicMap._jinit [self raceTrackInfo raceTrackData tiledLayer miniGeographicMap geographicMapCellPositionFactoryInterface geographicMapCellPositionBaseFactory geographicMapCellTypeFactory]
  (java_super_init BasicGeographicMap self (raceTrackInfo:getId) (raceTrackInfo:getName) (raceTrackData:getCellTypeIdToGeographicMapCellTypeArray) tiledLayer (raceTrackInfo:getForegroundBasicColor) (raceTrackInfo:getBackgroundBasicColor) geographicMapCellPositionFactoryInterface geographicMapCellPositionBaseFactory geographicMapCellTypeFactory)
  (BaseRaceTrackGeographicMap._init_fields self)
  (set self.raceTrackInfo raceTrackInfo)
  (set self.raceTrackData raceTrackData)
  (set self.miniGeographicMap miniGeographicMap)
  (var miniTiledLayer (self.miniGeographicMap:getAllBinaryTiledLayer))
  (if (not (rawequal (miniTiledLayer:getColumns) (: (self:getGeographicMapCellPositionFactory) "getColumns")))
    (do
      (var error (tostring (: (: (: (: (StringMaker.new) "append" "RaceTrackMap has incorrect Mini Map columns: ") "appendint" (java_int (miniTiledLayer:getColumns))) "append" " != ") "appendint" (java_int (: (self:getGeographicMapCellPositionFactory) "getColumns")))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:putF commonStrings.EXCEPTION self commonStrings.CONSTRUCTOR)
      (error ((. (require "java.lang.Exception") "new") error) 0)))
  (if (not (rawequal (miniTiledLayer:getRows) (: (self:getGeographicMapCellPositionFactory) "getRows")))
    (do
      (var error "RaceTrackMap has incorrect Mini Map rows")
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:putF commonStrings.EXCEPTION self commonStrings.CONSTRUCTOR)
      (error ((. (require "java.lang.Exception") "new") error) 0)))
  self)
(fn BaseRaceTrackGeographicMap.new [...]
  (var self (setmetatable {} BaseRaceTrackGeographicMap))
  (BaseRaceTrackGeographicMap._jinit self ...)
  self)
(fn BaseRaceTrackGeographicMap.getRaceTrackInfo [self]
  self.raceTrackInfo)
(java_overload BaseRaceTrackGeographicMap "getRaceTrackInfo" 0)
(fn BaseRaceTrackGeographicMap.setRaceTrackInfo [self aRaceTrackInfo]
  (set self.raceTrackInfo aRaceTrackInfo))
(do
  (java_overload BaseRaceTrackGeographicMap "setRaceTrackInfo" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RaceTrackInfo"))))))
(fn BaseRaceTrackGeographicMap.setMiniBasicGeographicMap [self miniBasicGeographicMap]
  (set self.miniGeographicMap miniBasicGeographicMap))
(do
  (java_overload BaseRaceTrackGeographicMap "setMiniBasicGeographicMap" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicGeographicMap"))))))
(fn BaseRaceTrackGeographicMap.getMiniBasicGeographicMap [self]
  self.miniGeographicMap)
(java_overload BaseRaceTrackGeographicMap "getMiniBasicGeographicMap" 0)
(fn BaseRaceTrackGeographicMap.getRaceTrackData [self]
  self.raceTrackData)
(java_overload BaseRaceTrackGeographicMap "getRaceTrackData" 0)
(fn BaseRaceTrackGeographicMap.setRaceTrackData [self raceTrackData]
  (set self.raceTrackData raceTrackData))
(do
  (java_overload BaseRaceTrackGeographicMap "setRaceTrackData" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RaceTrackData"))))))
(fn BaseRaceTrackGeographicMap.getId [self]
  ((java_super BasicGeographicMap "getId" 0) self))
(java_overload BaseRaceTrackGeographicMap "getId" 0)
(fn BaseRaceTrackGeographicMap.getName [self]
  ((java_super BasicGeographicMap "getName" 0) self))
(java_overload BaseRaceTrackGeographicMap "getName" 0)
(fn BaseRaceTrackGeographicMap.reset [self]
  ((java_super BasicGeographicMap "reset" 0) self)
  (values))
(java_overload BaseRaceTrackGeographicMap "reset" 0)
(fn BaseRaceTrackGeographicMap.getAllBinaryTiledLayer [self]
  ((java_super BasicGeographicMap "getAllBinaryTiledLayer" 0) self))
(java_overload BaseRaceTrackGeographicMap "getAllBinaryTiledLayer" 0)
(fn BaseRaceTrackGeographicMap.getCellTypeFromMapCellTypeInt [self cellTypeId]
  ((java_super BasicGeographicMap "getCellTypeFromMapCellTypeInt" 1) self cellTypeId))
(do
  (java_overload BaseRaceTrackGeographicMap "getCellTypeFromMapCellTypeInt" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn BaseRaceTrackGeographicMap.getCellTypeAt [self cellPosition]
  ((java_super BasicGeographicMap "getCellTypeAt" 1) self cellPosition))
(do
  (java_overload BaseRaceTrackGeographicMap "getCellTypeAt" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPosition"))))))
(fn BaseRaceTrackGeographicMap.getForegroundBasicColor [self]
  ((java_super BasicGeographicMap "getForegroundBasicColor" 0) self))
(java_overload BaseRaceTrackGeographicMap "getForegroundBasicColor" 0)
(fn BaseRaceTrackGeographicMap.getBackgroundBasicColor [self]
  ((java_super BasicGeographicMap "getBackgroundBasicColor" 0) self))
(java_overload BaseRaceTrackGeographicMap "getBackgroundBasicColor" 0)
BaseRaceTrackGeographicMap

