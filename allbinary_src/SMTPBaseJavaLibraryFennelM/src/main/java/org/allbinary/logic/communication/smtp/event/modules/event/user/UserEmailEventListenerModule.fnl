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
;; package org.allbinary.logic.communication.smtp.event.modules.event.user
(var UserEmailEventListenerModule {})
(tset package.loaded "org.allbinary.logic.communication.smtp.event.modules.event.user.UserEmailEventListenerModule" UserEmailEventListenerModule)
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
(var UserInterface (java_lazy "org.allbinary.business.user.UserInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var BasicEmail (java_lazy "org.allbinary.logic.communication.smtp.BasicEmail"))
(var EmailInterface (java_lazy "org.allbinary.logic.communication.smtp.EmailInterface"))
(var EmailEvent (java_lazy "org.allbinary.logic.communication.smtp.event.EmailEvent"))
(var UserEmailEventListenerInterface (java_lazy "org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface"))
(var EmailQueueFactory (java_lazy "org.allbinary.logic.communication.smtp.queue.EmailQueueFactory"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set UserEmailEventListenerModule.__index UserEmailEventListenerModule)
(set UserEmailEventListenerModule.className "UserEmailEventListenerModule")
(set UserEmailEventListenerModule.javaClassName "org.allbinary.logic.communication.smtp.event.modules.event.user.UserEmailEventListenerModule")
(set UserEmailEventListenerModule.java_implements " UserEmailEventListenerInterface ")
(do
  (set UserEmailEventListenerModule.java_interfaces (fn []
      [UserEmailEventListenerInterface])))
(fn UserEmailEventListenerModule._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.userInterface nil)
    (do
      (set self.userInterface nil))))
(fn UserEmailEventListenerModule._jinit [self userInterface]
  (UserEmailEventListenerModule._init_fields self)
  (set self.userInterface userInterface)
  self)
(fn UserEmailEventListenerModule.new [...]
  (var self (setmetatable {} UserEmailEventListenerModule))
  (UserEmailEventListenerModule._jinit self ...)
  self)
(fn UserEmailEventListenerModule.onEmailSendFailure [self emailEvent]
  (var to (self.userInterface:getSecondaryEmail))
  (var email (BasicEmail.new (emailEvent:getEmailInfo) to))
  (: (EmailQueueFactory.getInstance) "offer" (email:getEmail))
  (values))
(fn UserEmailEventListenerModule.onEmailSendRequest [self emailEvent]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGING"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Add Email To Que For Sending: ") ((. (require "allbinary_java") "to_string") (tostring emailEvent))) self "onEmailSendRequest")))
  (var to (self.userInterface:getMainEmail))
  (var email (BasicEmail.new (emailEvent:getEmailInfo) to))
  (: (EmailQueueFactory.getInstance) "offer" (email:getEmail))
  (values))
UserEmailEventListenerModule

