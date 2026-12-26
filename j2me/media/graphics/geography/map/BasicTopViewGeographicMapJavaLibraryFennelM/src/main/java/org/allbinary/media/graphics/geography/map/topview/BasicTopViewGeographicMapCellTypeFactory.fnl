;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
;; package org.allbinary.media.graphics.geography.map.topview
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var BasicTopViewGeographicMapCellTypeFactory {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellTypeFactory" BasicTopViewGeographicMapCellTypeFactory)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var GeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellType"))
(var GeographicMapCellTypeFactory (require "org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory"))
(var RaceTrackGeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var HashtableUtil (java_lazy "org.allbinary.util.HashtableUtil"))
(var BasicTopViewGeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellType"))
(var BasicTopViewGeographicMapStrings (java_lazy "org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapStrings"))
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
(set BasicTopViewGeographicMapCellTypeFactory.__index BasicTopViewGeographicMapCellTypeFactory)
(set BasicTopViewGeographicMapCellTypeFactory.className "BasicTopViewGeographicMapCellTypeFactory")
(set BasicTopViewGeographicMapCellTypeFactory.javaClassName "org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellTypeFactory")
(setmetatable BasicTopViewGeographicMapCellTypeFactory {"__index" GeographicMapCellTypeFactory})
(fn BasicTopViewGeographicMapCellTypeFactory._init_fields [self]
  (if (= self.BLOCK_CELL_TYPE nil)
    (do
      (set self.BLOCK_CELL_TYPE nil)))
  (if (= self.OFF_MAP_CELL_TYPE nil)
    (do
      (set self.OFF_MAP_CELL_TYPE nil)))
  (if (= self.FLOOR_CELL_TYPE nil)
    (do
      (set self.FLOOR_CELL_TYPE nil)))
  (if (= self.DOOR_CELL_TYPE nil)
    (do
      (set self.DOOR_CELL_TYPE nil)))
  (if (= self.STAIRS_UP_CELL_TYPE nil)
    (do
      (set self.STAIRS_UP_CELL_TYPE nil)))
  (if (= self.STAIRS_DOWN_CELL_TYPE nil)
    (do
      (set self.STAIRS_DOWN_CELL_TYPE nil)))
  (if (= self.OTHER_CELL_TYPE nil)
    (do
      (set self.OTHER_CELL_TYPE nil)))
  (if (= self.maxTileId_pBasicTopViewGeographicMapCellTypeFactory nil)
    (do
      (set self.maxTileId_pBasicTopViewGeographicMapCellTypeFactory 0))))
(fn BasicTopViewGeographicMapCellTypeFactory._jinit [self tileTypeToTileIdsMap maxTileId]
  (java_super_init GeographicMapCellTypeFactory self)
  (BasicTopViewGeographicMapCellTypeFactory._init_fields self)
  (var commonStrings (CommonStrings.getInstance))
  (self.logUtil:putF commonStrings.START self commonStrings.CONSTRUCTOR)
  (set self.maxTileId_pBasicTopViewGeographicMapCellTypeFactory maxTileId)
  (var basicTopViewGeographicMapStrings (BasicTopViewGeographicMapStrings.getInstance))
  (var geographicMapCellTypeFactory (GeographicMapCellTypeFactory.getInstance))
  (var geographicMapCellTypeArray (geographicMapCellTypeFactory:getGeographicMapCellTypeArray))
  (var type 0)
  (if (rawequal (. geographicMapCellTypeArray (+ type 1)) nil)
    (do
      (RaceTrackGeographicMapCellType.new (. (CommonStrings.getInstance) "UNKNOWN") type 999 0)))
  (var BLOCK_CELL_TYPE (BasicTopViewGeographicMapCellType.createType basicTopViewGeographicMapStrings.DEFAULT 1 1))
  (var OFF_MAP_CELL_TYPE BLOCK_CELL_TYPE)
  (var FLOOR_CELL_TYPE BLOCK_CELL_TYPE)
  (var DOOR_CELL_TYPE BLOCK_CELL_TYPE)
  (var STAIRS_UP_CELL_TYPE BLOCK_CELL_TYPE)
  (var STAIRS_DOWN_CELL_TYPE BLOCK_CELL_TYPE)
  (var OTHER_CELL_TYPE BLOCK_CELL_TYPE)
  (var keyArray (: (HashtableUtil.getInstance) "getKeysAsArray" tileTypeToTileIdsMap))
  (var size (or keyArray.n (length keyArray)))
  (var idsWithTypeList nil)
  (var key nil)
  (var basicPlatormGeographicMapCellType nil)
  (for [index 0 (- size 1)]
    (set key (. keyArray (+ index 1)))
    (set idsWithTypeList (tileTypeToTileIdsMap:get key))
    (if (= key basicTopViewGeographicMapStrings.WALL)
      (do
        (set basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType.new basicTopViewGeographicMapStrings.WALL idsWithTypeList 1000))
        (set BLOCK_CELL_TYPE basicPlatormGeographicMapCellType)) (= key basicTopViewGeographicMapStrings.OFF_MAP)
      (do
        (set basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType.new basicTopViewGeographicMapStrings.OFF_MAP idsWithTypeList 1001))
        (set OFF_MAP_CELL_TYPE basicPlatormGeographicMapCellType)) (= key basicTopViewGeographicMapStrings.FLOOR)
      (do
        (set basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType.new basicTopViewGeographicMapStrings.FLOOR idsWithTypeList 1))
        (set FLOOR_CELL_TYPE basicPlatormGeographicMapCellType)) (= key basicTopViewGeographicMapStrings.DOOR)
      (do
        (set basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType.new basicTopViewGeographicMapStrings.DOOR idsWithTypeList 1))
        (set DOOR_CELL_TYPE basicPlatormGeographicMapCellType)) (= key basicTopViewGeographicMapStrings.STAIRS_UP)
      (do
        (set basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType.new basicTopViewGeographicMapStrings.STAIRS_UP idsWithTypeList 1))
        (set STAIRS_UP_CELL_TYPE basicPlatormGeographicMapCellType)) (= key basicTopViewGeographicMapStrings.STAIRS_DOWN)
      (do
        (set basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType.new basicTopViewGeographicMapStrings.STAIRS_DOWN idsWithTypeList 1))
        (set STAIRS_DOWN_CELL_TYPE basicPlatormGeographicMapCellType)) (= key basicTopViewGeographicMapStrings.OTHER)
      (do
        (set basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType.new basicTopViewGeographicMapStrings.OTHER idsWithTypeList 1))
        (set OTHER_CELL_TYPE basicPlatormGeographicMapCellType))))
  (set self.BLOCK_CELL_TYPE BLOCK_CELL_TYPE)
  (set self.OFF_MAP_CELL_TYPE OFF_MAP_CELL_TYPE)
  (set self.FLOOR_CELL_TYPE FLOOR_CELL_TYPE)
  (set self.DOOR_CELL_TYPE DOOR_CELL_TYPE)
  (set self.STAIRS_UP_CELL_TYPE STAIRS_UP_CELL_TYPE)
  (set self.STAIRS_DOWN_CELL_TYPE STAIRS_DOWN_CELL_TYPE)
  (set self.OTHER_CELL_TYPE OTHER_CELL_TYPE)
  (set type (- (band (+ (- self.maxTileId_pBasicTopViewGeographicMapCellTypeFactory 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (if (rawequal (. geographicMapCellTypeArray (+ type 1)) nil)
    (do
      (RaceTrackGeographicMapCellType.new commonStrings.START type 1 0)))
  (set type (- (band (+ (- self.maxTileId_pBasicTopViewGeographicMapCellTypeFactory 2) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (if (rawequal (. geographicMapCellTypeArray (+ type 1)) nil)
    (do
      (RaceTrackGeographicMapCellType.new commonStrings.START type 1 0)))
  self)
(fn BasicTopViewGeographicMapCellTypeFactory.new [...]
  (var self (setmetatable {} BasicTopViewGeographicMapCellTypeFactory))
  (BasicTopViewGeographicMapCellTypeFactory._jinit self ...)
  self)
(fn BasicTopViewGeographicMapCellTypeFactory.getStartType [self]
  (- (band (+ (- self.maxTileId_pBasicTopViewGeographicMapCellTypeFactory 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
(java_overload BasicTopViewGeographicMapCellTypeFactory "getStartType" 0 nil "")
(fn BasicTopViewGeographicMapCellTypeFactory.getEndType [self]
  (- (band (+ (- self.maxTileId_pBasicTopViewGeographicMapCellTypeFactory 2) 0x80000000) 0xFFFFFFFF) 0x80000000))
(java_overload BasicTopViewGeographicMapCellTypeFactory "getEndType" 0 nil "")
(fn BasicTopViewGeographicMapCellTypeFactory.getEmptyType [self]
  (. (self.FLOOR_CELL_TYPE:getTypes) 1))
(java_overload BasicTopViewGeographicMapCellTypeFactory "getEmptyType" 0 nil "")
(fn BasicTopViewGeographicMapCellTypeFactory.isPath [self cellType]
  (if (self.FLOOR_CELL_TYPE:isType cellType)
    (do
      true)
    (do
      false)))
(do
  (java_overload BasicTopViewGeographicMapCellTypeFactory "isPath" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellType")))) "ClassOrInterfaceType:GeographicMapCellType"))
(fn BasicTopViewGeographicMapCellTypeFactory.toString [self]
  ((. (require "allbinary_java") "to_string") (: (: (: (: (: (: (: (: (: (: (: (: (: (: (StringMaker.new) "append" "key: WALL/BLOCK_CELL_TYPE: ") "append" ((. (require "allbinary_java") "to_string") self.BLOCK_CELL_TYPE)) "append" "key: FLOOR_CELL_TYPE: ") "append" ((. (require "allbinary_java") "to_string") self.FLOOR_CELL_TYPE)) "append" "key: OTHER_CELL_TYPE: ") "append" ((. (require "allbinary_java") "to_string") self.OTHER_CELL_TYPE)) "append" "key: OFF_MAP_CELL_TYPE: ") "append" ((. (require "allbinary_java") "to_string") self.OFF_MAP_CELL_TYPE)) "append" "key: DOOR_CELL_TYPE: ") "append" ((. (require "allbinary_java") "to_string") self.DOOR_CELL_TYPE)) "append" "key: STAIRS_DOWN_CELL_TYPE: ") "append" ((. (require "allbinary_java") "to_string") self.STAIRS_DOWN_CELL_TYPE)) "append" "key: STAIRS_UP_CELL_TYPE: ") "append" ((. (require "allbinary_java") "to_string") self.STAIRS_UP_CELL_TYPE))))
(java_overload BasicTopViewGeographicMapCellTypeFactory "toString" 0 nil "")
(do
  (set BasicTopViewGeographicMapCellTypeFactory.__tostring (fn [self]
      (self:toString))))
BasicTopViewGeographicMapCellTypeFactory

