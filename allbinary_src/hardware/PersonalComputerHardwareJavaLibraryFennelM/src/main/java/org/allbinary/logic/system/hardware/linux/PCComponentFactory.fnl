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
(var PCComponentFactory {})
(tset package.loaded "org.allbinary.logic.system.hardware.linux.PCComponentFactory" PCComponentFactory)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var ComponentFactory (java_lazy "org.allbinary.logic.system.hardware.components.ComponentFactory"))
(var HardwareComponentInterface (java_lazy "org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface"))
(var Bridge (java_lazy "org.allbinary.logic.system.hardware.components.linux.Bridge"))
(var Ethernet (java_lazy "org.allbinary.logic.system.hardware.components.linux.Ethernet"))
(var HardDriveController (java_lazy "org.allbinary.logic.system.hardware.components.linux.HardDriveController"))
(var Media (java_lazy "org.allbinary.logic.system.hardware.components.linux.Media"))
(var PCI (java_lazy "org.allbinary.logic.system.hardware.components.linux.PCI"))
(var Unknown (java_lazy "org.allbinary.logic.system.hardware.components.linux.Unknown"))
(var Usb (java_lazy "org.allbinary.logic.system.hardware.components.linux.Usb"))
(var Video (java_lazy "org.allbinary.logic.system.hardware.components.linux.Video"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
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
  (if jf_ret_8 jf_val_8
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
(set PCComponentFactory.__index PCComponentFactory)
(set PCComponentFactory.className "PCComponentFactory")
(set PCComponentFactory.javaClassName "org.allbinary.logic.system.hardware.linux.PCComponentFactory")
(fn PCComponentFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.componentFactory (ComponentFactory.getInstance)))
(fn PCComponentFactory.getInstance []
  PCComponentFactory.instance_f)
(set PCComponentFactory.getInstance__static PCComponentFactory.getInstance)
(fn PCComponentFactory._jinit [self]
  (PCComponentFactory._init_fields self)
  self)
(fn PCComponentFactory.new [...]
  (var self (setmetatable {} PCComponentFactory))
  (PCComponentFactory._jinit self ...)
  self)
(fn PCComponentFactory.getInstance [self component componentData]
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_19 false)
      (var jf_pack_19 nil)
      (if (not (rawequal component nil))
        (do
          (if (rawequal (or (or (and (< component (tostring self.componentFactory.ETHERNET)) (- 1)) (and (> component (tostring self.componentFactory.ETHERNET)) 1)) 0) 0)
            (do
              (do
                (set jf_ret_19 true) (set jf_pack_19 (table.pack "__jreturn" (Ethernet.new componentData))))) (rawequal (or (or (and (< component (tostring self.componentFactory.BRIDGE)) (- 1)) (and (> component (tostring self.componentFactory.BRIDGE)) 1)) 0) 0)
            (do
              (do
                (set jf_ret_19 true) (set jf_pack_19 (table.pack "__jreturn" (Bridge.new componentData))))) (rawequal (or (or (and (< component (tostring self.componentFactory.IDE)) (- 1)) (and (> component (tostring self.componentFactory.IDE)) 1)) 0) 0)
            (do
              (do
                (set jf_ret_19 true) (set jf_pack_19 (table.pack "__jreturn" (HardDriveController.new componentData))))) (rawequal (or (or (and (< component (tostring self.componentFactory.MULTIMEDIA)) (- 1)) (and (> component (tostring self.componentFactory.MULTIMEDIA)) 1)) 0) 0)
            (do
              (do
                (set jf_ret_19 true) (set jf_pack_19 (table.pack "__jreturn" (Media.new componentData))))) (rawequal (or (or (and (< component (tostring self.componentFactory.SCSI)) (- 1)) (and (> component (tostring self.componentFactory.SCSI)) 1)) 0) 0)
            (do
              (do
                (set jf_ret_19 true) (set jf_pack_19 (table.pack "__jreturn" (HardDriveController.new componentData))))) (rawequal (or (or (and (< component (tostring self.componentFactory.USB)) (- 1)) (and (> component (tostring self.componentFactory.USB)) 1)) 0) 0)
            (do
              (do
                (set jf_ret_19 true) (set jf_pack_19 (table.pack "__jreturn" (Usb.new componentData))))) (rawequal (or (or (and (< component (tostring self.componentFactory.VGA)) (- 1)) (and (> component (tostring self.componentFactory.VGA)) 1)) 0) 0)
            (do
              (do
                (set jf_ret_19 true) (set jf_pack_19 (table.pack "__jreturn" (Video.new componentData))))) (rawequal (or (or (and (< component (tostring self.componentFactory.PCI)) (- 1)) (and (> component (tostring self.componentFactory.PCI)) 1)) 0) 0)
            (do
              (do
                (set jf_ret_19 true) (set jf_pack_19 (table.pack "__jreturn" (PCI.new componentData))))))))
      (if jf_ret_19 (if jf_pack_19 (table.unpack jf_pack_19 1 jf_pack_19.n))
        (do
        (do
          (values "__jreturn" (Unknown.new componentData))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "FACTORYERROR"))
        (do
          (self.logUtil:put commonStrings.EXCEPTION self commonStrings.GET_INSTANCE e)))
      (Unknown.new commonStrings.EXCEPTION))
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(set PCComponentFactory.getInstance__instance PCComponentFactory.getInstance)
(fn PCComponentFactory.getInstance [...]
  (if (= (select "#" ...) 0)
    (do
      (PCComponentFactory.getInstance__static))
    (do
      (PCComponentFactory.getInstance__instance ...))))
(fn PCComponentFactory.getComponentType [self component]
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
      (tostring self.componentFactory.VGA)) (rawequal (or (or (and (< component (tostring self.componentFactory.PCI)) (- 1)) (and (> component (tostring self.componentFactory.PCI)) 1)) 0) 0)
    (do
      (tostring self.componentFactory.PCI))
    (do
      (tostring self.componentFactory.UNKNOWN))))
(set PCComponentFactory.instance_f (PCComponentFactory.new))
PCComponentFactory

