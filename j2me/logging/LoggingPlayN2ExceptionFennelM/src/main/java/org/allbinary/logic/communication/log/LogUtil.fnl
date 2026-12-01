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
(var JsType (java_lazy "jsinterop.annotations.JsType"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var PlayN (java_lazy "playn.core.PlayN"))
(var JsMethod (java_lazy "jsinterop.annotations.JsMethod"))
(var JsConstructor (java_lazy "jsinterop.annotations.JsConstructor"))
(var Log (java_lazy "org.allbinary.logic.communication.log.Log"))
(var LogFormatUtil (java_lazy "org.allbinary.logic.communication.log.LogFormatUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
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
  (set self.logFormatUtil (LogFormatUtil.getInstance))
  (set self.LOG_SUCCESS "org.allbinary: "))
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
  (if (rawequal log nil)
    (do
      (values))
    (do
      (var specialMessage (log:getSpecialMessage))
      (var anyType (log:getObject))
      (var functionName (log:getFunctionName))
      (var exception (log:getThrowable))
      (self:put specialMessage anyType functionName exception)
      (values))))
(fn LogUtil.putF [self specialMessage anyType functionName]
  (var className (PreLogUtil.getClassName anyType))
  (if (rawequal className nil)
    (do
      (set className (. (CommonStrings.getInstance) "EMPTY"))))
  (var message (self.logFormatUtil:getS className functionName specialMessage))
  (var playN (PlayN.getInstance))
  (: (playN:log) "debug" (.. ((. (require "allbinary_java") "to_string") self.LOG_SUCCESS) ((. (require "allbinary_java") "to_string") message)))
  (values))
(fn LogUtil.putFS [self specialMessage className functionName]
  (var message (self.logFormatUtil:getS className functionName specialMessage))
  (var playN (PlayN.getInstance))
  (: (playN:log) "debug" (.. ((. (require "allbinary_java") "to_string") self.LOG_SUCCESS) ((. (require "allbinary_java") "to_string") message)))
  (values))
(fn LogUtil.put [self specialMessage anyType functionName exception]
  (var className (PreLogUtil.getClassName anyType))
  (if (rawequal className nil)
    (do
      (set className (. (CommonStrings.getInstance) "EMPTY"))))
  (var message (self.logFormatUtil:get className functionName specialMessage exception))
  (var playN (PlayN.getInstance))
  (if (not (rawequal exception nil))
    (do
      (: (playN:log) "error" (.. ((. (require "allbinary_java") "to_string") self.LOG_SUCCESS) ((. (require "allbinary_java") "to_string") message)) exception))
    (do
      (: (playN:log) "debug" (.. ((. (require "allbinary_java") "to_string") self.LOG_SUCCESS) ((. (require "allbinary_java") "to_string") message))))))
(set LogUtil.instance_f (LogUtil.new))
LogUtil

