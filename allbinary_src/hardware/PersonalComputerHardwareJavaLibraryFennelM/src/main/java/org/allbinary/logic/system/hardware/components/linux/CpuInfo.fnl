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
;; package org.allbinary.logic.system.hardware.components.linux
(var CpuInfo {})
(tset package.loaded "org.allbinary.logic.system.hardware.components.linux.CpuInfo" CpuInfo)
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
(set CpuInfo.__index CpuInfo)
(set CpuInfo.className "CpuInfo")
(set CpuInfo.javaClassName "org.allbinary.logic.system.hardware.components.linux.CpuInfo")
(fn CpuInfo._init_fields [self]
  (if (= self.name_f nil)
    (do
      (set self.name_f nil))))
(fn CpuInfo._jinit [self name]
  (CpuInfo._init_fields self)
  (set self.name_f name)
  self)
(fn CpuInfo.new [...]
  (var self (setmetatable {} CpuInfo))
  (CpuInfo._jinit self ...)
  self)
(fn CpuInfo.toString [self]
  self.name_f)
(do
  (set CpuInfo.__tostring (fn [self]
      (self:toString))))
(set CpuInfo.PROCESSOR (CpuInfo.new "processor"))
(set CpuInfo.VENDORID (CpuInfo.new "vendor_id"))
(set CpuInfo.CPUFAMILY (CpuInfo.new "cpu family"))
(set CpuInfo.MODEL (CpuInfo.new "model"))
(set CpuInfo.MODELNAME (CpuInfo.new "model name"))
(set CpuInfo.STEPPING (CpuInfo.new "stepping"))
(set CpuInfo.CPUMHZ (CpuInfo.new "cpu MHz"))
(set CpuInfo.CACHESIZE (CpuInfo.new "cache size"))
(set CpuInfo.FDIVBUG (CpuInfo.new "fdiv_bug"))
(set CpuInfo.HLTBUG (CpuInfo.new "hlt_bug"))
(set CpuInfo.F00FBUG (CpuInfo.new "f00f_bug"))
(set CpuInfo.COMABUG (CpuInfo.new "coma_bug"))
(set CpuInfo.FPU (CpuInfo.new "fpu"))
(set CpuInfo.FPUEXCEPTION (CpuInfo.new "fpu_exception"))
(set CpuInfo.CPUIDLEVEL (CpuInfo.new "cache size"))
(set CpuInfo.WP (CpuInfo.new "yes"))
(set CpuInfo.FLAGS (CpuInfo.new "flags"))
(set CpuInfo.BOGOMIPS (CpuInfo.new "bogomips"))
CpuInfo

