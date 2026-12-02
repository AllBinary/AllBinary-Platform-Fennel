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
;; package org.allbinary.data.tables.user.commerce.money.payment
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var PaymentEntity {})
(tset package.loaded "org.allbinary.data.tables.user.commerce.money.payment.PaymentEntity" PaymentEntity)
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
(var Random (java_lazy "java.util.Random"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var UserDbInitInfo (java_lazy "org.allbinary.business.init.db.UserDbInitInfo"))
(var UserData (java_lazy "org.allbinary.business.user.UserData"))
(var Payment (java_lazy "org.allbinary.business.user.commerce.money.payment.Payment"))
(var PaymentData (java_lazy "org.allbinary.business.user.commerce.money.payment.PaymentData"))
(var PaymentInterface (java_lazy "org.allbinary.business.user.commerce.money.payment.PaymentInterface"))
(var PaymentIdGenerator (java_lazy "org.allbinary.data.generator.PaymentIdGenerator"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbSqlBean (require "org.allbinary.logic.communication.sql.AbSqlBean"))
(var SuperCrypt (java_lazy "org.allbinary.logic.control.crypt.SuperCrypt"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var PaymentEntityInterface (require "org.allbinary.data.tables.user.commerce.money.payment.PaymentEntityInterface"))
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
(set PaymentEntity.__index PaymentEntity)
(set PaymentEntity.className "PaymentEntity")
(set PaymentEntity.javaClassName "org.allbinary.data.tables.user.commerce.money.payment.PaymentEntity")
(setmetatable PaymentEntity {"__index" AbSqlBean})
(set PaymentEntity.java_implements " PaymentEntityInterface ")
(do
  (set PaymentEntity.java_interfaces (fn []
      [PaymentEntityInterface])))
(fn PaymentEntity._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.tableName "payment"))
(fn PaymentEntity._jinit [self]
  (java_super_init AbSqlBean self (UserDbInitInfo.new))
  (PaymentEntity._init_fields self)
  (self:setTableName self.tableName)
  self)
(fn PaymentEntity.new [...]
  (var self (setmetatable {} PaymentEntity))
  (PaymentEntity._jinit self ...)
  self)
(fn PaymentEntity.getLastId [self userName]
  ((java_super AbSqlBean "getLargestIntegerInColumnWhere" 3) self PaymentData.ID UserData.USERNAME userName))
(do
  (java_overload PaymentEntity "getLastId" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn PaymentEntity.setDefault [self userName index]
  (var (try_ok try_error try_value) (pcall (fn []
      (var updateKeyAndValue (: (StdUtil.getInstance) "createHashMap"))
      (var whereKeyAndValue (: (StdUtil.getInstance) "createHashMap"))
      (whereKeyAndValue:put UserData.USERNAME userName)
      (var paymentInterface (self:getDefault userName))
      (if (not (rawequal paymentInterface nil))
        (do
          (updateKeyAndValue:put (. (EntryData.getInstance) "DEFAULT") (. (StringUtil.getInstance) "EMPTY_STRING"))
          (whereKeyAndValue:put PaymentData.ID (paymentInterface:getId))
          ((java_super AbSqlBean "updateWhere" 2) self whereKeyAndValue updateKeyAndValue)))
      (updateKeyAndValue:put (. (EntryData.getInstance) "DEFAULT") (. (EntryData.getInstance) "DEFAULT"))
      (whereKeyAndValue:put PaymentData.ID (tostring index))
      ((java_super AbSqlBean "updateWhere" 2) self whereKeyAndValue updateKeyAndValue)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF self.commonStrings.SUCCESS self "setDefault"))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self "setDefault" e))))))
(do
  (java_overload PaymentEntity "setDefault" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (= (math.type java_a2) "integer"))))))
(fn PaymentEntity.get [self userName]
  (var (try_ok try_error try_value) (pcall (fn []
      (var paymentVector (BasicArrayListD.new))
      (var keyAndValue (: (StdUtil.getInstance) "createHashMap"))
      (keyAndValue:put UserData.USERNAME userName)
      (var paymentList ((java_super AbSqlBean "getRows" 1) self keyAndValue))
      (var size (paymentList:size))
      (for [index 0 (- size 1)]
        (var paymentHashMap (paymentList:get index))
        (var payment (Payment.new paymentHashMap))
        (if (not (rawequal payment nil))
          (do
            (paymentVector:add payment))))
      (do
        (values "__jreturn" paymentVector)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self self.commonStrings.GET e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(do
  (java_overload PaymentEntity "get" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn PaymentEntity.getDefault [self userName]
  (var (try_ok try_error try_value) (pcall (fn []
      (var paymentHashMap (: (StdUtil.getInstance) "createHashMap"))
      (var updateKeyAndValue (: (StdUtil.getInstance) "createHashMap"))
      (updateKeyAndValue:put (. (EntryData.getInstance) "DEFAULT") (. (EntryData.getInstance) "DEFAULT"))
      (updateKeyAndValue:put UserData.USERNAME userName)
      (set paymentHashMap ((java_super AbSqlBean "getRow" 1) self updateKeyAndValue))
      (if (not (rawequal paymentHashMap nil))
        (do
          (var payment (Payment.new paymentHashMap))
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
            (do
              (self.logUtil:putF self.commonStrings.SUCCESS self "getDefault")))
          (do
            (values "__jreturn" payment)))
        (do
          (do
            (values "__jreturn" nil)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self "getDefault" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(do
  (java_overload PaymentEntity "getDefault" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn PaymentEntity.remove [self userName index]
  (var (try_ok try_error try_value) (pcall (fn []
      (var whereHashMap (: (StdUtil.getInstance) "createHashMap"))
      (whereHashMap:put UserData.USERNAME userName)
      (whereHashMap:put PaymentData.ID (tostring index))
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
  (java_overload PaymentEntity "remove" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (= (math.type java_a2) "integer"))))))
(fn PaymentEntity.add [self userName paymentInterface]
  (var (try_ok try_error try_value) (pcall (fn []
      (var vector (BasicArrayListD.new))
      (vector:add (: (PaymentIdGenerator.new) "getNext"))
      (vector:add userName)
      (vector:add (. (StringUtil.getInstance) "EMPTY_STRING"))
      (vector:add (paymentInterface:getName))
      (vector:add (paymentInterface:getType))
      (vector:add (paymentInterface:getExpiration))
      (var random (: (Random.new) "nextInt" SuperCrypt.KEYMAX))
      (vector:add (: (SuperCrypt.new random) "encrypt" (paymentInterface:getNumber)))
      (vector:add (tostring random))
      (var calendar (Calendar.getInstance))
      (var time (tostring (tostring (calendar:getTimeInMillis))))
      (vector:add time)
      ((java_super AbSqlBean "insert" 1) self vector)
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
  (java_overload PaymentEntity "add" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (java_is java_a2 "PaymentInterface"))))))
(fn PaymentEntity.createTableStatement [self]
  (var entryData (EntryData.getInstance))
  (var stringBuffer (StringMaker.new))
  (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (stringBuffer:append self.sqlStrings.CREATE_TABLE) "append" self.tableName) "append" self.sqlStrings.START) "append" PaymentData.ID) "append" self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL) "append" UserData.USERNAME) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" entryData.DEFAULT) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" PaymentData.NAME) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" PaymentData.TYPE) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" PaymentData.EXPIRATION) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" PaymentData.NUMBER) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" entryData.ENCRYPTION) "append" self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) "append" entryData.TIMECREATED) "append" self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) "append" self.sqlStrings.PRIMARY_KEY) "append" PaymentData.ID) "append" self.sqlStrings.END)
  (tostring stringBuffer))
(java_overload PaymentEntity "createTableStatement" 0)
(fn PaymentEntity.createTable [self]
  ((java_super AbSqlBean "createTable" 1) self (self:createTableStatement)))
(java_overload PaymentEntity "createTable" 0)
(fn PaymentEntity.drop [self]
  ((java_super AbSqlBean "dropTable" 0) self))
(java_overload PaymentEntity "drop" 0)
(fn PaymentEntity.insert [self values_jf]
  ((java_super AbSqlBean "insert" 1) self values_jf)
  (values))
(do
  (java_overload PaymentEntity "insert" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))))))
(fn PaymentEntity.dropTable [self]
  ((java_super AbSqlBean "dropTable" 0) self))
(java_overload PaymentEntity "dropTable" 0)
PaymentEntity

