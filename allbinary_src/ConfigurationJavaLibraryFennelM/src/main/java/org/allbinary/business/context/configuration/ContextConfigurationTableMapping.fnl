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
;; package org.allbinary.business.context.configuration
(var ContextConfigurationTableMapping {})
(tset package.loaded "org.allbinary.business.context.configuration.ContextConfigurationTableMapping" ContextConfigurationTableMapping)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var TableMappingInterface (java_lazy "org.allbinary.data.tables.TableMappingInterface"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var ContextConfigurationData (java_lazy "org.allbinary.business.context.configuration.ContextConfigurationData"))
(var ContextConfigurationInterface (java_lazy "org.allbinary.business.context.configuration.ContextConfigurationInterface"))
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
(set ContextConfigurationTableMapping.__index ContextConfigurationTableMapping)
(set ContextConfigurationTableMapping.className "ContextConfigurationTableMapping")
(set ContextConfigurationTableMapping.javaClassName "org.allbinary.business.context.configuration.ContextConfigurationTableMapping")
(set ContextConfigurationTableMapping.java_implements " TableMappingInterface ")
(do
  (set ContextConfigurationTableMapping.java_interfaces (fn []
      [TableMappingInterface])))
(fn ContextConfigurationTableMapping._init_fields [self]
  (if (= self.contextConfigurationInterface nil)
    (do
      (set self.contextConfigurationInterface nil))))
(fn ContextConfigurationTableMapping._jinit [self contextConfigurationInterface]
  (ContextConfigurationTableMapping._init_fields self)
  (set self.contextConfigurationInterface contextConfigurationInterface)
  self)
(fn ContextConfigurationTableMapping.new [...]
  (var self (setmetatable {} ContextConfigurationTableMapping))
  (ContextConfigurationTableMapping._jinit self ...)
  self)
(fn ContextConfigurationTableMapping.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  hashMap)
(fn ContextConfigurationTableMapping.getKey [self]
  (. (ContextConfigurationData.getInstance) "NAME"))
(fn ContextConfigurationTableMapping.toVector [self]
  (var vector (BasicArrayListD.new))
  vector)
ContextConfigurationTableMapping

