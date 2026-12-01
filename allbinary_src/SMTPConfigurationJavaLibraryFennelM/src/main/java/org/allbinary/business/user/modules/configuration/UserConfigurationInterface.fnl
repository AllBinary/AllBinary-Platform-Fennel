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
;; package org.allbinary.business.user.modules.configuration
(var UserConfigurationInterface {})
(tset package.loaded "org.allbinary.business.user.modules.configuration.UserConfigurationInterface" UserConfigurationInterface)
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
(var TimeCreated (java_lazy "org.allbinary.business.time.created.TimeCreated"))
(var TimeLastModified (java_lazy "org.allbinary.business.time.modified.TimeLastModified"))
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
(set UserConfigurationInterface.__index UserConfigurationInterface)
(set UserConfigurationInterface.className "UserConfigurationInterface")
(set UserConfigurationInterface.javaClassName "org.allbinary.business.user.modules.configuration.UserConfigurationInterface")
(fn UserConfigurationInterface.getUserEmailConfigurationInterface [self]
  (error "abstract method getUserEmailConfigurationInterface")
  (values))
(fn UserConfigurationInterface.setUserEmailConfigurationInterface [self userEmailConfigurationInterface]
  (error "abstract method setUserEmailConfigurationInterface")
  (values))
(fn UserConfigurationInterface.getTimeCreated [self]
  (error "abstract method getTimeCreated")
  (values))
(fn UserConfigurationInterface.getTimeLastModified [self]
  (error "abstract method getTimeLastModified")
  (values))
(fn UserConfigurationInterface.setTimeCreated [self timeCreated]
  (error "abstract method setTimeCreated")
  (values))
(fn UserConfigurationInterface.setTimeLastModified [self timeLastModified]
  (error "abstract method setTimeLastModified")
  (values))
UserConfigurationInterface

