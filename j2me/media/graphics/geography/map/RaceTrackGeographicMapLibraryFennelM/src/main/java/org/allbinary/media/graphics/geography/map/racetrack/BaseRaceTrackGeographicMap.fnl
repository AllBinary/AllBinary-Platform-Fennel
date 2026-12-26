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
  (if (= self.raceTrackInfo_pBaseRaceTrackGeographicMap nil)
    (do
      (set self.raceTrackInfo_pBaseRaceTrackGeographicMap nil)))
  (if (= self.raceTrackData_pBaseRaceTrackGeographicMap nil)
    (do
      (set self.raceTrackData_pBaseRaceTrackGeographicMap nil)))
  (if (= self.miniGeographicMap_pBaseRaceTrackGeographicMap nil)
    (do
      (set self.miniGeographicMap_pBaseRaceTrackGeographicMap nil))))
(fn BaseRaceTrackGeographicMap._jinit [self raceTrackInfo raceTrackData tiledLayer miniGeographicMap geographicMapCellPositionFactoryInterface geographicMapCellPositionBaseFactory geographicMapCellTypeFactory]
  (java_super_init BasicGeographicMap self (raceTrackInfo:getId) (raceTrackInfo:getName) (raceTrackData:getCellTypeIdToGeographicMapCellTypeArray) tiledLayer (raceTrackInfo:getForegroundBasicColor) (raceTrackInfo:getBackgroundBasicColor) geographicMapCellPositionFactoryInterface geographicMapCellPositionBaseFactory geographicMapCellTypeFactory)
  (BaseRaceTrackGeographicMap._init_fields self)
  (set self.raceTrackInfo_pBaseRaceTrackGeographicMap raceTrackInfo)
  (set self.raceTrackData_pBaseRaceTrackGeographicMap raceTrackData)
  (set self.miniGeographicMap_pBaseRaceTrackGeographicMap miniGeographicMap)
  (var miniTiledLayer (self.miniGeographicMap_pBaseRaceTrackGeographicMap:getAllBinaryTiledLayer))
  (if (not (rawequal (miniTiledLayer:getColumns) (: (self:getGeographicMapCellPositionFactory) "getColumns")))
    (do
      (var error ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" "RaceTrackMap has incorrect Mini Map columns: ") "appendint" (miniTiledLayer:getColumns)) "append" " != ") "appendint" (: (self:getGeographicMapCellPositionFactory) "getColumns"))))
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
  self.raceTrackInfo_pBaseRaceTrackGeographicMap)
(java_overload BaseRaceTrackGeographicMap "getRaceTrackInfo" 0 nil "")
(fn BaseRaceTrackGeographicMap.setRaceTrackInfo [self aRaceTrackInfo]
  (set self.raceTrackInfo_pBaseRaceTrackGeographicMap aRaceTrackInfo))
(do
  (java_overload BaseRaceTrackGeographicMap "setRaceTrackInfo" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RaceTrackInfo")))) "ClassOrInterfaceType:RaceTrackInfo"))
(fn BaseRaceTrackGeographicMap.setMiniBasicGeographicMap [self miniBasicGeographicMap]
  (set self.miniGeographicMap_pBaseRaceTrackGeographicMap miniBasicGeographicMap))
(do
  (java_overload BaseRaceTrackGeographicMap "setMiniBasicGeographicMap" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicGeographicMap")))) "ClassOrInterfaceType:BasicGeographicMap"))
(fn BaseRaceTrackGeographicMap.getMiniBasicGeographicMap [self]
  self.miniGeographicMap_pBaseRaceTrackGeographicMap)
(java_overload BaseRaceTrackGeographicMap "getMiniBasicGeographicMap" 0 nil "")
(fn BaseRaceTrackGeographicMap.getRaceTrackData [self]
  self.raceTrackData_pBaseRaceTrackGeographicMap)
(java_overload BaseRaceTrackGeographicMap "getRaceTrackData" 0 nil "")
(fn BaseRaceTrackGeographicMap.setRaceTrackData [self raceTrackData]
  (set self.raceTrackData_pBaseRaceTrackGeographicMap raceTrackData))
(do
  (java_overload BaseRaceTrackGeographicMap "setRaceTrackData" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RaceTrackData")))) "ClassOrInterfaceType:RaceTrackData"))
(fn BaseRaceTrackGeographicMap.getId [self]
  ((java_super BasicGeographicMap "getId" 0) self))
(java_overload BaseRaceTrackGeographicMap "getId" 0 nil "")
(fn BaseRaceTrackGeographicMap.getName [self]
  ((java_super BasicGeographicMap "getName" 0) self))
(java_overload BaseRaceTrackGeographicMap "getName" 0 nil "")
(fn BaseRaceTrackGeographicMap.reset [self]
  ((java_super BasicGeographicMap "reset" 0) self)
  (values))
(java_overload BaseRaceTrackGeographicMap "reset" 0 nil "")
(fn BaseRaceTrackGeographicMap.getAllBinaryTiledLayer [self]
  ((java_super BasicGeographicMap "getAllBinaryTiledLayer" 0) self))
(java_overload BaseRaceTrackGeographicMap "getAllBinaryTiledLayer" 0 nil "")
(fn BaseRaceTrackGeographicMap.getCellTypeFromMapCellTypeInt [self cellTypeId]
  ((java_super BasicGeographicMap "getCellTypeFromMapCellTypeInt" 1) self cellTypeId))
(do
  (java_overload BaseRaceTrackGeographicMap "getCellTypeFromMapCellTypeInt" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn BaseRaceTrackGeographicMap.getCellTypeAt [self cellPosition]
  ((java_super BasicGeographicMap "getCellTypeAt" 1) self cellPosition))
(do
  (java_overload BaseRaceTrackGeographicMap "getCellTypeAt" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPosition")))) "ClassOrInterfaceType:GeographicMapCellPosition"))
(fn BaseRaceTrackGeographicMap.getForegroundBasicColor [self]
  ((java_super BasicGeographicMap "getForegroundBasicColor" 0) self))
(java_overload BaseRaceTrackGeographicMap "getForegroundBasicColor" 0 nil "")
(fn BaseRaceTrackGeographicMap.getBackgroundBasicColor [self]
  ((java_super BasicGeographicMap "getBackgroundBasicColor" 0) self))
(java_overload BaseRaceTrackGeographicMap "getBackgroundBasicColor" 0 nil "")
BaseRaceTrackGeographicMap

