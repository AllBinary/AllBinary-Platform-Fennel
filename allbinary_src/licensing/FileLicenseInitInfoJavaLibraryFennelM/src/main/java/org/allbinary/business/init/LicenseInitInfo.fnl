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
;; package org.allbinary.business.init
(var LicenseInitInfo {})
(tset package.loaded "org.allbinary.business.init.LicenseInitInfo" LicenseInitInfo)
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
(var DebugFactory (java_lazy "org.allbinary.debug.DebugFactory"))
(var NoDebug (java_lazy "org.allbinary.debug.NoDebug"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set LicenseInitInfo.__index LicenseInitInfo)
(set LicenseInitInfo.className "LicenseInitInfo")
(set LicenseInitInfo.javaClassName "org.allbinary.business.init.LicenseInitInfo")
(fn LicenseInitInfo._init_fields [self]
  (set self.id (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.serverVector (BasicArrayListD.new)))
(fn LicenseInitInfo._jinit [self]
  (LicenseInitInfo._init_fields self)
  self)
(fn LicenseInitInfo.new [...]
  (var self (setmetatable {} LicenseInitInfo))
  (LicenseInitInfo._jinit self ...)
  self)
(fn LicenseInitInfo.getLicenseId [self]
  self.id)
(fn LicenseInitInfo.getServer [self index]
  (. self.serverVector.objectArray (+ index 1)))
(fn LicenseInitInfo.getNumberOfServers [self]
  (self.serverVector:size))
(fn LicenseInitInfo.setLicenseId [self value]
  (set self.id value))
(fn LicenseInitInfo.clearServers [self]
  (set self.serverVector (BasicArrayListD.new)))
(fn LicenseInitInfo.setServer [self value index]
  (self.serverVector:addAt index value)
  (values))
(fn LicenseInitInfo.addServer [self value]
  (self.serverVector:add value)
  (values))
(fn LicenseInitInfo.getServerList [self]
  self.serverVector)
(fn LicenseInitInfo.setServerList [self servers]
  (if (rawequal (DebugFactory.getInstance) (NoDebug.getInstance))
    (do
      (set self.serverVector servers))))
LicenseInitInfo

