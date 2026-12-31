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
(var java_super_found (setmetatable {} {"__mode" "k"}))
(fn java_super [class name count]
  (var byName (. java_super_found class))
  (var byCount (and byName (. byName name)))
  (var found (and byCount (. byCount count)))
  (if (not= found nil)
    (do
      found)
    (do
      (var mangled (.. name (.. "_j" count)))
      (var current class)
      (var jf_brk_20 false)
      (while (and (not jf_brk_20) (= (type current) "table"))
        (var method (rawget current mangled))
        (if (= method nil)
          (do
            (set method (rawget current name))
            (if (and (not= method nil) (= method (rawget current (.. name "__jdispatcher"))))
              (do
                (set method nil)))))
        (if (not= method nil)
          (do
            (set found method)
            (set jf_brk_20 true)))
        (when (not jf_brk_20)
          (var parent (getmetatable current))
          (var index (and parent parent.__index))
          (if (= index current)
            (do
              (set index nil)))
          (set current index)))
      (if (= found nil)
        (do
          (. class name))
        (do
          (if (= byName nil)
            (do
              (set byName {})
              (tset java_super_found class byName)))
          (if (= byCount nil)
            (do
              (set byCount {})
              (tset byName name byCount)))
          (tset byCount count found)
          found)))))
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
  (set self.tableName_pTransactionEntity "vtrans"))
(fn TransactionEntity._jinit [self]
  (java_super_init AbSqlBean self (UserDbInitInfo.new))
  (TransactionEntity._init_fields self)
  (self:setTableName self.tableName_pTransactionEntity)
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
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
            (do
              (self.logUtil:put self.commonStrings.FAILURE self "remove" e)))))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload TransactionEntity "remove" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (= (type java_a2) "string")))) "ClassOrInterfaceType:String,ClassOrInterfaceType:String"))
(fn TransactionEntity.add [self userName orderNumber paymentTransactionInterface]
  (var (try_ok try_error try_value) (pcall (fn []
      (var values_jf (BasicArrayListD.new))
      (values_jf:add orderNumber)
      (values_jf:add userName)
      (values_jf:addAllList (paymentTransactionInterface:toVector))
      (var calendar (Calendar.getInstance))
      (var time ((. (require "allbinary_java") "new_string") ((. (require "allbinary_java") "to_string") (calendar:getTimeInMillis))))
      (values_jf:add time)
      (values_jf:add time)
      ((java_super AbSqlBean "insert" 1) self values_jf)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF self.commonStrings.SUCCESS self "add"))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
            (do
              (self.logUtil:put self.commonStrings.FAILURE self "add" e)))))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload TransactionEntity "add" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (or (= java_a3 nil) (java_is java_a3 "PaymentTransactionInterface")))) "ClassOrInterfaceType:String,ClassOrInterfaceType:String,ClassOrInterfaceType:PaymentTransactionInterface"))
(fn TransactionEntity.createTableStatement [self]
  (var paymentTransactionKeysFactory (PaymentTransactionKeysFactory.getInstance))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.sqlStrings.CREATE_TABLE)
  (stringBuffer:append self.tableName_pTransactionEntity)
  (stringBuffer:append self.sqlStrings.START)
  (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (stringBuffer:append OrderData.ID) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" UserData.USERNAME) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.TRXTYPE)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.TENDER)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.ACCT)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.EXPDATE)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.AMT)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.AUTHCODE)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.MICR)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.CHECKNUM)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.NAME)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.STREET)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.CITY)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.STATE)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.ZIP)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.DL)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.EMAIL)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.COMMENT1)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.COMMENT2)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.ORIGID)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.PONUM)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.DESC)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.DESC1TO4)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.INVNUM)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.SHIPTOZIP)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.SWIPE)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.TAXAMT)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.COMMCARD)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.DUTYAMT)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.FREIGHTAMT)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.ORDERDATE)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.TAXEXEMPT)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.COUNTRYCODE)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.CUSTCODE)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.CVV2)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.ABA)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.ACCTTYPE)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.DISCOUNT)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.FIRSTNAME)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.LASTNAME)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.SHIPFROMZIP)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.PRENOTE)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.CHKTYPE)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.DOB)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.PHONENUM)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.SS)) "append" " VARCHAR(30) NOT NULL,") "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.COMPANYNAME)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.COUNTRY)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.SHIPTOCITY)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.SHIPTOFIRSTNAME)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.SHIPTOLASTNAME)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.SHIPTOSTATE)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.SHIPTOSTREET)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.SPECIAL1)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.SPECIAL2)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" ((. (require "allbinary_java") "to_string") paymentTransactionKeysFactory.SPECIAL3)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" (. (EntryData.getInstance) "LASTMODIFIED")) "append" self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) "append" (. (EntryData.getInstance) "TIMECREATED")) "append" self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) "append" self.sqlStrings.PRIMARY_KEY) "append" OrderData.ID) "append" self.sqlStrings.END)
  ((. (require "allbinary_java") "to_string") stringBuffer))
(java_overload TransactionEntity "createTableStatement" 0 nil "")
(fn TransactionEntity.createTable [self]
  ((java_super AbSqlBean "createTable" 1) self (self:createTableStatement)))
(java_overload TransactionEntity "createTable" 0 nil "")
(fn TransactionEntity.dropTable [self]
  ((java_super AbSqlBean "dropTable" 0) self))
(java_overload TransactionEntity "dropTable" 0 nil "")
TransactionEntity

