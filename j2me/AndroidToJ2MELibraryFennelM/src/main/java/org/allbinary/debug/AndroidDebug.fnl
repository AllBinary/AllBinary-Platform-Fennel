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
;; package org.allbinary.debug
(var AndroidDebug {})
(tset package.loaded "org.allbinary.debug.AndroidDebug" AndroidDebug)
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
(var Debug (java_lazy "android.os.Debug"))
(var DebugInterface (require "org.allbinary.debug.DebugInterface"))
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
(set AndroidDebug.__index AndroidDebug)
(set AndroidDebug.className "AndroidDebug")
(set AndroidDebug.javaClassName "org.allbinary.debug.AndroidDebug")
(set AndroidDebug.java_implements " DebugInterface ")
(do
  (set AndroidDebug.java_interfaces (fn []
      [DebugInterface])))
(fn AndroidDebug._init_fields [self]
  (set self.startTime (. (require "java.lang.Long") "MAX_VALUE"))
  (set self.running false)
  (set self.bufferSize (* (* 32 1024) 1024)))
(fn AndroidDebug._jinit [self]
  (AndroidDebug._init_fields self)
  self)
(fn AndroidDebug.new []
  (AndroidDebug._jinit (setmetatable {} AndroidDebug)))
(fn AndroidDebug.start [self]
  (self:setStartTime ((. (require "java.lang.System") "currentTimeMillis")))
  (Debug.startMethodTracing "trace" self.bufferSize)
  (self:setRunning true)
  (values))
(fn AndroidDebug.stop [self]
  (set self.startTime (. (require "java.lang.Long") "MAX_VALUE"))
  (Debug.stopMethodTracing)
  (self:setRunning false)
  (values))
(fn AndroidDebug.getMaxTime [self]
  120000)
(fn AndroidDebug.setStartTime [self startTime]
  (set self.startTime startTime))
(fn AndroidDebug.getStartTime [self]
  self.startTime)
(fn AndroidDebug.setRunning [self running]
  (set self.running running))
(fn AndroidDebug.isRunning [self]
  self.running)
AndroidDebug

