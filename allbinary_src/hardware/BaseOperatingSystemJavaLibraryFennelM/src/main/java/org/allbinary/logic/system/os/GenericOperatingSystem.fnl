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
;; package org.allbinary.logic.system.os
(var GenericOperatingSystem {})
(tset package.loaded "org.allbinary.logic.system.os.GenericOperatingSystem" GenericOperatingSystem)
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
(var CharacterSet (java_lazy "org.allbinary.logic.java.character.CharacterSet"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var OperatingSystemInterface (require "org.allbinary.logic.system.os.OperatingSystemInterface"))
(var SystemProperties (java_lazy "org.allbinary.logic.system.os.SystemProperties"))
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
(set GenericOperatingSystem.__index GenericOperatingSystem)
(set GenericOperatingSystem.className "GenericOperatingSystem")
(set GenericOperatingSystem.javaClassName "org.allbinary.logic.system.os.GenericOperatingSystem")
(set GenericOperatingSystem.java_implements " OperatingSystemInterface ")
(do
  (set GenericOperatingSystem.java_interfaces (fn []
      [OperatingSystemInterface])))
(fn GenericOperatingSystem._init_fields [self]
  (if (= self.osName nil)
    (do
      (set self.osName nil)))
  (if (= self.osArch nil)
    (do
      (set self.osArch nil)))
  (if (= self.osVersion nil)
    (do
      (set self.osVersion nil)))
  (set self.characterSet (CharacterSet.new))
  (set self.scalable false))
(fn GenericOperatingSystem._jinit [self]
  (GenericOperatingSystem._init_fields self)
  (var systemProperties (SystemProperties.getInstance))
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (var EMPTY_STRING (. (StringUtil.getInstance) "EMPTY_STRING"))
  (if (stringValidationUtil:isEmpty (systemProperties:getName))
    (do
      (set self.osName EMPTY_STRING))
    (do
      (set self.osName (systemProperties:getName))))
  (if (stringValidationUtil:isEmpty (systemProperties:getArch))
    (do
      (set self.osArch EMPTY_STRING))
    (do
      (set self.osArch (systemProperties:getArch))))
  (if (stringValidationUtil:isEmpty (systemProperties:getVersion))
    (do
      (set self.osVersion EMPTY_STRING))
    (do
      (set self.osVersion (systemProperties:getVersion))))
  self)
(fn GenericOperatingSystem.new [...]
  (var self (setmetatable {} GenericOperatingSystem))
  (GenericOperatingSystem._jinit self ...)
  self)
(fn GenericOperatingSystem.getName [self]
  self.osName)
(fn GenericOperatingSystem.getVersion [self]
  self.osVersion)
(fn GenericOperatingSystem.getArch [self]
  self.osArch)
(fn GenericOperatingSystem.getCharacterSet [self]
  self.characterSet)
(fn GenericOperatingSystem.isOverScan [self]
  false)
(fn GenericOperatingSystem.getOverScanXPercent [self]
  100)
(fn GenericOperatingSystem.getOverScanYPercent [self]
  100)
(fn GenericOperatingSystem.isScalable [self]
  self.scalable)
(fn GenericOperatingSystem.isAutoHide [self]
  false)
(fn GenericOperatingSystem.toString [self]
  (var NEW_LINE (. (CommonSeps.getInstance) "NEW_LINE"))
  (var osBuffer (StringMaker.new))
  (osBuffer:append "Operating System Info: \n")
  (osBuffer:append (self:getName))
  (osBuffer:append NEW_LINE)
  (osBuffer:append (self:getArch))
  (osBuffer:append NEW_LINE)
  (osBuffer:append (self:getVersion))
  (osBuffer:append NEW_LINE)
  (osBuffer:append (: (StringUtil.getInstance) "toString" (self:getCharacterSet)))
  (osBuffer:append NEW_LINE)
  (tostring osBuffer))
(do
  (set GenericOperatingSystem.__tostring (fn [self]
      (self:toString))))
GenericOperatingSystem

