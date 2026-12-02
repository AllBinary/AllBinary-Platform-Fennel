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
(var AbeNoLicense {})
(tset package.loaded "org.allbinary.logic.system.security.licensing.AbeNoLicense" AbeNoLicense)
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
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var AbeLicenseInterface (require "org.allbinary.logic.system.security.licensing.AbeLicenseInterface"))
(var LicenseType (java_lazy "org.allbinary.logic.system.security.licensing.LicenseType"))
(var LicenseTypeFactory (java_lazy "org.allbinary.logic.system.security.licensing.LicenseTypeFactory"))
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
(set AbeNoLicense.__index AbeNoLicense)
(set AbeNoLicense.className "AbeNoLicense")
(set AbeNoLicense.javaClassName "org.allbinary.logic.system.security.licensing.AbeNoLicense")
(set AbeNoLicense.java_implements " AbeLicenseInterface ")
(do
  (set AbeNoLicense.java_interfaces (fn []
      [AbeLicenseInterface])))
(fn AbeNoLicense._init_fields [self]
  (set self.serverVector (BasicArrayListD.new)))
(fn AbeNoLicense._jinit [self]
  (AbeNoLicense._init_fields self)
  self)
(fn AbeNoLicense.new [...]
  (var self (setmetatable {} AbeNoLicense))
  (AbeNoLicense._jinit self ...)
  self)
(fn AbeNoLicense.getInstance []
  AbeNoLicense.abeNoLicense)
(fn AbeNoLicense.hasKey [self]
  false)
(fn AbeNoLicense.getKey [self keyName]
  (. (StringUtil.getInstance) "EMPTY_STRING"))
(fn AbeNoLicense.getLicenseId [self]
  (. (StringUtil.getInstance) "EMPTY_STRING"))
(fn AbeNoLicense.getSpecial [self]
  (. (StringUtil.getInstance) "EMPTY_STRING"))
(fn AbeNoLicense.getServers [self]
  self.serverVector)
(fn AbeNoLicense.isValid [self]
  false)
(fn AbeNoLicense.getLicenseType [self]
  (. (LicenseTypeFactory.getInstance) "UNKNOWN"))
(set AbeNoLicense.abeNoLicense (AbeNoLicense.new))
AbeNoLicense

