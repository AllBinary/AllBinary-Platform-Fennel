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
;; package org.allbinary.logic.communication.ftp.configuration
(var FtpConfigurationInterface {})
(tset package.loaded "org.allbinary.logic.communication.ftp.configuration.FtpConfigurationInterface" FtpConfigurationInterface)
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
(set FtpConfigurationInterface.__index FtpConfigurationInterface)
(set FtpConfigurationInterface.className "FtpConfigurationInterface")
(set FtpConfigurationInterface.javaClassName "org.allbinary.logic.communication.ftp.configuration.FtpConfigurationInterface")
(fn FtpConfigurationInterface.getServer [self]
  (error "abstract method getServer")
  (values))
(fn FtpConfigurationInterface.getPath [self]
  (error "abstract method getPath")
  (values))
(fn FtpConfigurationInterface.getUserName [self]
  (error "abstract method getUserName")
  (values))
(fn FtpConfigurationInterface.getPassword [self]
  (error "abstract method getPassword")
  (values))
(fn FtpConfigurationInterface.setServer [self value]
  (error "abstract method setServer")
  (values))
(fn FtpConfigurationInterface.setPath [self value]
  (error "abstract method setPath")
  (values))
(fn FtpConfigurationInterface.setUserName [self value]
  (error "abstract method setUserName")
  (values))
(fn FtpConfigurationInterface.setPassword [self value]
  (error "abstract method setPassword")
  (values))
FtpConfigurationInterface

