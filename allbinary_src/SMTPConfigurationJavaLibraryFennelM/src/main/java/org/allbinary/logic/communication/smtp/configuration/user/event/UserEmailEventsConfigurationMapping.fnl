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
(var UserEmailEventsConfigurationMapping {})
(tset package.loaded "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationMapping" UserEmailEventsConfigurationMapping)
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
(var UserEmailEventsConfigurationData (java_lazy "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationData"))
(var UserEmailEventsConfigurationInterface (java_lazy "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationInterface"))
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
(set UserEmailEventsConfigurationMapping.__index UserEmailEventsConfigurationMapping)
(set UserEmailEventsConfigurationMapping.className "UserEmailEventsConfigurationMapping")
(set UserEmailEventsConfigurationMapping.javaClassName "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationMapping")
(set UserEmailEventsConfigurationMapping.java_implements " TableMappingInterface ")
(do
  (set UserEmailEventsConfigurationMapping.java_interfaces (fn []
      [TableMappingInterface])))
(fn UserEmailEventsConfigurationMapping._init_fields [self]
  (if (= self.userEmailEventsConfigurationInterface nil)
    (do
      (set self.userEmailEventsConfigurationInterface nil))))
(fn UserEmailEventsConfigurationMapping._jinit [self userEmailEventsConfigurationInterface]
  (UserEmailEventsConfigurationMapping._init_fields self)
  (set self.userEmailEventsConfigurationInterface userEmailEventsConfigurationInterface)
  self)
(fn UserEmailEventsConfigurationMapping.new [...]
  (var self (setmetatable {} UserEmailEventsConfigurationMapping))
  (UserEmailEventsConfigurationMapping._jinit self ...)
  self)
(fn UserEmailEventsConfigurationMapping.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  hashMap)
(fn UserEmailEventsConfigurationMapping.getKey [self]
  UserEmailEventsConfigurationData.NAME)
(fn UserEmailEventsConfigurationMapping.toVector [self]
  (var vector (BasicArrayListD.new))
  vector)
UserEmailEventsConfigurationMapping

