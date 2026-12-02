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
(var Usb {})
(tset package.loaded "org.allbinary.logic.system.hardware.components.linux.Usb" Usb)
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
(var HardwareComponentInterface (java_lazy "org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface"))
(var UsbInterface (java_lazy "org.allbinary.logic.system.hardware.components.interfaces.UsbInterface"))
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
(set Usb.__index Usb)
(set Usb.className "Usb")
(set Usb.javaClassName "org.allbinary.logic.system.hardware.components.linux.Usb")
(set Usb.java_implements " HardwareComponentInterface UsbInterface ")
(do
  (set Usb.java_interfaces (fn []
      [HardwareComponentInterface UsbInterface])))
(fn Usb._init_fields [self]
  (if (= self.data nil)
    (do
      (set self.data nil))))
(fn Usb._jinit [self data]
  (Usb._init_fields self)
  (set self.data data)
  self)
(fn Usb.new [...]
  (var self (setmetatable {} Usb))
  (Usb._jinit self ...)
  self)
(fn Usb.compareTo [self componentInterface]
  true)
(fn Usb.toString [self]
  self.data)
(do
  (set Usb.__tostring (fn [self]
      (self:toString))))
Usb

