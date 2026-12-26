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

