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
(var AbEmail {})
(tset package.loaded "org.allbinary.logic.communication.smtp.AbEmail" AbEmail)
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
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var EmailInterface (require "org.allbinary.logic.communication.smtp.EmailInterface"))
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
(set AbEmail.__index AbEmail)
(set AbEmail.className "AbEmail")
(set AbEmail.javaClassName "org.allbinary.logic.communication.smtp.AbEmail")
(set AbEmail.java_implements " EmailInterface ")
(do
  (set AbEmail.java_interfaces (fn []
      [EmailInterface])))
(fn AbEmail._init_fields [self]
  (if (= self.email nil)
    (do
      (set self.email nil))))
(fn AbEmail._jinit [self server from to subject textBody htmlAttachment contentBase]
  (AbEmail._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGINGERROR"))
    (do
      (set self.email (Email.new from to subject server textBody htmlAttachment contentBase true)))
    (do
      (set self.email (Email.new from to subject server textBody htmlAttachment contentBase))))
  self)
(fn AbEmail.new [...]
  (var self (setmetatable {} AbEmail))
  (AbEmail._jinit self ...)
  self)
(fn AbEmail.getMimeMessage [self]
  (self.email:getMimeMessage))
(fn AbEmail.getDebugInfo [self]
  (self.email:getDebugInfo))
(fn AbEmail.log [self]
  (self.email:log))
(fn AbEmail.toHashMap [self]
  (self.email:toHashMap))
(fn AbEmail.toXmlNode [self document]
  (self.email:toXmlNode document))
(fn AbEmail.getEmail [self]
  self.email)
(fn AbEmail.toXmlDoc [self]
  (self.email:toXmlDoc))
AbEmail

