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
;; package org.allbinary.logic.system.hardware
(var NoHardware {})
(tset package.loaded "org.allbinary.logic.system.hardware.NoHardware" NoHardware)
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
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var HardwareComponentInterface (java_lazy "org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface"))
(var NoHardwareComponent (java_lazy "org.allbinary.logic.system.hardware.components.interfaces.NoHardwareComponent"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var HardwareInterface (require "org.allbinary.logic.system.hardware.HardwareInterface"))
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
(set NoHardware.__index NoHardware)
(set NoHardware.className "NoHardware")
(set NoHardware.javaClassName "org.allbinary.logic.system.hardware.NoHardware")
(set NoHardware.java_implements " HardwareInterface ")
(do
  (set NoHardware.java_interfaces (fn []
      [HardwareInterface])))
(fn NoHardware._jinit [self]
  self)
(fn NoHardware.new []
  (NoHardware._jinit (setmetatable {} NoHardware)))
(fn NoHardware.getInstance []
  NoHardware.instance_f)
(fn NoHardware.getComponent [self index]
  (NoHardwareComponent.getInstance))
(fn NoHardware.toString [self]
  "No Hardware")
(do
  (set NoHardware.__tostring (fn [self]
      (self:toString))))
(fn NoHardware.compareTo [self hardwareInterface]
  true)
(fn NoHardware.difference [self hardwareInterface]
  (. (StdUtil.getInstance) "NULL_TABLE"))
(set NoHardware.instance_f (NoHardware.new))
NoHardware

