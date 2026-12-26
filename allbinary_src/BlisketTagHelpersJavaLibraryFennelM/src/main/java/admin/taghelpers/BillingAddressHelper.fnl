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
(var BillingAddressHelper {})
(tset package.loaded "admin.taghelpers.BillingAddressHelper" BillingAddressHelper)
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
(var UserData (java_lazy "org.allbinary.business.user.UserData"))
(var StreetAddress (java_lazy "org.allbinary.business.user.address.StreetAddress"))
(var BillingAddressesEntity (java_lazy "org.allbinary.data.tables.user.address.billing.BillingAddressesEntity"))
(var BillingAddressesEntityFactory (java_lazy "org.allbinary.data.tables.user.address.billing.BillingAddressesEntityFactory"))
(var ShippingAddressesEntityFactory (java_lazy "org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntityFactory"))
(var WeblisketSession (java_lazy "org.allbinary.logic.communication.http.request.session.WeblisketSession"))
(var WeblisketSessionData (java_lazy "org.allbinary.logic.communication.http.request.session.WeblisketSessionData"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbSqlTableUtil (java_lazy "org.allbinary.logic.communication.sql.AbSqlTableUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var Table (require "admin.taghelpers.Table"))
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
(set BillingAddressHelper.__index BillingAddressHelper)
(set BillingAddressHelper.className "BillingAddressHelper")
(set BillingAddressHelper.javaClassName "admin.taghelpers.BillingAddressHelper")
(setmetatable BillingAddressHelper {"__index" Table})
(fn BillingAddressHelper._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.stringUtil (StringUtil.getInstance))
  (if (= self.weblisketSession nil)
    (do
      (set self.weblisketSession nil)))
  (if (= self.request nil)
    (do
      (set self.request nil)))
  (if (= self.userName nil)
    (do
      (set self.userName nil)))
  (if (= self.streetAddress nil)
    (do
      (set self.streetAddress nil)))
  (if (= self.portion nil)
    (do
      (set self.portion nil))))
(fn BillingAddressHelper._jinit [self hashMap pageContext]
  (java_super_init Table self)
  (BillingAddressHelper._init_fields self)
  (set self.request (pageContext:getRequest))
  (set self.weblisketSession (WeblisketSession.new hashMap pageContext))
  (set self.portion (Portion.new hashMap))
  (self:getAddressForm)
  self)
(fn BillingAddressHelper.new [...]
  (var self (setmetatable {} BillingAddressHelper))
  (BillingAddressHelper._jinit self ...)
  self)
(fn BillingAddressHelper.getAddressForm [self]
  (set self.userName (self.request:getParameter UserData.USERNAME))
  (if (rawequal self.userName nil)
    (do
      (set self.userName (self.request:getParameter WeblisketSessionData.REMOVABLEUSERNAME))))
  (set self.streetAddress (StreetAddress.new self.request)))
(java_overload BillingAddressHelper "getAddressForm" 0 nil "")
(fn BillingAddressHelper.drop [self]
  (var jf_ret_32 false)
  (var jf_val_32 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var success (: (BillingAddressesEntity.new self.stringUtil.EMPTY_STRING) "drop"))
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
          (var error "Failed to drop Admin table")
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.DROP e)))
          (set jf_ret_32 true) (set jf_val_32 error)))))
  (if jf_ret_32 jf_val_32
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload BillingAddressHelper "drop" 0 nil "")
(fn BillingAddressHelper.create [self]
  (var jf_ret_34 false)
  (var jf_val_34 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var success (: (BillingAddressesEntity.new self.stringUtil.EMPTY_STRING) "createTable"))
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
          (var error "Failed to create user table")
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "create()" e)))
          (set jf_ret_34 true) (set jf_val_34 error)))))
  (if jf_ret_34 jf_val_34
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload BillingAddressHelper "create" 0 nil "")
(fn BillingAddressHelper.restore [self]
  (var jf_ret_36 false)
  (var jf_val_36 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var success "Restore Successful")
      (var billingAddressesEntity (BillingAddressesEntity.new (. (StringUtil.getInstance) "EMPTY_STRING")))
      (var result (: (AbSqlTableUtil.getInstance) "restoreTable" billingAddressesEntity self.portion))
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
          (set jf_ret_36 true) (set jf_val_36 error)))))
  (if jf_ret_36 jf_val_36
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload BillingAddressHelper "restore" 0 nil "")
(fn BillingAddressHelper.backup [self]
  (var jf_ret_38 false)
  (var jf_val_38 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var success "Backup Successful")
      (var result (: (AbSqlTableUtil.getInstance) "backupTable" (BillingAddressesEntity.new (. (StringUtil.getInstance) "EMPTY_STRING"))))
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
(java_overload BillingAddressHelper "backup" 0 nil "")
(fn BillingAddressHelper.insert [self]
  (var jf_ret_40 false)
  (var jf_val_40 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var success "Successfully Added Billing Address")
      (: (: (BillingAddressesEntityFactory.getInstance) "getInstance" (self.weblisketSession:getUserName)) "add" self.streetAddress)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "add()")))
      (do
        (values "__jreturn" success)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var error "Failed to add Billing Address")
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "add()" e)))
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
(java_overload BillingAddressHelper "insert" 0 nil "")
(fn BillingAddressHelper.update [self]
  (var jf_ret_42 false)
  (var jf_val_42 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var success "Successfully Updated Billing Address")
      (: (: (BillingAddressesEntityFactory.getInstance) "getInstance" (self.weblisketSession:getUserName)) "update" self.streetAddress)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF "Successfull update of a user Billing Address table" self "update()")))
      (do
        (values "__jreturn" success)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var error "Failed update of a User Billing Address Table")
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "update()" e)))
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
(java_overload BillingAddressHelper "update" 0 nil "")
(fn BillingAddressHelper.setToShippingAddress [self]
  (var jf_ret_44 false)
  (var jf_val_44 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var shippingAddressesEntityFactory (ShippingAddressesEntityFactory.getInstance))
      (var streetAddress (: (shippingAddressesEntityFactory:getInstance (self.weblisketSession:getUserName)) "getDefault"))
      (if (not (rawequal streetAddress nil))
        (do
          (: (shippingAddressesEntityFactory:getInstance (self.weblisketSession:getUserName)) "add" streetAddress)
          (do
            (values "__jreturn" (. (StringUtil.getInstance) "EMPTY_STRING"))))
        (do
          (do
            (values "__jreturn" "No Shipping Address")))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var error "Failed to Set Billing address to Shipping Address")
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "setToShippingAddress()" e)))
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
(java_overload BillingAddressHelper "setToShippingAddress" 0 nil "")
(fn BillingAddressHelper.delete [self]
  (var jf_ret_46 false)
  (var jf_val_46 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var success "Successfully Removed Billing Address")
      (: (: (BillingAddressesEntityFactory.getInstance) "getInstance" (self.weblisketSession:getUserName)) "remove" (self.streetAddress:getId))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "delete()")))
      (do
        (values "__jreturn" success)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var error "Failed to remove Billing Address")
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "delete()" e)))
          (set jf_ret_46 true) (set jf_val_46 error)))))
  (if jf_ret_46 jf_val_46
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload BillingAddressHelper "delete" 0 nil "")
(tset BillingAddressHelper "set" (fn [self]
  (var jf_ret_48 false)
  (var jf_val_48 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var success "Successfully Set Billing Address")
      (: (: (BillingAddressesEntityFactory.getInstance) "getInstance" (self.weblisketSession:getUserName)) "setDefault" (self.streetAddress:getId))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "set()")))
      (do
        (values "__jreturn" success)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var error "Failed to set billing Address")
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "set()" e)))
          (set jf_ret_48 true) (set jf_val_48 error)))))
  (if jf_ret_48 jf_val_48
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values))))))
(java_overload BillingAddressHelper "set" 0 nil "")
BillingAddressHelper

