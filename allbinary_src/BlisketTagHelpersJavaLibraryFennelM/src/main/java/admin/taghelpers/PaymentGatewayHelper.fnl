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
(var PaymentGatewayHelper {})
(tset package.loaded "admin.taghelpers.PaymentGatewayHelper" PaymentGatewayHelper)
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
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_15 false)
        (var jf_val_15 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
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
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PAYMENTERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR e)))
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  self)
(fn PaymentGatewayHelper.new [...]
  (var self (setmetatable {} PaymentGatewayHelper))
  (PaymentGatewayHelper._jinit self ...)
  self)
(fn PaymentGatewayHelper.insert [self]
  (var jf_ret_32 false)
  (var jf_val_32 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var paymentGatewayInterface (: (PaymentGatewayInterfaceFactory.new) "getInstance" self.httpServletRequest))
      (paymentGatewayInterface:setStoreName (self.weblisketSession:getStoreName))
      (: (PaymentGatewayEntityFactory.getInstance) "add" paymentGatewayInterface)
      (var success "Successfully Added New Payment Gateway")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "insert()")))
      (do
        (values "__jreturn" (.. ((. (require "allbinary_java") "to_string") success) "<br/>"))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var error "Failed to add")
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "add()" e)))
          (set jf_ret_32 true) (set jf_val_32 (.. ((. (require "allbinary_java") "to_string") error) (.. "<br>" (.. "Exception: " (.. ((. (require "allbinary_java") "to_string") e) "<br>")))))))))
  (if jf_ret_32 jf_val_32
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload PaymentGatewayHelper "insert" 0 nil "")
(fn PaymentGatewayHelper.update [self]
  (var jf_ret_34 false)
  (var jf_val_34 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var paymentGatewayInterface (: (PaymentGatewayInterfaceFactory.new) "getInstance" self.httpServletRequest))
      (paymentGatewayInterface:setStoreName (self.weblisketSession:getStoreName))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "Gateway Name: ")
          (stringBuffer:append (paymentGatewayInterface:getName))
          (stringBuffer:append " HashMap=")
          (stringBuffer:append ((. (require "allbinary_java") "to_string") (paymentGatewayInterface:toHashMap true)))
          (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "update()")))
      (: (PaymentGatewayEntityFactory.getInstance) "update" paymentGatewayInterface)
      (var success "Successfully Updated Payment Gateway information")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "update()")))
      (do
        (values "__jreturn" (.. ((. (require "allbinary_java") "to_string") success) "<br/>"))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var error "Failed to update payment gateway information")
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "update()" e)))
          (set jf_ret_34 true) (set jf_val_34 (.. ((. (require "allbinary_java") "to_string") error) (.. "<br/>" (.. "Exception: " (.. ((. (require "allbinary_java") "to_string") e) "<br/>")))))))))
  (if jf_ret_34 jf_val_34
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload PaymentGatewayHelper "update" 0 nil "")
(fn PaymentGatewayHelper.delete [self]
  (var jf_ret_36 false)
  (var jf_val_36 nil)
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
      (var success ((. (require "allbinary_java") "to_string") stringBuffer))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "delete()")))
      (do
        (values "__jreturn" (.. ((. (require "allbinary_java") "to_string") success) "<br/>"))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var error "Failed to remove payment gateway from table")
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "remove()" e)))
          (set jf_ret_36 true) (set jf_val_36 (.. ((. (require "allbinary_java") "to_string") error) (.. "<br/>" (.. "Exception: " (.. ((. (require "allbinary_java") "to_string") e) "<br>")))))))))
  (if jf_ret_36 jf_val_36
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload PaymentGatewayHelper "delete" 0 nil "")
(fn PaymentGatewayHelper.drop [self]
  (var jf_ret_38 false)
  (var jf_val_38 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var success (: (PaymentGatewayEntityFactory.getInstance) "dropTable"))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self self.commonStrings.DROP)))
      (do
        (values "__jreturn" success)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var error "Failed to drop payment transaction result table")
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.DROP e)))
          (set jf_ret_38 true) (set jf_val_38 error)))))
  (if jf_ret_38 jf_val_38
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload PaymentGatewayHelper "drop" 0 nil "")
(fn PaymentGatewayHelper.create [self]
  (var jf_ret_40 false)
  (var jf_val_40 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var success (: (PaymentGatewayEntityFactory.getInstance) "createTable"))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "create()")))
      (do
        (values "__jreturn" success)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var error "Failed to create payment transaction result table")
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "create()" e)))
          (set jf_ret_40 true) (set jf_val_40 error)))))
  (if jf_ret_40 jf_val_40
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload PaymentGatewayHelper "create" 0 nil "")
(fn PaymentGatewayHelper.restore [self]
  (var jf_ret_42 false)
  (var jf_val_42 nil)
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
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var error "Failed to restore backup")
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "restore()" e)))
          (set jf_ret_42 true) (set jf_val_42 error)))))
  (if jf_ret_42 jf_val_42
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload PaymentGatewayHelper "restore" 0 nil "")
(fn PaymentGatewayHelper.backup [self]
  (var jf_ret_44 false)
  (var jf_val_44 nil)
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
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var error "Failed to make backup")
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "backup()" e)))
          (set jf_ret_44 true) (set jf_val_44 error)))))
  (if jf_ret_44 jf_val_44
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload PaymentGatewayHelper "backup" 0 nil "")
PaymentGatewayHelper

