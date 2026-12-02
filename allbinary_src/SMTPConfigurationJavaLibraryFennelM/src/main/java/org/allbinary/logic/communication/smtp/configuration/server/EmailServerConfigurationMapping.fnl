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
;; package org.allbinary.logic.communication.smtp.configuration.server
(var EmailServerConfigurationMapping {})
(tset package.loaded "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationMapping" EmailServerConfigurationMapping)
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
(var EmailServerConfigurationData (java_lazy "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationData"))
(var EmailServerConfigurationInterface (java_lazy "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationInterface"))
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
(set EmailServerConfigurationMapping.__index EmailServerConfigurationMapping)
(set EmailServerConfigurationMapping.className "EmailServerConfigurationMapping")
(set EmailServerConfigurationMapping.javaClassName "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationMapping")
(set EmailServerConfigurationMapping.java_implements " TableMappingInterface ")
(do
  (set EmailServerConfigurationMapping.java_interfaces (fn []
      [TableMappingInterface])))
(fn EmailServerConfigurationMapping._init_fields [self]
  (if (= self.emailServerConfigurationInterface nil)
    (do
      (set self.emailServerConfigurationInterface nil))))
(fn EmailServerConfigurationMapping._jinit [self emailServerConfigurationInterface]
  (EmailServerConfigurationMapping._init_fields self)
  (set self.emailServerConfigurationInterface emailServerConfigurationInterface)
  self)
(fn EmailServerConfigurationMapping.new [...]
  (var self (setmetatable {} EmailServerConfigurationMapping))
  (EmailServerConfigurationMapping._jinit self ...)
  self)
(fn EmailServerConfigurationMapping.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put EmailServerConfigurationData.SERVER (self.emailServerConfigurationInterface:getSmtpServer))
  (hashMap:put EmailServerConfigurationData.ACCOUNT (self.emailServerConfigurationInterface:getAccountName))
  (hashMap:put EmailServerConfigurationData.PASSWORD (self.emailServerConfigurationInterface:getPassword))
  hashMap)
(fn EmailServerConfigurationMapping.getKey [self]
  EmailServerConfigurationData.NAME)
(fn EmailServerConfigurationMapping.toVector [self]
  (var vector (BasicArrayListD.new))
  (vector:add (self.emailServerConfigurationInterface:getSmtpServer))
  vector)
EmailServerConfigurationMapping

