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
;; package org.allbinary.logic.system.hardware.components.interfaces
(var CpuInterface {})
(tset package.loaded "org.allbinary.logic.system.hardware.components.interfaces.CpuInterface" CpuInterface)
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
(set CpuInterface.__index CpuInterface)
(set CpuInterface.className "CpuInterface")
(set CpuInterface.javaClassName "org.allbinary.logic.system.hardware.components.interfaces.CpuInterface")
(fn CpuInterface.getProcessor [self]
  (error "abstract method getProcessor")
  (values))
(fn CpuInterface.getVendorId [self]
  (error "abstract method getVendorId")
  (values))
(fn CpuInterface.getCpuFamily [self]
  (error "abstract method getCpuFamily")
  (values))
(fn CpuInterface.getModel [self]
  (error "abstract method getModel")
  (values))
(fn CpuInterface.getModelName [self]
  (error "abstract method getModelName")
  (values))
(fn CpuInterface.getStepping [self]
  (error "abstract method getStepping")
  (values))
(fn CpuInterface.getCpuSpeed [self]
  (error "abstract method getCpuSpeed")
  (values))
(fn CpuInterface.getCacheSize [self]
  (error "abstract method getCacheSize")
  (values))
(fn CpuInterface.compareTo [self cpuInterface]
  (error "abstract method compareTo")
  (values))
CpuInterface

