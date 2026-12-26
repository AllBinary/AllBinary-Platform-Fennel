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
(var AbeClientLicense {})
(tset package.loaded "org.allbinary.logic.system.security.licensing.AbeClientLicense" AbeClientLicense)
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
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var AbeLicenseInterface (require "org.allbinary.logic.system.security.licensing.AbeLicenseInterface"))
(var AbeClientInformationData (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationData"))
(var LicenseType (java_lazy "org.allbinary.logic.system.security.licensing.LicenseType"))
(var LicenseTypeFactory (java_lazy "org.allbinary.logic.system.security.licensing.LicenseTypeFactory"))
(fn java_instanceof_interface [interface wanted depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (= interface wanted)
    (do
      true)
    (do
      (if (or (not= (type interface) "table") (> depth 32))
        (do
          false)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_instanceof_interface each_jf wanted (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            false)))))))
(fn java_instanceof [object class]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (set class (java_real class))
  (var metatable (getmetatable object))
  (while (and (not jf_ret_8) metatable)
    (if (= metatable class)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var interfaces (rawget metatable "java_interfaces"))
      (if (not= interfaces nil)
        (do
          (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
            (if (java_instanceof_interface each_jf class 0)
              (do
                (set jf_ret_8 true) (set jf_val_8 true))))))
      (when (not jf_ret_8)
        (var parent (getmetatable metatable))
        (set metatable (and parent (java_real parent.__index))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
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
(set AbeClientLicense.__index AbeClientLicense)
(set AbeClientLicense.className "AbeClientLicense")
(set AbeClientLicense.javaClassName "org.allbinary.logic.system.security.licensing.AbeClientLicense")
(set AbeClientLicense.java_implements " AbeLicenseInterface ")
(do
  (set AbeClientLicense.java_interfaces (fn []
      [AbeLicenseInterface])))
(fn AbeClientLicense._init_fields [self]
  (if (= self.hashtable_pAbeClientLicense nil)
    (do
      (set self.hashtable_pAbeClientLicense nil)))
  (if (= self.id_pAbeClientLicense nil)
    (do
      (set self.id_pAbeClientLicense nil)))
  (if (= self.servers_pAbeClientLicense nil)
    (do
      (set self.servers_pAbeClientLicense nil)))
  (if (= self.special_pAbeClientLicense nil)
    (do
      (set self.special_pAbeClientLicense nil)))
  (if (= self.licenseType_pAbeClientLicense nil)
    (do
      (set self.licenseType_pAbeClientLicense nil))))
(fn AbeClientLicense._jinit [self hashtable]
  (AbeClientLicense._init_fields self)
  (set self.hashtable_pAbeClientLicense (: (StdUtil.getInstance) "createHashtable"))
  (var abeClientInformationData (AbeClientInformationData.getInstance))
  (var keyValue (hashtable:get abeClientInformationData.KEY))
  (if (not (rawequal keyValue nil))
    (do
      (if (= (type keyValue) "string")
        (do
          (self.hashtable_pAbeClientLicense:put abeClientInformationData.KEY keyValue)))))
  (set self.id_pAbeClientLicense (hashtable:get abeClientInformationData.LICENSEID))
  (var vector (hashtable:get abeClientInformationData.LICENSESERVERS))
  (set self.servers_pAbeClientLicense (BasicArrayListD.new))
  (var size (vector:size))
  (for [index 0 (- size 1)]
    (self.servers_pAbeClientLicense:add (vector:get index)))
  (var stringUtil (StringUtil.getInstance))
  (self:setSpecial (stringUtil:getNonNull (hashtable:get abeClientInformationData.SPECIAL)))
  (var licenseTypeString (stringUtil:getNonNull (hashtable:get abeClientInformationData.LICENSE_TYPE)))
  (set self.licenseType_pAbeClientLicense (: (LicenseTypeFactory.getInstance) "getInstance" licenseTypeString))
  self)
(fn AbeClientLicense.new [...]
  (var self (setmetatable {} AbeClientLicense))
  (AbeClientLicense._jinit self ...)
  self)
(fn AbeClientLicense.hasRequiredKeys [resultHashtable]
  (var abeClientInformationData (AbeClientInformationData.getInstance))
  (if (and (and (and (resultHashtable:containsKey abeClientInformationData.LICENSEID) (resultHashtable:containsKey abeClientInformationData.LICENSESERVERS)) (resultHashtable:containsKey abeClientInformationData.KEY)) (resultHashtable:containsKey abeClientInformationData.LICENSE_TYPE))
    (do
      true)
    (do
      false)))
(fn AbeClientLicense.hasKey [self]
  (self:isValid))
(fn AbeClientLicense.getKey [self keyName]
  (self.hashtable_pAbeClientLicense:get keyName))
(fn AbeClientLicense.getLicenseId [self]
  self.id_pAbeClientLicense)
(fn AbeClientLicense.getServers [self]
  self.servers_pAbeClientLicense)
(fn AbeClientLicense.isValid [self]
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (if (not (pick-values 1 (stringValidationUtil:isEmpty (self:getKey (. (AbeClientInformationData.getInstance) "KEY")))))
    (do
      true)
    (do
      false)))
(fn AbeClientLicense.toString [self]
  (var stringBuffer (StringMaker.new))
  (var BREAK "<br/>")
  (stringBuffer:append "License Id: ")
  (stringBuffer:append (self:getLicenseId))
  (stringBuffer:append BREAK)
  (stringBuffer:append "Is Valid: ")
  (stringBuffer:appendboolean (self:isValid))
  (stringBuffer:append BREAK)
  (stringBuffer:append "Keys: ")
  (stringBuffer:append ((. (require "allbinary_java") "to_string") self.hashtable_pAbeClientLicense))
  (stringBuffer:append BREAK)
  (var serverVector (self:getServers))
  (var size (serverVector:size))
  (for [index 0 (- size 1)]
    (var nextServerString (serverVector:get index))
    (stringBuffer:append "Server: ")
    (stringBuffer:append nextServerString)
    (stringBuffer:append BREAK))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(do
  (set AbeClientLicense.__tostring (fn [self]
      (self:toString))))
(fn AbeClientLicense.setSpecial [self special]
  (set self.special_pAbeClientLicense special))
(fn AbeClientLicense.getSpecial [self]
  self.special_pAbeClientLicense)
(fn AbeClientLicense.getLicenseType [self]
  self.licenseType_pAbeClientLicense)
AbeClientLicense

