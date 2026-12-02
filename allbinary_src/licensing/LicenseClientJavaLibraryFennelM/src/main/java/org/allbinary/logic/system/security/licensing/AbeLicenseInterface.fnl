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
(var AbeLicenseInterface {})
(tset package.loaded "org.allbinary.logic.system.security.licensing.AbeLicenseInterface" AbeLicenseInterface)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var LicenseType (java_lazy "org.allbinary.logic.system.security.licensing.LicenseType"))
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
(set AbeLicenseInterface.__index AbeLicenseInterface)
(set AbeLicenseInterface.className "AbeLicenseInterface")
(set AbeLicenseInterface.javaClassName "org.allbinary.logic.system.security.licensing.AbeLicenseInterface")
(fn AbeLicenseInterface.hasKey [self]
  (error "abstract method hasKey")
  (values))
(fn AbeLicenseInterface.getKey [self keyName]
  (error "abstract method getKey")
  (values))
(fn AbeLicenseInterface.getLicenseId [self]
  (error "abstract method getLicenseId")
  (values))
(fn AbeLicenseInterface.getServers [self]
  (error "abstract method getServers")
  (values))
(fn AbeLicenseInterface.getSpecial [self]
  (error "abstract method getSpecial")
  (values))
(fn AbeLicenseInterface.getLicenseType [self]
  (error "abstract method getLicenseType")
  (values))
(fn AbeLicenseInterface.isValid [self]
  (error "abstract method isValid")
  (values))
(fn AbeLicenseInterface.toString [self]
  (error "abstract method toString")
  (values))
(do
  (set AbeLicenseInterface.__tostring (fn [self]
      (self:toString))))
AbeLicenseInterface

