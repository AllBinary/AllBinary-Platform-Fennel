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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set ClientInformation.__index ClientInformation)
(set ClientInformation.className "ClientInformation")
(set ClientInformation.javaClassName "org.allbinary.logic.system.security.licensing.ClientInformation")
(set ClientInformation.java_implements " AbeClientInformationInterface ")
(do
  (set ClientInformation.java_interfaces (fn []
      [AbeClientInformationInterface])))
(fn ClientInformation._init_fields [self]
  (set self.operatingSystemInterface_pClientInformation NoOperatingSystem.NO_OPERATING_SYSTEM)
  (set self.tsUtil_pClientInformation (TsUtil.getInstance))
  (if (= self.name_f_pClientInformation nil)
    (do
      (set self.name_f_pClientInformation nil)))
  (if (= self.shortName_pClientInformation nil)
    (do
      (set self.shortName_pClientInformation nil)))
  (if (= self.version_pClientInformation nil)
    (do
      (set self.version_pClientInformation nil)))
  (if (= self.specialName_pClientInformation nil)
    (do
      (set self.specialName_pClientInformation nil)))
  (set self.hardSale_pClientInformation true)
  (set self.licenseId_pClientInformation (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.licenseServers_pClientInformation (: (BasicArrayListUtil.getInstance) "getImmutableInstance")))
(fn ClientInformation._jinit [self name version specialName shortName]
  (ClientInformation._init_fields self)
  (set self.name_f_pClientInformation name)
  (set self.version_pClientInformation version)
  (set self.specialName_pClientInformation specialName)
  (set self.shortName_pClientInformation ((. (require "allbinary_java") "to_string") (: (: (: (StringMaker.new) "append" shortName) "append" (. (CommonSeps.getInstance) "UNDERSCORE")) "append" version)))
  (self:init)
  self)
(fn ClientInformation.new [...]
  (var self (setmetatable {} ClientInformation))
  (ClientInformation._jinit self ...)
  self)
(fn ClientInformation.init [self] nil)
(fn ClientInformation.getOperatingSystemInterface [self]
  self.operatingSystemInterface_pClientInformation)
(fn ClientInformation.getName [self]
  self.name_f_pClientInformation)
(fn ClientInformation.getSpecialName [self]
  self.specialName_pClientInformation)
(fn ClientInformation.getVersion [self]
  self.version_pClientInformation)
(fn ClientInformation.getLicenseId [self]
  self.licenseId_pClientInformation)
(fn ClientInformation.getLicenseServers [self]
  self.licenseServers_pClientInformation)
(fn ClientInformation.getLicenseServer [self index]
  (. self.licenseServers_pClientInformation.objectArray (+ index 1)))
(fn ClientInformation.getNumberOfLicenseServers [self]
  (self.licenseServers_pClientInformation:size))
(fn ClientInformation.toHashtable [self]
  (var abeClientInformationData (AbeClientInformationData.getInstance))
  (var genericOperatingSystem (self:getOperatingSystemInterface))
  (var clientInfoHashtable (: (StdUtil.getInstance) "createHashtable"))
  (clientInfoHashtable:put abeClientInformationData.NAME self.name_f_pClientInformation)
  (clientInfoHashtable:put abeClientInformationData.VERSION self.version_pClientInformation)
  (clientInfoHashtable:put abeClientInformationData.SPECIALNAME self.specialName_pClientInformation)
  (clientInfoHashtable:put abeClientInformationData.LICENSEID (self:getLicenseId))
  (clientInfoHashtable:put abeClientInformationData.OSNAME (genericOperatingSystem:getName))
  (clientInfoHashtable:put abeClientInformationData.OSARCH (genericOperatingSystem:getArch))
  (clientInfoHashtable:put abeClientInformationData.OSVERSION (genericOperatingSystem:getVersion))
  (clientInfoHashtable:put abeClientInformationData.OS ((. (require "allbinary_java") "to_string") genericOperatingSystem))
  (var hardwareInterface (: (SystemHardwareFactory.getInstance) "getInstance" genericOperatingSystem))
  (var hardwareString ((. (require "allbinary_java") "to_string") hardwareInterface))
  (clientInfoHashtable:put abeClientInformationData.HARDWARE hardwareString)
  clientInfoHashtable)
(fn ClientInformation.isSameId [self alicenseId]
  (if (rawequal (self.tsUtil_pClientInformation:compareTo (self:getLicenseId) alicenseId) 0)
    (do
      true)
    (do
      false)))
(fn ClientInformation.isLargerOrDifferentServerList [self list_jf]
  (var jf_ret_31 false)
  (var jf_val_31 nil)
  (var size (- (list_jf:size) 1))
  (var currentSize (- (self.licenseServers_pClientInformation:size) 1))
  (if (> size currentSize)
    (do
      true)
    (do
      (for [index size 0 (- 1) &until jf_ret_31]
        (var newServerName (. list_jf.objectArray (+ index 1)))
        (for [index2 currentSize 0 (- 1) &until jf_ret_31]
          (var nextOldServerName (. self.licenseServers_pClientInformation.objectArray (+ index 1)))
          (if (not (rawequal (self.tsUtil_pClientInformation:compareTo newServerName nextOldServerName) 0))
            (do
              (set jf_ret_31 true) (set jf_val_31 true)))))
      (if jf_ret_31 jf_val_31
        (do
        false)))))
(fn ClientInformation.setHardSale [self hardSale]
  (set self.hardSale_pClientInformation hardSale))
(fn ClientInformation.isHardSale [self]
  self.hardSale_pClientInformation)
(fn ClientInformation.setOperatingSystemInterface [self operatingSystemInterface]
  (set self.operatingSystemInterface_pClientInformation operatingSystemInterface))
(fn ClientInformation.setLicenseId [self licenseId]
  (set self.licenseId_pClientInformation licenseId))
(fn ClientInformation.setLicenseServers [self licenseServers]
  (set self.licenseServers_pClientInformation licenseServers))
(fn ClientInformation.toShortString [self]
  self.shortName_pClientInformation)
ClientInformation

