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
(var NoDebug {})
(tset package.loaded "org.allbinary.debug.NoDebug" NoDebug)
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
(set NoDebug.__index NoDebug)
(set NoDebug.className "NoDebug")
(set NoDebug.javaClassName "org.allbinary.debug.NoDebug")
(set NoDebug.java_implements " DebugInterface ")
(do
  (set NoDebug.java_interfaces (fn []
      [DebugInterface])))
(fn NoDebug._jinit [self]
  self)
(fn NoDebug.new []
  (NoDebug._jinit (setmetatable {} NoDebug)))
(fn NoDebug.getInstance []
  NoDebug.SINGLETON)
(fn NoDebug.start [self] nil)
(fn NoDebug.stop [self] nil)
(fn NoDebug.getMaxTime [self]
  10000)
(fn NoDebug.getStartTime [self]
  0)
(fn NoDebug.isRunning [self]
  false)
(set NoDebug.SINGLETON (NoDebug.new))
NoDebug

