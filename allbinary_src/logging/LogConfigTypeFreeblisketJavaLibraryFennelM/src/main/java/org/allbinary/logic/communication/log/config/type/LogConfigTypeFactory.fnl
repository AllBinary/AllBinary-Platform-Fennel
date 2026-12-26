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
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigType (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigType"))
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
(set LogConfigTypeFactory.__index LogConfigTypeFactory)
(set LogConfigTypeFactory.className "LogConfigTypeFactory")
(set LogConfigTypeFactory.javaClassName "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory")
(fn LogConfigTypeFactory._init_fields [self]
  (set self.NO_DESCRIPTION_pLogConfigTypeFactory "No Description")
  (set self.AUTHENTICATION (LogConfigType.new "Authentication" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.AUTHENTICATIONERROR (LogConfigType.new "Authentication Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.CATEGORY (LogConfigType.new "Category" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.CATEGORYERROR (LogConfigType.new "Category Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.CRYPT (LogConfigType.new "Crypt" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.CRYPTERROR (LogConfigType.new "Crypt Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.EMAILLOGGING (LogConfigType.new "Email" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.EMAILLOGGINGERROR (LogConfigType.new "Email Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.ENTITYFACTORYERROR (LogConfigType.new "Entity Factory Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.NETBEANS_MODULE (LogConfigType.new "NetBeans Module" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.NETBEANS_MODULE_ERROR (LogConfigType.new "NetBeans Module Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.FACTORYERROR (LogConfigType.new "General Factory Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.FILE (LogConfigType.new "File" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.FILEERROR (LogConfigType.new "File Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.HTTP (LogConfigType.new "HTTP" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.HTTPERROR (LogConfigType.new "HTTP Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.HTTPREQUEST (LogConfigType.new "Http Request" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.HTTPREQUESTERROR (LogConfigType.new "Http Request Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.IDLOGGING (LogConfigType.new "ID Logging" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.JSPEXTRAOUTPUT (LogConfigType.new "JSP Extra Output" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.JSPTAGEXTRAOUTPUT (LogConfigType.new "JSP Tag Extra Output" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.JSPTAG (LogConfigType.new "JSP Tag" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.JSPTAGERROR (LogConfigType.new "JSP Tag Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.LICENSING (LogConfigType.new "Licensing" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.LICENSINGERROR (LogConfigType.new "Licensing Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.LOADER (LogConfigType.new "Loader" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.LOADERERROR (LogConfigType.new "Loader Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.OS (LogConfigType.new "OS" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.OSERROR (LogConfigType.new "OS Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.PAYMENT (LogConfigType.new "Payment" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.PAYMENTERROR (LogConfigType.new "Payment Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.PRELOADER (LogConfigType.new "PreLoader" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.PRELOADERERROR (LogConfigType.new "PreLoader Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.PRODUCTSEARCHLOGGING (LogConfigType.new "Product Search Logging" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.PRODUCTSEARCHLOGGINGERROR (LogConfigType.new "Product Search Logging Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.SERVLET (LogConfigType.new "Servlet" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.SERVLETERROR (LogConfigType.new "Servlet Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.SHIPPINGERROR (LogConfigType.new "Shipping Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.SQLLOGGINGERROR (LogConfigType.new "SQL Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.SQLLOGGING (LogConfigType.new "SQL Logging" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.SQLTAGS (LogConfigType.new "SQL Tag Logging" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.SQLTAGSERROR (LogConfigType.new "SQL Tag Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.STYLE (LogConfigType.new "Style" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.STYLEERROR (LogConfigType.new "Style Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.TAGHELPER (LogConfigType.new "Tag Helper" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.TAGHELPERERROR (LogConfigType.new "Tag Helper Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.TAGHELPERFACTORY (LogConfigType.new "Tag Helper Factory" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.TAGHELPERFACTORYERROR (LogConfigType.new "Tag Helper Factory Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.TAX (LogConfigType.new "Tax" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.TAXERROR (LogConfigType.new "Tax Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.VALIDATION (LogConfigType.new "Validation" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.VALIDATIONERROR (LogConfigType.new "Validation Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.VIEW (LogConfigType.new "View" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.VIEWERROR (LogConfigType.new "View Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.VIEWFACTORYERROR (LogConfigType.new "View Factory Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.WORKFLOW (LogConfigType.new "Workflow" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.WORKFLOWERROR (LogConfigType.new "Workflow Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.XMLLOGGING (LogConfigType.new "XML Logging" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.XMLLOGGINGERROR (LogConfigType.new "XML Logging Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.XSLLOGGING (LogConfigType.new "XSL Logging" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.XSLLOGGINGERROR (LogConfigType.new "XSL Logging Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.REPLACE (LogConfigType.new "Replace" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.REPLACE_INFO (LogConfigType.new "Replace Info" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.REPLACEERROR (LogConfigType.new "Replace Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.SQLLOGGINGPOOL (LogConfigType.new "SQL Pool" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.SQLLOGGINGPOOLERROR (LogConfigType.new "SQL Pool Error" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.STATICPAGEGENERATIONLOGGING (LogConfigType.new "Static Page Generation Logging" self.NO_DESCRIPTION_pLogConfigTypeFactory))
  (set self.STATICPAGEGENERATIONLOGGINGERROR (LogConfigType.new "Static Page Generation Logging Error" self.NO_DESCRIPTION_pLogConfigTypeFactory)))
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

