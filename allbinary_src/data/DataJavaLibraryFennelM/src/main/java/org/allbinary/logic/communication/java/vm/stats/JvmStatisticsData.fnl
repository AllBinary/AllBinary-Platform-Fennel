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
(var JvmStatisticsData {})
(tset package.loaded "org.allbinary.logic.communication.java.vm.stats.JvmStatisticsData" JvmStatisticsData)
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
(set JvmStatisticsData.__index JvmStatisticsData)
(set JvmStatisticsData.className "JvmStatisticsData")
(set JvmStatisticsData.javaClassName "org.allbinary.logic.communication.java.vm.stats.JvmStatisticsData")
(fn JvmStatisticsData._jinit [self]
  self)
(fn JvmStatisticsData.new [...]
  (var self (setmetatable {} JvmStatisticsData))
  (JvmStatisticsData._jinit self ...)
  self)
(set JvmStatisticsData.JVM_STATISTICS "JVM_STATISTICS_")
(set JvmStatisticsData.NAME (.. ((. (require "allbinary_java") "to_string") JvmStatisticsData.JVM_STATISTICS) ((. (require "allbinary_java") "to_string") "NAME")))
(set JvmStatisticsData.TOTAL_MEMORY_BYTES (.. ((. (require "allbinary_java") "to_string") JvmStatisticsData.JVM_STATISTICS) ((. (require "allbinary_java") "to_string") "TOTAL_MEMORY_BYTES")))
(set JvmStatisticsData.TOTAL_MEMORY_KILOBYTES (.. ((. (require "allbinary_java") "to_string") JvmStatisticsData.JVM_STATISTICS) ((. (require "allbinary_java") "to_string") "TOTAL_MEMORY_KILOBYTES")))
(set JvmStatisticsData.TOTAL_MEMORY_MEGABYTES (.. ((. (require "allbinary_java") "to_string") JvmStatisticsData.JVM_STATISTICS) ((. (require "allbinary_java") "to_string") "TOTAL_MEMORY_MEGABYTES")))
(set JvmStatisticsData.FREE_MEMORY_BYTES (.. ((. (require "allbinary_java") "to_string") JvmStatisticsData.JVM_STATISTICS) ((. (require "allbinary_java") "to_string") "FREE_MEMORY_BYTES")))
(set JvmStatisticsData.FREE_MEMORY_KILOBYTES (.. ((. (require "allbinary_java") "to_string") JvmStatisticsData.JVM_STATISTICS) ((. (require "allbinary_java") "to_string") "FREE_MEMORY_KILOBYTES")))
(set JvmStatisticsData.FREE_MEMORY_MEGABYTES (.. ((. (require "allbinary_java") "to_string") JvmStatisticsData.JVM_STATISTICS) ((. (require "allbinary_java") "to_string") "FREE_MEMORY_MEGABYTES")))
(set JvmStatisticsData.MAX_MEMORY_BYTES (.. ((. (require "allbinary_java") "to_string") JvmStatisticsData.JVM_STATISTICS) ((. (require "allbinary_java") "to_string") "MAX_MEMORY_BYTES")))
(set JvmStatisticsData.MAX_MEMORY_KILOBYTES (.. ((. (require "allbinary_java") "to_string") JvmStatisticsData.JVM_STATISTICS) ((. (require "allbinary_java") "to_string") "MAX_MEMORY_KILOBYTES")))
(set JvmStatisticsData.MAX_MEMORY_MEGABYTES (.. ((. (require "allbinary_java") "to_string") JvmStatisticsData.JVM_STATISTICS) ((. (require "allbinary_java") "to_string") "MAX_MEMORY_MEGABYTES")))
(set JvmStatisticsData.NUMBER_OF_THREADS (.. ((. (require "allbinary_java") "to_string") JvmStatisticsData.JVM_STATISTICS) ((. (require "allbinary_java") "to_string") "NUMBER_OF_THREADS")))
JvmStatisticsData

