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
;; package org.allbinary.logic.system.hardware
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var HardwareFactory {})
(tset package.loaded "org.allbinary.logic.system.hardware.HardwareFactory" HardwareFactory)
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
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AndroidHardware (java_lazy "org.allbinary.logic.system.hardware.android.AndroidHardware"))
(var GenericOperatingSystem (java_lazy "org.allbinary.logic.system.os.GenericOperatingSystem"))
(var OperatingSystems (java_lazy "org.allbinary.logic.system.os.OperatingSystems"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var HardwareInterface (java_lazy "org.allbinary.logic.system.hardware.HardwareInterface"))
(var NoHardware (java_lazy "org.allbinary.logic.system.hardware.NoHardware"))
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
(set HardwareFactory.__index HardwareFactory)
(set HardwareFactory.className "HardwareFactory")
(set HardwareFactory.javaClassName "org.allbinary.logic.system.hardware.HardwareFactory")
(fn HardwareFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.tsUtil (TsUtil.getInstance)))
(fn HardwareFactory.getInstance []
  HardwareFactory.instance_f)
(set HardwareFactory.getInstance__static HardwareFactory.getInstance)
(fn HardwareFactory._jinit [self]
  (HardwareFactory._init_fields self)
  self)
(fn HardwareFactory.new [...]
  (var self (setmetatable {} HardwareFactory))
  (HardwareFactory._jinit self ...)
  self)
(fn HardwareFactory.getInstance [self os]
  (var (try_ok try_error try_value) (pcall (fn []
      (var operatingSystems (OperatingSystems.getInstance))
      (if (rawequal (self.tsUtil:compareTo (os:getName) operatingSystems.ANDROID) 0)
        (do
          (do
            (values "__jreturn" (AndroidHardware.new)))) (rawequal (self.tsUtil:compareTo (os:getName) operatingSystems.HARMONY) 0)
        (do
          (do
            (values "__jreturn" (AndroidHardware.new))))
        (do
          (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "No Hardware Imp for: ") ((. (require "allbinary_java") "to_string") (os:getName)))) 0)
          (values))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put "Ignoring Exception Returning NoHardware" self commonStrings.GET_INSTANCE e)
      (NoHardware.new))
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(set HardwareFactory.getInstance__instance HardwareFactory.getInstance)
(fn HardwareFactory.getInstance [...]
  (if (= (select "#" ...) 0)
    (do
      (HardwareFactory.getInstance__static))
    (do
      (HardwareFactory.getInstance__instance ...))))
(set HardwareFactory.instance_f (HardwareFactory.new))
HardwareFactory

