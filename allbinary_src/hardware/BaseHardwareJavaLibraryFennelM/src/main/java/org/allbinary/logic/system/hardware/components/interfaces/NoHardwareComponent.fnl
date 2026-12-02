;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
(var NoHardwareComponent {})
(tset package.loaded "org.allbinary.logic.system.hardware.components.interfaces.NoHardwareComponent" NoHardwareComponent)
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
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var HardwareComponentInterface (require "org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface"))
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
(set NoHardwareComponent.__index NoHardwareComponent)
(set NoHardwareComponent.className "NoHardwareComponent")
(set NoHardwareComponent.javaClassName "org.allbinary.logic.system.hardware.components.interfaces.NoHardwareComponent")
(set NoHardwareComponent.java_implements " HardwareComponentInterface ")
(do
  (set NoHardwareComponent.java_interfaces (fn []
      [HardwareComponentInterface])))
(fn NoHardwareComponent._jinit [self]
  self)
(fn NoHardwareComponent.new []
  (NoHardwareComponent._jinit (setmetatable {} NoHardwareComponent)))
(fn NoHardwareComponent.getInstance []
  NoHardwareComponent.instance_f)
(fn NoHardwareComponent.compareTo [self componentInterface]
  (if (rawequal self componentInterface)
    (do
      true)
    (do
      false)))
(fn NoHardwareComponent.toString [self]
  (. (StringUtil.getInstance) "NULL_STRING"))
(do
  (set NoHardwareComponent.__tostring (fn [self]
      (self:toString))))
(set NoHardwareComponent.instance_f (NoHardwareComponent.new))
NoHardwareComponent

