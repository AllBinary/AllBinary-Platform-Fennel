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
(set XmlRpcAbeClient.__index XmlRpcAbeClient)
(set XmlRpcAbeClient.className "XmlRpcAbeClient")
(set XmlRpcAbeClient.javaClassName "org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient")
(fn XmlRpcAbeClient._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.remoteMethod_pXmlRpcAbeClient nil)
    (do
      (set self.remoteMethod_pXmlRpcAbeClient nil)))
  (if (= self.clientInfo_pXmlRpcAbeClient nil)
    (do
      (set self.clientInfo_pXmlRpcAbeClient nil)))
  (set self.client_pXmlRpcAbeClient NullXmlRpcHandler.NULL_XML_RPC_HANDLER)
  (if (= self.server_pXmlRpcAbeClient nil)
    (do
      (set self.server_pXmlRpcAbeClient 0)))
  (if (= self.start_pXmlRpcAbeClient nil)
    (do
      (set self.start_pXmlRpcAbeClient 0)))
  (if (= self.maxServers_pXmlRpcAbeClient nil)
    (do
      (set self.maxServers_pXmlRpcAbeClient 0)))
  (if (= self.isDone_pXmlRpcAbeClient nil)
    (do
      (set self.isDone_pXmlRpcAbeClient false)))
  (set self.START_SERVER_pXmlRpcAbeClient "Start With Server #")
  (set self.TRYING "Trying Server #")
  (set self.SEP (. (CommonLabels.getInstance) "COLON_SEP"))
  (set self.CLIENT_INFO "Client Info: \n")
  (set self.RESULT (.. ((. (require "allbinary_java") "to_string") (. (CommonLabels.getInstance) "RESULT_")) ((. (require "allbinary_java") "to_string") (. (CommonSeps.getInstance) "NEW_LINE"))))
  (set self.INVALID "License data is Invalid Trying Other Servers")
  (set self.EXCEPTION_IN_CLIENT "Exception in client")
  (set self.SERVER_REPORTED_ERROR "Server reported error")
  (set self.UNKNOWN_ERROR "Unknown License Retrieval Failure")
  (set self.TRYING_OTHER_SERVERS "IOException Trying Other Servers")
  (set self.HOST_NOT_RESOLVED_MSG "Not Trying Again Since Host Unresolved")
  (set self.HOST_NOT_RESOLVED "Host is unresolved")
  (set self.myRandomFactory_pXmlRpcAbeClient (MyRandomFactory.getInstance)))
(fn XmlRpcAbeClient._jinit [self clientInfo remoteMethod]
  (XmlRpcAbeClient._init_fields self)
  (set self.remoteMethod_pXmlRpcAbeClient remoteMethod)
  (set self.clientInfo_pXmlRpcAbeClient clientInfo)
  (if (> (clientInfo:getNumberOfLicenseServers) 1)
    (do
      (set self.maxServers_pXmlRpcAbeClient (- (band (+ (- (clientInfo:getNumberOfLicenseServers) 2) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set self.start_pXmlRpcAbeClient (- (band (+ (+ (self.myRandomFactory_pXmlRpcAbeClient:getAbsoluteNextInt self.maxServers_pXmlRpcAbeClient) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))) (rawequal (clientInfo:getNumberOfLicenseServers) 1)
    (do
      (set self.maxServers_pXmlRpcAbeClient 0)
      (set self.start_pXmlRpcAbeClient 0)))
  (set self.isDone_pXmlRpcAbeClient false)
  (set self.server_pXmlRpcAbeClient self.start_pXmlRpcAbeClient)
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.START_SERVER_pXmlRpcAbeClient)
  (stringBuffer:appendint (self:getServer))
  (stringBuffer:append self.SEP)
  (stringBuffer:append (clientInfo:getLicenseServer (self:getServer)))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self self.commonStrings.CONSTRUCTOR)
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
      (self:setServer (- (band (+ (+ (self:getServer) 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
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
  self.clientInfo_pXmlRpcAbeClient)
(fn XmlRpcAbeClient.getClient [self]
  self.client_pXmlRpcAbeClient)
(fn XmlRpcAbeClient.setClient [self client]
  (set self.client_pXmlRpcAbeClient client))
(fn XmlRpcAbeClient.getServer [self]
  self.server_pXmlRpcAbeClient)
(fn XmlRpcAbeClient.setServer [self server]
  (set self.server_pXmlRpcAbeClient server))
(fn XmlRpcAbeClient.getStart [self]
  self.start_pXmlRpcAbeClient)
(fn XmlRpcAbeClient.setStart [self start]
  (set self.start_pXmlRpcAbeClient start))
(fn XmlRpcAbeClient.getMaxServers [self]
  self.maxServers_pXmlRpcAbeClient)
(fn XmlRpcAbeClient.setMaxServers [self maxServers]
  (set self.maxServers_pXmlRpcAbeClient maxServers))
(fn XmlRpcAbeClient.isIsDone [self]
  self.isDone_pXmlRpcAbeClient)
(fn XmlRpcAbeClient.setIsDone [self isDone]
  (set self.isDone_pXmlRpcAbeClient isDone))
(fn XmlRpcAbeClient.getRemoteMethod [self]
  self.remoteMethod_pXmlRpcAbeClient)
(set XmlRpcAbeClient.isOnline true)
XmlRpcAbeClient

