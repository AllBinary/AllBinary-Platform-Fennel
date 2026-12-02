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
;; package admin.taghelpers
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var QuoteHelper {})
(tset package.loaded "admin.taghelpers.QuoteHelper" QuoteHelper)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var StoreFront (java_lazy "org.allbinary.business.context.modules.storefront.StoreFront"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var StoreFrontFactory (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontFactory"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var Portion (java_lazy "org.allbinary.business.installer.Portion"))
(var UserInterface (java_lazy "org.allbinary.business.user.UserInterface"))
(var QuoteRequest (java_lazy "org.allbinary.business.user.quoterequest.QuoteRequest"))
(var UserEntityFactory (java_lazy "org.allbinary.data.tables.user.UserEntityFactory"))
(var QuoteRequestEntity (java_lazy "org.allbinary.data.tables.user.quoterequest.QuoteRequestEntity"))
(var QuoteRequestEntityFactory (java_lazy "org.allbinary.data.tables.user.quoterequest.QuoteRequestEntityFactory"))
(var WeblisketSession (java_lazy "org.allbinary.logic.communication.http.request.session.WeblisketSession"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var UserEmailEventNameData (java_lazy "org.allbinary.logic.communication.smtp.event.UserEmailEventNameData"))
(var UserEmailEventHandler (java_lazy "org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler"))
(var AdminUserEmailEventHandlerSingletons (java_lazy "org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons"))
(var StoreAdminUserEmailEventHandlerSingletons (java_lazy "org.allbinary.logic.communication.smtp.event.handler.factory.StoreAdminUserEmailEventHandlerSingletons"))
(var UserEmailEventHandlerSingletons (java_lazy "org.allbinary.logic.communication.smtp.event.handler.factory.UserEmailEventHandlerSingletons"))
(var BasicEmailInfo (java_lazy "org.allbinary.logic.communication.smtp.info.BasicEmailInfo"))
(var EmailInfo (java_lazy "org.allbinary.logic.communication.smtp.info.EmailInfo"))
(var StoreEmailInfo (java_lazy "org.allbinary.logic.communication.smtp.info.StoreEmailInfo"))
(var AbSqlTableUtil (java_lazy "org.allbinary.logic.communication.sql.AbSqlTableUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var ServiceClientInformationInterfaceFactory (java_lazy "org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var BasicTable (require "admin.taghelpers.BasicTable"))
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
(set QuoteHelper.__index QuoteHelper)
(set QuoteHelper.className "QuoteHelper")
(set QuoteHelper.javaClassName "admin.taghelpers.QuoteHelper")
(setmetatable QuoteHelper {"__index" BasicTable})
(fn QuoteHelper._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
  (if (= self.weblisketSession nil)
    (do
      (set self.weblisketSession nil)))
  (if (= self.storeFrontInterface nil)
    (do
      (set self.storeFrontInterface nil)))
  (if (= self.portion nil)
    (do
      (set self.portion nil))))
(fn QuoteHelper._jinit [self hashMap pageContext]
  (java_super_init BasicTable self)
  (QuoteHelper._init_fields self)
  (var storeName (hashMap:get (. (StoreFrontData.getInstance) "NAME")))
  (if (not (rawequal storeName nil))
    (do
      (set self.storeFrontInterface (StoreFrontFactory.getInstance storeName)))
    (do
      (set self.storeFrontInterface (StoreFront.new))))
  (set self.weblisketSession (WeblisketSession.new hashMap pageContext))
  (set self.portion (Portion.new hashMap))
  self)
(fn QuoteHelper.new [...]
  (var self (setmetatable {} QuoteHelper))
  (QuoteHelper._jinit self ...)
  self)
(fn QuoteHelper.emailUser [self quoteRequest]
  (var user (: (UserEntityFactory.getInstance) "getUser" (quoteRequest:getUserName)))
  (var userEmailSubject "Quote Request Receipt")
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "This is just a verification email. ")
  (stringBuffer:append "We usually respond to quote request within 24 hours.")
  (stringBuffer:append "\n\nThank You For Your Business.")
  (var userEmailTextBody (tostring stringBuffer))
  (var basicEmailInfo (StoreEmailInfo.new self.storeFrontInterface userEmailSubject userEmailTextBody))
  (var emailInfo (EmailInfo.new basicEmailInfo))
  (var userEmailEventHandler (: (UserEmailEventHandlerSingletons.getInstance) "getInstance" self.abeClientInformation UserEmailEventNameData.QUOTEREQUEST user))
  (userEmailEventHandler:receiveEmailInfo UserEmailEventNameData.QUOTEREQUEST emailInfo)
  (values))
(do
  (java_overload QuoteHelper "emailUser" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "QuoteRequest"))))))
(fn QuoteHelper.emailAdmins [self quoteRequest]
  (var adminEmailSubject "Quote Request")
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "\nUserName: ")
  (stringBuffer:append (quoteRequest:getUserName))
  (stringBuffer:append "\nProject Info: \n")
  (stringBuffer:append (quoteRequest:getProjectInfo))
  (stringBuffer:append "\nUser Comments: \n")
  (stringBuffer:append (quoteRequest:getUserComments))
  (stringBuffer:append "\nBudget: \n")
  (stringBuffer:append (quoteRequest:getBudget))
  (stringBuffer:append "\nTime Frame: \n")
  (stringBuffer:append (quoteRequest:getTimeFrame))
  (stringBuffer:append "\nComments: \n")
  (stringBuffer:append (quoteRequest:getComments))
  (var adminEmailTextBody (tostring stringBuffer))
  (var basicEmailInfo (StoreEmailInfo.new self.storeFrontInterface adminEmailSubject adminEmailTextBody))
  (var emailInfo (EmailInfo.new basicEmailInfo))
  (var storeAdminUserEmailEventHandler (: (AdminUserEmailEventHandlerSingletons.getInstance) "getInstance" self.abeClientInformation UserEmailEventNameData.QUOTEREQUEST))
  (var adminUserEmailEventHandler (: (StoreAdminUserEmailEventHandlerSingletons.getInstance) "getInstance" UserEmailEventNameData.QUOTEREQUEST self.abeClientInformation self.storeFrontInterface))
  (storeAdminUserEmailEventHandler:receiveEmailInfo UserEmailEventNameData.QUOTEREQUEST emailInfo)
  (adminUserEmailEventHandler:receiveEmailInfo UserEmailEventNameData.QUOTEREQUEST emailInfo)
  (values))
(do
  (java_overload QuoteHelper "emailAdmins" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "QuoteRequest"))))))
(fn QuoteHelper.email [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var quoteRequestEntity (: (QuoteRequestEntityFactory.getInstance) "getQuoteRequestEntityInstance"))
      (var userName (self.weblisketSession:getUserName))
      (var vector (quoteRequestEntity:getIds userName))
      (var id 0)
      (var size (vector:size))
      (for [index 0 (- size 1)]
        (var nextId ((. (require "allbinary_java") "number_value") (pick-values 1 (vector:get index)) "intValue"))
        (if (< id nextId)
          (do
            (set id nextId))))
      (var quoteRequest (quoteRequestEntity:get userName id))
      (if (not (rawequal quoteRequest nil))
        (do
          (self:emailUser quoteRequest)
          (self:emailAdmins quoteRequest)
          (do
            (values "__jreturn" "Thank You For Your Business.<p/>")))
        (do
          (error ((. (require "java.lang.Exception") "new") "No Quote Request") 0)
          (values))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGINGERROR"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self "email" e)))
      "Thank You For Your Business.<p>")
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload QuoteHelper "email" 0)
(fn QuoteHelper.drop [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var success (: (: (QuoteRequestEntityFactory.getInstance) "getQuoteRequestEntityInstance") "dropTable"))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self self.commonStrings.DROP)))
      (do
        (values "__jreturn" success)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to drop QuoteRequest table")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.DROP e)))
      error)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload QuoteHelper "drop" 0)
(fn QuoteHelper.create [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var success (: (: (QuoteRequestEntityFactory.getInstance) "getQuoteRequestEntityInstance") "createTable"))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "create()")))
      (do
        (values "__jreturn" success)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to create new QuoteRequest table")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "create()" e)))
      error)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload QuoteHelper "create" 0)
(fn QuoteHelper.restore [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var success "Restore Successful")
      (var result (: (AbSqlTableUtil.getInstance) "restoreTable" (: (QuoteRequestEntityFactory.getInstance) "getQuoteRequestEntityInstance") self.portion))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "restore()")))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to restore backup")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "restore()" e)))
      error)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload QuoteHelper "restore" 0)
(fn QuoteHelper.backup [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var success "Restore Successful")
      (var result (: (AbSqlTableUtil.getInstance) "backupTable" (: (QuoteRequestEntityFactory.getInstance) "getQuoteRequestEntityInstance")))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "backup()")))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to make backup")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "backup()" e)))
      error)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload QuoteHelper "backup" 0)
QuoteHelper

