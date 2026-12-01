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
(var LogUtil {})
(tset package.loaded "org.allbinary.logic.communication.log.LogUtil" LogUtil)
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
(var Level (java_lazy "java.util.logging.Level"))
(var Logger (java_lazy "java.util.logging.Logger"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Log (java_lazy "org.allbinary.logic.communication.log.Log"))
(var LogFormatUtil (java_lazy "org.allbinary.logic.communication.log.LogFormatUtil"))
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
(set LogUtil.__index LogUtil)
(set LogUtil.className "LogUtil")
(set LogUtil.javaClassName "org.allbinary.logic.communication.log.LogUtil")
(fn LogUtil._init_fields [self]
  (set self.logger (Logger.getLogger LogUtil.javaClassName))
  (set self.logFormatUtil (LogFormatUtil.getInstance)))
(fn LogUtil.getInstance []
  LogUtil.instance_f)
(fn LogUtil._jinit [self]
  (LogUtil._init_fields self)
  self)
(fn LogUtil.new [...]
  (var self (setmetatable {} LogUtil))
  (LogUtil._jinit self ...)
  self)
(fn LogUtil.putL [self log]
  (var specialMessage (log:getSpecialMessage))
  (var anyType (log:getObject))
  (var functionName (log:getFunctionName))
  (var exception (log:getThrowable))
  (self:put specialMessage anyType functionName exception)
  (values))
(fn LogUtil.putF [self specialMessage anyType functionName]
  (self:put specialMessage anyType functionName (. (NullUtil.getInstance) "NULL_OBJECT"))
  (values))
(fn LogUtil.putFS [self specialMessage className functionName]
  (self:putS specialMessage className functionName (. (NullUtil.getInstance) "NULL_OBJECT"))
  (values))
(fn LogUtil.put [self specialMessage anyType functionName exception]
  (var (try_ok try_error try_value) (pcall (fn []
      (var className (. (CommonStrings.getInstance) "EMPTY"))
      (var clazz (getmetatable anyType))
      (if (not (rawequal (or clazz.javaClassName clazz.className) nil))
        (do
          (set className (or clazz.javaClassName clazz.className))))
      (var message (self.logFormatUtil:getS className functionName specialMessage))
      (if (not (rawequal exception nil))
        (do
          (self.logger:log Level.SEVERE message exception))
        (do
          (self.logger:log Level.INFO message))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e))))))))
(fn LogUtil.putS [self specialMessage className functionName exception]
  (var (try_ok try_error try_value) (pcall (fn []
      (var message (self.logFormatUtil:getS className functionName specialMessage))
      (if (not (rawequal exception nil))
        (do
          (self.logger:log Level.SEVERE message exception))
        (do
          (self.logger:log Level.INFO message))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e))))))))
(set LogUtil.instance_f (LogUtil.new))
LogUtil

