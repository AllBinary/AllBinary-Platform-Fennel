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
;; package org.allbinary.logic.system.os
(var OperatingSystems {})
(tset package.loaded "org.allbinary.logic.system.os.OperatingSystems" OperatingSystems)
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
(set OperatingSystems.__index OperatingSystems)
(set OperatingSystems.className "OperatingSystems")
(set OperatingSystems.javaClassName "org.allbinary.logic.system.os.OperatingSystems")
(fn OperatingSystems._init_fields [self]
  (set self.LINUX "Linux")
  (set self.WINDOWS "Windows")
  (set self.SOLARIS "Solaris")
  (set self.WINDOWS2000 "Windows 2000")
  (set self.WINDOWS_NT "Windows NT")
  (set self.WINDOWS_10 "Windows 10")
  (set self.WINDOWS_11 "Windows 11")
  (set self.WINDOWS_VISTA "Windows Vista")
  (set self.WINDOWS_XP "Windows XP")
  (set self.ANDROID self.LINUX)
  (set self.HARMONY "HarmonyOS")
  (set self.unknownSpecificOSAllowed true))
(fn OperatingSystems._jinit [self]
  (OperatingSystems._init_fields self)
  self)
(fn OperatingSystems.new [...]
  (var self (setmetatable {} OperatingSystems))
  (OperatingSystems._jinit self ...)
  self)
(fn OperatingSystems.isUnknownSpecificOSAllowed [self]
  self.unknownSpecificOSAllowed)
(fn OperatingSystems.setUnknownSpecificOSAllowed [self aUnknownSpecificOSAllowed]
  (set self.unknownSpecificOSAllowed aUnknownSpecificOSAllowed))
(fn OperatingSystems.getInstance []
  OperatingSystems.instance_f)
(set OperatingSystems.instance_f (OperatingSystems.new))
OperatingSystems

