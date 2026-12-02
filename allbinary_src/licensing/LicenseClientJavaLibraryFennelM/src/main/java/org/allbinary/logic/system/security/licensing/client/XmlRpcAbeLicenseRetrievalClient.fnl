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
;; package org.allbinary.logic.system.security.licensing.client
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var XmlRpcAbeLicenseRetrievalClient {})
(tset package.loaded "org.allbinary.logic.system.security.licensing.client.XmlRpcAbeLicenseRetrievalClient" XmlRpcAbeLicenseRetrievalClient)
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
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var IOException (java_lazy "java.io.IOException"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var CryptInterface (java_lazy "org.allbinary.init.crypt.jcehelper.CryptInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var XmlRpcAbeClient (require "org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient"))
(var ExceptionUtil (java_lazy "org.allbinary.logic.java.exception.ExceptionUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var AbeClientLicense (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientLicense"))
(var AbeLicenseInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeLicenseInterface"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var XmlRpcClient (java_lazy "org.apache.xmlrpc.XmlRpcClient"))
(var XmlRpcException (java_lazy "org.apache.xmlrpc.XmlRpcException"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_13 jf_val_13
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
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
(set XmlRpcAbeLicenseRetrievalClient.__index XmlRpcAbeLicenseRetrievalClient)
(set XmlRpcAbeLicenseRetrievalClient.className "XmlRpcAbeLicenseRetrievalClient")
(set XmlRpcAbeLicenseRetrievalClient.javaClassName "org.allbinary.logic.system.security.licensing.client.XmlRpcAbeLicenseRetrievalClient")
(setmetatable XmlRpcAbeLicenseRetrievalClient {"__index" XmlRpcAbeClient})
(fn XmlRpcAbeLicenseRetrievalClient._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn XmlRpcAbeLicenseRetrievalClient._jinit [self clientInfo]
  (java_super_init XmlRpcAbeClient self clientInfo "LicServ.getLicense")
  (XmlRpcAbeLicenseRetrievalClient._init_fields self)
  self)
(fn XmlRpcAbeLicenseRetrievalClient.new [...]
  (var self (setmetatable {} XmlRpcAbeLicenseRetrievalClient))
  (XmlRpcAbeLicenseRetrievalClient._jinit self ...)
  self)
(fn XmlRpcAbeLicenseRetrievalClient.get [self anyType cryptInterface]
  (var jf_ret_27 false)
  (var jf_pack_27 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var server (: (self:getClientInfo) "getLicenseServer" (self:getServer)))
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append self.TRYING)
      (stringBuffer:appendint (java_int (self:getServer)))
      (stringBuffer:append SEP)
      (stringBuffer:append server)
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (. (CommonLabels.getInstance) "START_LABEL")) ((. (require "allbinary_java") "to_string") (tostring stringBuffer))) self self.commonStrings.GET)
      (var param (BasicArrayListD.new))
      (var xmlRpcClient (XmlRpcClient.new server))
      (self:setClient xmlRpcClient)
      (xmlRpcClient:setBasicAuthentication (. (StringUtil.getInstance) "EMPTY_STRING") (. (StringUtil.getInstance) "EMPTY_STRING"))
      (var hashtable (: (self:getClientInfo) "toHashtable"))
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.CLIENT_INFO) ((. (require "allbinary_java") "to_string") (tostring hashtable))) self self.commonStrings.GET)
      (param:add hashtable)
      (var result (xmlRpcClient:executeWithCrypt (self:getRemoteMethod) param cryptInterface))
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.RESULT) ((. (require "allbinary_java") "to_string") (tostring result))) self self.commonStrings.GET)
      (var resultHashtable result)
      (if (not (pick-values 1 (AbeClientLicense.hasRequiredKeys resultHashtable)))
        (do
          (self.logUtil:putF self.INVALID self self.commonStrings.GET)
          (do
            (values "__jreturn" (self:tryAnother anyType))))
        (do
          (var abeLicenseInterface (AbeClientLicense.new resultHashtable))
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.commonStrings.END) ((. (require "allbinary_java") "to_string") (tostring stringBuffer))) self self.commonStrings.GET)
          (set self.isOnline true)
          (do
            (values "__jreturn" abeLicenseInterface)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.EXCEPTION_IN_CLIENT self self.commonStrings.GET e)
      (self.logUtil:putF (+ self.TRYING_OTHER_SERVERS (: (ExceptionUtil.getInstance) "getStackTrace" e)) self self.commonStrings.GET)
      (if (not (pick-values 1 (: (tostring e) "startsWith" self.HOST_NOT_RESOLVED)))
        (do
          (set jf_ret_27 true) (set jf_pack_27 (table.pack (self:tryAnother anyType))))
        (do
          (set self.isOnline false)
          (error ((. (require "java.lang.Exception") "new") self.HOST_NOT_RESOLVED_MSG) 0)))))
  (if jf_ret_27 (if jf_pack_27 (table.unpack jf_pack_27 1 jf_pack_27.n))
    (do
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(do
  (java_overload XmlRpcAbeLicenseRetrievalClient "get" 2 (fn [java_a1 java_a2]
      (and true (or (= java_a2 nil) (java_is java_a2 "CryptInterface"))))))
XmlRpcAbeLicenseRetrievalClient

