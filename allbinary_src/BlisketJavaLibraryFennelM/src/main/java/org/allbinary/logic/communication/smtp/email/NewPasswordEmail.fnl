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
(set NewPasswordEmail.__index NewPasswordEmail)
(set NewPasswordEmail.className "NewPasswordEmail")
(set NewPasswordEmail.javaClassName "org.allbinary.logic.communication.smtp.email.NewPasswordEmail")
(fn NewPasswordEmail._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.abeClientInformation_pNewPasswordEmail nil)
    (do
      (set self.abeClientInformation_pNewPasswordEmail nil)))
  (if (= self.userInterface_pNewPasswordEmail nil)
    (do
      (set self.userInterface_pNewPasswordEmail nil)))
  (if (= self.newPassword_f_pNewPasswordEmail nil)
    (do
      (set self.newPassword_f_pNewPasswordEmail nil))))
(fn NewPasswordEmail._jinit [self abeClientInformation userInterface newPassword]
  (NewPasswordEmail._init_fields self)
  (set self.abeClientInformation_pNewPasswordEmail abeClientInformation)
  (set self.userInterface_pNewPasswordEmail userInterface)
  (set self.newPassword_f_pNewPasswordEmail newPassword)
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
      (var emailSubject (.. "New Password For User: " ((. (require "allbinary_java") "to_string") (self.userInterface_pNewPasswordEmail:getUserName))))
      (var emailBody (.. "New Password: " ((. (require "allbinary_java") "to_string") self.newPassword_f_pNewPasswordEmail)))
      (var basicEmailInfo (AdminEmailInfo.new emailSubject emailBody))
      (var emailInfo (EmailInfo.new basicEmailInfo))
      (var adminUserEmailEventHandler (: (AdminUserEmailEventHandlerSingletons.getInstance) "getInstance" self.abeClientInformation_pNewPasswordEmail UserEmailEventNameData.NEWPASSWORD))
      (adminUserEmailEventHandler:receiveEmailInfo UserEmailEventNameData.NEWPASSWORD emailInfo)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGINGERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "emailAdmin" e)))))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn NewPasswordEmail.notifyUser [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGING"))
        (do
          (self.logUtil:putF "Email User" self "notifyUser()")))
      (var subject "New Password")
      (var body (.. "New Password: " ((. (require "allbinary_java") "to_string") self.newPassword_f_pNewPasswordEmail)))
      (var basicEmailInfo (AdminEmailInfo.new subject body))
      (var emailInfo (EmailInfo.new basicEmailInfo))
      (var userEmailEventHandler (: (UserEmailEventHandlerSingletons.getInstance) "getInstance" self.abeClientInformation_pNewPasswordEmail UserEmailEventNameData.NEWPASSWORD self.userInterface_pNewPasswordEmail))
      (userEmailEventHandler:receiveEmailInfo UserEmailEventNameData.NEWPASSWORD emailInfo)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGINGERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "notifyUser" e)))
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
NewPasswordEmail

