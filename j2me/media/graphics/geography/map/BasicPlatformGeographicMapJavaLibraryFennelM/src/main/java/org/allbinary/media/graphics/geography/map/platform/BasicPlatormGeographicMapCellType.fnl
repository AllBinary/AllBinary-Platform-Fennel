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
(var BasicPlatormGeographicMapCellType {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.platform.BasicPlatormGeographicMapCellType" BasicPlatormGeographicMapCellType)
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
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var GeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellType"))
(var GeographicMapCellTypeFactory (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListS (java_lazy "org.allbinary.util.BasicArrayListS"))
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
(set BasicPlatormGeographicMapCellType.__index BasicPlatormGeographicMapCellType)
(set BasicPlatormGeographicMapCellType.className "BasicPlatormGeographicMapCellType")
(set BasicPlatormGeographicMapCellType.javaClassName "org.allbinary.media.graphics.geography.map.platform.BasicPlatormGeographicMapCellType")
(fn BasicPlatormGeographicMapCellType._init_fields [self]
  (if (= self.types_pBasicPlatormGeographicMapCellType nil)
    (do
      (set self.types_pBasicPlatormGeographicMapCellType nil))))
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
    (GeographicMapCellTypeFactory.getOrCreate type)
    (tset typeArray (+ index 1) type))
  (set self.types_pBasicPlatormGeographicMapCellType typeArray)
  self)
(fn BasicPlatormGeographicMapCellType.new [...]
  (var self (setmetatable {} BasicPlatormGeographicMapCellType))
  (BasicPlatormGeographicMapCellType._jinit self ...)
  self)
(fn BasicPlatormGeographicMapCellType.isType [self type]
  (self:hasType (type:getType)))
(fn BasicPlatormGeographicMapCellType.hasType [self type]
  (var jf_ret_25 false)
  (var jf_val_25 nil)
  (var size (or self.types_pBasicPlatormGeographicMapCellType.n (length self.types_pBasicPlatormGeographicMapCellType)))
  (for [index 0 (- size 1) &until jf_ret_25]
    (if (rawequal (. self.types_pBasicPlatormGeographicMapCellType (+ index 1)) type)
      (do
        (set jf_ret_25 true) (set jf_val_25 true))))
  (if jf_ret_25 jf_val_25
    (do
    false)))
BasicPlatormGeographicMapCellType

