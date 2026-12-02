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
(var OperatingSystemInterface {})
(tset package.loaded "org.allbinary.logic.system.os.OperatingSystemInterface" OperatingSystemInterface)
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
(set OperatingSystemInterface.__index OperatingSystemInterface)
(set OperatingSystemInterface.className "OperatingSystemInterface")
(set OperatingSystemInterface.javaClassName "org.allbinary.logic.system.os.OperatingSystemInterface")
(fn OperatingSystemInterface.getName [self]
  (error "abstract method getName")
  (values))
(fn OperatingSystemInterface.getVersion [self]
  (error "abstract method getVersion")
  (values))
(fn OperatingSystemInterface.getArch [self]
  (error "abstract method getArch")
  (values))
(fn OperatingSystemInterface.getCharacterSet [self]
  (error "abstract method getCharacterSet")
  (values))
(fn OperatingSystemInterface.isOverScan [self]
  (error "abstract method isOverScan")
  (values))
(fn OperatingSystemInterface.getOverScanXPercent [self]
  (error "abstract method getOverScanXPercent")
  (values))
(fn OperatingSystemInterface.getOverScanYPercent [self]
  (error "abstract method getOverScanYPercent")
  (values))
(fn OperatingSystemInterface.isScalable [self]
  (error "abstract method isScalable")
  (values))
(fn OperatingSystemInterface.isAutoHide [self]
  (error "abstract method isAutoHide")
  (values))
(fn OperatingSystemInterface.toString [self]
  (error "abstract method toString")
  (values))
(do
  (set OperatingSystemInterface.__tostring (fn [self]
      (self:toString))))
OperatingSystemInterface

