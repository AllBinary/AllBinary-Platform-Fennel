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
(var StoreFrontsRequestHelper {})
(tset package.loaded "admin.taghelpers.StoreFrontsRequestHelper" StoreFrontsRequestHelper)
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
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var StoreFront (java_lazy "org.allbinary.business.context.modules.storefront.StoreFront"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var Portion (java_lazy "org.allbinary.business.installer.Portion"))
(var StoreFrontsEntityFactory (java_lazy "org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory"))
(var WeblisketSession (java_lazy "org.allbinary.logic.communication.http.request.session.WeblisketSession"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var UserEmailEventNameData (java_lazy "org.allbinary.logic.communication.smtp.event.UserEmailEventNameData"))
(var UserEmailEventHandler (java_lazy "org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler"))
(var AdminUserEmailEventHandlerSingletons (java_lazy "org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons"))
(var StoreAdminUserEmailEventHandlerSingletons (java_lazy "org.allbinary.logic.communication.smtp.event.handler.factory.StoreAdminUserEmailEventHandlerSingletons"))
(var AdminEmailInfo (java_lazy "org.allbinary.logic.communication.smtp.info.AdminEmailInfo"))
(var BasicEmailInfo (java_lazy "org.allbinary.logic.communication.smtp.info.BasicEmailInfo"))
(var EmailInfo (java_lazy "org.allbinary.logic.communication.smtp.info.EmailInfo"))
(var StoreEmailInfo (java_lazy "org.allbinary.logic.communication.smtp.info.StoreEmailInfo"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var ServiceClientInformationInterfaceFactory (java_lazy "org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var ModifyTable (require "admin.taghelpers.ModifyTable"))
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
(set StoreFrontsRequestHelper.__index StoreFrontsRequestHelper)
(set StoreFrontsRequestHelper.className "StoreFrontsRequestHelper")
(set StoreFrontsRequestHelper.javaClassName "admin.taghelpers.StoreFrontsRequestHelper")
(setmetatable StoreFrontsRequestHelper {"__index" ModifyTable})
(fn StoreFrontsRequestHelper._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
  (if (= self.pageContext nil)
    (do
      (set self.pageContext nil)))
  (if (= self.request nil)
    (do
      (set self.request nil)))
  (if (= self.weblisketSession nil)
    (do
      (set self.weblisketSession nil)))
  (if (= self.storeName nil)
    (do
      (set self.storeName nil)))
  (if (= self.modifyingStoreFrontInterface nil)
    (do
      (set self.modifyingStoreFrontInterface nil)))
  (if (= self.portion nil)
    (do
      (set self.portion nil))))
(fn StoreFrontsRequestHelper._jinit [self hashMap pageContext]
  (java_super_init ModifyTable self)
  (StoreFrontsRequestHelper._init_fields self)
  (set self.pageContext pageContext)
  (set self.request (pageContext:getRequest))
  (set self.weblisketSession (WeblisketSession.new hashMap pageContext))
  (set self.portion (Portion.new hashMap))
  (self:getFormData)
  self)
(fn StoreFrontsRequestHelper.new [...]
  (var self (setmetatable {} StoreFrontsRequestHelper))
  (StoreFrontsRequestHelper._jinit self ...)
  self)
(fn StoreFrontsRequestHelper.getFormData [self]
  (set self.storeName (self.weblisketSession:getStoreName))
  (set self.modifyingStoreFrontInterface (StoreFront.new self.request)))
(java_overload StoreFrontsRequestHelper "getFormData" 0)
(fn StoreFrontsRequestHelper.update [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var success "Updated Successfully")
      (var hashMapData (self.modifyingStoreFrontInterface:toHashMap))
      (: (: (StoreFrontsEntityFactory.getInstance) "getStoreFrontsEntityInstance") "update" hashMapData)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "update()")))
      (do
        (values "__jreturn" success)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to update storefronts table")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "update()" e)))
      error)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload StoreFrontsRequestHelper "update" 0)
(fn StoreFrontsRequestHelper.sendStoreCreatedEmails [self]
  (var storeManagerEmailSubject (.. ((. (require "allbinary_java") "to_string") "Store Manager Nofification For Store: ") ((. (require "allbinary_java") "to_string") (self.modifyingStoreFrontInterface:getName))))
  (var adminEmailSubject (.. ((. (require "allbinary_java") "to_string") "Admin Notification For Store: ") ((. (require "allbinary_java") "to_string") (self.modifyingStoreFrontInterface:getName))))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "Store Created: ")
  (stringBuffer:append (self.modifyingStoreFrontInterface:getName))
  (stringBuffer:append "\n\n")
  (stringBuffer:append "Click here for the Admin Interface:\n")
  (stringBuffer:append (self.modifyingStoreFrontInterface:getCurrentHomeHostName))
  (stringBuffer:append "/admin/login.jsp\n\n")
  (stringBuffer:append "Goto Your Store:\n")
  (stringBuffer:append (self.modifyingStoreFrontInterface:getCurrentHomeHostName))
  (stringBuffer:append (self.modifyingStoreFrontInterface:getName))
  (stringBuffer:append "/index.jsp")
  (stringBuffer:append "\n\n")
  (stringBuffer:append "UserName: ")
  (stringBuffer:append (self.weblisketSession:getUserName))
  (var adminEmailTextBody (tostring stringBuffer))
  (var adminBasicEmailInfo (AdminEmailInfo.new adminEmailSubject adminEmailTextBody))
  (var storeAdminBasicEmailInfo (StoreEmailInfo.new self.modifyingStoreFrontInterface storeManagerEmailSubject adminEmailTextBody))
  (var storeAdminEmailInfo (EmailInfo.new storeAdminBasicEmailInfo))
  (var adminEmailInfo (EmailInfo.new adminBasicEmailInfo))
  (var adminUserEmailEventHandler (: (AdminUserEmailEventHandlerSingletons.getInstance) "getInstance" self.abeClientInformation UserEmailEventNameData.STORECREATED))
  (var storeAdminUserEmailEventHandler (: (StoreAdminUserEmailEventHandlerSingletons.getInstance) "getInstance" UserEmailEventNameData.STORECREATED self.abeClientInformation self.modifyingStoreFrontInterface))
  (storeAdminUserEmailEventHandler:receiveEmailInfo UserEmailEventNameData.STORECREATED storeAdminEmailInfo)
  (adminUserEmailEventHandler:receiveEmailInfo UserEmailEventNameData.STORECREATED adminEmailInfo)
  (values))
(java_overload StoreFrontsRequestHelper "sendStoreCreatedEmails" 0)
(fn StoreFrontsRequestHelper.install [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "Intall StoreFront Successfully: ")
      (stringBuffer:appendint (java_int ((. (require "allbinary_java") "number_value") (self.portion:getCurrent) "intValue")))
      (stringBuffer:append " of ")
      (stringBuffer:appendint (java_int ((. (require "allbinary_java") "number_value") (self.portion:getTotal) "intValue")))
      (var success (tostring stringBuffer))
      (self.modifyingStoreFrontInterface:install ((. (require "allbinary_java") "number_value") (self.portion:getCurrent) "intValue") ((. (require "allbinary_java") "number_value") (self.portion:getTotal) "intValue"))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "install()")))
      (do
        (values "__jreturn" success)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to Install storefront")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "install()" e)))
      error)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload StoreFrontsRequestHelper "install" 0)
(fn StoreFrontsRequestHelper.insert [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var success "Added Successfully")
      (var values_jf (self.modifyingStoreFrontInterface:toVector))
      (: (: (StoreFrontsEntityFactory.getInstance) "getStoreFrontsEntityInstance") "insert" values_jf)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "insert()")))
      (do
        (values "__jreturn" success)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to add storefront")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "insert()" e)))
      error)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload StoreFrontsRequestHelper "insert" 0)
(fn StoreFrontsRequestHelper.delete [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var success "Delete Successfully")
      (: (: (StoreFrontsEntityFactory.getInstance) "getStoreFrontsEntityInstance") "delete" self.storeName)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "delete()")))
      (do
        (values "__jreturn" success)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to delete storefronts table")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "delete()" e)))
      error)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload StoreFrontsRequestHelper "delete" 0)
StoreFrontsRequestHelper

