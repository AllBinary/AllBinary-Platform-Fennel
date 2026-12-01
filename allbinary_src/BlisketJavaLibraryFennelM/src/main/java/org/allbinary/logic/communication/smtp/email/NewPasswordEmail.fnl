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
;; package org.allbinary.logic.communication.smtp.email
(var NewPasswordEmail {})
(tset package.loaded "org.allbinary.logic.communication.smtp.email.NewPasswordEmail" NewPasswordEmail)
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
(var UserEmailEventNameData (java_lazy "org.allbinary.logic.communication.smtp.event.UserEmailEventNameData"))
(var UserEmailEventHandler (java_lazy "org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler"))
(var AdminUserEmailEventHandlerSingletons (java_lazy "org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons"))
(var UserEmailEventHandlerSingletons (java_lazy "org.allbinary.logic.communication.smtp.event.handler.factory.UserEmailEventHandlerSingletons"))
(var AdminEmailInfo (java_lazy "org.allbinary.logic.communication.smtp.info.AdminEmailInfo"))
(var BasicEmailInfo (java_lazy "org.allbinary.logic.communication.smtp.info.BasicEmailInfo"))
(var EmailInfo (java_lazy "org.allbinary.logic.communication.smtp.info.EmailInfo"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set NewPasswordEmail.__index NewPasswordEmail)
(set NewPasswordEmail.className "NewPasswordEmail")
(set NewPasswordEmail.javaClassName "org.allbinary.logic.communication.smtp.email.NewPasswordEmail")
(fn NewPasswordEmail._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.abeClientInformation nil)
    (do
      (set self.abeClientInformation nil)))
  (if (= self.userInterface nil)
    (do
      (set self.userInterface nil)))
  (if (= self.newPassword_f nil)
    (do
      (set self.newPassword_f nil))))
(fn NewPasswordEmail._jinit [self abeClientInformation userInterface newPassword]
  (NewPasswordEmail._init_fields self)
  (set self.abeClientInformation abeClientInformation)
  (set self.userInterface userInterface)
  (set self.newPassword_f newPassword)
  self)
(fn NewPasswordEmail.new [...]
  (var self (setmetatable {} NewPasswordEmail))
  (NewPasswordEmail._jinit self ...)
  self)
(fn NewPasswordEmail.process [self]
  (self:notifyStoreAdmin)
  (self:notifyUser)
  (values))
(fn NewPasswordEmail.notifyStoreAdmin [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGING"))
        (do
          (self.logUtil:putF "notifyStoreAdmin" self "notifyStoreAdmin")))
      (var emailSubject (.. ((. (require "allbinary_java") "to_string") "New Password For User: ") ((. (require "allbinary_java") "to_string") (self.userInterface:getUserName))))
      (var emailBody (.. ((. (require "allbinary_java") "to_string") "New Password: ") ((. (require "allbinary_java") "to_string") self.newPassword_f)))
      (var basicEmailInfo (AdminEmailInfo.new emailSubject emailBody))
      (var emailInfo (EmailInfo.new basicEmailInfo))
      (var adminUserEmailEventHandler (: (AdminUserEmailEventHandlerSingletons.getInstance) "getInstance" self.abeClientInformation UserEmailEventNameData.NEWPASSWORD))
      (adminUserEmailEventHandler:receiveEmailInfo UserEmailEventNameData.NEWPASSWORD emailInfo)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGINGERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "emailAdmin" e))))))
(fn NewPasswordEmail.notifyUser [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGING"))
        (do
          (self.logUtil:putF "Email User" self "notifyUser()")))
      (var subject "New Password")
      (var body (.. ((. (require "allbinary_java") "to_string") "New Password: ") ((. (require "allbinary_java") "to_string") self.newPassword_f)))
      (var basicEmailInfo (AdminEmailInfo.new subject body))
      (var emailInfo (EmailInfo.new basicEmailInfo))
      (var userEmailEventHandler (: (UserEmailEventHandlerSingletons.getInstance) "getInstance" self.abeClientInformation UserEmailEventNameData.NEWPASSWORD self.userInterface))
      (userEmailEventHandler:receiveEmailInfo UserEmailEventNameData.NEWPASSWORD emailInfo)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGINGERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "notifyUser" e)))
      (error e 0))))
NewPasswordEmail

