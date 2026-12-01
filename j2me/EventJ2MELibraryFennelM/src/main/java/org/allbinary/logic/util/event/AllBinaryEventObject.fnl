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
;; package org.allbinary.logic.util.event
(var AllBinaryEventObject {})
(tset package.loaded "org.allbinary.logic.util.event.AllBinaryEventObject" AllBinaryEventObject)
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
(var JsType (java_lazy "jsinterop.annotations.JsType"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var JsMethod (java_lazy "jsinterop.annotations.JsMethod"))
(var JsConstructor (java_lazy "jsinterop.annotations.JsConstructor"))
(var JsProperty (java_lazy "jsinterop.annotations.JsProperty"))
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
(set AllBinaryEventObject.__index AllBinaryEventObject)
(set AllBinaryEventObject.className "AllBinaryEventObject")
(set AllBinaryEventObject.javaClassName "org.allbinary.logic.util.event.AllBinaryEventObject")
(fn AllBinaryEventObject._init_fields [self]
  (if (= self.source nil)
    (do
      (set self.source nil))))
(fn AllBinaryEventObject._jinit [self anyType]
  (AllBinaryEventObject._init_fields self)
  (set self.source anyType)
  self)
(fn AllBinaryEventObject.new [...]
  (var self (setmetatable {} AllBinaryEventObject))
  (AllBinaryEventObject._jinit self ...)
  self)
(fn AllBinaryEventObject.getSource [self]
  self.source)
(fn AllBinaryEventObject.setSource [self source]
  (set self.source source))
(set AllBinaryEventObject.NULL_EVENT (AllBinaryEventObject.new (. (NullUtil.getInstance) "NULL_OBJECT")))
AllBinaryEventObject

