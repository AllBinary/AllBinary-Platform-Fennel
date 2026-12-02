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
;; package org.allbinary.logic.communication.smtp.info
(var BasicEmailInfo {})
(tset package.loaded "org.allbinary.logic.communication.smtp.info.BasicEmailInfo" BasicEmailInfo)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var EmailServerConfigurationInterface (java_lazy "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationInterface"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set BasicEmailInfo.__index BasicEmailInfo)
(set BasicEmailInfo.className "BasicEmailInfo")
(set BasicEmailInfo.javaClassName "org.allbinary.logic.communication.smtp.info.BasicEmailInfo")
(fn BasicEmailInfo._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.subject nil)
    (do
      (set self.subject nil)))
  (if (= self.textBody nil)
    (do
      (set self.textBody nil)))
  (if (= self.emailServerConfigurationInterface nil)
    (do
      (set self.emailServerConfigurationInterface nil))))
(fn BasicEmailInfo._jinit [self subject textBody]
  (BasicEmailInfo._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGING"))
    (do
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:putF commonStrings.START self commonStrings.CONSTRUCTOR)))
  (set self.subject subject)
  (set self.textBody textBody)
  self)
(fn BasicEmailInfo.new [...]
  (var self (setmetatable {} BasicEmailInfo))
  (BasicEmailInfo._jinit self ...)
  self)
(fn BasicEmailInfo.getSubject [self]
  self.subject)
(fn BasicEmailInfo.getTextBody [self]
  self.textBody)
(fn BasicEmailInfo.getEmailServerConfigurationInterface [self]
  self.emailServerConfigurationInterface)
(fn BasicEmailInfo.setEmailServerConfigurationInterface [self emailServerConfigurationInterface]
  (set self.emailServerConfigurationInterface emailServerConfigurationInterface))
(fn BasicEmailInfo.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (tostring (self:getEmailServerConfigurationInterface)))
  (stringBuffer:append (. (CommonSeps.getInstance) "NEW_LINE"))
  (stringBuffer:append "Subject: \n")
  (stringBuffer:append (self:getSubject))
  (stringBuffer:append "\nText Body: \n")
  (stringBuffer:append (self:getTextBody))
  (tostring stringBuffer))
(do
  (set BasicEmailInfo.__tostring (fn [self]
      (self:toString))))
(fn BasicEmailInfo.init [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
BasicEmailInfo

