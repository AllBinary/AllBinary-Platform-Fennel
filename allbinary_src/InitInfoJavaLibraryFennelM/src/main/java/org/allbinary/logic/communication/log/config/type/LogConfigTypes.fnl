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
;; package org.allbinary.logic.communication.log.config.type
(var LogConfigTypes {})
(tset package.loaded "org.allbinary.logic.communication.log.config.type.LogConfigTypes" LogConfigTypes)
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
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var LoggingInitInfo (java_lazy "org.allbinary.logic.communication.log.config.LoggingInitInfo"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigType (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigType"))
(var LogConfigTypeData (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeData"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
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
(set LogConfigTypes.__index LogConfigTypes)
(set LogConfigTypes.className "LogConfigTypes")
(set LogConfigTypes.javaClassName "org.allbinary.logic.communication.log.config.type.LogConfigTypes")
(fn LogConfigTypes._jinit [self]
  self)
(fn LogConfigTypes.new [...]
  (var self (setmetatable {} LogConfigTypes))
  (LogConfigTypes._jinit self ...)
  self)
(fn LogConfigTypes.init []
  (do
    (if (= LogConfigTypes.CLASS_LOCK_OBJECT nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var (try_ok try_error try_value) (pcall (fn []
      (PreLogUtil.put "Initialize LogconfigTypes" "LogConfigTypes" "init()")
      (LogConfigTypeFactory.getInstance)
      (var loggingInitInfo (LoggingInitInfo.new))
      (var logConfigTypeVector (loggingInitInfo:getTypeList))
      (PreLogUtil.put (.. "Number Of Log Configs: " ((. (require "allbinary_java") "to_string") (loggingInitInfo:getNumberOfLogConfigs))) "LogConfigTypes" "init()")
      (PreLogUtil.put (.. "Number Of Log Config Type Names: " ((. (require "allbinary_java") "to_string") (logConfigTypeVector:size))) "LogConfigTypes" "init()")
      (LogConfigTypes.LOGGING:addAllList logConfigTypeVector)
      (LogConfigTypes.LOGGING:add (. (LogConfigTypeFactory.getInstance) "NETBEANS_MODULE"))
      (values))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (PreLogUtil.putSE "Unable to initialize LogConfigTypes" "LogConfigTypes" "init()" e)))))
    (if (not try_ok)
      (do
        (error try_error 0)))))
(fn LogConfigTypes.getInstance [node]
  (var jf_ret_24 false)
  (var jf_val_24 nil)
  (var nameValueNode (DomSearchHelper.getNode (. (LogConfigTypeData.getInstance) "NAME") (node:getChildNodes)))
  (var name (DomNodeHelper.getTextNodeValue nameValueNode))
  (var descriptionValueNode (DomSearchHelper.getNodeNoThrow (. (LogConfigTypeData.getInstance) "DESCRIPTION") (node:getChildNodes)))
  (if (not (rawequal descriptionValueNode nil))
    (do
      (var description (DomNodeHelper.getTextNodeValue descriptionValueNode))))
  (var availableLogConfigTypes LogConfigType.availableLogConfigTypes)
  (var size (availableLogConfigTypes:size))
  (var logConfigType nil)
  (for [index 0 (- size 1) &until jf_ret_24]
    (set logConfigType (availableLogConfigTypes:get index))
    (if (rawequal (or (or (and (< (logConfigType:getName) name) (- 1)) (and (> (logConfigType:getName) name) 1)) 0) 0)
      (do
        (set jf_ret_24 true) (set jf_val_24 logConfigType))))
  (if jf_ret_24 jf_val_24
    (do
    (error ((. (require "java.lang.Exception") "new") (.. "No Such LogConfigType: " ((. (require "allbinary_java") "to_string") name))) 0)
    (values))))
(set LogConfigTypes.CLASS_LOCK_OBJECT {})
(set LogConfigTypes.JSP_ERROR_NO_FUNCTION "in JSP Not In Function")
(set LogConfigTypes.LOGGING (BasicArrayListD.new))
(do
  (LogConfigTypes.init))
LogConfigTypes

