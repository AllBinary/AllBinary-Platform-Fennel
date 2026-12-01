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
(fn LogFormatUtil._init_fields [self]
  (set self.timeStampUtil (TimeStampUtil.getInstance))
  (set self.commonSeps (CommonSeps.getInstance))
  (set self.NONE "None")
  (set self.LOG_ERROR "\nLog-Error: ")
  (set self.EMPTY "Empty")
  (set self.STACK_TRACE "\nStack Trace: ")
  (set self.TIME "Time: ")
  (set self.CLASS_NAME self.commonSeps.SPACE)
  (set self.FUNCTION_CALL (. (CommonLabels.getInstance) "COLON_SEP"))
  (set self.SPECIAL_MESSAGE "> ")
  (set self.stringUtil (StringUtil.getInstance))
  (set self.exceptionUtil (ExceptionUtil.getInstance))
  (set self.nullUtil (NullUtil.getInstance)))
(fn LogFormatUtil.getInstance []
  LogFormatUtil.instance_f)
(fn LogFormatUtil._jinit [self]
  (LogFormatUtil._init_fields self)
  self)
(fn LogFormatUtil.new [...]
  (var self (setmetatable {} LogFormatUtil))
  (LogFormatUtil._jinit self ...)
  self)
(fn LogFormatUtil.get [self className functionName specialMessage exception]
  (var stringBuffer (self:getF className functionName))
  (stringBuffer:append (self:getO exception))
  (stringBuffer:append self.SPECIAL_MESSAGE)
  (stringBuffer:append specialMessage)
  (stringBuffer:append self.commonSeps.NEW_LINE)
  (tostring stringBuffer))
(fn LogFormatUtil.getS [self className functionName specialMessage]
  (var stringBuffer (self:getF className functionName))
  (stringBuffer:append self.SPECIAL_MESSAGE)
  (stringBuffer:append specialMessage)
  (stringBuffer:append self.commonSeps.NEW_LINE)
  (tostring stringBuffer))
(fn LogFormatUtil.getF [self className functionName]
  (var functionName functionName)
  (if (rawequal functionName nil)
    (do
      (set functionName self.NONE)))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.TIME)
  (stringBuffer:append (self.timeStampUtil:getAsString))
  (stringBuffer:append self.CLASS_NAME)
  (stringBuffer:append className)
  (stringBuffer:append self.FUNCTION_CALL)
  (stringBuffer:append functionName)
  stringBuffer)
(fn LogFormatUtil.getO [self exception]
  (if (not (rawequal exception self.nullUtil.NULL_OBJECT))
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append self.LOG_ERROR)
      (var exceptionAsString (tostring exception))
      (if (not (rawequal exceptionAsString nil))
        (do
          (stringBuffer:append exceptionAsString))
        (do
          (stringBuffer:append self.EMPTY)))
      (stringBuffer:append self.STACK_TRACE)
      (if (not (rawequal exception self.nullUtil.NULL_OBJECT))
        (do
          (stringBuffer:append (self.exceptionUtil:getStackTrace exception)))
        (do
          (stringBuffer:append self.stringUtil.NULL_STRING)))
      (tostring stringBuffer))
    (do
      (. (StringUtil.getInstance) "EMPTY_STRING"))))
(set LogFormatUtil.instance_f (LogFormatUtil.new))
LogFormatUtil

