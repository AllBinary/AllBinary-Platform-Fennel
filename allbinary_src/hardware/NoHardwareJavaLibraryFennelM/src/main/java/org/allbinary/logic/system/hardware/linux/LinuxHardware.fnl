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
;; package org.allbinary.logic.system.hardware.linux
(var LinuxHardware {})
(tset package.loaded "org.allbinary.logic.system.hardware.linux.LinuxHardware" LinuxHardware)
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
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var HardwareInterface (java_lazy "org.allbinary.logic.system.hardware.HardwareInterface"))
(var BridgeInterface (java_lazy "org.allbinary.logic.system.hardware.components.interfaces.BridgeInterface"))
(var CpuInterface (java_lazy "org.allbinary.logic.system.hardware.components.interfaces.CpuInterface"))
(var EthernetInterface (java_lazy "org.allbinary.logic.system.hardware.components.interfaces.EthernetInterface"))
(var FireWireInterface (java_lazy "org.allbinary.logic.system.hardware.components.interfaces.FireWireInterface"))
(var HardDriveControllerInterface (java_lazy "org.allbinary.logic.system.hardware.components.interfaces.HardDriveControllerInterface"))
(var HardDriveInterface (java_lazy "org.allbinary.logic.system.hardware.components.interfaces.HardDriveInterface"))
(var HardwareComponentInterface (java_lazy "org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface"))
(var MachineAccessControlAddressInterface (java_lazy "org.allbinary.logic.system.hardware.components.interfaces.MachineAccessControlAddressInterface"))
(var MediaInterface (java_lazy "org.allbinary.logic.system.hardware.components.interfaces.MediaInterface"))
(var MonitorInterface (java_lazy "org.allbinary.logic.system.hardware.components.interfaces.MonitorInterface"))
(var UsbInterface (java_lazy "org.allbinary.logic.system.hardware.components.interfaces.UsbInterface"))
(var VideoInterface (java_lazy "org.allbinary.logic.system.hardware.components.interfaces.VideoInterface"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set LinuxHardware.__index LinuxHardware)
(set LinuxHardware.className "LinuxHardware")
(set LinuxHardware.javaClassName "org.allbinary.logic.system.hardware.linux.LinuxHardware")
(set LinuxHardware.java_implements " HardwareInterface ")
(do
  (set LinuxHardware.java_interfaces (fn []
      [HardwareInterface])))
(fn LinuxHardware._jinit [self]
  self)
(fn LinuxHardware.new [...]
  (var self (setmetatable {} LinuxHardware))
  (LinuxHardware._jinit self ...)
  self)
(fn LinuxHardware.getMultimedia [self index]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn LinuxHardware.getBridge [self index]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn LinuxHardware.getCpu [self index]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn LinuxHardware.getEthernet [self index]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn LinuxHardware.getFireWire [self index]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn LinuxHardware.getHardDriveController [self index]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn LinuxHardware.getHardDrive [self index]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn LinuxHardware.getMachineAccessControlAddress [self index]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn LinuxHardware.getMonitor [self index]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn LinuxHardware.getUsb [self index]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn LinuxHardware.getVideo [self index]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn LinuxHardware.getComponent [self index]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn LinuxHardware.toString [self]
  (. (StringUtil.getInstance) "EMPTY_STRING"))
(do
  (set LinuxHardware.__tostring (fn [self]
      (self:toString))))
(fn LinuxHardware.compareTo [self hardwareInterface]
  true)
(fn LinuxHardware.difference [self hardwareInterface]
  (. (StdUtil.getInstance) "NULL_TABLE"))
(fn LinuxHardware.isNextHardware [self nextLine]
  false)
LinuxHardware

