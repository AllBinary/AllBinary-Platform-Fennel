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
;; package org.allbinary.logic.communication.smtp.configuration.user
(var UserEmailConfigurationMapping {})
(tset package.loaded "org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationMapping" UserEmailConfigurationMapping)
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
(var UserEmailConfigurationData (java_lazy "org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationData"))
(var UserEmailConfigurationInterface (java_lazy "org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationInterface"))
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
(set UserEmailConfigurationMapping.__index UserEmailConfigurationMapping)
(set UserEmailConfigurationMapping.className "UserEmailConfigurationMapping")
(set UserEmailConfigurationMapping.javaClassName "org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationMapping")
(set UserEmailConfigurationMapping.java_implements " TableMappingInterface ")
(do
  (set UserEmailConfigurationMapping.java_interfaces (fn []
      [TableMappingInterface])))
(fn UserEmailConfigurationMapping._init_fields [self]
  (if (= self.userEmailConfigurationInterface nil)
    (do
      (set self.userEmailConfigurationInterface nil))))
(fn UserEmailConfigurationMapping._jinit [self userEmailConfigurationInterface]
  (UserEmailConfigurationMapping._init_fields self)
  (set self.userEmailConfigurationInterface userEmailConfigurationInterface)
  self)
(fn UserEmailConfigurationMapping.new [...]
  (var self (setmetatable {} UserEmailConfigurationMapping))
  (UserEmailConfigurationMapping._jinit self ...)
  self)
(fn UserEmailConfigurationMapping.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  hashMap)
(fn UserEmailConfigurationMapping.getKey [self]
  UserEmailConfigurationData.NAME)
(fn UserEmailConfigurationMapping.toVector [self]
  (var vector (BasicArrayListD.new))
  vector)
UserEmailConfigurationMapping

