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
(var StaticPagesRequestHelper {})
(tset package.loaded "admin.taghelpers.StaticPagesRequestHelper" StaticPagesRequestHelper)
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
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var AbContext (require "org.allbinary.business.context.AbContext"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var StoreFrontFactory (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontFactory"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var AcceptableResponseGenerator (java_lazy "org.allbinary.logic.communication.http.AcceptableResponseGenerator"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var UserEmailEventNameData (java_lazy "org.allbinary.logic.communication.smtp.event.UserEmailEventNameData"))
(var UserEmailEventHandler (java_lazy "org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler"))
(var AdminUserEmailEventHandlerSingletons (java_lazy "org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons"))
(var StoreAdminUserEmailEventHandlerSingletons (java_lazy "org.allbinary.logic.communication.smtp.event.handler.factory.StoreAdminUserEmailEventHandlerSingletons"))
(var AdminEmailInfo (java_lazy "org.allbinary.logic.communication.smtp.info.AdminEmailInfo"))
(var BasicEmailInfo (java_lazy "org.allbinary.logic.communication.smtp.info.BasicEmailInfo"))
(var EmailInfo (java_lazy "org.allbinary.logic.communication.smtp.info.EmailInfo"))
(var StoreEmailInfo (java_lazy "org.allbinary.logic.communication.smtp.info.StoreEmailInfo"))
(var SearchParams (java_lazy "org.allbinary.logic.control.search.SearchParams"))
(var SearchRequest (java_lazy "org.allbinary.logic.control.search.SearchRequest"))
(var FileUtil (java_lazy "org.allbinary.logic.io.file.FileUtil"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var ServiceClientInformationInterfaceFactory (java_lazy "org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory"))
(var TransformInfoData (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoData"))
(var ProductListingFactory (java_lazy "views.admin.inventory.listings.ProductListingFactory"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var TagHelperInterface (require "admin.taghelpers.TagHelperInterface"))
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
(set StaticPagesRequestHelper.__index StaticPagesRequestHelper)
(set StaticPagesRequestHelper.className "StaticPagesRequestHelper")
(set StaticPagesRequestHelper.javaClassName "admin.taghelpers.StaticPagesRequestHelper")
(setmetatable StaticPagesRequestHelper {"__index" AbContext})
(set StaticPagesRequestHelper.java_implements " TagHelperInterface ")
(do
  (set StaticPagesRequestHelper.java_interfaces (fn []
      [TagHelperInterface])))
(fn StaticPagesRequestHelper._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
  (if (= self.request nil)
    (do
      (set self.request nil)))
  (if (= self.storeName nil)
    (do
      (set self.storeName nil)))
  (if (= self.searchParams nil)
    (do
      (set self.searchParams nil)))
  (if (= self.xslFile nil)
    (do
      (set self.xslFile nil))))
(fn StaticPagesRequestHelper._jinit [self propertiesHashMap pageContext]
  (java_super_init AbContext self propertiesHashMap pageContext)
  (StaticPagesRequestHelper._init_fields self)
  (set self.request (pageContext:getRequest))
  (set self.xslFile (propertiesHashMap:get (. (TransformInfoData.getInstance) "TEMPLATEFILENAME")))
  (self:getFormData)
  self)
(fn StaticPagesRequestHelper.new [...]
  (var self (setmetatable {} StaticPagesRequestHelper))
  (StaticPagesRequestHelper._jinit self ...)
  self)
(fn StaticPagesRequestHelper.getFormData [self]
  (set self.storeName (self.request:getParameter (. (StoreFrontData.getInstance) "NAME")))
  (set self.searchParams (SearchParams.new self.request)))
(java_overload StaticPagesRequestHelper "getFormData" 0)
(fn StaticPagesRequestHelper.email [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGING"))
        (do
          (self.logUtil:putF "Generated Static Pages Notification Email" self "email")))
      (var storeFrontInterface (StoreFrontFactory.getInstance self.storeName))
      (var adminEmailSubject "Generated Static Pages Email Notification")
      (var adminEmailTextBody (.. ((. (require "allbinary_java") "to_string") "Generated static pages for store: ") ((. (require "allbinary_java") "to_string") self.storeName)))
      (var adminBasicEmailInfo (AdminEmailInfo.new adminEmailSubject adminEmailTextBody))
      (var storeAdminBasicEmailInfo (StoreEmailInfo.new storeFrontInterface adminEmailSubject adminEmailTextBody))
      (var storeAdminEmailInfo (EmailInfo.new storeAdminBasicEmailInfo))
      (var adminEmailInfo (EmailInfo.new adminBasicEmailInfo))
      (var adminUserEmailEventHandler (: (AdminUserEmailEventHandlerSingletons.getInstance) "getInstance" self.abeClientInformation UserEmailEventNameData.STOREGENERATINGSTATICPAGES))
      (var storeAdminUserEmailEventHandler (: (StoreAdminUserEmailEventHandlerSingletons.getInstance) "getInstance" UserEmailEventNameData.STOREGENERATINGSTATICPAGES self.abeClientInformation storeFrontInterface))
      (storeAdminUserEmailEventHandler:receiveEmailInfo UserEmailEventNameData.STOREGENERATINGSTATICPAGES storeAdminEmailInfo)
      (adminUserEmailEventHandler:receiveEmailInfo UserEmailEventNameData.STOREGENERATINGSTATICPAGES adminEmailInfo)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGINGERROR"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self "email" e))))))
(java_overload StaticPagesRequestHelper "email" 0)
(fn StaticPagesRequestHelper.generateStaticPages [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var contentType (: (AcceptableResponseGenerator.getInstance) "get" self.request))
      (var searchRequest (SearchRequest.new nil self.searchParams self.xslFile contentType (self:getPropertiesHashMap) (self:getPageContext)))
      (var success (: (ProductListingFactory.getInstance searchRequest) "generateAll" self.storeName))
      (self:email)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "generateStaticPages()")))
      (do
        (values "__jreturn" success)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to generate staticpages table")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "generateStaticPages()" e)))
      error)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload StaticPagesRequestHelper "generateStaticPages" 0)
(fn StaticPagesRequestHelper.makePublic [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var storeFrontInterface (StoreFrontFactory.getInstance self.storeName))
      (var fromAbPath (AbPath.new (+ (storeFrontInterface:getTestHtmlPath) (storeFrontInterface:getStaticPath)) (. (StringUtil.getInstance) "EMPTY_STRING")))
      (var toAbPath (AbPath.new (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getWebappPath)) ((. (require "allbinary_java") "to_string") (storeFrontInterface:getName)))) ((. (require "allbinary_java") "to_string") (. (AbPathData.getInstance) "SEPARATOR")))) ((. (require "allbinary_java") "to_string") (storeFrontInterface:getStaticPath))) (. (StringUtil.getInstance) "EMPTY_STRING")))
      (: (FileUtil.getInstance) "copy" fromAbPath toAbPath)
      (var success "Made Public")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "makePublic()")))
      (do
        (values "__jreturn" success)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to makePublic")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "makePublic()" e)))
      error)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload StaticPagesRequestHelper "makePublic" 0)
StaticPagesRequestHelper

