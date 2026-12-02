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
(fn LinuxHardware._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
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
  (set self.NAME "Linux Hardware Profile")
  (set self.MINHARDWARE 5))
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
  (if (< (self.componentInterfaceVector:size) self.MINHARDWARE)
    (do
      (error ((. (require "java.lang.Exception") "new") "Not Enough Data For A Valid License On Linux") 0)))
  (var cpu (Cpu.new))
  (if (not (rawequal cpu nil))
    (do
      (self.cpuInterfaceVector:add cpu)
      (self.componentInterfaceVector:add cpu)))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "OS"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Hardware Data: ") ((. (require "allbinary_java") "to_string") (tostring self))) self self.commonStrings.CONSTRUCTOR)))
  self)
(fn LinuxHardware.init_j1 [self filePath]
  (var lineNumberReader nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (self:init lineNumberReader filePath)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "OS"))
        (do
          (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") "Hardware Data: ") ((. (require "allbinary_java") "to_string") (tostring self))) self self.commonStrings.CONSTRUCTOR e)))
      (error e 0))))
(fn LinuxHardware.init_j2 [self lineNumberReader filePath]
  (var lineNumberReader lineNumberReader)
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
          (var jf_brk_30 false)
          (while (and (not jf_brk_30) (not (rawequal nextLine nil)))
            (if (self:isNextHardware nextLine)
              (do
                (set jf_brk_30 true)))
            (when (not jf_brk_30)
              (set nextLine (lineNumberReader:readLine))))
          (while (self:isNextHardware nextLine)
            (var componentData (StringMaker.new))
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "OS"))
              (do
                (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Found Hardware Device: ") ((. (require "allbinary_java") "to_string") (self.componentInterfaceVector:size))) self self.commonStrings.CONSTRUCTOR)))
            (componentData:append nextLine)
            (componentData:append (. (CommonSeps.getInstance) "NEW_LINE"))
            (set nextLine (lineNumberReader:readLine))
            (var componentType (: (PCComponentFactory.getInstance) "getComponentType" nextLine))
            (var jf_brk_32 false)
            (while (and (not jf_brk_32) true)
              (componentData:append nextLine)
              (componentData:append (. (CommonSeps.getInstance) "NEW_LINE"))
              (set nextLine (lineNumberReader:readLine))
              (if (or (rawequal nextLine nil) (self:isNextHardware nextLine))
                (do
                  (set jf_brk_32 true))))
            (var componentInterface (: (PCComponentFactory.getInstance) "getInstance" componentType (tostring componentData)))
            (if (not (rawequal componentInterface nil))
              (do
                (self.componentInterfaceVector:add componentInterface)))))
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
  (self.multimediaInterfaceVector:get index))
(fn LinuxHardware.getBridge [self index]
  (self.bridgeInterfaceVector:get index))
(fn LinuxHardware.getCpu [self index]
  (self.cpuInterfaceVector:get index))
(fn LinuxHardware.getEthernet [self index]
  (self.ethernetInterfaceVector:get index))
(fn LinuxHardware.getFireWire [self index]
  (self.fireWireInterfaceVector:get index))
(fn LinuxHardware.getHardDriveController [self index]
  (self.hardDriveControllerInterfaceVector:get index))
(fn LinuxHardware.getHardDrive [self index]
  (self.hardDriveInterfaceVector:get index))
(fn LinuxHardware.getMachineAccessControlAddress [self index]
  (self.macInterfaceVector:get index))
(fn LinuxHardware.getMonitor [self index]
  (self.monitorInterfaceVector:get index))
(fn LinuxHardware.getUsb [self index]
  (self.usbInterfaceVector:get index))
(fn LinuxHardware.getVideo [self index]
  (self.videoInterfaceVector:get index))
(fn LinuxHardware.getComponent [self index]
  (self.componentInterfaceVector:get index))
(fn LinuxHardware.toString [self]
  (var hardwareBuffer (StringMaker.new))
  (var size (self.componentInterfaceVector:size))
  (for [index 0 (- size 1)]
    (var componentInterface (self.componentInterfaceVector:get index))
    (hardwareBuffer:append "Component ")
    (hardwareBuffer:appendint index)
    (hardwareBuffer:append ": \n")
    (hardwareBuffer:append (tostring componentInterface))
    (hardwareBuffer:append (. (CommonSeps.getInstance) "NEW_LINE")))
  (tostring hardwareBuffer))
(do
  (set LinuxHardware.__tostring (fn [self]
      (self:toString))))
(fn LinuxHardware.compareTo [self hardwareInterface]
  true)
(fn LinuxHardware.difference [self hardwareInterface]
  (. (StdUtil.getInstance) "NULL_TABLE"))
(fn LinuxHardware.isNextHardware [self nextLine]
  (var jf_ret_52 false)
  (var jf_val_52 nil)
  (if (not (rawequal nextLine nil))
    (do
      (var index (- (or (string.find nextLine "Bus" 1 true) 0) 1))
      (if (and (>= index 0) (< index 4))
        (do
          (set jf_ret_52 true) (set jf_val_52 true)))))
  (if jf_ret_52 jf_val_52
    (do
    false)))
(set LinuxHardware.PCIFILE "/proc/pci")
LinuxHardware

