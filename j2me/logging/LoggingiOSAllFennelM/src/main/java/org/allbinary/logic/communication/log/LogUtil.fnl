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
(var TsUtil (java_lazy "org.allbinary.logic.TsUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Log (java_lazy "org.allbinary.logic.communication.log.Log"))
(var LogFormatUtil (java_lazy "org.allbinary.logic.communication.log.LogFormatUtil"))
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
(set LogUtil.__index LogUtil)
(set LogUtil.className "LogUtil")
(set LogUtil.javaClassName "org.allbinary.logic.communication.log.LogUtil")
(fn LogUtil._init_fields [self]
  (set self.logFormatUtil_pLogUtil (LogFormatUtil.getInstance)))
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
  (var className (. (CommonStrings.getInstance) "EMPTY"))
  (if (not (rawequal (or (. ((. (require "allbinary_java") "get_class") anyType) "javaClassName") (. ((. (require "allbinary_java") "get_class") anyType) "className")) nil))
    (do
      (set className ((. (require "allbinary_java") "new_string") ((. (require "allbinary_java") "to_string") (: (: (: (StringMaker.new) "append" (or (. ((. (require "allbinary_java") "get_class") anyType) "javaClassName") (. ((. (require "allbinary_java") "get_class") anyType) "className"))) "append" (. (CommonSeps.getInstance) "COLON")) "append" (string.format "%x" (band (pick-values 1 (: (TsUtil.getInstance) "hashCode" anyType)) 0xFFFFFFFF))))))))
  (var message (self.logFormatUtil_pLogUtil:getS className functionName specialMessage))
  (io.write (tostring LogUtil.LOG_SUCCESS))
  (print message)
  (values))
(fn LogUtil.putFS [self specialMessage className functionName]
  (var className className)
  (set className ((. (require "allbinary_java") "new_string") ((. (require "allbinary_java") "to_string") (: (: (: (StringMaker.new) "append" className) "append" (. (CommonSeps.getInstance) "COLON")) "append" (string.format "%x" (band (pick-values 1 (: (TsUtil.getInstance) "hashCode" self.anyType)) 0xFFFFFFFF))))))
  (var message (self.logFormatUtil_pLogUtil:getS className functionName specialMessage))
  (io.write (tostring LogUtil.LOG_SUCCESS))
  (print message)
  (values))
(fn LogUtil.put [self specialMessage anyType functionName exception]
  (var className (. (CommonStrings.getInstance) "EMPTY"))
  (if (not (rawequal (or (. ((. (require "allbinary_java") "get_class") anyType) "javaClassName") (. ((. (require "allbinary_java") "get_class") anyType) "className")) nil))
    (do
      (set className ((. (require "allbinary_java") "new_string") ((. (require "allbinary_java") "to_string") (: (: (: (StringMaker.new) "append" (or (. ((. (require "allbinary_java") "get_class") anyType) "javaClassName") (. ((. (require "allbinary_java") "get_class") anyType) "className"))) "append" (. (CommonSeps.getInstance) "COLON")) "append" (string.format "%x" (band (pick-values 1 (: (TsUtil.getInstance) "hashCode" anyType)) 0xFFFFFFFF))))))))
  (var message (self.logFormatUtil_pLogUtil:get className functionName specialMessage exception))
  (io.write (tostring LogUtil.LOG_SUCCESS))
  (print message)
  (values))
(set LogUtil.instance_f (LogUtil.new))
(set LogUtil.LOG_SUCCESS "org.allbinary: ")
LogUtil

