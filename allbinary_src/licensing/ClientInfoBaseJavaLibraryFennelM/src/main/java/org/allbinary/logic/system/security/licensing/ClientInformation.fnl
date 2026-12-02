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
(var ClientInformation {})
(tset package.loaded "org.allbinary.logic.system.security.licensing.ClientInformation" ClientInformation)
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
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var HardwareInterface (java_lazy "org.allbinary.logic.system.hardware.HardwareInterface"))
(var SystemHardwareFactory (java_lazy "org.allbinary.logic.system.hardware.SystemHardwareFactory"))
(var GenericOperatingSystem (java_lazy "org.allbinary.logic.system.os.GenericOperatingSystem"))
(var NoOperatingSystem (java_lazy "org.allbinary.logic.system.os.NoOperatingSystem"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var AbeClientInformationInterface (require "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var AbeClientInformationData (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationData"))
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
(set ClientInformation.__index ClientInformation)
(set ClientInformation.className "ClientInformation")
(set ClientInformation.javaClassName "org.allbinary.logic.system.security.licensing.ClientInformation")
(set ClientInformation.java_implements " AbeClientInformationInterface ")
(do
  (set ClientInformation.java_interfaces (fn []
      [AbeClientInformationInterface])))
(fn ClientInformation._init_fields [self]
  (set self.operatingSystemInterface NoOperatingSystem.NO_OPERATING_SYSTEM)
  (set self.tsUtil (TsUtil.getInstance))
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.shortName nil)
    (do
      (set self.shortName nil)))
  (if (= self.version nil)
    (do
      (set self.version nil)))
  (if (= self.specialName nil)
    (do
      (set self.specialName nil)))
  (set self.hardSale true)
  (set self.licenseId (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.licenseServers (: (BasicArrayListUtil.getInstance) "getImmutableInstance")))
(fn ClientInformation._jinit [self name version specialName shortName]
  (ClientInformation._init_fields self)
  (set self.name_f name)
  (set self.version version)
  (set self.specialName specialName)
  (set self.shortName (tostring (: (: (: (StringMaker.new) "append" shortName) "append" (. (CommonSeps.getInstance) "UNDERSCORE")) "append" version)))
  (self:init)
  self)
(fn ClientInformation.new [...]
  (var self (setmetatable {} ClientInformation))
  (ClientInformation._jinit self ...)
  self)
(fn ClientInformation.init [self] nil)
(fn ClientInformation.getOperatingSystemInterface [self]
  self.operatingSystemInterface)
(fn ClientInformation.getName [self]
  self.name_f)
(fn ClientInformation.getSpecialName [self]
  self.specialName)
(fn ClientInformation.getVersion [self]
  self.version)
(fn ClientInformation.getLicenseId [self]
  self.licenseId)
(fn ClientInformation.getLicenseServers [self]
  self.licenseServers)
(fn ClientInformation.getLicenseServer [self index]
  (. self.licenseServers.objectArray (+ index 1)))
(fn ClientInformation.getNumberOfLicenseServers [self]
  (self.licenseServers:size))
(fn ClientInformation.toHashtable [self]
  (var abeClientInformationData (AbeClientInformationData.getInstance))
  (var genericOperatingSystem (self:getOperatingSystemInterface))
  (var clientInfoHashtable (: (StdUtil.getInstance) "createHashtable"))
  (clientInfoHashtable:put abeClientInformationData.NAME self.name_f)
  (clientInfoHashtable:put abeClientInformationData.VERSION self.version)
  (clientInfoHashtable:put abeClientInformationData.SPECIALNAME self.specialName)
  (clientInfoHashtable:put abeClientInformationData.LICENSEID (self:getLicenseId))
  (clientInfoHashtable:put abeClientInformationData.OSNAME (genericOperatingSystem:getName))
  (clientInfoHashtable:put abeClientInformationData.OSARCH (genericOperatingSystem:getArch))
  (clientInfoHashtable:put abeClientInformationData.OSVERSION (genericOperatingSystem:getVersion))
  (clientInfoHashtable:put abeClientInformationData.OS (tostring genericOperatingSystem))
  (var hardwareInterface (: (SystemHardwareFactory.getInstance) "getInstance" genericOperatingSystem))
  (var hardwareString (tostring hardwareInterface))
  (clientInfoHashtable:put abeClientInformationData.HARDWARE hardwareString)
  clientInfoHashtable)
(fn ClientInformation.isSameId [self alicenseId]
  (if (rawequal (self.tsUtil:compareTo (self:getLicenseId) alicenseId) 0)
    (do
      true)
    (do
      false)))
(fn ClientInformation.isLargerOrDifferentServerList [self list_jf]
  (var jf_ret_24 false)
  (var jf_val_24 nil)
  (var size (- (list_jf:size) 1))
  (var currentSize (- (self.licenseServers:size) 1))
  (if (> size currentSize)
    (do
      true)
    (do
      (for [index size 0 (- 1) &until jf_ret_24]
        (var newServerName (. list_jf.objectArray (+ index 1)))
        (for [index2 currentSize 0 (- 1) &until jf_ret_24]
          (var nextOldServerName (. self.licenseServers.objectArray (+ index 1)))
          (if (not (rawequal (self.tsUtil:compareTo newServerName nextOldServerName) 0))
            (do
              (set jf_ret_24 true) (set jf_val_24 true)))))
      (if jf_ret_24 jf_val_24
        (do
        false)))))
(fn ClientInformation.setHardSale [self hardSale]
  (set self.hardSale hardSale))
(fn ClientInformation.isHardSale [self]
  self.hardSale)
(fn ClientInformation.setOperatingSystemInterface [self operatingSystemInterface]
  (set self.operatingSystemInterface operatingSystemInterface))
(fn ClientInformation.setLicenseId [self licenseId]
  (set self.licenseId licenseId))
(fn ClientInformation.setLicenseServers [self licenseServers]
  (set self.licenseServers licenseServers))
(fn ClientInformation.toShortString [self]
  self.shortName)
ClientInformation

