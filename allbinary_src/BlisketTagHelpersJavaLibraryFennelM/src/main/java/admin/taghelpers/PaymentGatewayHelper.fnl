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
(var PaymentGatewayHelper {})
(tset package.loaded "admin.taghelpers.PaymentGatewayHelper" PaymentGatewayHelper)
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
(var Portion (java_lazy "org.allbinary.business.installer.Portion"))
(var PaymentGatewayInterface (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface"))
(var PaymentGatewayInterfaceFactory (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactory"))
(var BasicPaymentTypeUtil (java_lazy "org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil"))
(var PaymentGatewayEntityFactory (java_lazy "org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityFactory"))
(var WeblisketSession (java_lazy "org.allbinary.logic.communication.http.request.session.WeblisketSession"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbSqlTableUtil (java_lazy "org.allbinary.logic.communication.sql.AbSqlTableUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var BasicTable (require "admin.taghelpers.BasicTable"))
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
(set PaymentGatewayHelper.__index PaymentGatewayHelper)
(set PaymentGatewayHelper.className "PaymentGatewayHelper")
(set PaymentGatewayHelper.javaClassName "admin.taghelpers.PaymentGatewayHelper")
(setmetatable PaymentGatewayHelper {"__index" BasicTable})
(fn PaymentGatewayHelper._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.weblisketSession nil)
    (do
      (set self.weblisketSession nil)))
  (if (= self.httpServletRequest nil)
    (do
      (set self.httpServletRequest nil)))
  (if (= self.portion nil)
    (do
      (set self.portion nil))))
(fn PaymentGatewayHelper._jinit [self hashMap pageContext]
  (java_super_init BasicTable self)
  (PaymentGatewayHelper._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (set self.weblisketSession (WeblisketSession.new hashMap pageContext))
      (set self.httpServletRequest (pageContext:getRequest))
      (set self.portion (Portion.new hashMap)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PAYMENTERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR e)))
      (error e 0)))
  self)
(fn PaymentGatewayHelper.new [...]
  (var self (setmetatable {} PaymentGatewayHelper))
  (PaymentGatewayHelper._jinit self ...)
  self)
(fn PaymentGatewayHelper.insert [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var paymentGatewayInterface (: (PaymentGatewayInterfaceFactory.new) "getInstance" self.httpServletRequest))
      (paymentGatewayInterface:setStoreName (self.weblisketSession:getStoreName))
      (: (PaymentGatewayEntityFactory.getInstance) "add" paymentGatewayInterface)
      (var success "Successfully Added New Payment Gateway")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "insert()")))
      (do
        (values "__jreturn" (.. ((. (require "allbinary_java") "to_string") success) ((. (require "allbinary_java") "to_string") "<br/>")))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to add")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "add()" e)))
      (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") error) ((. (require "allbinary_java") "to_string") "<br>"))) ((. (require "allbinary_java") "to_string") "Exception: "))) ((. (require "allbinary_java") "to_string") e))) ((. (require "allbinary_java") "to_string") "<br>")))
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload PaymentGatewayHelper "insert" 0)
(fn PaymentGatewayHelper.update [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var paymentGatewayInterface (: (PaymentGatewayInterfaceFactory.new) "getInstance" self.httpServletRequest))
      (paymentGatewayInterface:setStoreName (self.weblisketSession:getStoreName))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "Gateway Name: ")
          (stringBuffer:append (paymentGatewayInterface:getName))
          (stringBuffer:append " HashMap=")
          (stringBuffer:append (tostring (paymentGatewayInterface:toHashMap true)))
          (self.logUtil:putF (tostring stringBuffer) self "update()")))
      (: (PaymentGatewayEntityFactory.getInstance) "update" paymentGatewayInterface)
      (var success "Successfully Updated Payment Gateway information")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "update()")))
      (do
        (values "__jreturn" (.. ((. (require "allbinary_java") "to_string") success) ((. (require "allbinary_java") "to_string") "<br/>")))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to update payment gateway information")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "update()" e)))
      (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") error) ((. (require "allbinary_java") "to_string") "<br/>"))) ((. (require "allbinary_java") "to_string") "Exception: "))) ((. (require "allbinary_java") "to_string") e))) ((. (require "allbinary_java") "to_string") "<br/>")))
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload PaymentGatewayHelper "update" 0)
(fn PaymentGatewayHelper.delete [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var paymentGatewayInterface (: (PaymentGatewayInterfaceFactory.new) "getInstance" self.httpServletRequest))
      (paymentGatewayInterface:setStoreName (self.weblisketSession:getStoreName))
      (var storeName (paymentGatewayInterface:getStoreName))
      (var gatewayName (paymentGatewayInterface:getName))
      (: (PaymentGatewayEntityFactory.getInstance) "remove" storeName (: (BasicPaymentTypeUtil.getInstance) "get" gatewayName))
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "Successfully Removed payment gateway where store name=")
      (stringBuffer:append storeName)
      (stringBuffer:append " and gateway name=")
      (stringBuffer:append gatewayName)
      (var success (tostring stringBuffer))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "delete()")))
      (do
        (values "__jreturn" (.. ((. (require "allbinary_java") "to_string") success) ((. (require "allbinary_java") "to_string") "<br/>")))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to remove payment gateway from table")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "remove()" e)))
      (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") error) ((. (require "allbinary_java") "to_string") "<br/>"))) ((. (require "allbinary_java") "to_string") "Exception: "))) ((. (require "allbinary_java") "to_string") e))) ((. (require "allbinary_java") "to_string") "<br>")))
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload PaymentGatewayHelper "delete" 0)
(fn PaymentGatewayHelper.drop [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var success (: (PaymentGatewayEntityFactory.getInstance) "dropTable"))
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
      (var error "Failed to drop payment transaction result table")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.DROP e)))
      error)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload PaymentGatewayHelper "drop" 0)
(fn PaymentGatewayHelper.create [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var success (: (PaymentGatewayEntityFactory.getInstance) "createTable"))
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
      (var error "Failed to create payment transaction result table")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "create()" e)))
      error)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload PaymentGatewayHelper "create" 0)
(fn PaymentGatewayHelper.restore [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var success "Restore Successful")
      (var result (: (AbSqlTableUtil.getInstance) "restoreTable" (PaymentGatewayEntityFactory.getInstance) self.portion))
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
(java_overload PaymentGatewayHelper "restore" 0)
(fn PaymentGatewayHelper.backup [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var success "Restore Successful")
      (var result (: (AbSqlTableUtil.getInstance) "backupTable" (PaymentGatewayEntityFactory.getInstance)))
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
(java_overload PaymentGatewayHelper "backup" 0)
PaymentGatewayHelper

