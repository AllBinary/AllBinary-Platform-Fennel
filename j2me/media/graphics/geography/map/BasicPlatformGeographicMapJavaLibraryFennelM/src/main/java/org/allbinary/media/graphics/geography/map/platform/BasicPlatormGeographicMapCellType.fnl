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
;; package org.allbinary.media.graphics.geography.map.platform
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var BasicPlatormGeographicMapCellType {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.platform.BasicPlatormGeographicMapCellType" BasicPlatormGeographicMapCellType)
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
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var GeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellType"))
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
(set BasicPlatormGeographicMapCellType.__index BasicPlatormGeographicMapCellType)
(set BasicPlatormGeographicMapCellType.className "BasicPlatormGeographicMapCellType")
(set BasicPlatormGeographicMapCellType.javaClassName "org.allbinary.media.graphics.geography.map.platform.BasicPlatormGeographicMapCellType")
(fn BasicPlatormGeographicMapCellType._init_fields [self]
  (if (= self.types nil)
    (do
      (set self.types nil))))
(fn BasicPlatormGeographicMapCellType.createType [type]
  (var types (BasicArrayListS.new 1))
  (types:add (: (SmallIntegerSingletonFactory.getInstance) "getAt" type))
  (var basicPlatormGeographicMapCellType (BasicPlatormGeographicMapCellType.new types))
  basicPlatormGeographicMapCellType)
(fn BasicPlatormGeographicMapCellType._jinit [self types]
  (BasicPlatormGeographicMapCellType._init_fields self)
  (var size (types:size))
  (var typeArray (java_typed_array "I" (java_new_array 0 size)))
  (var typeAsInteger nil)
  (var type 0)
  (for [index 0 (- size 1)]
    (set typeAsInteger (pick-values 1 (types:get index)))
    (set type ((. (require "allbinary_java") "number_value") typeAsInteger "intValue"))
    (GeographicMapCellType.new type 0)
    (tset typeArray (+ index 1) type))
  (set self.types typeArray)
  self)
(fn BasicPlatormGeographicMapCellType.new [...]
  (var self (setmetatable {} BasicPlatormGeographicMapCellType))
  (BasicPlatormGeographicMapCellType._jinit self ...)
  self)
(fn BasicPlatormGeographicMapCellType.isType [self type]
  (self:hasType (type:getType)))
(fn BasicPlatormGeographicMapCellType.hasType [self type]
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
BasicPlatormGeographicMapCellType

