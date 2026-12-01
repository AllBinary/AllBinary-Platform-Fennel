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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var LogConfigTypes {})
(tset package.loaded "org.allbinary.logic.communication.log.config.type.LogConfigTypes" LogConfigTypes)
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
  (var (try_ok try_error try_value) (pcall (fn []
      (PreLogUtil.put "Initialize LogconfigTypes" "LogConfigTypes" "init()")
      (LogConfigTypeFactory.getInstance)
      (var loggingInitInfo (LoggingInitInfo.new))
      (var logConfigTypeVector (loggingInitInfo:getTypeList))
      (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") "Number Of Log Configs: ") ((. (require "allbinary_java") "to_string") (loggingInitInfo:getNumberOfLogConfigs))) "LogConfigTypes" "init()")
      (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") "Number Of Log Config Type Names: ") ((. (require "allbinary_java") "to_string") (logConfigTypeVector:size))) "LogConfigTypes" "init()")
      (LogConfigTypes.LOGGING:addAllList logConfigTypeVector)
      (LogConfigTypes.LOGGING:add (. (LogConfigTypeFactory.getInstance) "NETBEANS_MODULE"))
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (PreLogUtil.putSE "Unable to initialize LogConfigTypes" "LogConfigTypes" "init()" e))))
(fn LogConfigTypes.getInstance [node]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var nameValueNode (DomSearchHelper.getNode (. (LogConfigTypeData.getInstance) "NAME") (node:getChildNodes)))
  (var name (DomNodeHelper.getTextNodeValue nameValueNode))
  (var descriptionValueNode (DomSearchHelper.getNodeNoThrow (. (LogConfigTypeData.getInstance) "DESCRIPTION") (node:getChildNodes)))
  (if (not (rawequal descriptionValueNode nil))
    (do
      (var description (DomNodeHelper.getTextNodeValue descriptionValueNode))))
  (var availableLogConfigTypes LogConfigType.availableLogConfigTypes)
  (var size (availableLogConfigTypes:size))
  (var logConfigType nil)
  (for [index 0 (- size 1) &until jf_ret_17]
    (set logConfigType (availableLogConfigTypes:get index))
    (if (rawequal (: (logConfigType:getName) "compareTo" name) 0)
      (do
        (set jf_ret_17 true) (set jf_val_17 logConfigType))))
  (if jf_ret_17 jf_val_17
    (do
    (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "No Such LogConfigType: ") ((. (require "allbinary_java") "to_string") name))) 0)
    (values))))
(set LogConfigTypes.JSP_ERROR_NO_FUNCTION "in JSP Not In Function")
(set LogConfigTypes.LOGGING (BasicArrayListD.new))
(do
  (LogConfigTypes.init))
LogConfigTypes

