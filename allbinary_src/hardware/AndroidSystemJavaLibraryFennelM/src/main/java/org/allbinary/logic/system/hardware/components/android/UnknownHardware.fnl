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
;; package org.allbinary.logic.system.hardware.components.android
(var UnknownHardware {})
(tset package.loaded "org.allbinary.logic.system.hardware.components.android.UnknownHardware" UnknownHardware)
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
(set UnknownHardware.__index UnknownHardware)
(set UnknownHardware.className "UnknownHardware")
(set UnknownHardware.javaClassName "org.allbinary.logic.system.hardware.components.android.UnknownHardware")
(set UnknownHardware.java_implements " HardwareComponentInterface ")
(do
  (set UnknownHardware.java_interfaces (fn []
      [HardwareComponentInterface])))
(fn UnknownHardware._init_fields [self]
  (if (= self.data nil)
    (do
      (set self.data nil))))
(fn UnknownHardware._jinit [self data]
  (UnknownHardware._init_fields self)
  (set self.data data)
  self)
(fn UnknownHardware.new [...]
  (var self (setmetatable {} UnknownHardware))
  (UnknownHardware._jinit self ...)
  self)
(fn UnknownHardware.compareTo [self componentInterface]
  true)
(fn UnknownHardware.toString [self]
  self.data)
(do
  (set UnknownHardware.__tostring (fn [self]
      (self:toString))))
UnknownHardware

