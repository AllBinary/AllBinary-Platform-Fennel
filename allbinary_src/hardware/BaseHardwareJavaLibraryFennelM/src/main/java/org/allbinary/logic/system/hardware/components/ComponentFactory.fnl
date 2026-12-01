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
;; package org.allbinary.logic.system.hardware.components
(var ComponentFactory {})
(tset package.loaded "org.allbinary.logic.system.hardware.components.ComponentFactory" ComponentFactory)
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
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Component (java_lazy "org.allbinary.logic.system.hardware.components.Component"))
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
(set ComponentFactory.__index ComponentFactory)
(set ComponentFactory.className "ComponentFactory")
(set ComponentFactory.javaClassName "org.allbinary.logic.system.hardware.components.ComponentFactory")
(fn ComponentFactory._init_fields [self]
  (set self.VGA (Component.new "VGA"))
  (set self.IDE (Component.new "IDE"))
  (set self.SCSI (Component.new "SCSI"))
  (set self.BRIDGE (Component.new "bridge"))
  (set self.ETHERNET (Component.new "Ethernet"))
  (set self.USB (Component.new "USB"))
  (set self.MULTIMEDIA (Component.new "Multimedia"))
  (set self.PCI (Component.new "PCI"))
  (set self.RAID (Component.new "RAID"))
  (set self.SMBUS (Component.new "SMBus"))
  (set self.PIC (Component.new "PIC"))
  (set self.Class (Component.new "Class"))
  (set self.UNKNOWN (Component.new (. (CommonStrings.getInstance) "UNKNOWN"))))
(fn ComponentFactory._jinit [self]
  (ComponentFactory._init_fields self)
  self)
(fn ComponentFactory.new []
  (ComponentFactory._jinit (setmetatable {} ComponentFactory)))
(fn ComponentFactory.getInstance []
  ComponentFactory.instance_f)
(set ComponentFactory.instance_f (ComponentFactory.new))
ComponentFactory

