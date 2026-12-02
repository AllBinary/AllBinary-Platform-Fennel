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
(var Bridge {})
(tset package.loaded "org.allbinary.logic.system.hardware.components.linux.Bridge" Bridge)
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
(var BridgeInterface (java_lazy "org.allbinary.logic.system.hardware.components.interfaces.BridgeInterface"))
(var HardwareComponentInterface (java_lazy "org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface"))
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
(set Bridge.__index Bridge)
(set Bridge.className "Bridge")
(set Bridge.javaClassName "org.allbinary.logic.system.hardware.components.linux.Bridge")
(set Bridge.java_implements " HardwareComponentInterface BridgeInterface ")
(do
  (set Bridge.java_interfaces (fn []
      [HardwareComponentInterface BridgeInterface])))
(fn Bridge._init_fields [self]
  (if (= self.data nil)
    (do
      (set self.data nil))))
(fn Bridge._jinit [self data]
  (Bridge._init_fields self)
  (set self.data data)
  self)
(fn Bridge.new [...]
  (var self (setmetatable {} Bridge))
  (Bridge._jinit self ...)
  self)
(fn Bridge.compareTo [self componentInterface]
  true)
(fn Bridge.toString [self]
  self.data)
(do
  (set Bridge.__tostring (fn [self]
      (self:toString))))
Bridge

