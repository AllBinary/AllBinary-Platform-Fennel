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
;; package org.allbinary.logic.communication.smtp.configuration.user.event
(var UserEmailEventConfigurationMapping {})
(tset package.loaded "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationMapping" UserEmailEventConfigurationMapping)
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
(var UserEmailEventConfigurationData (java_lazy "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationData"))
(var UserEmailEventConfigurationInterface (java_lazy "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationInterface"))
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
(set UserEmailEventConfigurationMapping.__index UserEmailEventConfigurationMapping)
(set UserEmailEventConfigurationMapping.className "UserEmailEventConfigurationMapping")
(set UserEmailEventConfigurationMapping.javaClassName "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationMapping")
(set UserEmailEventConfigurationMapping.java_implements " TableMappingInterface ")
(do
  (set UserEmailEventConfigurationMapping.java_interfaces (fn []
      [TableMappingInterface])))
(fn UserEmailEventConfigurationMapping._init_fields [self]
  (if (= self.userEmailEventConfigurationInterface nil)
    (do
      (set self.userEmailEventConfigurationInterface nil))))
(fn UserEmailEventConfigurationMapping._jinit [self userEmailEventConfigurationInterface]
  (UserEmailEventConfigurationMapping._init_fields self)
  (set self.userEmailEventConfigurationInterface userEmailEventConfigurationInterface)
  self)
(fn UserEmailEventConfigurationMapping.new [...]
  (var self (setmetatable {} UserEmailEventConfigurationMapping))
  (UserEmailEventConfigurationMapping._jinit self ...)
  self)
(fn UserEmailEventConfigurationMapping.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put UserEmailEventConfigurationData.NAME (self.userEmailEventConfigurationInterface:getName))
  (hashMap:put UserEmailEventConfigurationData.LISTENER_CLASSPATH (self.userEmailEventConfigurationInterface:getEventListenerClassPath))
  hashMap)
(fn UserEmailEventConfigurationMapping.getKey [self]
  UserEmailEventConfigurationData.NAME)
(fn UserEmailEventConfigurationMapping.toVector [self]
  (var vector (BasicArrayListD.new))
  (vector:add (self.userEmailEventConfigurationInterface:getName))
  (vector:add (self.userEmailEventConfigurationInterface:getEventListenerClassPath))
  vector)
UserEmailEventConfigurationMapping

