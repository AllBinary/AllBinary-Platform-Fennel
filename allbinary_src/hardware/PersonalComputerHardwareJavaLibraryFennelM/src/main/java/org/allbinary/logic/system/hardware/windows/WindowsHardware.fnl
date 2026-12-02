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
;; package org.allbinary.logic.system.hardware.windows
(var WindowsHardware {})
(tset package.loaded "org.allbinary.logic.system.hardware.windows.WindowsHardware" WindowsHardware)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var HardwareInterface (java_lazy "org.allbinary.logic.system.hardware.HardwareInterface"))
(var ComponentFactory (java_lazy "org.allbinary.logic.system.hardware.components.ComponentFactory"))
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
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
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
(set WindowsHardware.__index WindowsHardware)
(set WindowsHardware.className "WindowsHardware")
(set WindowsHardware.javaClassName "org.allbinary.logic.system.hardware.windows.WindowsHardware")
(set WindowsHardware.java_implements " HardwareInterface ")
(do
  (set WindowsHardware.java_interfaces (fn []
      [HardwareInterface])))
(fn WindowsHardware._init_fields [self]
  (if (= self.componentInterfaceVector nil)
    (do
      (set self.componentInterfaceVector nil)))
  (if (= self.videoInterfaceVector nil)
    (do
      (set self.videoInterfaceVector nil)))
  (if (= self.hardDriveControllerInterfaceVector nil)
    (do
      (set self.hardDriveControllerInterfaceVector nil)))
  (if (= self.cpuInterfaceVector nil)
    (do
      (set self.cpuInterfaceVector nil)))
  (if (= self.usbInterfaceVector nil)
    (do
      (set self.usbInterfaceVector nil)))
  (if (= self.ethernetInterfaceVector nil)
    (do
      (set self.ethernetInterfaceVector nil)))
  (if (= self.multimediaInterfaceVector nil)
    (do
      (set self.multimediaInterfaceVector nil)))
  (if (= self.fireWireInterfaceVector nil)
    (do
      (set self.fireWireInterfaceVector nil)))
  (if (= self.bridgeInterfaceVector nil)
    (do
      (set self.bridgeInterfaceVector nil)))
  (if (= self.hardDriveInterfaceVector nil)
    (do
      (set self.hardDriveInterfaceVector nil)))
  (if (= self.macInterfaceVector nil)
    (do
      (set self.macInterfaceVector nil)))
  (if (= self.monitorInterfaceVector nil)
    (do
      (set self.monitorInterfaceVector nil)))
  (set self.NAME "Windows Hardware Profile")
  (set self.MINHARDWARE 0)
  (set self.componentFactory (ComponentFactory.getInstance)))
(fn WindowsHardware._jinit [self]
  (WindowsHardware._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (set self.componentInterfaceVector (BasicArrayListD.new))
      (set self.videoInterfaceVector (BasicArrayListD.new))
      (set self.hardDriveControllerInterfaceVector (BasicArrayListD.new))
      (set self.cpuInterfaceVector (BasicArrayListD.new))
      (set self.usbInterfaceVector (BasicArrayListD.new))
      (set self.ethernetInterfaceVector (BasicArrayListD.new))
      (set self.multimediaInterfaceVector (BasicArrayListD.new))
      (set self.fireWireInterfaceVector (BasicArrayListD.new))
      (set self.bridgeInterfaceVector (BasicArrayListD.new))
      (set self.hardDriveInterfaceVector (BasicArrayListD.new))
      (set self.macInterfaceVector (BasicArrayListD.new))
      (set self.monitorInterfaceVector (BasicArrayListD.new))
      (if (< (self.componentInterfaceVector:size) self.MINHARDWARE)
        (do
          (error ((. (require "java.lang.Exception") "new") "Not Enough Data For A Valid License On Windows") 0))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0)))
  self)
(fn WindowsHardware.new [...]
  (var self (setmetatable {} WindowsHardware))
  (WindowsHardware._jinit self ...)
  self)
(fn WindowsHardware.getComponentType [self component]
  (if (>= (- (or (string.find component (tostring self.componentFactory.ETHERNET) 1 true) 0) 1) 0)
    (do
      (tostring self.componentFactory.ETHERNET)) (>= (- (or (string.find component (tostring self.componentFactory.BRIDGE) 1 true) 0) 1) 0)
    (do
      (tostring self.componentFactory.BRIDGE)) (>= (- (or (string.find component (tostring self.componentFactory.IDE) 1 true) 0) 1) 0)
    (do
      (tostring self.componentFactory.IDE)) (>= (- (or (string.find component (tostring self.componentFactory.MULTIMEDIA) 1 true) 0) 1) 0)
    (do
      (tostring self.componentFactory.MULTIMEDIA)) (>= (- (or (string.find component (tostring self.componentFactory.SCSI) 1 true) 0) 1) 0)
    (do
      (tostring self.componentFactory.SCSI)) (>= (- (or (string.find component (tostring self.componentFactory.USB) 1 true) 0) 1) 0)
    (do
      (tostring self.componentFactory.USB)) (>= (- (or (string.find component (tostring self.componentFactory.VGA) 1 true) 0) 1) 0)
    (do
      (tostring self.componentFactory.VGA))
    (do
      nil)))
(fn WindowsHardware.getMultimedia [self index]
  (self.multimediaInterfaceVector:get index))
(fn WindowsHardware.getBridge [self index]
  (self.bridgeInterfaceVector:get index))
(fn WindowsHardware.getCpu [self index]
  (self.cpuInterfaceVector:get index))
(fn WindowsHardware.getEthernet [self index]
  (self.ethernetInterfaceVector:get index))
(fn WindowsHardware.getFireWire [self index]
  (self.fireWireInterfaceVector:get index))
(fn WindowsHardware.getHardDriveController [self index]
  (self.hardDriveControllerInterfaceVector:get index))
(fn WindowsHardware.getHardDrive [self index]
  (self.hardDriveInterfaceVector:get index))
(fn WindowsHardware.getMachineAccessControlAddress [self index]
  (self.macInterfaceVector:get index))
(fn WindowsHardware.getMonitor [self index]
  (self.monitorInterfaceVector:get index))
(fn WindowsHardware.getUsb [self index]
  (self.usbInterfaceVector:get index))
(fn WindowsHardware.getVideo [self index]
  (self.videoInterfaceVector:get index))
(fn WindowsHardware.getComponent [self index]
  (self.componentInterfaceVector:get index))
(fn WindowsHardware.toString [self]
  (var hardwareBuffer (StringMaker.new))
  (var size (self.componentInterfaceVector:size))
  (for [index 0 (- size 1)]
    (var componentInterface (self.componentInterfaceVector:get index))
    (hardwareBuffer:append (tostring componentInterface))
    (hardwareBuffer:append (. (CommonSeps.getInstance) "NEW_LINE")))
  (tostring hardwareBuffer))
(do
  (set WindowsHardware.__tostring (fn [self]
      (self:toString))))
(fn WindowsHardware.compareTo [self hardwareInterface]
  true)
(fn WindowsHardware.difference [self hardwareInterface]
  (. (StdUtil.getInstance) "NULL_TABLE"))
WindowsHardware

