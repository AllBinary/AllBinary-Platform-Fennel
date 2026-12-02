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
;; package org.allbinary.media.graphics.geography.map.topview
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var BasicTopViewGeographicMapCellType {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellType" BasicTopViewGeographicMapCellType)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var GeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellType"))
(var GeographicMapCellTypeFactory (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory"))
(var RaceTrackGeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListS (java_lazy "org.allbinary.util.BasicArrayListS"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set BasicTopViewGeographicMapCellType.__index BasicTopViewGeographicMapCellType)
(set BasicTopViewGeographicMapCellType.className "BasicTopViewGeographicMapCellType")
(set BasicTopViewGeographicMapCellType.javaClassName "org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellType")
(fn BasicTopViewGeographicMapCellType._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.cost nil)
    (do
      (set self.cost 0)))
  (if (= self.types nil)
    (do
      (set self.types nil))))
(fn BasicTopViewGeographicMapCellType.createType [name type cost]
  (var types (BasicArrayListS.new 1))
  (types:add type)
  (BasicTopViewGeographicMapCellType.new name types cost))
(fn BasicTopViewGeographicMapCellType._jinit [self name types cost]
  (BasicTopViewGeographicMapCellType._init_fields self)
  (var size (types:size))
  (var typeArray (java_typed_array "I" (java_new_array 0 size)))
  (var typeAsInteger nil)
  (var type 0)
  (for [index 0 (- size 1)]
    (set typeAsInteger (pick-values 1 (types:get index)))
    (set type ((. (require "allbinary_java") "number_value") typeAsInteger "intValue"))
    (if (rawequal (. (: (GeographicMapCellTypeFactory.getInstance) "getGeographicMapCellTypeArray") (+ type 1)) nil)
      (do
        (RaceTrackGeographicMapCellType.new name type cost 0)))
    (tset typeArray (+ index 1) type))
  (set self.name_f name)
  (set self.cost cost)
  (set self.types typeArray)
  self)
(fn BasicTopViewGeographicMapCellType.new [...]
  (var self (setmetatable {} BasicTopViewGeographicMapCellType))
  (BasicTopViewGeographicMapCellType._jinit self ...)
  self)
(fn BasicTopViewGeographicMapCellType.isType [self type]
  (self:hasType (type:getType)))
(fn BasicTopViewGeographicMapCellType.hasType [self type]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var size (or self.types.n (length self.types)))
  (for [index 0 (- size 1) &until jf_ret_17]
    (if (rawequal (. self.types (+ index 1)) type)
      (do
        (set jf_ret_17 true) (set jf_val_17 true))))
  (if jf_ret_17 jf_val_17
    (do
    false)))
(fn BasicTopViewGeographicMapCellType.getTypes [self]
  self.types)
(fn BasicTopViewGeographicMapCellType.toString [self]
  (var stringMaker (StringMaker.new))
  (var size (or self.types.n (length self.types)))
  (for [index 0 (- size 1)]
    (: (stringMaker:appendint (. self.types (+ index 1))) "append" (. (CommonSeps.getInstance) "COMMA")))
  (tostring stringMaker))
(do
  (set BasicTopViewGeographicMapCellType.__tostring (fn [self]
      (self:toString))))
BasicTopViewGeographicMapCellType

