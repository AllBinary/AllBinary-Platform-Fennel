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
(var IOException (java_lazy "java.io.IOException"))
(var XmlRpcException (java_lazy "org.apache.xmlrpc.XmlRpcException"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var SpecialMessageUtil (java_lazy "org.allbinary.canvas.SpecialMessageUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var Log (java_lazy "org.allbinary.logic.communication.log.Log"))
(var LogFormatUtil (java_lazy "org.allbinary.logic.communication.log.LogFormatUtil"))
(var XmlRpcRemoteLogClient (java_lazy "org.allbinary.logic.communication.log.XmlRpcRemoteLogClient"))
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
  (set self.MESSAGE_pLogUtil "message")
  (set self.isFirstException_pLogUtil true)
  (set self.timeDelayHelper_pLogUtil (TimeDelayHelper.new 200000))
  (if (= self.abeClientInformation nil)
    (do
      (set self.abeClientInformation nil)))
  (set self.stringBuffer_pLogUtil (StringMaker.new)))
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
(fn LogUtil.putF [self specialMessage anyType functionName] nil)
(fn LogUtil.putFS [self specialMessage className functionName] nil)
(fn LogUtil.put [self specialMessage anyType functionName exception]
  (if (not (rawequal exception nil))
    (do
      (if (rawequal (: (or (. ((. (require "allbinary_java") "get_class") exception) "javaClassName") (. ((. (require "allbinary_java") "get_class") exception) "className")) "compareTo" XmlRpcException.javaClassName) 0)
        (do
          (values))
        (do
          (if (rawequal (: (or (. ((. (require "allbinary_java") "get_class") exception) "javaClassName") (. ((. (require "allbinary_java") "get_class") exception) "className")) "compareTo" IOException.javaClassName) 0)
            (do
              (values))
            (do
              (if (or self.isFirstException_pLogUtil (self.timeDelayHelper_pLogUtil:isTimeTNT))
                (do
                  (var className (. (CommonStrings.getInstance) "EMPTY"))
                  (set self.isFirstException_pLogUtil false)
                  (if (and (not (rawequal anyType nil)) (not (rawequal (or (. ((. (require "allbinary_java") "get_class") anyType) "javaClassName") (. ((. (require "allbinary_java") "get_class") anyType) "className")) nil)))
                    (do
                      (set className ((. (require "allbinary_java") "new_string") (or (. ((. (require "allbinary_java") "get_class") anyType) "javaClassName") (. ((. (require "allbinary_java") "get_class") anyType) "className"))))))
                  (var message (: (LogFormatUtil.getInstance) "get" className functionName specialMessage exception))
                  (var (try_ok try_error try_value) (pcall (fn []
      (print "Eeeek")
      (if (rawequal self.abeClientInformation nil)
        (do
          (error ((. (require "java.lang.RuntimeException") "new")) 0)))
      (var hashtable (self.abeClientInformation:toHashtable))
      (self.stringBuffer_pLogUtil:delete 0 (: self.stringBuffer_pLogUtil "length"))
      (self.stringBuffer_pLogUtil:append message)
      (self.stringBuffer_pLogUtil:append (. (CommonSeps.getInstance) "SPACE"))
      (self.stringBuffer_pLogUtil:append (: (SpecialMessageUtil.getInstance) "get"))
      (hashtable:put self.MESSAGE_pLogUtil ((. (require "allbinary_java") "to_string") self.stringBuffer_pLogUtil))
      (: (XmlRpcRemoteLogClient.new self.abeClientInformation) "get" hashtable)
      (values))))
                  (if (not try_ok)
                    (do
                      (set try_error ((. (require "allbinary_java") "throwable") try_error))
                      (if ((. (require "allbinary_java") "catches") try_error "Throwable")
                        (do
                          (set try_ok true)
                          (var e try_error)
                          (print "Exception")
                          (print (debug.traceback (tostring e)))))))
                  (if (not try_ok)
                    (do
                      (error try_error 0))))))))))
    (values)))
(set LogUtil.instance_f (LogUtil.new))
LogUtil

