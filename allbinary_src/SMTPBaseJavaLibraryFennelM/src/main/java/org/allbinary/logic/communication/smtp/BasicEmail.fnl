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
;; package org.allbinary.logic.communication.smtp
(var BasicEmail {})
(tset package.loaded "org.allbinary.logic.communication.smtp.BasicEmail" BasicEmail)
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
(var MimeMessage (java_lazy "javax.mail.internet.MimeMessage"))
(var BasicEmailInfo (java_lazy "org.allbinary.logic.communication.smtp.info.BasicEmailInfo"))
(var EmailInfo (java_lazy "org.allbinary.logic.communication.smtp.info.EmailInfo"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var EmailInterface (require "org.allbinary.logic.communication.smtp.EmailInterface"))
(var AbEmail (java_lazy "org.allbinary.logic.communication.smtp.AbEmail"))
(var Email (java_lazy "org.allbinary.logic.communication.smtp.Email"))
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
(set BasicEmail.__index BasicEmail)
(set BasicEmail.className "BasicEmail")
(set BasicEmail.javaClassName "org.allbinary.logic.communication.smtp.BasicEmail")
(set BasicEmail.java_implements " EmailInterface ")
(do
  (set BasicEmail.java_interfaces (fn []
      [EmailInterface])))
(fn BasicEmail._init_fields [self]
  (if (= self.email nil)
    (do
      (set self.email nil))))
(fn BasicEmail._jinit [self emailInfo to]
  (BasicEmail._init_fields self)
  (var basicEmailInfo (emailInfo:getBasicEmailInfo))
  (set self.email (AbEmail.new (: (basicEmailInfo:getEmailServerConfigurationInterface) "getSmtpServer") (: (basicEmailInfo:getEmailServerConfigurationInterface) "getAccountName") to (basicEmailInfo:getSubject) (basicEmailInfo:getTextBody) (emailInfo:getHtmlAttachment) (emailInfo:getContentBase)))
  self)
(fn BasicEmail.new [...]
  (var self (setmetatable {} BasicEmail))
  (BasicEmail._jinit self ...)
  self)
(fn BasicEmail.getEmail [self]
  (self.email:getEmail))
(fn BasicEmail.getMimeMessage [self]
  (self.email:getMimeMessage))
(fn BasicEmail.getDebugInfo [self]
  (self.email:getDebugInfo))
(fn BasicEmail.log [self]
  (self.email:log))
(fn BasicEmail.toHashMap [self]
  (self.email:toHashMap))
(fn BasicEmail.toXmlNode [self document]
  (self.email:toXmlNode document))
(fn BasicEmail.toXmlDoc [self]
  (self.email:toXmlDoc))
BasicEmail

