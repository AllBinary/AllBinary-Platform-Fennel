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
(fn java_instanceof [object class]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var class class)
  (set class (java_real class))
  (var metatable (getmetatable object))
  (while (and (not jf_ret_6) metatable)
    (if (= metatable class)
      (do
        (set jf_ret_6 true) (set jf_val_6 true)))
    (when (not jf_ret_6)
      (var parent (getmetatable metatable))
      (set metatable (and parent parent.__index))))
  (if jf_ret_6 jf_val_6
    (do
    false)))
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
(set AbeClientLicense.__index AbeClientLicense)
(set AbeClientLicense.className "AbeClientLicense")
(set AbeClientLicense.javaClassName "org.allbinary.logic.system.security.licensing.AbeClientLicense")
(set AbeClientLicense.java_implements " AbeLicenseInterface ")
(do
  (set AbeClientLicense.java_interfaces (fn []
      [AbeLicenseInterface])))
(fn AbeClientLicense._init_fields [self]
  (if (= self.hashtable nil)
    (do
      (set self.hashtable nil)))
  (if (= self.id nil)
    (do
      (set self.id nil)))
  (if (= self.servers nil)
    (do
      (set self.servers nil)))
  (if (= self.special nil)
    (do
      (set self.special nil)))
  (if (= self.licenseType nil)
    (do
      (set self.licenseType nil))))
(fn AbeClientLicense._jinit [self hashtable]
  (AbeClientLicense._init_fields self)
  (set self.hashtable (: (StdUtil.getInstance) "createHashtable"))
  (var abeClientInformationData (AbeClientInformationData.getInstance))
  (var keyValue (hashtable:get abeClientInformationData.KEY))
  (if (not (rawequal keyValue nil))
    (do
      (if (java_instanceof keyValue String)
        (do
          (self.hashtable:put abeClientInformationData.KEY keyValue)))))
  (set self.id (hashtable:get abeClientInformationData.LICENSEID))
  (var vector (hashtable:get abeClientInformationData.LICENSESERVERS))
  (set self.servers (BasicArrayListD.new))
  (var size (vector:size))
  (for [index 0 (- size 1)]
    (self.servers:add (vector:get index)))
  (var stringUtil (StringUtil.getInstance))
  (self:setSpecial (stringUtil:getNonNull (hashtable:get abeClientInformationData.SPECIAL)))
  (var licenseTypeString (stringUtil:getNonNull (hashtable:get abeClientInformationData.LICENSE_TYPE)))
  (set self.licenseType (: (LicenseTypeFactory.getInstance) "getInstance" licenseTypeString))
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
  (self.hashtable:get keyName))
(fn AbeClientLicense.getLicenseId [self]
  self.id)
(fn AbeClientLicense.getServers [self]
  self.servers)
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
  (stringBuffer:append (tostring self.hashtable))
  (stringBuffer:append BREAK)
  (var serverVector (self:getServers))
  (var size (serverVector:size))
  (for [index 0 (- size 1)]
    (var nextServerString (serverVector:get index))
    (stringBuffer:append "Server: ")
    (stringBuffer:append nextServerString)
    (stringBuffer:append BREAK))
  (tostring stringBuffer))
(do
  (set AbeClientLicense.__tostring (fn [self]
      (self:toString))))
(fn AbeClientLicense.setSpecial [self special]
  (set self.special special))
(fn AbeClientLicense.getSpecial [self]
  self.special)
(fn AbeClientLicense.getLicenseType [self]
  self.licenseType)
AbeClientLicense

