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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set WindowsHardware.__index WindowsHardware)
(set WindowsHardware.className "WindowsHardware")
(set WindowsHardware.javaClassName "org.allbinary.logic.system.hardware.windows.WindowsHardware")
(set WindowsHardware.java_implements " HardwareInterface ")
(do
  (set WindowsHardware.java_interfaces (fn []
      [HardwareInterface])))
(fn WindowsHardware._init_fields [self]
  (if (= self.componentInterfaceVector_pWindowsHardware nil)
    (do
      (set self.componentInterfaceVector_pWindowsHardware nil)))
  (if (= self.videoInterfaceVector_pWindowsHardware nil)
    (do
      (set self.videoInterfaceVector_pWindowsHardware nil)))
  (if (= self.hardDriveControllerInterfaceVector_pWindowsHardware nil)
    (do
      (set self.hardDriveControllerInterfaceVector_pWindowsHardware nil)))
  (if (= self.cpuInterfaceVector_pWindowsHardware nil)
    (do
      (set self.cpuInterfaceVector_pWindowsHardware nil)))
  (if (= self.usbInterfaceVector_pWindowsHardware nil)
    (do
      (set self.usbInterfaceVector_pWindowsHardware nil)))
  (if (= self.ethernetInterfaceVector_pWindowsHardware nil)
    (do
      (set self.ethernetInterfaceVector_pWindowsHardware nil)))
  (if (= self.multimediaInterfaceVector_pWindowsHardware nil)
    (do
      (set self.multimediaInterfaceVector_pWindowsHardware nil)))
  (if (= self.fireWireInterfaceVector_pWindowsHardware nil)
    (do
      (set self.fireWireInterfaceVector_pWindowsHardware nil)))
  (if (= self.bridgeInterfaceVector_pWindowsHardware nil)
    (do
      (set self.bridgeInterfaceVector_pWindowsHardware nil)))
  (if (= self.hardDriveInterfaceVector_pWindowsHardware nil)
    (do
      (set self.hardDriveInterfaceVector_pWindowsHardware nil)))
  (if (= self.macInterfaceVector_pWindowsHardware nil)
    (do
      (set self.macInterfaceVector_pWindowsHardware nil)))
  (if (= self.monitorInterfaceVector_pWindowsHardware nil)
    (do
      (set self.monitorInterfaceVector_pWindowsHardware nil)))
  (set self.NAME_pWindowsHardware "Windows Hardware Profile")
  (set self.MINHARDWARE_pWindowsHardware 0)
  (set self.componentFactory_pWindowsHardware (ComponentFactory.getInstance)))
(fn WindowsHardware._jinit [self]
  (WindowsHardware._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (set self.componentInterfaceVector_pWindowsHardware (BasicArrayListD.new))
      (set self.videoInterfaceVector_pWindowsHardware (BasicArrayListD.new))
      (set self.hardDriveControllerInterfaceVector_pWindowsHardware (BasicArrayListD.new))
      (set self.cpuInterfaceVector_pWindowsHardware (BasicArrayListD.new))
      (set self.usbInterfaceVector_pWindowsHardware (BasicArrayListD.new))
      (set self.ethernetInterfaceVector_pWindowsHardware (BasicArrayListD.new))
      (set self.multimediaInterfaceVector_pWindowsHardware (BasicArrayListD.new))
      (set self.fireWireInterfaceVector_pWindowsHardware (BasicArrayListD.new))
      (set self.bridgeInterfaceVector_pWindowsHardware (BasicArrayListD.new))
      (set self.hardDriveInterfaceVector_pWindowsHardware (BasicArrayListD.new))
      (set self.macInterfaceVector_pWindowsHardware (BasicArrayListD.new))
      (set self.monitorInterfaceVector_pWindowsHardware (BasicArrayListD.new))
      (if (< (self.componentInterfaceVector_pWindowsHardware:size) self.MINHARDWARE_pWindowsHardware)
        (do
          (error ((. (require "java.lang.Exception") "new") "Not Enough Data For A Valid License On Windows") 0))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  self)
(fn WindowsHardware.new [...]
  (var self (setmetatable {} WindowsHardware))
  (WindowsHardware._jinit self ...)
  self)
(fn WindowsHardware.getComponentType [self component]
  (if (>= (- (or (string.find component ((. (require "allbinary_java") "to_string") self.componentFactory_pWindowsHardware.ETHERNET) 1 true) 0) 1) 0)
    (do
      ((. (require "allbinary_java") "to_string") self.componentFactory_pWindowsHardware.ETHERNET)) (>= (- (or (string.find component ((. (require "allbinary_java") "to_string") self.componentFactory_pWindowsHardware.BRIDGE) 1 true) 0) 1) 0)
    (do
      ((. (require "allbinary_java") "to_string") self.componentFactory_pWindowsHardware.BRIDGE)) (>= (- (or (string.find component ((. (require "allbinary_java") "to_string") self.componentFactory_pWindowsHardware.IDE) 1 true) 0) 1) 0)
    (do
      ((. (require "allbinary_java") "to_string") self.componentFactory_pWindowsHardware.IDE)) (>= (- (or (string.find component ((. (require "allbinary_java") "to_string") self.componentFactory_pWindowsHardware.MULTIMEDIA) 1 true) 0) 1) 0)
    (do
      ((. (require "allbinary_java") "to_string") self.componentFactory_pWindowsHardware.MULTIMEDIA)) (>= (- (or (string.find component ((. (require "allbinary_java") "to_string") self.componentFactory_pWindowsHardware.SCSI) 1 true) 0) 1) 0)
    (do
      ((. (require "allbinary_java") "to_string") self.componentFactory_pWindowsHardware.SCSI)) (>= (- (or (string.find component ((. (require "allbinary_java") "to_string") self.componentFactory_pWindowsHardware.USB) 1 true) 0) 1) 0)
    (do
      ((. (require "allbinary_java") "to_string") self.componentFactory_pWindowsHardware.USB)) (>= (- (or (string.find component ((. (require "allbinary_java") "to_string") self.componentFactory_pWindowsHardware.VGA) 1 true) 0) 1) 0)
    (do
      ((. (require "allbinary_java") "to_string") self.componentFactory_pWindowsHardware.VGA))
    (do
      nil)))
(fn WindowsHardware.getMultimedia [self index]
  (self.multimediaInterfaceVector_pWindowsHardware:get index))
(fn WindowsHardware.getBridge [self index]
  (self.bridgeInterfaceVector_pWindowsHardware:get index))
(fn WindowsHardware.getCpu [self index]
  (self.cpuInterfaceVector_pWindowsHardware:get index))
(fn WindowsHardware.getEthernet [self index]
  (self.ethernetInterfaceVector_pWindowsHardware:get index))
(fn WindowsHardware.getFireWire [self index]
  (self.fireWireInterfaceVector_pWindowsHardware:get index))
(fn WindowsHardware.getHardDriveController [self index]
  (self.hardDriveControllerInterfaceVector_pWindowsHardware:get index))
(fn WindowsHardware.getHardDrive [self index]
  (self.hardDriveInterfaceVector_pWindowsHardware:get index))
(fn WindowsHardware.getMachineAccessControlAddress [self index]
  (self.macInterfaceVector_pWindowsHardware:get index))
(fn WindowsHardware.getMonitor [self index]
  (self.monitorInterfaceVector_pWindowsHardware:get index))
(fn WindowsHardware.getUsb [self index]
  (self.usbInterfaceVector_pWindowsHardware:get index))
(fn WindowsHardware.getVideo [self index]
  (self.videoInterfaceVector_pWindowsHardware:get index))
(fn WindowsHardware.getComponent [self index]
  (self.componentInterfaceVector_pWindowsHardware:get index))
(fn WindowsHardware.toString [self]
  (var hardwareBuffer (StringMaker.new))
  (var size (self.componentInterfaceVector_pWindowsHardware:size))
  (for [index 0 (- size 1)]
    (var componentInterface (self.componentInterfaceVector_pWindowsHardware:get index))
    (hardwareBuffer:append ((. (require "allbinary_java") "to_string") componentInterface))
    (hardwareBuffer:append (. (CommonSeps.getInstance) "NEW_LINE")))
  ((. (require "allbinary_java") "to_string") hardwareBuffer))
(do
  (set WindowsHardware.__tostring (fn [self]
      (self:toString))))
(fn WindowsHardware.compareTo [self hardwareInterface]
  true)
(fn WindowsHardware.difference [self hardwareInterface]
  (. (StdUtil.getInstance) "NULL_TABLE"))
WindowsHardware

