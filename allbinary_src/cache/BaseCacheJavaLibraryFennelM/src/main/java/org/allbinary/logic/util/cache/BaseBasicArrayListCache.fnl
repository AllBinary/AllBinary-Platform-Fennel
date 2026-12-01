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
;; package org.allbinary.logic.util.cache
(var BaseBasicArrayListCache {})
(tset package.loaded "org.allbinary.logic.util.cache.BaseBasicArrayListCache" BaseBasicArrayListCache)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var JsMethod (java_lazy "jsinterop.annotations.JsMethod"))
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
(set BaseBasicArrayListCache.__index BaseBasicArrayListCache)
(set BaseBasicArrayListCache.className "BaseBasicArrayListCache")
(set BaseBasicArrayListCache.javaClassName "org.allbinary.logic.util.cache.BaseBasicArrayListCache")
(fn BaseBasicArrayListCache._init_fields [self]
  (tset self "list" (BasicArrayListD.new)))
(fn BaseBasicArrayListCache._jinit [self]
  (BaseBasicArrayListCache._init_fields self)
  self)
(fn BaseBasicArrayListCache.new []
  (BaseBasicArrayListCache._jinit (setmetatable {} BaseBasicArrayListCache)))
(fn BaseBasicArrayListCache.log [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "S: ")
  (stringBuffer:appendint (: (. self "list") "size"))
  (tostring stringBuffer))
BaseBasicArrayListCache

