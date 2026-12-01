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
;; package org.allbinary.logic
(var StdUtil {})
(tset package.loaded "org.allbinary.logic.StdUtil" StdUtil)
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
(var JsProperty (java_lazy "jsinterop.annotations.JsProperty"))
(var JsMethod (java_lazy "jsinterop.annotations.JsMethod"))
(var ABHashMap (java_lazy "org.allbinary.util.ABHashMap"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var ABStack (java_lazy "org.allbinary.util.ABStack"))
(var ABVector (java_lazy "org.allbinary.util.ABVector"))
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
(set StdUtil.__index StdUtil)
(set StdUtil.className "StdUtil")
(set StdUtil.javaClassName "org.allbinary.logic.StdUtil")
(fn StdUtil._init_fields [self]
  (set self.EMPTY_VECTOR (self:createVector))
  (set self.NULL_TABLE (self:createHashtable))
  (set self.NULL_MAP (self:createHashMap)))
(fn StdUtil._jinit [self]
  (StdUtil._init_fields self)
  self)
(fn StdUtil.new []
  (StdUtil._jinit (setmetatable {} StdUtil)))
(fn StdUtil.getInstance []
  StdUtil.instance_f)
(fn StdUtil.createStack [self]
  (ABStack.new))
(fn StdUtil.createVector [self]
  (ABVector.new))
(fn StdUtil.createHashtable [self]
  (ABHashtable.new))
(fn StdUtil.createHashMap [self]
  (ABHashMap.new))
(set StdUtil.instance_f (StdUtil.new))
StdUtil

