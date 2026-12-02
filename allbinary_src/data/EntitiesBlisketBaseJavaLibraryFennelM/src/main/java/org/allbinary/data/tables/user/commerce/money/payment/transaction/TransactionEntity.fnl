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
;; package org.allbinary.data.tables.user.commerce.money.payment.transaction
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var TransactionEntity {})
(tset package.loaded "org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionEntity" TransactionEntity)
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
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var UserDbInitInfo (java_lazy "org.allbinary.business.init.db.UserDbInitInfo"))
(var UserData (java_lazy "org.allbinary.business.user.UserData"))
(var OrderData (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderData"))
(var PaymentTransactionInterface (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterface"))
(var PaymentTransactionKeysFactory (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbSqlBean (require "org.allbinary.logic.communication.sql.AbSqlBean"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var TransactionEntityInterface (require "org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionEntityInterface"))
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
(fn java_super [class name count]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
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
(set TransactionEntity.__index TransactionEntity)
(set TransactionEntity.className "TransactionEntity")
(set TransactionEntity.javaClassName "org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionEntity")
(setmetatable TransactionEntity {"__index" AbSqlBean})
(set TransactionEntity.java_implements " TransactionEntityInterface ")
(do
  (set TransactionEntity.java_interfaces (fn []
      [TransactionEntityInterface])))
(fn TransactionEntity._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.tableName "vtrans"))
(fn TransactionEntity._jinit [self]
  (java_super_init AbSqlBean self (UserDbInitInfo.new))
  (TransactionEntity._init_fields self)
  (self:setTableName self.tableName)
  self)
(fn TransactionEntity.new [...]
  (var self (setmetatable {} TransactionEntity))
  (TransactionEntity._jinit self ...)
  self)
(fn TransactionEntity.remove [self userName orderNumber]
  (var (try_ok try_error try_value) (pcall (fn []
      (var whereHashMap (: (StdUtil.getInstance) "createHashMap"))
      (whereHashMap:put OrderData.ID orderNumber)
      (whereHashMap:put UserData.USERNAME userName)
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
  (java_overload TransactionEntity "remove" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (= (type java_a2) "string"))))))
(fn TransactionEntity.add [self userName orderNumber paymentTransactionInterface]
  (var (try_ok try_error try_value) (pcall (fn []
      (var values_jf (BasicArrayListD.new))
      (values_jf:add orderNumber)
      (values_jf:add userName)
      (values_jf:addAllList (paymentTransactionInterface:toVector))
      (var calendar (Calendar.getInstance))
      (var time (tostring (tostring (calendar:getTimeInMillis))))
      (values_jf:add time)
      (values_jf:add time)
      ((java_super AbSqlBean "insert" 1) self values_jf)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF self.commonStrings.SUCCESS self "add"))))))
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
  (java_overload TransactionEntity "add" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (or (= java_a3 nil) (java_is java_a3 "PaymentTransactionInterface"))))))
(fn TransactionEntity.createTableStatement [self]
  (var paymentTransactionKeysFactory (PaymentTransactionKeysFactory.getInstance))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.sqlStrings.CREATE_TABLE)
  (stringBuffer:append self.tableName)
  (stringBuffer:append self.sqlStrings.START)
  (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (stringBuffer:append OrderData.ID) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" UserData.USERNAME) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.TRXTYPE)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.TENDER)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.ACCT)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.EXPDATE)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.AMT)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.AUTHCODE)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.MICR)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.CHECKNUM)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.NAME)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.STREET)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.CITY)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.STATE)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.ZIP)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.DL)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.EMAIL)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.COMMENT1)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.COMMENT2)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.ORIGID)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.PONUM)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.DESC)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.DESC1TO4)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.INVNUM)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.SHIPTOZIP)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.SWIPE)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.TAXAMT)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.COMMCARD)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.DUTYAMT)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.FREIGHTAMT)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.ORDERDATE)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.TAXEXEMPT)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.COUNTRYCODE)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.CUSTCODE)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.CVV2)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.ABA)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.ACCTTYPE)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.DISCOUNT)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.FIRSTNAME)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.LASTNAME)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.SHIPFROMZIP)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.PRENOTE)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.CHKTYPE)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.DOB)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.PHONENUM)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.SS)) "append" " VARCHAR(30) NOT NULL,") "append" (tostring paymentTransactionKeysFactory.COMPANYNAME)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.COUNTRY)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.SHIPTOCITY)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.SHIPTOFIRSTNAME)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.SHIPTOLASTNAME)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.SHIPTOSTATE)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.SHIPTOSTREET)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.SPECIAL1)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.SPECIAL2)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (tostring paymentTransactionKeysFactory.SPECIAL3)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (. (EntryData.getInstance) "LASTMODIFIED")) "append" self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) "append" (. (EntryData.getInstance) "TIMECREATED")) "append" self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) "append" self.sqlStrings.PRIMARY_KEY) "append" OrderData.ID) "append" self.sqlStrings.END)
  (tostring stringBuffer))
(java_overload TransactionEntity "createTableStatement" 0)
(fn TransactionEntity.createTable [self]
  ((java_super AbSqlBean "createTable" 1) self (self:createTableStatement)))
(java_overload TransactionEntity "createTable" 0)
(fn TransactionEntity.dropTable [self]
  ((java_super AbSqlBean "dropTable" 0) self))
(java_overload TransactionEntity "dropTable" 0)
TransactionEntity

