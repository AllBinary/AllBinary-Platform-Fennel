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
;; package org.allbinary.business.user.modules.admin.configuration
(var AdminConfiguration {})
(tset package.loaded "org.allbinary.business.user.modules.admin.configuration.AdminConfiguration" AdminConfiguration)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var ContextConfiguration (java_lazy "org.allbinary.business.context.configuration.ContextConfiguration"))
(var ContextConfigurationData (java_lazy "org.allbinary.business.context.configuration.ContextConfigurationData"))
(var ContextConfigurationDomDocumentMapping (java_lazy "org.allbinary.business.context.configuration.ContextConfigurationDomDocumentMapping"))
(var ContextConfigurationInterface (java_lazy "org.allbinary.business.context.configuration.ContextConfigurationInterface"))
(var ContextConfigurationInterfaceFactory (java_lazy "org.allbinary.business.context.configuration.ContextConfigurationInterfaceFactory"))
(var ContextConfigurationPathUtil (java_lazy "org.allbinary.business.context.configuration.ContextConfigurationPathUtil"))
(var RequestParams (java_lazy "org.allbinary.logic.communication.http.request.RequestParams"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CryptFileWriter (java_lazy "org.allbinary.logic.control.crypt.file.CryptFileWriter"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var SynchObject (java_lazy "org.allbinary.thread.SynchObject"))
(var AdminConfigurationInterface (require "org.allbinary.business.user.modules.admin.configuration.AdminConfigurationInterface"))
(var AdminConfigurationData (java_lazy "org.allbinary.business.user.modules.admin.configuration.AdminConfigurationData"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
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
  (if jf_ret_8 jf_val_8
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
(set AdminConfiguration.__index AdminConfiguration)
(set AdminConfiguration.className "AdminConfiguration")
(set AdminConfiguration.javaClassName "org.allbinary.business.user.modules.admin.configuration.AdminConfiguration")
(set AdminConfiguration.java_implements " AdminConfigurationInterface ")
(do
  (set AdminConfiguration.java_interfaces (fn []
      [AdminConfigurationInterface])))
(fn AdminConfiguration._init_fields [self]
  (set self.lockObject_pAdminConfiguration (SynchObject.new))
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pAdminConfiguration (CommonStrings.getInstance))
  (if (= self.contextConfigurationInterface_pAdminConfiguration nil)
    (do
      (set self.contextConfigurationInterface_pAdminConfiguration nil))))
(fn AdminConfiguration._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (AdminConfiguration._new0 self ...)) (= count 1)
    (do
      (AdminConfiguration._new1 self ...))
    (do
      (error (.. "No constructor of AdminConfiguration takes " (.. count " arguments")))
      (values))))
(fn AdminConfiguration.new [...]
  (var self (setmetatable {} AdminConfiguration))
  (AdminConfiguration._jinit self ...)
  self)
(fn AdminConfiguration._new1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "HttpServletRequest")))
    (do
      (AdminConfiguration._new1_1 self ...))
    (do
      (AdminConfiguration._new1_2 self ...))))
(fn AdminConfiguration._new0 [self]
  (AdminConfiguration._init_fields self)
  (self.logUtil:putF self.commonStrings_pAdminConfiguration.START self self.commonStrings_pAdminConfiguration.CONSTRUCTOR)
  (set self.contextConfigurationInterface_pAdminConfiguration (: (ContextConfigurationInterfaceFactory.getInstance) "getInstance" AdminConfigurationData.CONTEXTNAME))
  self)
(fn AdminConfiguration._new1_1 [self request]
  (AdminConfiguration._init_fields self)
  (self.logUtil:putF self.commonStrings_pAdminConfiguration.START self self.commonStrings_pAdminConfiguration.CONSTRUCTOR)
  (self:getFormData (: (RequestParams.new request) "toHashMap"))
  self)
(fn AdminConfiguration._new1_2 [self storeHashMap]
  (AdminConfiguration._init_fields self)
  (self.logUtil:putF self.commonStrings_pAdminConfiguration.START self self.commonStrings_pAdminConfiguration.CONSTRUCTOR)
  (self:getFormData storeHashMap)
  self)
(fn AdminConfiguration.getFormData [self storeHashMap]
  (self.logUtil:putF self.commonStrings_pAdminConfiguration.START self "getFormData")
  (self:setContextConfigurationInterface (ContextConfiguration.new storeHashMap))
  (values))
(fn AdminConfiguration.write [self]
  (do
    (if (= self.lockObject_pAdminConfiguration nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var contextConfigurationDomDocumentMapping (ContextConfigurationDomDocumentMapping.new (self:getContextConfigurationInterface)))
    (var cryptFileWriter (CryptFileWriter.new (. (ContextConfigurationData.getInstance) "UNCRYPTED_EXTENSION") (. (ContextConfigurationData.getInstance) "ENCRYPTED_EXTENSION")))
    (cryptFileWriter:write (ContextConfigurationPathUtil.getAbPath AdminConfigurationData.CONTEXTNAME) (contextConfigurationDomDocumentMapping:toXmlDoc))))
(fn AdminConfiguration.getContextConfigurationInterface [self]
  self.contextConfigurationInterface_pAdminConfiguration)
(fn AdminConfiguration.setContextConfigurationInterface [self contextConfigurationInterface]
  (set self.contextConfigurationInterface_pAdminConfiguration contextConfigurationInterface))
AdminConfiguration

