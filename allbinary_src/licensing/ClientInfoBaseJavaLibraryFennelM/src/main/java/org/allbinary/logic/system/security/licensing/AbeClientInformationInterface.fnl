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
;; package org.allbinary.logic.system.security.licensing
(var AbeClientInformationInterface {})
(tset package.loaded "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface" AbeClientInformationInterface)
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
(var GenericOperatingSystem (java_lazy "org.allbinary.logic.system.os.GenericOperatingSystem"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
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
(set AbeClientInformationInterface.__index AbeClientInformationInterface)
(set AbeClientInformationInterface.className "AbeClientInformationInterface")
(set AbeClientInformationInterface.javaClassName "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface")
(fn AbeClientInformationInterface.init [self]
  (error "abstract method init")
  (values))
(fn AbeClientInformationInterface.getOperatingSystemInterface [self]
  (error "abstract method getOperatingSystemInterface")
  (values))
(fn AbeClientInformationInterface.getName [self]
  (error "abstract method getName")
  (values))
(fn AbeClientInformationInterface.getSpecialName [self]
  (error "abstract method getSpecialName")
  (values))
(fn AbeClientInformationInterface.getVersion [self]
  (error "abstract method getVersion")
  (values))
(fn AbeClientInformationInterface.getLicenseId [self]
  (error "abstract method getLicenseId")
  (values))
(fn AbeClientInformationInterface.getLicenseServers [self]
  (error "abstract method getLicenseServers")
  (values))
(fn AbeClientInformationInterface.getLicenseServer [self index]
  (error "abstract method getLicenseServer")
  (values))
(fn AbeClientInformationInterface.getNumberOfLicenseServers [self]
  (error "abstract method getNumberOfLicenseServers")
  (values))
(fn AbeClientInformationInterface.toHashtable [self]
  (error "abstract method toHashtable")
  (values))
(fn AbeClientInformationInterface.isSameId [self alicenseId]
  (error "abstract method isSameId")
  (values))
(fn AbeClientInformationInterface.isLargerOrDifferentServerList [self vector]
  (error "abstract method isLargerOrDifferentServerList")
  (values))
(fn AbeClientInformationInterface.isHardSale [self]
  (error "abstract method isHardSale")
  (values))
(fn AbeClientInformationInterface.toShortString [self]
  (error "abstract method toShortString")
  (values))
AbeClientInformationInterface

