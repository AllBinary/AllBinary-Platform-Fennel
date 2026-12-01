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
(var AbeClientInformationData {})
(tset package.loaded "org.allbinary.logic.system.security.licensing.AbeClientInformationData" AbeClientInformationData)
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
(set AbeClientInformationData.__index AbeClientInformationData)
(set AbeClientInformationData.className "AbeClientInformationData")
(set AbeClientInformationData.javaClassName "org.allbinary.logic.system.security.licensing.AbeClientInformationData")
(fn AbeClientInformationData._init_fields [self]
  (set self.KEY "KEY")
  (set self.NAME "NAME")
  (set self.VERSION "VERSION")
  (set self.SPECIALNAME "SPECIALNAME")
  (set self.LICENSEID "LICENSEID")
  (set self.LICENSE_TYPE "LICENSETYPE")
  (set self.PREVIOUSLICENSEID "PREVIOUSLICENSEID")
  (set self.OSNAME "OSNAME")
  (set self.OSARCH "OSARCH")
  (set self.OSVERSION "OSVERSION")
  (set self.OS "OS")
  (set self.HARDWARE "HARDWARE")
  (set self.LICENSESERVERS "LICENSESERVERS")
  (set self.NEWLICENSE "NEWLICENSE")
  (set self.ISNEW "ISNEW")
  (set self.SPECIAL "SPECIAL"))
(fn AbeClientInformationData.getInstance []
  AbeClientInformationData.instance_f)
(fn AbeClientInformationData._jinit [self]
  (AbeClientInformationData._init_fields self)
  self)
(fn AbeClientInformationData.new [...]
  (var self (setmetatable {} AbeClientInformationData))
  (AbeClientInformationData._jinit self ...)
  self)
(set AbeClientInformationData.instance_f (AbeClientInformationData.new))
AbeClientInformationData

