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
(set GeographicMapCellTypeFactory.__index GeographicMapCellTypeFactory)
(set GeographicMapCellTypeFactory.className "GeographicMapCellTypeFactory")
(set GeographicMapCellTypeFactory.javaClassName "org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory")
(fn GeographicMapCellTypeFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.geographicMapCellTypeArray (java_new_array nil 512)))
(fn GeographicMapCellTypeFactory._jinit [self]
  (GeographicMapCellTypeFactory._init_fields self)
  self)
(fn GeographicMapCellTypeFactory.new []
  (GeographicMapCellTypeFactory._jinit (setmetatable {} GeographicMapCellTypeFactory)))
(fn GeographicMapCellTypeFactory.getInstance []
  GeographicMapCellTypeFactory.instance_f)
(fn GeographicMapCellTypeFactory.get [self type]
  (. self.geographicMapCellTypeArray (+ type 1)))
(fn GeographicMapCellTypeFactory.getGeographicMapCellTypeArray [self]
  self.geographicMapCellTypeArray)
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

