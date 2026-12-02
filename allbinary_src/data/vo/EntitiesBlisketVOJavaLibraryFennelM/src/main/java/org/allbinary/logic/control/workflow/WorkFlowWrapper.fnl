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
;; package org.allbinary.logic.control.workflow
(var WorkFlowWrapper {})
(tset package.loaded "org.allbinary.logic.control.workflow.WorkFlowWrapper" WorkFlowWrapper)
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
(var Method (java_lazy "java.lang.reflect.Method"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var WorkFlowInterface (require "org.allbinary.logic.control.workflow.WorkFlowInterface"))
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
(set WorkFlowWrapper.__index WorkFlowWrapper)
(set WorkFlowWrapper.className "WorkFlowWrapper")
(set WorkFlowWrapper.javaClassName "org.allbinary.logic.control.workflow.WorkFlowWrapper")
(set WorkFlowWrapper.java_implements " WorkFlowInterface ")
(do
  (set WorkFlowWrapper.java_interfaces (fn []
      [WorkFlowInterface])))
(fn WorkFlowWrapper._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.anyType nil)
    (do
      (set self.anyType nil))))
(fn WorkFlowWrapper._jinit [self anyType]
  (WorkFlowWrapper._init_fields self)
  (set self.anyType anyType)
  self)
(fn WorkFlowWrapper.new [...]
  (var self (setmetatable {} WorkFlowWrapper))
  (WorkFlowWrapper._jinit self ...)
  self)
(fn WorkFlowWrapper.getWorkFlowObject [self]
  self.anyType)
(fn WorkFlowWrapper.getName [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var helperClass (getmetatable self.anyType))
      (var method (helperClass:getMethod "getName" nil))
      (var result (method:invoke self.anyType nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Reflection Exception")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "getName()" e)))
      (error ((. (require "java.lang.Exception") "new") error) 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn WorkFlowWrapper.getStoreName [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var helperClass (getmetatable self.anyType))
      (var method (helperClass:getMethod "getStoreName" nil))
      (var result (method:invoke self.anyType nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Reflection Exception")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "getStoreName()" e)))
      (error ((. (require "java.lang.Exception") "new") error) 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn WorkFlowWrapper.process [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var helperClass (getmetatable self.anyType))
      (var method (helperClass:getMethod self.commonStrings.PROCESS nil))
      (var result (method:invoke self.anyType nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Reflection Exception")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.PROCESS e)))
      (error ((. (require "java.lang.Exception") "new") error) 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
WorkFlowWrapper

