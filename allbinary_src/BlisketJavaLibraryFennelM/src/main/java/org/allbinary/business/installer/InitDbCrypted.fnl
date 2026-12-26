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
;; package org.allbinary.business.installer
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var InitDbCrypted {})
(tset package.loaded "org.allbinary.business.installer.InitDbCrypted" InitDbCrypted)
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
(var InitInfoEntity (java_lazy "org.allbinary.business.init.InitInfoEntity"))
(var DatabaseConnectionInfoInterface (java_lazy "org.allbinary.business.init.db.DatabaseConnectionInfoInterface"))
(var DbConnectionInfo (java_lazy "org.allbinary.business.init.db.DbConnectionInfo"))
(var HistoryDbInitInfo (java_lazy "org.allbinary.business.init.db.HistoryDbInitInfo"))
(var InventoryDbInitInfo (java_lazy "org.allbinary.business.init.db.InventoryDbInitInfo"))
(var LogDbInitInfo (java_lazy "org.allbinary.business.init.db.LogDbInitInfo"))
(var StaticPagesDbInitInfo (java_lazy "org.allbinary.business.init.db.StaticPagesDbInitInfo"))
(var UserDbInitInfo (java_lazy "org.allbinary.business.init.db.UserDbInitInfo"))
(var StoreFrontsEntityFactory (java_lazy "org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory"))
(var LogTableEntityFactory (java_lazy "org.allbinary.data.tables.log.LogTableEntityFactory"))
(var StaticPagesEntityFactory (java_lazy "org.allbinary.data.tables.staticpages.StaticPagesEntityFactory"))
(var TransformInfoEntityBuilder (java_lazy "org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder"))
(var UserEntityFactory (java_lazy "org.allbinary.data.tables.user.UserEntityFactory"))
(var BillingAddressesEntityFactory (java_lazy "org.allbinary.data.tables.user.address.billing.BillingAddressesEntityFactory"))
(var ShippingAddressesEntityFactory (java_lazy "org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntityFactory"))
(var InventoryEntityFactory (java_lazy "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory"))
(var OrderHistoryEntityFactory (java_lazy "org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory"))
(var OrderItemsEntityFactory (java_lazy "org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntityFactory"))
(var PaymentEntityFactory (java_lazy "org.allbinary.data.tables.user.commerce.money.payment.PaymentEntityFactory"))
(var PaymentGatewayEntityFactory (java_lazy "org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityFactory"))
(var TransactionEntityFactory (java_lazy "org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionEntityFactory"))
(var TransactionResultEntityFactory (java_lazy "org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionResultEntityFactory"))
(var QuoteRequestEntityFactory (java_lazy "org.allbinary.data.tables.user.quoterequest.QuoteRequestEntityFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbDatabaseManagement (require "org.allbinary.logic.communication.sql.AbDatabaseManagement"))
(var AbDataOutputStream (java_lazy "org.allbinary.logic.io.AbDataOutputStream"))
(var DataOutputStreamFactory (java_lazy "org.allbinary.logic.io.DataOutputStreamFactory"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var FileFactory (java_lazy "org.allbinary.logic.io.file.FileFactory"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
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
(set InitDbCrypted.__index InitDbCrypted)
(set InitDbCrypted.className "InitDbCrypted")
(set InitDbCrypted.javaClassName "org.allbinary.business.installer.InitDbCrypted")
(setmetatable InitDbCrypted {"__index" AbDatabaseManagement})
(fn InitDbCrypted._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.userDbInitInfo_pInitDbCrypted nil)
    (do
      (set self.userDbInitInfo_pInitDbCrypted nil)))
  (if (= self.inventoryDbInitInfo_pInitDbCrypted nil)
    (do
      (set self.inventoryDbInitInfo_pInitDbCrypted nil)))
  (if (= self.historyDbInitInfo_pInitDbCrypted nil)
    (do
      (set self.historyDbInitInfo_pInitDbCrypted nil)))
  (if (= self.staticpagesDbInitInfo_pInitDbCrypted nil)
    (do
      (set self.staticpagesDbInitInfo_pInitDbCrypted nil)))
  (if (= self.logDbInitInfo_pInitDbCrypted nil)
    (do
      (set self.logDbInitInfo_pInitDbCrypted nil)))
  (set self.SQL_FILE_pInitDbCrypted "initWeblisket.sql"))
(fn InitDbCrypted._jinit [self databaseConnectionInfoInterface]
  (java_super_init AbDatabaseManagement self databaseConnectionInfoInterface)
  (InitDbCrypted._init_fields self)
  self)
(fn InitDbCrypted.new [...]
  (var self (setmetatable {} InitDbCrypted))
  (InitDbCrypted._jinit self ...)
  self)
(fn InitDbCrypted.addUsers [self]
  (var jf_ret_31 false)
  (var jf_val_31 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self self.METHOD_ADD_USERS)
      (set self.userDbInitInfo_pInitDbCrypted (UserDbInitInfo.new))
      (set self.inventoryDbInitInfo_pInitDbCrypted (InventoryDbInitInfo.new))
      (set self.historyDbInitInfo_pInitDbCrypted (HistoryDbInitInfo.new))
      (set self.staticpagesDbInitInfo_pInitDbCrypted (StaticPagesDbInitInfo.new))
      (set self.logDbInitInfo_pInitDbCrypted (LogDbInitInfo.new))
      (var CUSTOMERDB (self.userDbInitInfo_pInitDbCrypted:getName))
      (var CUSTOMERDBUSER (self.userDbInitInfo_pInitDbCrypted:getUserName))
      (var CUSTOMERDBPASSWORD (self.userDbInitInfo_pInitDbCrypted:getPassword))
      (if (not (pick-values 1 (self:addDbUser CUSTOMERDB CUSTOMERDBUSER CUSTOMERDBPASSWORD)))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.UNABLE_TO_CREATE_USER) ((. (require "allbinary_java") "to_string") CUSTOMERDBUSER)) self self.METHOD_ADD_USERS)
          (do
            (values "__jreturn" false)))
        (do
          (var INVENTORYDB (self.inventoryDbInitInfo_pInitDbCrypted:getName))
          (var INVENTORYDBUSER (self.inventoryDbInitInfo_pInitDbCrypted:getUserName))
          (var INVENTORYDBPASSWORD (self.inventoryDbInitInfo_pInitDbCrypted:getPassword))
          (if (not (pick-values 1 (self:addDbUser INVENTORYDB INVENTORYDBUSER INVENTORYDBPASSWORD)))
            (do
              (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.UNABLE_TO_CREATE_USER) ((. (require "allbinary_java") "to_string") INVENTORYDBUSER)) self self.METHOD_ADD_USERS)
              (do
                (values "__jreturn" false)))
            (do
              (var HISTORYDB (self.historyDbInitInfo_pInitDbCrypted:getName))
              (var HISTORYDBUSER (self.historyDbInitInfo_pInitDbCrypted:getUserName))
              (var HISTORYDBPASSWORD (self.historyDbInitInfo_pInitDbCrypted:getPassword))
              (if (not (pick-values 1 (self:addDbUser HISTORYDB HISTORYDBUSER HISTORYDBPASSWORD)))
                (do
                  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.UNABLE_TO_CREATE_USER) ((. (require "allbinary_java") "to_string") HISTORYDBUSER)) self self.METHOD_ADD_USERS)
                  (do
                    (values "__jreturn" false)))
                (do
                  (var STATICPAGESDB (self.staticpagesDbInitInfo_pInitDbCrypted:getName))
                  (var STATICPAGESDBUSER (self.staticpagesDbInitInfo_pInitDbCrypted:getUserName))
                  (var STATICPAGESDBPASSWORD (self.staticpagesDbInitInfo_pInitDbCrypted:getPassword))
                  (if (not (pick-values 1 (self:addDbUser STATICPAGESDB STATICPAGESDBUSER STATICPAGESDBPASSWORD)))
                    (do
                      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.UNABLE_TO_CREATE_USER) ((. (require "allbinary_java") "to_string") STATICPAGESDBUSER)) self self.METHOD_ADD_USERS)
                      (do
                        (values "__jreturn" false)))
                    (do
                      (var LOGDB (self.logDbInitInfo_pInitDbCrypted:getName))
                      (var LOGDBUSER (self.logDbInitInfo_pInitDbCrypted:getUserName))
                      (var LOGDBPASSWORD (self.logDbInitInfo_pInitDbCrypted:getPassword))
                      (if (not (pick-values 1 (self:addDbUser LOGDB LOGDBUSER LOGDBPASSWORD)))
                        (do
                          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.UNABLE_TO_CREATE_USER) ((. (require "allbinary_java") "to_string") LOGDBUSER)) self self.METHOD_ADD_USERS)
                          (do
                            (values "__jreturn" false)))
                        (do
                          (self.logUtil:putF self.commonStrings.END self self.METHOD_ADD_USERS)
                          (do
                            (values "__jreturn" true)))))))))))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.METHOD_ADD_USERS e)
          (set jf_ret_31 true) (set jf_val_31 true)))))
  (if jf_ret_31 jf_val_31
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload InitDbCrypted "addUsers" 0 nil "")
(fn InitDbCrypted.addDatabases [self]
  (var jf_ret_33 false)
  (var jf_val_33 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self self.METHOD_ADD_DATABASES)
      (set self.userDbInitInfo_pInitDbCrypted (UserDbInitInfo.new))
      (set self.inventoryDbInitInfo_pInitDbCrypted (InventoryDbInitInfo.new))
      (set self.historyDbInitInfo_pInitDbCrypted (HistoryDbInitInfo.new))
      (set self.staticpagesDbInitInfo_pInitDbCrypted (StaticPagesDbInitInfo.new))
      (set self.logDbInitInfo_pInitDbCrypted (LogDbInitInfo.new))
      (var CUSTOMERDB (self.userDbInitInfo_pInitDbCrypted:getName))
      (if (not (pick-values 1 (self:addDb CUSTOMERDB)))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.UNABLE_TO_CREATE_DATABASE) ((. (require "allbinary_java") "to_string") CUSTOMERDB)) self self.METHOD_ADD_DATABASES)
          (do
            (values "__jreturn" false)))
        (do
          (var INVENTORYDB (self.inventoryDbInitInfo_pInitDbCrypted:getName))
          (if (not (pick-values 1 (self:addDb INVENTORYDB)))
            (do
              (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.UNABLE_TO_CREATE_DATABASE) ((. (require "allbinary_java") "to_string") INVENTORYDB)) self self.METHOD_ADD_DATABASES)
              (do
                (values "__jreturn" false)))
            (do
              (var HISTORYDB (self.historyDbInitInfo_pInitDbCrypted:getName))
              (if (not (pick-values 1 (self:addDb HISTORYDB)))
                (do
                  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.UNABLE_TO_CREATE_DATABASE) ((. (require "allbinary_java") "to_string") HISTORYDB)) self self.METHOD_ADD_DATABASES)
                  (do
                    (values "__jreturn" false)))
                (do
                  (var STATICPAGESDB (self.staticpagesDbInitInfo_pInitDbCrypted:getName))
                  (if (not (pick-values 1 (self:addDb STATICPAGESDB)))
                    (do
                      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.UNABLE_TO_CREATE_DATABASE) ((. (require "allbinary_java") "to_string") STATICPAGESDB)) self self.METHOD_ADD_DATABASES)
                      (do
                        (values "__jreturn" false)))
                    (do
                      (var LOGDB (self.logDbInitInfo_pInitDbCrypted:getName))
                      (if (not (pick-values 1 (self:addDb LOGDB)))
                        (do
                          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.UNABLE_TO_CREATE_DATABASE) ((. (require "allbinary_java") "to_string") LOGDB)) self self.METHOD_ADD_DATABASES)
                          (do
                            (values "__jreturn" false)))
                        (do
                          (var file (: (FileFactory.getInstance) "getInstance" self.SQL_FILE_pInitDbCrypted))
                          (file:createNewFile)
                          (var idOutData (: (DataOutputStreamFactory.getInstance) "getInstanceForAbFile" file))
                          (idOutData:writeBytes ((. (require "allbinary_java") "to_string") self.sqlCommandLog))
                          (do
                            (values "__jreturn" true)))))))))))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.METHOD_ADD_DATABASES e)
          (set jf_ret_33 true) (set jf_val_33 true)))))
  (if jf_ret_33 jf_val_33
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload InitDbCrypted "addDatabases" 0 nil "")
(fn InitDbCrypted.addTables [self]
  (var jf_ret_35 false)
  (var jf_val_35 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringBuffer (StringMaker.new))
      (self.logUtil:putF self.commonStrings.START self self.METHOD_ADD_TABLES)
      (stringBuffer:append (: (UserEntityFactory.getInstance) "createTable"))
      (stringBuffer:append (: (: (StoreFrontsEntityFactory.getInstance) "getStoreFrontsEntityInstance") "createTable"))
      (stringBuffer:append (: (: (BillingAddressesEntityFactory.getInstance) "getInstance" self.stringUtil.EMPTY_STRING) "createTable"))
      (stringBuffer:append (: (: (ShippingAddressesEntityFactory.getInstance) "getInstance" self.stringUtil.EMPTY_STRING) "createTable"))
      (stringBuffer:append (: (: (PaymentEntityFactory.getInstance) "getPaymentEntityInstance") "createTable"))
      (stringBuffer:append (: (: (QuoteRequestEntityFactory.getInstance) "getQuoteRequestEntityInstance") "createTable"))
      (stringBuffer:append (: (OrderHistoryEntityFactory.getInstance) "createTable"))
      (stringBuffer:append (: (OrderItemsEntityFactory.getInstance) "createTable"))
      (stringBuffer:append (: (: (TransactionEntityFactory.getInstance) "getTransactionEntityInstance") "createTable"))
      (stringBuffer:append (: (: (TransactionResultEntityFactory.getInstance) "getTransactionResultEntityInstance") "createTable"))
      (stringBuffer:append (: (PaymentGatewayEntityFactory.getInstance) "createTable"))
      (stringBuffer:append (: (: (InventoryEntityFactory.getInstance) "getInventoryEntityInstance") "createTable"))
      (stringBuffer:append (: (InitInfoEntity.new) "createTable"))
      (stringBuffer:append (: (: (LogTableEntityFactory.getInstance) "getLogTableEntityInstance") "createTable"))
      (stringBuffer:append (: (: (StaticPagesEntityFactory.getInstance) "getStaticPagesEntityInstance") "createTable"))
      (stringBuffer:append (: (TransformInfoEntityBuilder.getInstance) "createTable"))
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.ADD_TABLES_RESULTS_LABEL) ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") stringBuffer))) self self.METHOD_ADD_TABLES)
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.METHOD_ADD_TABLES e)
          (set jf_ret_35 true) (set jf_val_35 false)))))
  (if jf_ret_35 jf_val_35
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload InitDbCrypted "addTables" 0 nil "")
InitDbCrypted

