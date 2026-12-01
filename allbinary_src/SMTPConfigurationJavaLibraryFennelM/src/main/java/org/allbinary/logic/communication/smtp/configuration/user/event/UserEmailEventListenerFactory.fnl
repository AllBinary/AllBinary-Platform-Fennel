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
(var UserEmailEventListenerFactory {})
(tset package.loaded "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventListenerFactory" UserEmailEventListenerFactory)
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
(var UserInterface (java_lazy "org.allbinary.business.user.UserInterface"))
(var UserEmailEventListenerInterface (java_lazy "org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface"))
(var AbeFactory (java_lazy "org.allbinary.logic.system.loader.AbeFactory"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var UserEmailEventConfigurationInterface (java_lazy "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationInterface"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set UserEmailEventListenerFactory.__index UserEmailEventListenerFactory)
(set UserEmailEventListenerFactory.className "UserEmailEventListenerFactory")
(set UserEmailEventListenerFactory.javaClassName "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventListenerFactory")
(fn UserEmailEventListenerFactory._jinit [self]
  self)
(fn UserEmailEventListenerFactory.new [...]
  (var self (setmetatable {} UserEmailEventListenerFactory))
  (UserEmailEventListenerFactory._jinit self ...)
  self)
(fn UserEmailEventListenerFactory.getInstance [abeClientInformation userEmailEventConfigurationInterface userInterface]
  (var params (java_new_array nil 1))
  (var classes (java_new_array nil 1))
  (tset classes 1 UserInterface)
  (tset params 1 userInterface)
  (: (AbeFactory.getInstance) "getInstance" abeClientInformation (userEmailEventConfigurationInterface:getEventListenerClassPath) classes params))
UserEmailEventListenerFactory

