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
(var ContextConfigurationData {})
(tset package.loaded "org.allbinary.business.context.configuration.ContextConfigurationData" ContextConfigurationData)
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
(var CommonDataFileStrings (java_lazy "org.allbinary.logic.io.file.CommonDataFileStrings"))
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
(set ContextConfigurationData.__index ContextConfigurationData)
(set ContextConfigurationData.className "ContextConfigurationData")
(set ContextConfigurationData.javaClassName "org.allbinary.business.context.configuration.ContextConfigurationData")
(fn ContextConfigurationData._init_fields [self]
  (set self.NAME "CONTEXT_CONFIGURATION_NAME")
  (set self.UNCRYPTED_EXTENSION (. (CommonDataFileStrings.getInstance) "UNCRYPTED_EXTENSION"))
  (set self.ENCRYPTED_EXTENSION (. (CommonDataFileStrings.getInstance) "ENCRYPTED_EXTENSION")))
(fn ContextConfigurationData.getInstance []
  ContextConfigurationData.instance_f)
(fn ContextConfigurationData._jinit [self]
  (ContextConfigurationData._init_fields self)
  self)
(fn ContextConfigurationData.new [...]
  (var self (setmetatable {} ContextConfigurationData))
  (ContextConfigurationData._jinit self ...)
  self)
(set ContextConfigurationData.instance_f (ContextConfigurationData.new))
ContextConfigurationData

