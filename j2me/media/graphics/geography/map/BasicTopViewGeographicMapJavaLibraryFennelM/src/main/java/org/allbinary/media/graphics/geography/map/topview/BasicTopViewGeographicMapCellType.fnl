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
(var BasicTopViewGeographicMapCellType {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellType" BasicTopViewGeographicMapCellType)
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
  (if (= self.types_pBasicTopViewGeographicMapCellType nil)
    (do
      (set self.types_pBasicTopViewGeographicMapCellType nil))))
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
  (set self.types_pBasicTopViewGeographicMapCellType typeArray)
  self)
(fn BasicTopViewGeographicMapCellType.new [...]
  (var self (setmetatable {} BasicTopViewGeographicMapCellType))
  (BasicTopViewGeographicMapCellType._jinit self ...)
  self)
(fn BasicTopViewGeographicMapCellType.isType [self type]
  (self:hasType (type:getType)))
(fn BasicTopViewGeographicMapCellType.hasType [self type]
  (var jf_ret_25 false)
  (var jf_val_25 nil)
  (var size (or self.types_pBasicTopViewGeographicMapCellType.n (length self.types_pBasicTopViewGeographicMapCellType)))
  (for [index 0 (- size 1) &until jf_ret_25]
    (if (rawequal (. self.types_pBasicTopViewGeographicMapCellType (+ index 1)) type)
      (do
        (set jf_ret_25 true) (set jf_val_25 true))))
  (if jf_ret_25 jf_val_25
    (do
    false)))
(fn BasicTopViewGeographicMapCellType.getTypes [self]
  self.types_pBasicTopViewGeographicMapCellType)
(fn BasicTopViewGeographicMapCellType.toString [self]
  (var stringMaker (StringMaker.new))
  (var size (or self.types_pBasicTopViewGeographicMapCellType.n (length self.types_pBasicTopViewGeographicMapCellType)))
  (for [index 0 (- size 1)]
    (: (stringMaker:appendint (. self.types_pBasicTopViewGeographicMapCellType (+ index 1))) "append" (. (CommonSeps.getInstance) "COMMA")))
  ((. (require "allbinary_java") "to_string") stringMaker))
(do
  (set BasicTopViewGeographicMapCellType.__tostring (fn [self]
      (self:toString))))
BasicTopViewGeographicMapCellType

