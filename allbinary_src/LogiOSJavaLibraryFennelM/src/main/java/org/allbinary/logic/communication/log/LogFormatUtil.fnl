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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set LogFormatUtil.__index LogFormatUtil)
(set LogFormatUtil.className "LogFormatUtil")
(set LogFormatUtil.javaClassName "org.allbinary.logic.communication.log.LogFormatUtil")
(fn LogFormatUtil._init_fields [self]
  (set self.timeStampUtil_pLogFormatUtil (TimeStampUtil.getInstance))
  (set self.commonSeps_pLogFormatUtil (CommonSeps.getInstance))
  (set self.NONE_pLogFormatUtil "None")
  (set self.LOG_ERROR_pLogFormatUtil "\nLog-Error: ")
  (set self.EMPTY_pLogFormatUtil "Empty")
  (set self.STACK_TRACE_pLogFormatUtil "\nStack Trace: ")
  (set self.TIME_pLogFormatUtil "Time: ")
  (set self.CLASS_NAME_pLogFormatUtil self.commonSeps_pLogFormatUtil.SPACE)
  (set self.FUNCTION_CALL_pLogFormatUtil (. (CommonLabels.getInstance) "COLON_SEP"))
  (set self.SPECIAL_MESSAGE_pLogFormatUtil "> ")
  (set self.stringUtil_pLogFormatUtil (StringUtil.getInstance))
  (set self.exceptionUtil_pLogFormatUtil (ExceptionUtil.getInstance))
  (set self.nullUtil_pLogFormatUtil (NullUtil.getInstance)))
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
  (stringBuffer:append self.SPECIAL_MESSAGE_pLogFormatUtil)
  (stringBuffer:append specialMessage)
  (stringBuffer:append self.commonSeps_pLogFormatUtil.NEW_LINE)
  ((. (require "allbinary_java") "to_string") stringBuffer))
(fn LogFormatUtil.getS [self className functionName specialMessage]
  (var stringBuffer (self:getF className functionName))
  (stringBuffer:append self.SPECIAL_MESSAGE_pLogFormatUtil)
  (stringBuffer:append specialMessage)
  (stringBuffer:append self.commonSeps_pLogFormatUtil.NEW_LINE)
  ((. (require "allbinary_java") "to_string") stringBuffer))
(fn LogFormatUtil.getF [self className functionName]
  (var functionName functionName)
  (if (rawequal functionName nil)
    (do
      (set functionName self.NONE_pLogFormatUtil)))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.TIME_pLogFormatUtil)
  (stringBuffer:append (self.timeStampUtil_pLogFormatUtil:getAsString))
  (stringBuffer:append self.CLASS_NAME_pLogFormatUtil)
  (stringBuffer:append className)
  (stringBuffer:append self.FUNCTION_CALL_pLogFormatUtil)
  (stringBuffer:append functionName)
  stringBuffer)
(fn LogFormatUtil.getO [self exception]
  (if (not (rawequal exception self.nullUtil_pLogFormatUtil.NULL_OBJECT))
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append self.LOG_ERROR_pLogFormatUtil)
      (var exceptionAsString ((. (require "allbinary_java") "to_string") exception))
      (if (not (rawequal exceptionAsString nil))
        (do
          (stringBuffer:append exceptionAsString))
        (do
          (stringBuffer:append self.EMPTY_pLogFormatUtil)))
      (stringBuffer:append self.STACK_TRACE_pLogFormatUtil)
      (if (not (rawequal exception self.nullUtil_pLogFormatUtil.NULL_OBJECT))
        (do
          (stringBuffer:append (self.exceptionUtil_pLogFormatUtil:getStackTrace exception)))
        (do
          (stringBuffer:append self.stringUtil_pLogFormatUtil.NULL_STRING)))
      ((. (require "allbinary_java") "to_string") stringBuffer))
    (do
      (. (StringUtil.getInstance) "EMPTY_STRING"))))
(set LogFormatUtil.instance_f (LogFormatUtil.new))
LogFormatUtil

