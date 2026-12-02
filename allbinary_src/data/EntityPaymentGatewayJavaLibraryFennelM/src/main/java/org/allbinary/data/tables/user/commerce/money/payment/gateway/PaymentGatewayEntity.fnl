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
;; package org.allbinary.data.tables.user.commerce.money.payment.gateway
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var PaymentGatewayEntity {})
(tset package.loaded "org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntity" PaymentGatewayEntity)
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
(var Calendar (java_lazy "java.util.Calendar"))
(var HashMap (java_lazy "java.util.HashMap"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var UserDbInitInfo (java_lazy "org.allbinary.business.init.db.UserDbInitInfo"))
(var UserData (java_lazy "org.allbinary.business.user.UserData"))
(var PaymentData (java_lazy "org.allbinary.business.user.commerce.money.payment.PaymentData"))
(var PaymentGatewayData (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData"))
(var PaymentGatewayEncryptedMapping (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayEncryptedMapping"))
(var PaymentGatewayInterface (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface"))
(var PaymentGatewayInterfaceFactory (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactory"))
(var BasicPaymentType (java_lazy "org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType"))
(var BasicPaymentTypeUtil (java_lazy "org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil"))
(var PaymentGatewayIdGenerator (java_lazy "org.allbinary.data.generator.PaymentGatewayIdGenerator"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbSqlBean (require "org.allbinary.logic.communication.sql.AbSqlBean"))
(var SuperCrypt (java_lazy "org.allbinary.logic.control.crypt.SuperCrypt"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var PaymentGatewayEntityInterface (require "org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityInterface"))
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
(fn java_super [class name count]
  (var jf_ret_22 false)
  (var jf_val_22 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_22) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_22 true) (set jf_val_22 method)))
    (when (not jf_ret_22)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_22 true) (set jf_val_22 method)))
      (when (not jf_ret_22)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_22 jf_val_22
    (do
    (. class name))))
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
(set PaymentGatewayEntity.__index PaymentGatewayEntity)
(set PaymentGatewayEntity.className "PaymentGatewayEntity")
(set PaymentGatewayEntity.javaClassName "org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntity")
(setmetatable PaymentGatewayEntity {"__index" AbSqlBean})
(set PaymentGatewayEntity.java_implements " PaymentGatewayEntityInterface ")
(do
  (set PaymentGatewayEntity.java_interfaces (fn []
      [PaymentGatewayEntityInterface])))
(fn PaymentGatewayEntity._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.tableName "paymentgateways"))
(fn PaymentGatewayEntity._jinit [self]
  (java_super_init AbSqlBean self (UserDbInitInfo.new))
  (PaymentGatewayEntity._init_fields self)
  (self:setTableName self.tableName)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
    (do
      (self.logUtil:putF self.commonStrings.CONSTRUCTOR self self.commonStrings.CONSTRUCTOR)))
  self)
(fn PaymentGatewayEntity.new [...]
  (var self (setmetatable {} PaymentGatewayEntity))
  (PaymentGatewayEntity._jinit self ...)
  self)
(fn PaymentGatewayEntity.add [self paymentGatewayInterface]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF self.commonStrings.START self "add")))
      (var vector (BasicArrayListD.new))
      (vector:add (: (PaymentGatewayIdGenerator.new) "getNext"))
      (vector:addAllList (: (PaymentGatewayEncryptedMapping.new paymentGatewayInterface) "toVector"))
      (var calendar (Calendar.getInstance))
      (var time (tostring (tostring (calendar:getTimeInMillis))))
      (vector:add time)
      (vector:add time)
      ((java_super AbSqlBean "insert" 1) self vector)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF self.commonStrings.END self "add"))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self "add" e))))))
(do
  (java_overload PaymentGatewayEntity "add" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PaymentGatewayInterface"))))))
(fn PaymentGatewayEntity.update [self paymentGatewayInterface]
  (var (try_ok try_error try_value) (pcall (fn []
      (var calendar (Calendar.getInstance))
      (var time (tostring (tostring (calendar:getTimeInMillis))))
      (paymentGatewayInterface:setLastModified time)
      (var whereKeyValuePairs (: (StdUtil.getInstance) "createHashMap"))
      (whereKeyValuePairs:put (tostring (. (StoreFrontData.getInstance) "NAME")) (paymentGatewayInterface:getStoreName))
      (whereKeyValuePairs:put (tostring PaymentGatewayData.NAME) (paymentGatewayInterface:getName))
      (if (not (rawequal (whereKeyValuePairs:get (. (EntryData.getInstance) "TIMECREATED")) nil))
        (do
          (error ((. (require "java.lang.Exception") "new") "Don't update TimeCreated for update") 0)))
      (var updateHashMap (: (PaymentGatewayEncryptedMapping.new paymentGatewayInterface) "toHashMap"))
      ((java_super AbSqlBean "updateWhere" 2) self whereKeyValuePairs updateHashMap)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF self.commonStrings.SUCCESS self "update"))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self "update" e))))))
(do
  (java_overload PaymentGatewayEntity "update" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PaymentGatewayInterface"))))))
(fn PaymentGatewayEntity.getPaymentGatewayInterface [self storeName paymentType]
  (var (try_ok try_error try_value) (pcall (fn []
      (var paymentGatewayHashMap (: (StdUtil.getInstance) "createHashMap"))
      (var whereKeyAndValue (: (StdUtil.getInstance) "createHashMap"))
      (whereKeyAndValue:put (tostring (. (StoreFrontData.getInstance) "NAME")) storeName)
      (whereKeyAndValue:put (tostring PaymentGatewayData.NAME) (paymentType:getName))
      (set paymentGatewayHashMap ((java_super AbSqlBean "getRow" 1) self whereKeyAndValue))
      (if (not (rawequal paymentGatewayHashMap nil))
        (do
          (var userName (paymentGatewayHashMap:get (tostring UserData.USERNAME)))
          (var password (paymentGatewayHashMap:get (tostring UserData.PASSWORD)))
          (var special1 (paymentGatewayHashMap:get (tostring PaymentGatewayData.SPECIAL1)))
          (var special2 (paymentGatewayHashMap:get (tostring PaymentGatewayData.SPECIAL2)))
          (var special3 (paymentGatewayHashMap:get (tostring PaymentGatewayData.SPECIAL3)))
          (var special4 (paymentGatewayHashMap:get (tostring PaymentGatewayData.SPECIAL4)))
          (var special5 (paymentGatewayHashMap:get (tostring PaymentGatewayData.SPECIAL5)))
          (var special6 (paymentGatewayHashMap:get (tostring PaymentGatewayData.SPECIAL6)))
          (var special7 (paymentGatewayHashMap:get (tostring PaymentGatewayData.SPECIAL7)))
          (var special8 (paymentGatewayHashMap:get (tostring PaymentGatewayData.SPECIAL8)))
          (var special9 (paymentGatewayHashMap:get (tostring PaymentGatewayData.SPECIAL9)))
          (var superCrypt (SuperCrypt.new PaymentGatewayData.CRYPTNUM))
          (paymentGatewayHashMap:put (tostring UserData.USERNAME) (superCrypt:decrypt userName))
          (paymentGatewayHashMap:put (tostring UserData.PASSWORD) (superCrypt:decrypt password))
          (paymentGatewayHashMap:put (tostring PaymentGatewayData.SPECIAL1) (superCrypt:decrypt special1))
          (paymentGatewayHashMap:put (tostring PaymentGatewayData.SPECIAL2) (superCrypt:decrypt special2))
          (paymentGatewayHashMap:put (tostring PaymentGatewayData.SPECIAL3) (superCrypt:decrypt special3))
          (paymentGatewayHashMap:put (tostring PaymentGatewayData.SPECIAL4) (superCrypt:decrypt special4))
          (paymentGatewayHashMap:put (tostring PaymentGatewayData.SPECIAL5) (superCrypt:decrypt special5))
          (paymentGatewayHashMap:put (tostring PaymentGatewayData.SPECIAL6) (superCrypt:decrypt special6))
          (paymentGatewayHashMap:put (tostring PaymentGatewayData.SPECIAL7) (superCrypt:decrypt special7))
          (paymentGatewayHashMap:put (tostring PaymentGatewayData.SPECIAL8) (superCrypt:decrypt special8))
          (paymentGatewayHashMap:put (tostring PaymentGatewayData.SPECIAL9) (superCrypt:decrypt special9))
          (var paymentGatewayInterface (: (PaymentGatewayInterfaceFactory.new) "getInstance" paymentGatewayHashMap))
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
            (do
              (self.logUtil:putF self.commonStrings.SUCCESS self "getPaymentGatewayInterface()")))
          (do
            (values "__jreturn" paymentGatewayInterface)))
        (do
          (do
            (values "__jreturn" (: (PaymentGatewayInterfaceFactory.new) "getInstance" paymentType))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") "Command Failed for paymentType: ") ((. (require "allbinary_java") "to_string") (paymentType:getName))) self "getPaymentGatewayInterface" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(do
  (java_overload PaymentGatewayEntity "getPaymentGatewayInterface" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (java_is java_a2 "BasicPaymentType"))))))
(fn PaymentGatewayEntity.findPaymentTypeVectorByStore [self storeName]
  (var (try_ok try_error try_value) (pcall (fn []
      (var paymentGatewayNameVector (BasicArrayListD.new))
      (set paymentGatewayNameVector ((java_super AbSqlBean "getColumnWhere" 3) self (tostring PaymentGatewayData.NAME) (tostring (. (StoreFrontData.getInstance) "NAME")) storeName))
      (if (not (rawequal paymentGatewayNameVector nil))
        (do
          (var paymentGatewayVector (BasicArrayListD.new))
          (var size (paymentGatewayNameVector:size))
          (for [i 0 (- size 1)]
            (var paymentTypeString (paymentGatewayNameVector:get i))
            (var paymentType (: (BasicPaymentTypeUtil.getInstance) "get" paymentTypeString))
            (paymentGatewayVector:add paymentType))
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
            (do
              (self.logUtil:putF self.commonStrings.SUCCESS self "findPaymentTypeVectorByStore()")))
          (do
            (values "__jreturn" paymentGatewayVector)))
        (do
          (do
            (values "__jreturn" (BasicArrayListD.new))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self "findPaymentTypeVectorByStore" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(do
  (java_overload PaymentGatewayEntity "findPaymentTypeVectorByStore" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn PaymentGatewayEntity.remove [self storeName paymentType]
  (var (try_ok try_error try_value) (pcall (fn []
      (var whereHashMap (: (StdUtil.getInstance) "createHashMap"))
      (whereHashMap:put (tostring (. (StoreFrontData.getInstance) "NAME")) storeName)
      (whereHashMap:put (tostring PaymentGatewayData.NAME) (paymentType:getName))
      ((java_super AbSqlBean "deleteWhere" 1) self whereHashMap)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF self.commonStrings.SUCCESS self "remove"))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self "remove" e))))))
(do
  (java_overload PaymentGatewayEntity "remove" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (java_is java_a2 "BasicPaymentType"))))))
(fn PaymentGatewayEntity.createTableStatement [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.sqlStrings.CREATE_TABLE)
  (stringBuffer:append self.tableName)
  (stringBuffer:append self.sqlStrings.START)
  (stringBuffer:append (tostring PaymentGatewayData.ID))
  (stringBuffer:append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL)
  (stringBuffer:append (. (EntryData.getInstance) "ENABLE"))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (. (StoreFrontData.getInstance) "NAME"))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (tostring PaymentGatewayData.NAME))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append PaymentData.METHOD)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (tostring PaymentGatewayData.MODE))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (tostring PaymentGatewayData.TESTPROTOCOL))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (tostring PaymentGatewayData.TESTSERVER))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (tostring PaymentGatewayData.TESTPORT))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (tostring PaymentGatewayData.TESTPATH))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (tostring PaymentGatewayData.SERVERPROTOCOL))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (tostring PaymentGatewayData.SERVER))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (tostring PaymentGatewayData.SERVERPORT))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (tostring PaymentGatewayData.SERVERPATH))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append UserData.USERNAME)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append UserData.PASSWORD)
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (tostring PaymentGatewayData.TIMEOUT))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (tostring PaymentGatewayData.PROXYPROTOCOL))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (tostring PaymentGatewayData.PROXYSERVER))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (tostring PaymentGatewayData.PROXYPORT))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (tostring PaymentGatewayData.PROXYPATH))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (tostring PaymentGatewayData.PROXYUSERNAME))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (tostring PaymentGatewayData.PROXYPASSWORD))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (tostring PaymentGatewayData.PROXYTIMEOUT))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (tostring PaymentGatewayData.SPECIAL1))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (tostring PaymentGatewayData.SPECIAL2))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (tostring PaymentGatewayData.SPECIAL3))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (tostring PaymentGatewayData.SPECIAL4))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (tostring PaymentGatewayData.SPECIAL5))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (tostring PaymentGatewayData.SPECIAL6))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (tostring PaymentGatewayData.SPECIAL7))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (tostring PaymentGatewayData.SPECIAL8))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (tostring PaymentGatewayData.SPECIAL9))
  (stringBuffer:append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  (stringBuffer:append (. (EntryData.getInstance) "LASTMODIFIED"))
  (stringBuffer:append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  (stringBuffer:append (. (EntryData.getInstance) "TIMECREATED"))
  (stringBuffer:append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  (stringBuffer:append self.sqlStrings.PRIMARY_KEY)
  (stringBuffer:append (tostring PaymentGatewayData.ID))
  (stringBuffer:append self.sqlStrings.END)
  (tostring stringBuffer))
(java_overload PaymentGatewayEntity "createTableStatement" 0)
(fn PaymentGatewayEntity.createTable [self]
  ((java_super AbSqlBean "createTable" 1) self (self:createTableStatement)))
(java_overload PaymentGatewayEntity "createTable" 0)
(fn PaymentGatewayEntity.dropTable [self]
  ((java_super AbSqlBean "dropTable" 0) self))
(java_overload PaymentGatewayEntity "dropTable" 0)
PaymentGatewayEntity

