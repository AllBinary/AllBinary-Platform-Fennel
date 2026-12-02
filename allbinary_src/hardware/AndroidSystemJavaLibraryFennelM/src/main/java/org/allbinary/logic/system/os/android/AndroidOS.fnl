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
;; package org.allbinary.logic.system.os.android
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var AndroidOS {})
(tset package.loaded "org.allbinary.logic.system.os.android.AndroidOS" AndroidOS)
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
(var AndroidInfoFactory (java_lazy "org.allbinary.android.AndroidInfoFactory"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var GenericOperatingSystem (require "org.allbinary.logic.system.os.GenericOperatingSystem"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var AndroidSystemProperties (java_lazy "org.allbinary.logic.system.os.android.AndroidSystemProperties"))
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
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
(fn java_super [class name count]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
    (do
    (. class name))))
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
(set AndroidOS.__index AndroidOS)
(set AndroidOS.className "AndroidOS")
(set AndroidOS.javaClassName "org.allbinary.logic.system.os.android.AndroidOS")
(setmetatable AndroidOS {"__index" GenericOperatingSystem})
(fn AndroidOS._init_fields [self]
  (set self.stringBuffer (StringMaker.new))
  (set self.DEVICE_ID "DeviceId")
  (set self.DEVICE_SOFTWARE_VERSION "DeviceSoftwareVersion")
  (set self.LINE_1_NUMBER "Line1Number")
  (set self.OUYA "ouya"))
(fn AndroidOS._jinit [self]
  (java_super_init GenericOperatingSystem self)
  (AndroidOS._init_fields self)
  (var SDK_VERSION (: (AndroidInfoFactory.getInstance) "getVersion"))
  (if (> SDK_VERSION 10)
    (do
      (set self.scalable true)))
  (var properties (AndroidSystemProperties.getInstance))
  (var commonStrings (CommonSeps.getInstance))
  (self.stringBuffer:append self.DEVICE_ID)
  (self.stringBuffer:append commonStrings.EQUALS)
  (self.stringBuffer:append (properties:getDeviceId))
  (self.stringBuffer:append commonStrings.SPACE)
  (self.stringBuffer:append self.DEVICE_SOFTWARE_VERSION)
  (self.stringBuffer:append commonStrings.EQUALS)
  (self.stringBuffer:append (properties:getDeviceSoftwareVersion))
  (self.stringBuffer:append commonStrings.SPACE)
  (self.stringBuffer:append self.LINE_1_NUMBER)
  (self.stringBuffer:append commonStrings.EQUALS)
  (self.stringBuffer:append (properties:getLine1Number))
  (self.stringBuffer:append commonStrings.SPACE)
  (self.stringBuffer:append "NetworkCountryIso")
  (self.stringBuffer:append commonStrings.EQUALS)
  (self.stringBuffer:append (properties:getNetworkCountryIso))
  (self.stringBuffer:append commonStrings.SPACE)
  (self.stringBuffer:append "NetworkOperator")
  (self.stringBuffer:append commonStrings.EQUALS)
  (self.stringBuffer:append (properties:getNetworkOperator))
  (self.stringBuffer:append commonStrings.SPACE)
  (self.stringBuffer:append "NetworkOperatorName")
  (self.stringBuffer:append commonStrings.EQUALS)
  (self.stringBuffer:append (properties:getNetworkOperatorName))
  (self.stringBuffer:append commonStrings.SPACE)
  (self.stringBuffer:append "NetworkType")
  (self.stringBuffer:append commonStrings.EQUALS)
  (self.stringBuffer:appendint (java_int (properties:getNetworkType)))
  (self.stringBuffer:append commonStrings.SPACE)
  (self.stringBuffer:append "PhoneType")
  (self.stringBuffer:append commonStrings.EQUALS)
  (self.stringBuffer:appendint (java_int (properties:getPhoneType)))
  (self.stringBuffer:append commonStrings.SPACE)
  (self.stringBuffer:append "SimCountryIso")
  (self.stringBuffer:append commonStrings.EQUALS)
  (self.stringBuffer:append (properties:getSimCountryIso))
  (self.stringBuffer:append commonStrings.SPACE)
  (self.stringBuffer:append "SimOperator")
  (self.stringBuffer:append commonStrings.EQUALS)
  (self.stringBuffer:append (properties:getSimOperator))
  (self.stringBuffer:append commonStrings.SPACE)
  (self.stringBuffer:append "SimOperatorName")
  (self.stringBuffer:append commonStrings.EQUALS)
  (self.stringBuffer:append (properties:getSimOperatorName))
  (self.stringBuffer:append commonStrings.SPACE)
  (self.stringBuffer:append "SimSerialNumber")
  (self.stringBuffer:append commonStrings.EQUALS)
  (self.stringBuffer:append (properties:getSimSerialNumber))
  (self.stringBuffer:append commonStrings.SPACE)
  (self.stringBuffer:append "SubscriberId")
  (self.stringBuffer:append commonStrings.EQUALS)
  (self.stringBuffer:append (properties:getSubscriberId))
  (self.stringBuffer:append commonStrings.SPACE)
  (self.stringBuffer:append "VoiceMailAlphaTag")
  (self.stringBuffer:append commonStrings.EQUALS)
  (self.stringBuffer:append (properties:getVoiceMailAlphaTag))
  (self.stringBuffer:append commonStrings.SPACE)
  (self.stringBuffer:append "VoiceMailNumber")
  (self.stringBuffer:append commonStrings.EQUALS)
  (self.stringBuffer:append (properties:getVoiceMailNumber))
  (self.stringBuffer:append commonStrings.SPACE)
  self)
(fn AndroidOS.new [...]
  (var self (setmetatable {} AndroidOS))
  (AndroidOS._jinit self ...)
  self)
(fn AndroidOS.isOverScan [self]
  (var properties (AndroidSystemProperties.getInstance))
  (if (>= (- (or (string.find (: (properties:getDevice) "toLowerCase") self.OUYA 1 true) 0) 1) 0)
    (do
      true)
    (do
      false)))
(java_overload AndroidOS "isOverScan" 0)
(fn AndroidOS.getOverScanXPercent [self]
  90)
(java_overload AndroidOS "getOverScanXPercent" 0)
(fn AndroidOS.getOverScanYPercent [self]
  90)
(java_overload AndroidOS "getOverScanYPercent" 0)
(fn AndroidOS.toString [self]
  (var osBuffer (StringMaker.new))
  (osBuffer:append (tostring GenericOperatingSystem))
  (osBuffer:append (. (CommonSeps.getInstance) "SPACE"))
  (osBuffer:append "Other System Info: \n")
  (osBuffer:append (tostring self.stringBuffer))
  (tostring osBuffer))
(java_overload AndroidOS "toString" 0)
(do
  (set AndroidOS.__tostring (fn [self]
      (self:toString))))
AndroidOS

