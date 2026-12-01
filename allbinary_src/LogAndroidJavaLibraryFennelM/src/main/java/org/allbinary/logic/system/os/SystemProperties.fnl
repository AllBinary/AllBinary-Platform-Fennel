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
(var SystemProperties {})
(tset package.loaded "org.allbinary.logic.system.os.SystemProperties" SystemProperties)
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
(set SystemProperties.__index SystemProperties)
(set SystemProperties.className "SystemProperties")
(set SystemProperties.javaClassName "org.allbinary.logic.system.os.SystemProperties")
(fn SystemProperties._init_fields [self]
  (set self.OS_NAME "os.name")
  (set self.OS_ARCH "os.arch")
  (set self.OS_VERSION "os.version"))
(fn SystemProperties.getInstance []
  SystemProperties.instance_f)
(fn SystemProperties._jinit [self]
  (SystemProperties._init_fields self)
  self)
(fn SystemProperties.new [...]
  (var self (setmetatable {} SystemProperties))
  (SystemProperties._jinit self ...)
  self)
(fn SystemProperties.getName [self]
  ((. (require "java.lang.System") "getProperty") self.OS_NAME))
(fn SystemProperties.getArch [self]
  ((. (require "java.lang.System") "getProperty") self.OS_ARCH))
(fn SystemProperties.getVersion [self]
  ((. (require "java.lang.System") "getProperty") self.OS_VERSION))
(fn SystemProperties.getUserHomePath [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(set SystemProperties.instance_f (SystemProperties.new))
SystemProperties

