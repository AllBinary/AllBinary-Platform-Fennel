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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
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
(var FileReader (java_lazy "java.io.FileReader"))
(var LineNumberReader (java_lazy "java.io.LineNumberReader"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var FilePathData (java_lazy "org.allbinary.logic.io.file.FilePathData"))
(var SubDirectory (java_lazy "org.allbinary.logic.io.file.directory.SubDirectory"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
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
(var Cpu (java_lazy "org.allbinary.logic.system.hardware.components.linux.Cpu"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var PCComponentFactory (java_lazy "org.allbinary.logic.system.hardware.linux.PCComponentFactory"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_13 jf_val_13
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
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
(fn LinuxHardware._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.componentInterfaceVector_pLinuxHardware nil)
    (do
      (set self.componentInterfaceVector_pLinuxHardware nil)))
  (if (= self.videoInterfaceVector_pLinuxHardware nil)
    (do
      (set self.videoInterfaceVector_pLinuxHardware nil)))
  (if (= self.hardDriveControllerInterfaceVector_pLinuxHardware nil)
    (do
      (set self.hardDriveControllerInterfaceVector_pLinuxHardware nil)))
  (if (= self.cpuInterfaceVector_pLinuxHardware nil)
    (do
      (set self.cpuInterfaceVector_pLinuxHardware nil)))
  (if (= self.usbInterfaceVector_pLinuxHardware nil)
    (do
      (set self.usbInterfaceVector_pLinuxHardware nil)))
  (if (= self.ethernetInterfaceVector_pLinuxHardware nil)
    (do
      (set self.ethernetInterfaceVector_pLinuxHardware nil)))
  (if (= self.multimediaInterfaceVector_pLinuxHardware nil)
    (do
      (set self.multimediaInterfaceVector_pLinuxHardware nil)))
  (if (= self.fireWireInterfaceVector_pLinuxHardware nil)
    (do
      (set self.fireWireInterfaceVector_pLinuxHardware nil)))
  (if (= self.bridgeInterfaceVector_pLinuxHardware nil)
    (do
      (set self.bridgeInterfaceVector_pLinuxHardware nil)))
  (if (= self.hardDriveInterfaceVector_pLinuxHardware nil)
    (do
      (set self.hardDriveInterfaceVector_pLinuxHardware nil)))
  (if (= self.macInterfaceVector_pLinuxHardware nil)
    (do
      (set self.macInterfaceVector_pLinuxHardware nil)))
  (if (= self.monitorInterfaceVector_pLinuxHardware nil)
    (do
      (set self.monitorInterfaceVector_pLinuxHardware nil)))
  (set self.NAME_pLinuxHardware "Linux Hardware Profile")
  (set self.MINHARDWARE_pLinuxHardware 5))
(fn LinuxHardware._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (LinuxHardware._new1 self ...)) (= count 0)
    (do
      (LinuxHardware._new0 self ...))
    (do
      (error (.. "No constructor of LinuxHardware takes " (.. count " arguments")))
      (values))))
(fn LinuxHardware.new [...]
  (var self (setmetatable {} LinuxHardware))
  (LinuxHardware._jinit self ...)
  self)
(fn LinuxHardware._new1 [self path]
  (LinuxHardware._init_fields self)
  (self:init path)
  self)
(fn LinuxHardware._new0 [self]
  (LinuxHardware._init_fields self)
  (self:init LinuxHardware.PCIFILE)
  (if (< (self.componentInterfaceVector_pLinuxHardware:size) self.MINHARDWARE_pLinuxHardware)
    (do
      (error ((. (require "java.lang.Exception") "new") "Not Enough Data For A Valid License On Linux") 0)))
  (var cpu (Cpu.new))
  (if (not (rawequal cpu nil))
    (do
      (self.cpuInterfaceVector_pLinuxHardware:add cpu)
      (self.componentInterfaceVector_pLinuxHardware:add cpu)))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "OS"))
    (do
      (self.logUtil:putF (.. "Hardware Data: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") self))) self self.commonStrings.CONSTRUCTOR)))
  self)
(fn LinuxHardware.init_j1 [self filePath]
  (var lineNumberReader nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (self:init lineNumberReader filePath)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "OS"))
            (do
              (self.logUtil:put (.. "Hardware Data: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") self))) self self.commonStrings.CONSTRUCTOR e)))
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn LinuxHardware.init_j2 [self lineNumberReader filePath]
  (var lineNumberReader lineNumberReader)
  (var (try_ok try_error try_value) (pcall (fn []
      (set self.componentInterfaceVector_pLinuxHardware (BasicArrayListD.new))
      (set self.videoInterfaceVector_pLinuxHardware (BasicArrayListD.new))
      (set self.hardDriveControllerInterfaceVector_pLinuxHardware (BasicArrayListD.new))
      (set self.cpuInterfaceVector_pLinuxHardware (BasicArrayListD.new))
      (set self.usbInterfaceVector_pLinuxHardware (BasicArrayListD.new))
      (set self.ethernetInterfaceVector_pLinuxHardware (BasicArrayListD.new))
      (set self.multimediaInterfaceVector_pLinuxHardware (BasicArrayListD.new))
      (set self.fireWireInterfaceVector_pLinuxHardware (BasicArrayListD.new))
      (set self.bridgeInterfaceVector_pLinuxHardware (BasicArrayListD.new))
      (set self.hardDriveInterfaceVector_pLinuxHardware (BasicArrayListD.new))
      (set self.macInterfaceVector_pLinuxHardware (BasicArrayListD.new))
      (set self.monitorInterfaceVector_pLinuxHardware (BasicArrayListD.new))
      (var pciFile (FileReader.new filePath))
      (set lineNumberReader (LineNumberReader.new pciFile))
      (if (rawequal lineNumberReader nil)
        (do
          (var fileVector (: (SubDirectory.getInstance) "search" filePath (AbFile.createAbFile (. (FilePathData.getInstance) "PATH_START"))))
          (if (not (pick-values 1 (fileVector:isEmpty)))
            (do
              (var file (fileVector:get 0))
              (set lineNumberReader (LineNumberReader.new (FileReader.new (file:getPath))))))
          (if (rawequal lineNumberReader nil)
            (do
              (error ((. (require "java.lang.Exception") "new") "No Linux File Data") 0)))))
      (if (not (rawequal lineNumberReader nil))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "OS"))
            (do
              (self.logUtil:putF "PCI File Found" self self.commonStrings.CONSTRUCTOR)))
          (var nextLine (lineNumberReader:readLine))
          (var jf_brk_37 false)
          (while (and (not jf_brk_37) (not (rawequal nextLine nil)))
            (if (self:isNextHardware nextLine)
              (do
                (set jf_brk_37 true)))
            (when (not jf_brk_37)
              (set nextLine (lineNumberReader:readLine))))
          (while (self:isNextHardware nextLine)
            (var componentData (StringMaker.new))
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "OS"))
              (do
                (self.logUtil:putF (.. "Found Hardware Device: " ((. (require "allbinary_java") "to_string") (self.componentInterfaceVector_pLinuxHardware:size))) self self.commonStrings.CONSTRUCTOR)))
            (componentData:append nextLine)
            (componentData:append (. (CommonSeps.getInstance) "NEW_LINE"))
            (set nextLine (lineNumberReader:readLine))
            (var componentType (: (PCComponentFactory.getInstance) "getComponentType" nextLine))
            (var jf_brk_39 false)
            (while (and (not jf_brk_39) true)
              (componentData:append nextLine)
              (componentData:append (. (CommonSeps.getInstance) "NEW_LINE"))
              (set nextLine (lineNumberReader:readLine))
              (if (or (rawequal nextLine nil) (self:isNextHardware nextLine))
                (do
                  (set jf_brk_39 true))))
            (var componentInterface (: (PCComponentFactory.getInstance) "getInstance" componentType ((. (require "allbinary_java") "to_string") componentData)))
            (if (not (rawequal componentInterface nil))
              (do
                (self.componentInterfaceVector_pLinuxHardware:add componentInterface)))))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "OS"))
            (do
              (self.logUtil:putF "Could not load PCI File" self self.commonStrings.CONSTRUCTOR)))))
      (lineNumberReader:close)
      (values))))
  (do
    (if (not (rawequal lineNumberReader nil))
      (do
        (lineNumberReader:close))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn LinuxHardware.init [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:init_j1 ...))
    (do
      (if (= count 2)
        (do
          (self:init_j2 ...))
        (do
          (error (.. "No method init takes " (.. count " arguments")))
          (values))))))
(set LinuxHardware.init__jdispatcher LinuxHardware.init)
(fn LinuxHardware.getMultimedia [self index]
  (self.multimediaInterfaceVector_pLinuxHardware:get index))
(fn LinuxHardware.getBridge [self index]
  (self.bridgeInterfaceVector_pLinuxHardware:get index))
(fn LinuxHardware.getCpu [self index]
  (self.cpuInterfaceVector_pLinuxHardware:get index))
(fn LinuxHardware.getEthernet [self index]
  (self.ethernetInterfaceVector_pLinuxHardware:get index))
(fn LinuxHardware.getFireWire [self index]
  (self.fireWireInterfaceVector_pLinuxHardware:get index))
(fn LinuxHardware.getHardDriveController [self index]
  (self.hardDriveControllerInterfaceVector_pLinuxHardware:get index))
(fn LinuxHardware.getHardDrive [self index]
  (self.hardDriveInterfaceVector_pLinuxHardware:get index))
(fn LinuxHardware.getMachineAccessControlAddress [self index]
  (self.macInterfaceVector_pLinuxHardware:get index))
(fn LinuxHardware.getMonitor [self index]
  (self.monitorInterfaceVector_pLinuxHardware:get index))
(fn LinuxHardware.getUsb [self index]
  (self.usbInterfaceVector_pLinuxHardware:get index))
(fn LinuxHardware.getVideo [self index]
  (self.videoInterfaceVector_pLinuxHardware:get index))
(fn LinuxHardware.getComponent [self index]
  (self.componentInterfaceVector_pLinuxHardware:get index))
(fn LinuxHardware.toString [self]
  (var hardwareBuffer (StringMaker.new))
  (var size (self.componentInterfaceVector_pLinuxHardware:size))
  (for [index 0 (- size 1)]
    (var componentInterface (self.componentInterfaceVector_pLinuxHardware:get index))
    (hardwareBuffer:append "Component ")
    (hardwareBuffer:appendint index)
    (hardwareBuffer:append ": \n")
    (hardwareBuffer:append ((. (require "allbinary_java") "to_string") componentInterface))
    (hardwareBuffer:append (. (CommonSeps.getInstance) "NEW_LINE")))
  ((. (require "allbinary_java") "to_string") hardwareBuffer))
(do
  (set LinuxHardware.__tostring (fn [self]
      (self:toString))))
(fn LinuxHardware.compareTo [self hardwareInterface]
  true)
(fn LinuxHardware.difference [self hardwareInterface]
  (. (StdUtil.getInstance) "NULL_TABLE"))
(fn LinuxHardware.isNextHardware [self nextLine]
  (var jf_ret_59 false)
  (var jf_val_59 nil)
  (if (not (rawequal nextLine nil))
    (do
      (var index (- (or (string.find nextLine "Bus" 1 true) 0) 1))
      (if (and (>= index 0) (< index 4))
        (do
          (set jf_ret_59 true) (set jf_val_59 true)))))
  (if jf_ret_59 jf_val_59
    (do
    false)))
(set LinuxHardware.PCIFILE "/proc/pci")
LinuxHardware

