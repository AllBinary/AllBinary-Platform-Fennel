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
;; package org.allbinary.business.user.commerce.inventory.order.status
(var OrderStatusEmail {})
(tset package.loaded "org.allbinary.business.user.commerce.inventory.order.status.OrderStatusEmail" OrderStatusEmail)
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
(var StoreFrontFactory (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontFactory"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var UserInterface (java_lazy "org.allbinary.business.user.UserInterface"))
(var OrderHistory (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderHistory"))
(var UserEntityFactory (java_lazy "org.allbinary.data.tables.user.UserEntityFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var UserEmailEventNameData (java_lazy "org.allbinary.logic.communication.smtp.event.UserEmailEventNameData"))
(var UserEmailEventHandler (java_lazy "org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler"))
(var AdminUserEmailEventHandlerSingletons (java_lazy "org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons"))
(var StoreAdminUserEmailEventHandlerSingletons (java_lazy "org.allbinary.logic.communication.smtp.event.handler.factory.StoreAdminUserEmailEventHandlerSingletons"))
(var UserEmailEventHandlerSingletons (java_lazy "org.allbinary.logic.communication.smtp.event.handler.factory.UserEmailEventHandlerSingletons"))
(var AdminEmailInfo (java_lazy "org.allbinary.logic.communication.smtp.info.AdminEmailInfo"))
(var BasicEmailInfo (java_lazy "org.allbinary.logic.communication.smtp.info.BasicEmailInfo"))
(var EmailInfo (java_lazy "org.allbinary.logic.communication.smtp.info.EmailInfo"))
(var StoreEmailInfo (java_lazy "org.allbinary.logic.communication.smtp.info.StoreEmailInfo"))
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
(set OrderStatusEmail.__index OrderStatusEmail)
(set OrderStatusEmail.className "OrderStatusEmail")
(set OrderStatusEmail.javaClassName "org.allbinary.business.user.commerce.inventory.order.status.OrderStatusEmail")
(fn OrderStatusEmail._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.abeClientInformation nil)
    (do
      (set self.abeClientInformation nil)))
  (if (= self.orderHistory nil)
    (do
      (set self.orderHistory nil)))
  (if (= self.storeFrontInterface nil)
    (do
      (set self.storeFrontInterface nil)))
  (if (= self.user nil)
    (do
      (set self.user nil))))
(fn OrderStatusEmail._jinit [self abeClientInformation orderHistory]
  (OrderStatusEmail._init_fields self)
  (set self.abeClientInformation abeClientInformation)
  (set self.orderHistory orderHistory)
  (var storeName (orderHistory:getStoreName))
  (set self.storeFrontInterface (StoreFrontFactory.getInstance storeName))
  (set self.user (: (UserEntityFactory.getInstance) "getUser" (orderHistory:getUserName)))
  self)
(fn OrderStatusEmail.new [...]
  (var self (setmetatable {} OrderStatusEmail))
  (OrderStatusEmail._jinit self ...)
  self)
(fn OrderStatusEmail.process [self]
  (self:notifyStoreAdmin)
  (self:notifyUser)
  (values))
(fn OrderStatusEmail.notifyStoreAdmin [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGING"))
        (do
          (self.logUtil:putF "Order Email" self "emailStoreAdmin")))
      (var adminEmailSubject (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Order ") ((. (require "allbinary_java") "to_string") (self.orderHistory:getStatus)))) ((. (require "allbinary_java") "to_string") " Attempt")))
      (var adminEmailTextBody (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Order attempt: ") ((. (require "allbinary_java") "to_string") (self.orderHistory:getId)))) ((. (require "allbinary_java") "to_string") " Preprocessing by: "))) ((. (require "allbinary_java") "to_string") (self.user:getUserName))))
      (var adminBasicEmailInfo (AdminEmailInfo.new adminEmailSubject adminEmailTextBody))
      (var storeAdminBasicEmailInfo (StoreEmailInfo.new self.storeFrontInterface adminEmailSubject adminEmailTextBody))
      (var storeAdminEmailInfo (EmailInfo.new storeAdminBasicEmailInfo))
      (var adminEmailInfo (EmailInfo.new adminBasicEmailInfo))
      (var userEmailEventNameData (UserEmailEventNameData.getInstance (self.orderHistory:getStatus)))
      (var adminUserEmailEventHandler (: (AdminUserEmailEventHandlerSingletons.getInstance) "getInstance" self.abeClientInformation userEmailEventNameData))
      (var storeAdminUserEmailEventHandler (: (StoreAdminUserEmailEventHandlerSingletons.getInstance) "getInstance" userEmailEventNameData self.abeClientInformation self.storeFrontInterface))
      (storeAdminUserEmailEventHandler:receiveEmailInfo userEmailEventNameData storeAdminEmailInfo)
      (adminUserEmailEventHandler:receiveEmailInfo userEmailEventNameData adminEmailInfo)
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
(fn OrderStatusEmail.notifyUser [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGING"))
        (do
          (self.logUtil:putF "Email User" self "notifyUser()")))
      (var subject (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Order ") ((. (require "allbinary_java") "to_string") (self.orderHistory:getStatus)))) ((. (require "allbinary_java") "to_string") " Attempt")))
      (var textBody (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Order attempt: ") ((. (require "allbinary_java") "to_string") (self.orderHistory:getId)))) ((. (require "allbinary_java") "to_string") " Preprocessing by: "))) ((. (require "allbinary_java") "to_string") (self.user:getUserName))))
      (var basicEmailInfo (StoreEmailInfo.new self.storeFrontInterface subject textBody))
      (var emailInfo (EmailInfo.new basicEmailInfo))
      (var userEmailEventNameData (UserEmailEventNameData.getInstance (self.orderHistory:getStatus)))
      (var userEmailEventHandler (: (UserEmailEventHandlerSingletons.getInstance) "getInstance" self.abeClientInformation userEmailEventNameData self.user))
      (userEmailEventHandler:receiveEmailInfo userEmailEventNameData emailInfo)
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
OrderStatusEmail

