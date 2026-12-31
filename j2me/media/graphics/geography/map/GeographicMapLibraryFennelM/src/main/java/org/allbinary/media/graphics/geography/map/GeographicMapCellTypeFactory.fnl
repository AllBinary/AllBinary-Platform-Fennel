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
;; package org.allbinary.media.graphics.geography.map
(var GeographicMapCellTypeFactory {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory" GeographicMapCellTypeFactory)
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
(var GeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellType"))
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
(fn java_fmax [a b]
  (if (not= a a)
    (do
      a)
    (do
      (if (not= b b)
        (do
          b)
        (do
          (if (and (= a 0) (= b 0))
            (do
              (if (< (/ 1 a) 0)
                (do
                  b)
                (do
                  a)))
            (do
              (if (>= a b)
                (do
                  a)
                (do
                  b)))))))))
(fn java_fmin [a b]
  (if (not= a a)
    (do
      a)
    (do
      (if (not= b b)
        (do
          b)
        (do
          (if (and (= a 0) (= b 0))
            (do
              (if (< (/ 1 b) 0)
                (do
                  b)
                (do
                  a)))
            (do
              (if (<= a b)
                (do
                  a)
                (do
                  b)))))))))
(set GeographicMapCellTypeFactory.__index GeographicMapCellTypeFactory)
(set GeographicMapCellTypeFactory.className "GeographicMapCellTypeFactory")
(set GeographicMapCellTypeFactory.javaClassName "org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory")
(fn GeographicMapCellTypeFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.geographicMapCellTypeArray_pGeographicMapCellTypeFactory (java_new_array nil 512)))
(fn GeographicMapCellTypeFactory._jinit [self]
  (GeographicMapCellTypeFactory._init_fields self)
  self)
(fn GeographicMapCellTypeFactory.new []
  (GeographicMapCellTypeFactory._jinit (setmetatable {} GeographicMapCellTypeFactory)))
(fn GeographicMapCellTypeFactory.getInstance []
  GeographicMapCellTypeFactory.instance_f)
(fn GeographicMapCellTypeFactory.getOrCreate [type]
  (var registry (GeographicMapCellTypeFactory.getInstance))
  (registry:resolveType type))
(fn GeographicMapCellTypeFactory.resolveType [self type]
  (if (< type 0)
    (do
      (error ((. (require "java.lang.IllegalArgumentException") "new") "Negative geographic cell type") 0)))
  (var previous self.geographicMapCellTypeArray_pGeographicMapCellTypeFactory)
  (if (>= type (or previous.n (length previous)))
    (do
      (var expanded (java_new_array nil (math.max (- (band (+ (+ type 1) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (* (or previous.n (length previous)) 2) 0x80000000) 0xFFFFFFFF) 0x80000000))))
      (table.move previous (+ 0 1) (+ 0 (or previous.n (length previous))) (+ 0 1) expanded)
      (set self.geographicMapCellTypeArray_pGeographicMapCellTypeFactory expanded)))
  (if (rawequal (. self.geographicMapCellTypeArray_pGeographicMapCellTypeFactory (+ type 1)) nil)
    (do
      (GeographicMapCellType.new type 0))
    (do
      (. self.geographicMapCellTypeArray_pGeographicMapCellTypeFactory (+ type 1)))))
(fn GeographicMapCellTypeFactory.get [self type]
  (. self.geographicMapCellTypeArray_pGeographicMapCellTypeFactory (+ type 1)))
(fn GeographicMapCellTypeFactory.getGeographicMapCellTypeArray [self]
  self.geographicMapCellTypeArray_pGeographicMapCellTypeFactory)
(fn GeographicMapCellTypeFactory.getStartType [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn GeographicMapCellTypeFactory.getEndType [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn GeographicMapCellTypeFactory.getEmptyType [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn GeographicMapCellTypeFactory.isPath [self cellType]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(set GeographicMapCellTypeFactory.instance_f (GeographicMapCellTypeFactory.new))
GeographicMapCellTypeFactory

