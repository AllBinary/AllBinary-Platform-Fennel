;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
;; package org.allbinary.util
(var EnumerationUtil {})
(tset package.loaded "org.allbinary.util.EnumerationUtil" EnumerationUtil)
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
(var Enumeration (java_lazy "java.util.Enumeration"))
(var JsMethod (java_lazy "jsinterop.annotations.JsMethod"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set EnumerationUtil.__index EnumerationUtil)
(set EnumerationUtil.className "EnumerationUtil")
(set EnumerationUtil.javaClassName "org.allbinary.util.EnumerationUtil")
(fn EnumerationUtil._jinit [self]
  self)
(fn EnumerationUtil.new []
  (EnumerationUtil._jinit (setmetatable {} EnumerationUtil)))
(fn EnumerationUtil.getInstance []
  EnumerationUtil.instance_f)
(fn EnumerationUtil.hasMoreElements [self enumeration]
  (enumeration:hasMoreElements))
(fn EnumerationUtil.nextElement [self enumeration]
  (enumeration:nextElement))
(fn EnumerationUtil.getAsArray [self enumeration]
  (var basicArrayList (BasicArrayListD.new))
  (while (self:hasMoreElements enumeration)
    (basicArrayList:add (self:nextElement enumeration)))
  (basicArrayList:toArray))
(set EnumerationUtil.instance_f (EnumerationUtil.new))
EnumerationUtil

