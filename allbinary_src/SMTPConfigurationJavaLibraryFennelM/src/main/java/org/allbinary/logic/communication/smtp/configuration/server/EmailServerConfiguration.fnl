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
;; package org.allbinary.logic.communication.smtp.configuration.server
(var EmailServerConfiguration {})
(tset package.loaded "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfiguration" EmailServerConfiguration)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var EmailServerConfigurationInterface (require "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationInterface"))
(var EmailServerConfigurationData (java_lazy "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationData"))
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
(set EmailServerConfiguration.__index EmailServerConfiguration)
(set EmailServerConfiguration.className "EmailServerConfiguration")
(set EmailServerConfiguration.javaClassName "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfiguration")
(set EmailServerConfiguration.java_implements " EmailServerConfigurationInterface ")
(do
  (set EmailServerConfiguration.java_interfaces (fn []
      [EmailServerConfigurationInterface])))
(fn EmailServerConfiguration._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.accountName nil)
    (do
      (set self.accountName nil)))
  (if (= self.password nil)
    (do
      (set self.password nil)))
  (if (= self.smtpServer nil)
    (do
      (set self.smtpServer nil))))
(fn EmailServerConfiguration._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (EmailServerConfiguration._new0 self ...)) (= count 1)
    (do
      (EmailServerConfiguration._new1 self ...)) (= count 3)
    (do
      (EmailServerConfiguration._new3 self ...))
    (do
      (error (.. "No constructor of EmailServerConfiguration takes " (.. count " arguments")))
      (values))))
(fn EmailServerConfiguration.new [...]
  (var self (setmetatable {} EmailServerConfiguration))
  (EmailServerConfiguration._jinit self ...)
  self)
(fn EmailServerConfiguration._new0 [self]
  (EmailServerConfiguration._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGING"))
    (do
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:putF commonStrings.START self commonStrings.CONSTRUCTOR)))
  (self:setSmtpServer (. (StringUtil.getInstance) "EMPTY_STRING"))
  self)
(fn EmailServerConfiguration._new1 [self hashMap]
  (EmailServerConfiguration._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGING"))
    (do
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:putF commonStrings.START self "EmailServerConfiguration(HashMap)")))
  (self:setAccountName (hashMap:get EmailServerConfigurationData.ACCOUNT))
  (self:setPassword (hashMap:get EmailServerConfigurationData.PASSWORD))
  (self:setSmtpServer (hashMap:get EmailServerConfigurationData.SERVER))
  (self:log)
  self)
(fn EmailServerConfiguration._new3 [self account password server]
  (EmailServerConfiguration._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGING"))
    (do
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:putF commonStrings.START self "EmailServerConfiguration(HashMap)")))
  (self:setAccountName account)
  (self:setPassword password)
  (self:setSmtpServer server)
  (self:log)
  self)
(fn EmailServerConfiguration.setSmtpServer [self value]
  (set self.smtpServer value))
(fn EmailServerConfiguration.getSmtpServer [self]
  self.smtpServer)
(fn EmailServerConfiguration.getAccountName [self]
  self.accountName)
(fn EmailServerConfiguration.setAccountName [self accountName]
  (set self.accountName accountName))
(fn EmailServerConfiguration.getPassword [self]
  self.password)
(fn EmailServerConfiguration.setPassword [self password]
  (set self.password password))
(fn EmailServerConfiguration.log [self]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGING"))
    (do
      (self.logUtil:putF (tostring self) self "EmailServerConfiguration"))))
(fn EmailServerConfiguration.toString [self]
  (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Email Server Configuration:\n") ((. (require "allbinary_java") "to_string") "Smtp Server: \n"))) ((. (require "allbinary_java") "to_string") (self:getSmtpServer)))) ((. (require "allbinary_java") "to_string") "\nAccount Name: "))) ((. (require "allbinary_java") "to_string") (self:getAccountName)))) ((. (require "allbinary_java") "to_string") "\nPassword: "))) ((. (require "allbinary_java") "to_string") (self:getPassword))))
(do
  (set EmailServerConfiguration.__tostring (fn [self]
      (self:toString))))
EmailServerConfiguration

