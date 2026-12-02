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
(var EmailServerConfigurationInterface {})
(tset package.loaded "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationInterface" EmailServerConfigurationInterface)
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
(set EmailServerConfigurationInterface.__index EmailServerConfigurationInterface)
(set EmailServerConfigurationInterface.className "EmailServerConfigurationInterface")
(set EmailServerConfigurationInterface.javaClassName "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationInterface")
(fn EmailServerConfigurationInterface.setSmtpServer [self value]
  (error "abstract method setSmtpServer")
  (values))
(fn EmailServerConfigurationInterface.getSmtpServer [self]
  (error "abstract method getSmtpServer")
  (values))
(fn EmailServerConfigurationInterface.getAccountName [self]
  (error "abstract method getAccountName")
  (values))
(fn EmailServerConfigurationInterface.setAccountName [self accountName]
  (error "abstract method setAccountName")
  (values))
(fn EmailServerConfigurationInterface.getPassword [self]
  (error "abstract method getPassword")
  (values))
(fn EmailServerConfigurationInterface.setPassword [self password]
  (error "abstract method setPassword")
  (values))
(fn EmailServerConfigurationInterface.log [self]
  (error "abstract method log")
  (values))
(fn EmailServerConfigurationInterface.toString [self]
  (error "abstract method toString")
  (values))
(do
  (set EmailServerConfigurationInterface.__tostring (fn [self]
      (self:toString))))
EmailServerConfigurationInterface

