;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
;; package org.allbinary.logic.communication.log.config.type
(var LogConfigTypeFactory {})
(tset package.loaded "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory" LogConfigTypeFactory)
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
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigType (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigType"))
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
(set LogConfigTypeFactory.__index LogConfigTypeFactory)
(set LogConfigTypeFactory.className "LogConfigTypeFactory")
(set LogConfigTypeFactory.javaClassName "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory")
(fn LogConfigTypeFactory._init_fields [self]
  (set self.NO_DESCRIPTION "No Description")
  (set self.AUTHENTICATION (LogConfigType.new "Authentication" self.NO_DESCRIPTION))
  (set self.AUTHENTICATIONERROR (LogConfigType.new "Authentication Error" self.NO_DESCRIPTION))
  (set self.CATEGORY (LogConfigType.new "Category" self.NO_DESCRIPTION))
  (set self.CATEGORYERROR (LogConfigType.new "Category Error" self.NO_DESCRIPTION))
  (set self.CRYPT (LogConfigType.new "Crypt" self.NO_DESCRIPTION))
  (set self.CRYPTERROR (LogConfigType.new "Crypt Error" self.NO_DESCRIPTION))
  (set self.EMAILLOGGING (LogConfigType.new "Email" self.NO_DESCRIPTION))
  (set self.EMAILLOGGINGERROR (LogConfigType.new "Email Error" self.NO_DESCRIPTION))
  (set self.ENTITYFACTORYERROR (LogConfigType.new "Entity Factory Error" self.NO_DESCRIPTION))
  (set self.NETBEANS_MODULE (LogConfigType.new "NetBeans Module" self.NO_DESCRIPTION))
  (set self.NETBEANS_MODULE_ERROR (LogConfigType.new "NetBeans Module Error" self.NO_DESCRIPTION))
  (set self.FACTORYERROR (LogConfigType.new "General Factory Error" self.NO_DESCRIPTION))
  (set self.FILE (LogConfigType.new "File" self.NO_DESCRIPTION))
  (set self.FILEERROR (LogConfigType.new "File Error" self.NO_DESCRIPTION))
  (set self.HTTP (LogConfigType.new "HTTP" self.NO_DESCRIPTION))
  (set self.HTTPERROR (LogConfigType.new "HTTP Error" self.NO_DESCRIPTION))
  (set self.HTTPREQUEST (LogConfigType.new "Http Request" self.NO_DESCRIPTION))
  (set self.HTTPREQUESTERROR (LogConfigType.new "Http Request Error" self.NO_DESCRIPTION))
  (set self.IDLOGGING (LogConfigType.new "ID Logging" self.NO_DESCRIPTION))
  (set self.JSPEXTRAOUTPUT (LogConfigType.new "JSP Extra Output" self.NO_DESCRIPTION))
  (set self.JSPTAGEXTRAOUTPUT (LogConfigType.new "JSP Tag Extra Output" self.NO_DESCRIPTION))
  (set self.JSPTAG (LogConfigType.new "JSP Tag" self.NO_DESCRIPTION))
  (set self.JSPTAGERROR (LogConfigType.new "JSP Tag Error" self.NO_DESCRIPTION))
  (set self.LICENSING (LogConfigType.new "Licensing" self.NO_DESCRIPTION))
  (set self.LICENSINGERROR (LogConfigType.new "Licensing Error" self.NO_DESCRIPTION))
  (set self.LOADER (LogConfigType.new "Loader" self.NO_DESCRIPTION))
  (set self.LOADERERROR (LogConfigType.new "Loader Error" self.NO_DESCRIPTION))
  (set self.OS (LogConfigType.new "OS" self.NO_DESCRIPTION))
  (set self.OSERROR (LogConfigType.new "OS Error" self.NO_DESCRIPTION))
  (set self.PAYMENT (LogConfigType.new "Payment" self.NO_DESCRIPTION))
  (set self.PAYMENTERROR (LogConfigType.new "Payment Error" self.NO_DESCRIPTION))
  (set self.PRELOADER (LogConfigType.new "PreLoader" self.NO_DESCRIPTION))
  (set self.PRELOADERERROR (LogConfigType.new "PreLoader Error" self.NO_DESCRIPTION))
  (set self.PRODUCTSEARCHLOGGING (LogConfigType.new "Product Search Logging" self.NO_DESCRIPTION))
  (set self.PRODUCTSEARCHLOGGINGERROR (LogConfigType.new "Product Search Logging Error" self.NO_DESCRIPTION))
  (set self.SERVLET (LogConfigType.new "Servlet" self.NO_DESCRIPTION))
  (set self.SERVLETERROR (LogConfigType.new "Servlet Error" self.NO_DESCRIPTION))
  (set self.SHIPPINGERROR (LogConfigType.new "Shipping Error" self.NO_DESCRIPTION))
  (set self.SQLLOGGINGERROR (LogConfigType.new "SQL Error" self.NO_DESCRIPTION))
  (set self.SQLLOGGING (LogConfigType.new "SQL Logging" self.NO_DESCRIPTION))
  (set self.SQLTAGS (LogConfigType.new "SQL Tag Logging" self.NO_DESCRIPTION))
  (set self.SQLTAGSERROR (LogConfigType.new "SQL Tag Error" self.NO_DESCRIPTION))
  (set self.STYLE (LogConfigType.new "Style" self.NO_DESCRIPTION))
  (set self.STYLEERROR (LogConfigType.new "Style Error" self.NO_DESCRIPTION))
  (set self.TAGHELPER (LogConfigType.new "Tag Helper" self.NO_DESCRIPTION))
  (set self.TAGHELPERERROR (LogConfigType.new "Tag Helper Error" self.NO_DESCRIPTION))
  (set self.TAGHELPERFACTORY (LogConfigType.new "Tag Helper Factory" self.NO_DESCRIPTION))
  (set self.TAGHELPERFACTORYERROR (LogConfigType.new "Tag Helper Factory Error" self.NO_DESCRIPTION))
  (set self.TAX (LogConfigType.new "Tax" self.NO_DESCRIPTION))
  (set self.TAXERROR (LogConfigType.new "Tax Error" self.NO_DESCRIPTION))
  (set self.VALIDATION (LogConfigType.new "Validation" self.NO_DESCRIPTION))
  (set self.VALIDATIONERROR (LogConfigType.new "Validation Error" self.NO_DESCRIPTION))
  (set self.VIEW (LogConfigType.new "View" self.NO_DESCRIPTION))
  (set self.VIEWERROR (LogConfigType.new "View Error" self.NO_DESCRIPTION))
  (set self.VIEWFACTORYERROR (LogConfigType.new "View Factory Error" self.NO_DESCRIPTION))
  (set self.WORKFLOW (LogConfigType.new "Workflow" self.NO_DESCRIPTION))
  (set self.WORKFLOWERROR (LogConfigType.new "Workflow Error" self.NO_DESCRIPTION))
  (set self.XMLLOGGING (LogConfigType.new "XML Logging" self.NO_DESCRIPTION))
  (set self.XMLLOGGINGERROR (LogConfigType.new "XML Logging Error" self.NO_DESCRIPTION))
  (set self.XSLLOGGING (LogConfigType.new "XSL Logging" self.NO_DESCRIPTION))
  (set self.XSLLOGGINGERROR (LogConfigType.new "XSL Logging Error" self.NO_DESCRIPTION))
  (set self.REPLACE (LogConfigType.new "Replace" self.NO_DESCRIPTION))
  (set self.REPLACE_INFO (LogConfigType.new "Replace Info" self.NO_DESCRIPTION))
  (set self.REPLACEERROR (LogConfigType.new "Replace Error" self.NO_DESCRIPTION))
  (set self.SQLLOGGINGPOOL (LogConfigType.new "SQL Pool" self.NO_DESCRIPTION))
  (set self.SQLLOGGINGPOOLERROR (LogConfigType.new "SQL Pool Error" self.NO_DESCRIPTION))
  (set self.STATICPAGEGENERATIONLOGGING (LogConfigType.new "Static Page Generation Logging" self.NO_DESCRIPTION))
  (set self.STATICPAGEGENERATIONLOGGINGERROR (LogConfigType.new "Static Page Generation Logging Error" self.NO_DESCRIPTION)))
(fn LogConfigTypeFactory.getInstance []
  LogConfigTypeFactory.instance_f)
(fn LogConfigTypeFactory._jinit [self]
  (LogConfigTypeFactory._init_fields self)
  (PreLogUtil.put "FreeBlisket" self (. (CommonStrings.getInstance) "CONSTRUCTOR"))
  self)
(fn LogConfigTypeFactory.new [...]
  (var self (setmetatable {} LogConfigTypeFactory))
  (LogConfigTypeFactory._jinit self ...)
  self)
(set LogConfigTypeFactory.instance_f (LogConfigTypeFactory.new))
LogConfigTypeFactory

