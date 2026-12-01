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
;; package org.allbinary.logic.communication.java.vm.stats
(var JvmStatistics {})
(tset package.loaded "org.allbinary.logic.communication.java.vm.stats.JvmStatistics" JvmStatistics)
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
(set JvmStatistics.__index JvmStatistics)
(set JvmStatistics.className "JvmStatistics")
(set JvmStatistics.javaClassName "org.allbinary.logic.communication.java.vm.stats.JvmStatistics")
(fn JvmStatistics._init_fields [self]
  (if (= self.runtime nil)
    (do
      (set self.runtime nil))))
(fn JvmStatistics._jinit [self]
  (JvmStatistics._init_fields self)
  (set self.runtime ((. (require "java.lang.Runtime") "getRuntime")))
  self)
(fn JvmStatistics.new [...]
  (var self (setmetatable {} JvmStatistics))
  (JvmStatistics._jinit self ...)
  self)
(fn JvmStatistics.getFreeMemoryBytes [self]
  (self.runtime:freeMemory))
(fn JvmStatistics.getFreeMemoryKilobytes [self]
  (java_idiv (self:getFreeMemoryBytes) 1024))
(fn JvmStatistics.getFreeMemoryMegabytes [self]
  (java_idiv (self:getFreeMemoryKilobytes) 1024))
(fn JvmStatistics.getMaxMemoryBytes [self]
  (self.runtime:maxMemory))
(fn JvmStatistics.getMaxMemoryKilobytes [self]
  (java_idiv (self:getMaxMemoryBytes) 1024))
(fn JvmStatistics.getMaxMemoryMegabytes [self]
  (java_idiv (self:getMaxMemoryKilobytes) 1024))
(fn JvmStatistics.getTotalMemoryBytes [self]
  (self.runtime:totalMemory))
(fn JvmStatistics.getTotalMemoryKilobytes [self]
  (java_idiv (self:getTotalMemoryBytes) 1024))
(fn JvmStatistics.getTotalMemoryMegabytes [self]
  (java_idiv (self:getTotalMemoryKilobytes) 1024))
(fn JvmStatistics.getFreeMemoryBytesLong [self]
  (self:getFreeMemoryBytes))
(fn JvmStatistics.getFreeMemoryKilobytesLong [self]
  (self:getFreeMemoryKilobytes))
(fn JvmStatistics.getFreeMemoryMegabytesLong [self]
  (self:getFreeMemoryMegabytes))
(fn JvmStatistics.getMaxMemoryBytesLong [self]
  (self:getMaxMemoryBytes))
(fn JvmStatistics.getMaxMemoryKilobytesLong [self]
  (self:getMaxMemoryKilobytes))
(fn JvmStatistics.getMaxMemoryMegabytesLong [self]
  (self:getMaxMemoryMegabytes))
(fn JvmStatistics.getTotalMemoryBytesLong [self]
  (self:getTotalMemoryBytes))
(fn JvmStatistics.getTotalMemoryKilobytesLong [self]
  (self:getTotalMemoryKilobytes))
(fn JvmStatistics.getTotalMemoryMegabytesLong [self]
  (self:getTotalMemoryMegabytes))
(fn JvmStatistics.getFreeMemoryBytesString [self]
  (tostring (self:getFreeMemoryBytesLong)))
(fn JvmStatistics.getFreeMemoryKilobytesString [self]
  (tostring (self:getFreeMemoryKilobytesLong)))
(fn JvmStatistics.getFreeMemoryMegabytesString [self]
  (tostring (self:getFreeMemoryMegabytesLong)))
(fn JvmStatistics.getMaxMemoryBytesString [self]
  (tostring (self:getMaxMemoryBytesLong)))
(fn JvmStatistics.getMaxMemoryKilobytesString [self]
  (tostring (self:getMaxMemoryKilobytesLong)))
(fn JvmStatistics.getMaxMemoryMegabytesString [self]
  (tostring (self:getMaxMemoryMegabytesLong)))
(fn JvmStatistics.getTotalMemoryBytesString [self]
  (tostring (self:getTotalMemoryBytesLong)))
(fn JvmStatistics.getTotalMemoryKilobytesString [self]
  (tostring (self:getTotalMemoryKilobytesLong)))
(fn JvmStatistics.getTotalMemoryMegabytesString [self]
  (tostring (self:getTotalMemoryMegabytesLong)))
(fn JvmStatistics.getNumberOfThreads [self]
  ((. (require "java.lang.Thread") "activeCount")))
(fn JvmStatistics.getNumberOfThreadsLong [self]
  (self:getNumberOfThreads))
(fn JvmStatistics.getNumberOfThreadsString [self]
  (tostring (self:getNumberOfThreadsLong)))
(fn JvmStatistics.collectGarbage [self]
  (self.runtime:gc)
  (values))
JvmStatistics

