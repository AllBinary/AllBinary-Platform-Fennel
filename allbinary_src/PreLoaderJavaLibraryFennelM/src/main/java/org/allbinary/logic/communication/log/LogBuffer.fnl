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
;; package org.allbinary.logic.communication.log
(var LogBuffer {})
(tset package.loaded "org.allbinary.logic.communication.log.LogBuffer" LogBuffer)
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
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var Log (java_lazy "org.allbinary.logic.communication.log.Log"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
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
(set LogBuffer.__index LogBuffer)
(set LogBuffer.className "LogBuffer")
(set LogBuffer.javaClassName "org.allbinary.logic.communication.log.LogBuffer")
(fn LogBuffer._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.logEntryVector nil)
    (do
      (set self.logEntryVector nil))))
(fn LogBuffer._jinit [self]
  (LogBuffer._init_fields self)
  (set self.logEntryVector (BasicArrayListD.new))
  self)
(fn LogBuffer.new [...]
  (var self (setmetatable {} LogBuffer))
  (LogBuffer._jinit self ...)
  self)
(fn LogBuffer.add [self log]
  (self.logEntryVector:add log)
  (values))
(fn LogBuffer.logAll [self]
  (var size (self.logEntryVector:size))
  (for [index 0 (- size 1)]
    (var log (self.logEntryVector:get index))
    (self.logUtil:putL log)))
LogBuffer

