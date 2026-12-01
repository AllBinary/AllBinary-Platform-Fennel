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
  (set self.MESSAGE "message")
  (set self.isFirstException true)
  (set self.timeDelayHelper (TimeDelayHelper.new 200000))
  (if (= self.abeClientInformation nil)
    (do
      (set self.abeClientInformation nil)))
  (set self.stringBuffer (StringMaker.new)))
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
      (if (rawequal (: (or (. (getmetatable exception) "javaClassName") (. (getmetatable exception) "className")) "compareTo" XmlRpcException.javaClassName) 0)
        (do
          (values))
        (do
          (if (rawequal (: (or (. (getmetatable exception) "javaClassName") (. (getmetatable exception) "className")) "compareTo" IOException.javaClassName) 0)
            (do
              (values))
            (do
              (if (or self.isFirstException (self.timeDelayHelper:isTimeTNT))
                (do
                  (var className (. (CommonStrings.getInstance) "EMPTY"))
                  (set self.isFirstException false)
                  (if (and (not (rawequal anyType nil)) (not (rawequal (or (. (getmetatable anyType) "javaClassName") (. (getmetatable anyType) "className")) nil)))
                    (do
                      (set className (tostring (or (. (getmetatable anyType) "javaClassName") (. (getmetatable anyType) "className"))))))
                  (var message (: (LogFormatUtil.getInstance) "get" className functionName specialMessage exception))
                  (var (try_ok try_error try_value) (pcall (fn []
      (print "Eeeek")
      (if (rawequal self.abeClientInformation nil)
        (do
          (error ((. (require "java.lang.RuntimeException") "new")) 0)))
      (var hashtable (self.abeClientInformation:toHashtable))
      (self.stringBuffer:delete 0 (: self.stringBuffer "length"))
      (self.stringBuffer:append message)
      (self.stringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
      (self.stringBuffer:append (: (SpecialMessageUtil.getInstance) "get"))
      (hashtable:put self.MESSAGE (tostring self.stringBuffer))
      (: (XmlRpcRemoteLogClient.new self.abeClientInformation) "get" hashtable)
      (values))))
                  (if (not try_ok)
                    (do
                      (var e try_error)
                      (if (not= (type e) "table")
                        (do
                          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
                      (print "Exception")
                      (print (debug.traceback (tostring e))))))))))))
    (values)))
(set LogUtil.instance_f (LogUtil.new))
LogUtil

