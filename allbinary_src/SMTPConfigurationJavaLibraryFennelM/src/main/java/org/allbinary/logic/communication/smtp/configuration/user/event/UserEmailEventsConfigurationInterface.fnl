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
(var UserEmailEventsConfigurationInterface {})
(tset package.loaded "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationInterface" UserEmailEventsConfigurationInterface)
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
(var UserInterface (java_lazy "org.allbinary.business.user.UserInterface"))
(var UserEmailEventListenerInterface (java_lazy "org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface"))
(var UserEmailEventNameData (java_lazy "org.allbinary.logic.communication.smtp.event.UserEmailEventNameData"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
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
(set UserEmailEventsConfigurationInterface.__index UserEmailEventsConfigurationInterface)
(set UserEmailEventsConfigurationInterface.className "UserEmailEventsConfigurationInterface")
(set UserEmailEventsConfigurationInterface.javaClassName "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationInterface")
(fn UserEmailEventsConfigurationInterface.getEventConfigurationHashMap [self]
  (error "abstract method getEventConfigurationHashMap")
  (values))
(fn UserEmailEventsConfigurationInterface.addUserEmailEventConfiguration [self userEmailEventConfigurationInterface]
  (error "abstract method addUserEmailEventConfiguration")
  (values))
(fn UserEmailEventsConfigurationInterface.getEventListener [self abeClientInformation userEmailEventNameData userInterface]
  (error "abstract method getEventListener")
  (values))
UserEmailEventsConfigurationInterface

