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
;; package org.allbinary.logic.communication.xmlrpc
(var XmlRpcAbeClient {})
(tset package.loaded "org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient" XmlRpcAbeClient)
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
(var MyRandomFactory (java_lazy "org.allbinary.game.rand.MyRandomFactory"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var NullXmlRpcHandler (java_lazy "org.apache.xmlrpc.NullXmlRpcHandler"))
(var XmlRpcClient (java_lazy "org.apache.xmlrpc.XmlRpcClient"))
(var XmlRpcHandler (java_lazy "org.apache.xmlrpc.XmlRpcHandler"))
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
(set XmlRpcAbeClient.__index XmlRpcAbeClient)
(set XmlRpcAbeClient.className "XmlRpcAbeClient")
(set XmlRpcAbeClient.javaClassName "org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient")
(fn XmlRpcAbeClient._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.remoteMethod nil)
    (do
      (set self.remoteMethod nil)))
  (if (= self.clientInfo nil)
    (do
      (set self.clientInfo nil)))
  (set self.client NullXmlRpcHandler.NULL_XML_RPC_HANDLER)
  (if (= self.server nil)
    (do
      (set self.server 0)))
  (if (= self.start nil)
    (do
      (set self.start 0)))
  (if (= self.maxServers nil)
    (do
      (set self.maxServers 0)))
  (if (= self.isDone nil)
    (do
      (set self.isDone false)))
  (set self.START_SERVER "Start With Server #")
  (set self.TRYING "Trying Server #")
  (set self.SEP (. (CommonLabels.getInstance) "COLON_SEP"))
  (set self.CLIENT_INFO "Client Info: \n")
  (set self.RESULT (+ (. (CommonLabels.getInstance) "RESULT_") (. (CommonSeps.getInstance) "NEW_LINE")))
  (set self.INVALID "License data is Invalid Trying Other Servers")
  (set self.EXCEPTION_IN_CLIENT "Exception in client")
  (set self.SERVER_REPORTED_ERROR "Server reported error")
  (set self.UNKNOWN_ERROR "Unknown License Retrieval Failure")
  (set self.TRYING_OTHER_SERVERS "IOException Trying Other Servers")
  (set self.HOST_NOT_RESOLVED_MSG "Not Trying Again Since Host Unresolved")
  (set self.HOST_NOT_RESOLVED "Host is unresolved")
  (set self.myRandomFactory (MyRandomFactory.getInstance)))
(fn XmlRpcAbeClient._jinit [self clientInfo remoteMethod]
  (XmlRpcAbeClient._init_fields self)
  (set self.remoteMethod remoteMethod)
  (set self.clientInfo clientInfo)
  (if (> (clientInfo:getNumberOfLicenseServers) 1)
    (do
      (set self.maxServers (- (clientInfo:getNumberOfLicenseServers) 2))
      (set self.start (+ (self.myRandomFactory:getAbsoluteNextInt self.maxServers) 1))) (rawequal (clientInfo:getNumberOfLicenseServers) 1)
    (do
      (set self.maxServers 0)
      (set self.start 0)))
  (set self.isDone false)
  (set self.server self.start)
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.START_SERVER)
  (stringBuffer:appendint (self:getServer))
  (stringBuffer:append self.SEP)
  (stringBuffer:append (clientInfo:getLicenseServer (self:getServer)))
  (self.logUtil:putF (tostring stringBuffer) self self.commonStrings.CONSTRUCTOR)
  self)
(fn XmlRpcAbeClient.new [...]
  (var self (setmetatable {} XmlRpcAbeClient))
  (XmlRpcAbeClient._jinit self ...)
  self)
(fn XmlRpcAbeClient.get [self anyType]
  (ForcedLogUtil.log self.commonStrings.NOT_IMPLEMENTED self)
  (. (NullUtil.getInstance) "NULL_OBJECT"))
(fn XmlRpcAbeClient.tryAnother [self anyType]
  (if (< (self:getServer) (self:getMaxServers))
    (do
      (self:setServer (+ (self:getServer) 1)))
    (do
      (self:setServer 0)))
  (if (and (not (rawequal (self:getServer) (self:getStart))) (not (pick-values 1 (self:isIsDone))))
    (do
      (self:get anyType))
    (do
      (self:setIsDone true)
      (error ((. (require "java.lang.Exception") "new") "Tried All Servers But Still Failed") 0)
      (values))))
(fn XmlRpcAbeClient.getClientInfo [self]
  self.clientInfo)
(fn XmlRpcAbeClient.getClient [self]
  self.client)
(fn XmlRpcAbeClient.setClient [self client]
  (set self.client client))
(fn XmlRpcAbeClient.getServer [self]
  self.server)
(fn XmlRpcAbeClient.setServer [self server]
  (set self.server server))
(fn XmlRpcAbeClient.getStart [self]
  self.start)
(fn XmlRpcAbeClient.setStart [self start]
  (set self.start start))
(fn XmlRpcAbeClient.getMaxServers [self]
  self.maxServers)
(fn XmlRpcAbeClient.setMaxServers [self maxServers]
  (set self.maxServers maxServers))
(fn XmlRpcAbeClient.isIsDone [self]
  self.isDone)
(fn XmlRpcAbeClient.setIsDone [self isDone]
  (set self.isDone isDone))
(fn XmlRpcAbeClient.getRemoteMethod [self]
  self.remoteMethod)
(set XmlRpcAbeClient.isOnline true)
XmlRpcAbeClient

