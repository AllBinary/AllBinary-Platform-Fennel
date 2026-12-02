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
(var FtpConfigurationMapping {})
(tset package.loaded "org.allbinary.logic.communication.ftp.configuration.FtpConfigurationMapping" FtpConfigurationMapping)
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
(var FtpConfigurationData (java_lazy "org.allbinary.logic.communication.ftp.configuration.FtpConfigurationData"))
(var FtpConfigurationInterface (java_lazy "org.allbinary.logic.communication.ftp.configuration.FtpConfigurationInterface"))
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
(set FtpConfigurationMapping.__index FtpConfigurationMapping)
(set FtpConfigurationMapping.className "FtpConfigurationMapping")
(set FtpConfigurationMapping.javaClassName "org.allbinary.logic.communication.ftp.configuration.FtpConfigurationMapping")
(set FtpConfigurationMapping.java_implements " TableMappingInterface ")
(do
  (set FtpConfigurationMapping.java_interfaces (fn []
      [TableMappingInterface])))
(fn FtpConfigurationMapping._init_fields [self]
  (if (= self.ftpConfigurationInterface nil)
    (do
      (set self.ftpConfigurationInterface nil))))
(fn FtpConfigurationMapping._jinit [self ftpConfigurationInterface]
  (FtpConfigurationMapping._init_fields self)
  (set self.ftpConfigurationInterface ftpConfigurationInterface)
  self)
(fn FtpConfigurationMapping.new [...]
  (var self (setmetatable {} FtpConfigurationMapping))
  (FtpConfigurationMapping._jinit self ...)
  self)
(fn FtpConfigurationMapping.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put FtpConfigurationData.SERVER (self.ftpConfigurationInterface:getServer))
  (hashMap:put FtpConfigurationData.USERNAME (self.ftpConfigurationInterface:getUserName))
  (hashMap:put FtpConfigurationData.PASSWORD (self.ftpConfigurationInterface:getPassword))
  (hashMap:put FtpConfigurationData.PATH (self.ftpConfigurationInterface:getPath))
  hashMap)
(fn FtpConfigurationMapping.getKey [self]
  FtpConfigurationData.NAME)
(fn FtpConfigurationMapping.toVector [self]
  (var vector (BasicArrayListD.new))
  (vector:add (self.ftpConfigurationInterface:getServer))
  (vector:add (self.ftpConfigurationInterface:getUserName))
  (vector:add (self.ftpConfigurationInterface:getPassword))
  (vector:add (self.ftpConfigurationInterface:getPath))
  vector)
FtpConfigurationMapping

