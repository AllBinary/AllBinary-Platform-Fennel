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
;; package org.allbinary.logic.communication.log
(var LogFormatUtil {})
(tset package.loaded "org.allbinary.logic.communication.log.LogFormatUtil" LogFormatUtil)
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
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var ExceptionUtil (java_lazy "org.allbinary.logic.java.exception.ExceptionUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var TimeStampUtil (java_lazy "org.allbinary.time.TimeStampUtil"))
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
(set LogFormatUtil.__index LogFormatUtil)
(set LogFormatUtil.className "LogFormatUtil")
(set LogFormatUtil.javaClassName "org.allbinary.logic.communication.log.LogFormatUtil")
(fn LogFormatUtil.getInstance []
  LogFormatUtil.instance_f)
(fn LogFormatUtil._jinit [self]
  self)
(fn LogFormatUtil.new [...]
  (var self (setmetatable {} LogFormatUtil))
  (LogFormatUtil._jinit self ...)
  self)
(fn LogFormatUtil.get [self className functionName specialMessage exception]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn LogFormatUtil.getS [self className functionName specialMessage]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn LogFormatUtil.getO [self exception]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(set LogFormatUtil.instance_f (LogFormatUtil.new))
LogFormatUtil

