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
;; package org.allbinary.graphics.color
(var BasicColorCacheFactory {})
(tset package.loaded "org.allbinary.graphics.color.BasicColorCacheFactory" BasicColorCacheFactory)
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
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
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
(set BasicColorCacheFactory.__index BasicColorCacheFactory)
(set BasicColorCacheFactory.className "BasicColorCacheFactory")
(set BasicColorCacheFactory.javaClassName "org.allbinary.graphics.color.BasicColorCacheFactory")
(fn BasicColorCacheFactory._init_fields [self]
  (set self.hashtable (: (StdUtil.getInstance) "createHashtable")))
(fn BasicColorCacheFactory.getInstance []
  BasicColorCacheFactory.instance_f)
(fn BasicColorCacheFactory._jinit [self]
  (BasicColorCacheFactory._init_fields self)
  self)
(fn BasicColorCacheFactory.new [...]
  (var self (setmetatable {} BasicColorCacheFactory))
  (BasicColorCacheFactory._jinit self ...)
  self)
(fn BasicColorCacheFactory.add [self basicDefaultColor]
  (self.hashtable:put ((. (require "allbinary_java") "number_value") basicDefaultColor "intValue") basicDefaultColor)
  (values))
(fn BasicColorCacheFactory.getAndOrCreate [self integer]
  (var basicColor (self.hashtable:get integer))
  (if (rawequal basicColor nil)
    (do
      (set basicColor (: (BasicColorFactory.getInstance) "createInstance" ((. (require "allbinary_java") "number_value") integer "intValue")))
      (self.hashtable:put integer basicColor)))
  basicColor)
(set BasicColorCacheFactory.instance_f (BasicColorCacheFactory.new))
BasicColorCacheFactory

