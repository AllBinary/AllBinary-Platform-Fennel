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
;; package org.allbinary.data.tables.user.address
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var StreetAddressesEntity {})
(tset package.loaded "org.allbinary.data.tables.user.address.StreetAddressesEntity" StreetAddressesEntity)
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
(var StreetAddress (java_lazy "org.allbinary.business.user.address.StreetAddress"))
(var StreetAddressData (java_lazy "org.allbinary.business.user.address.StreetAddressData"))
(var TableDataFactory (java_lazy "org.allbinary.data.tables.TableDataFactory"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbSqlBean (require "org.allbinary.logic.communication.sql.AbSqlBean"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var StreetAddressesEntityInterface (require "org.allbinary.data.tables.user.address.StreetAddressesEntityInterface"))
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
(set StreetAddressesEntity.__index StreetAddressesEntity)
(set StreetAddressesEntity.className "StreetAddressesEntity")
(set StreetAddressesEntity.javaClassName "org.allbinary.data.tables.user.address.StreetAddressesEntity")
(setmetatable StreetAddressesEntity {"__index" AbSqlBean})
(set StreetAddressesEntity.java_implements " StreetAddressesEntityInterface ")
(do
  (set StreetAddressesEntity.java_interfaces (fn []
      [StreetAddressesEntityInterface])))
(fn StreetAddressesEntity._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.userName nil)
    (do
      (set self.userName nil))))
(fn StreetAddressesEntity._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (StreetAddressesEntity._new0 self ...)) (= count 1)
    (do
      (StreetAddressesEntity._new1 self ...))
    (do
      (error (.. "No constructor of StreetAddressesEntity takes " (.. count " arguments")))
      (values))))
(fn StreetAddressesEntity.new [...]
  (var self (setmetatable {} StreetAddressesEntity))
  (StreetAddressesEntity._jinit self ...)
  self)
(fn StreetAddressesEntity._new0 [self]
  (java_super_init AbSqlBean self (UserDbInitInfo.new))
  (StreetAddressesEntity._init_fields self)
  self)
(fn StreetAddressesEntity._new1 [self userName]
  (java_super_init AbSqlBean self (UserDbInitInfo.new))
  (StreetAddressesEntity._init_fields self)
  (set self.userName userName)
  self)
(fn StreetAddressesEntity.remove [self index]
  (var (try_ok try_error try_value) (pcall (fn []
      (var whereHashMap (: (StdUtil.getInstance) "createHashMap"))
      (whereHashMap:put UserData.USERNAME self.userName)
      (whereHashMap:put StreetAddressData.ID (tostring index))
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
  (java_overload StreetAddressesEntity "remove" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer"))))))
(fn StreetAddressesEntity.add_j1 [self address]
  (self:add address (. (TableDataFactory.getInstance) "INTEGER_MAX_VALUE_STRING"))
  (values))
(fn StreetAddressesEntity.add_j2 [self address index]
  (var (try_ok try_error try_value) (pcall (fn []
      (var values_jf (BasicArrayListD.new))
      (values_jf:add index)
      (values_jf:add self.userName)
      (values_jf:add (. (StringUtil.getInstance) "EMPTY_STRING"))
      (values_jf:add (address:getName))
      (values_jf:add (address:getStreet))
      (values_jf:add (address:getCity))
      (values_jf:add (address:getState))
      (values_jf:add (address:getCode))
      (values_jf:add (address:getCountry))
      (var calendar (Calendar.getInstance))
      (var time (tostring (tostring (calendar:getTimeInMillis))))
      (values_jf:add time)
      ((java_super AbSqlBean "insert" 1) self values_jf)
      (self:setDefault (self:getLastId))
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
(fn StreetAddressesEntity.add [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:add_j1 ...))
    (do
      (if (= count 2)
        (do
          (self:add_j2 ...))
        (do
          (var parent (. (getmetatable StreetAddressesEntity) "__index"))
          (if parent.add
            (do
              (parent.add self ...))
            (do
              (error (.. "No method add takes " (.. count " arguments")))
              (values))))))))
(set StreetAddressesEntity.add__jdispatcher StreetAddressesEntity.add)
(fn StreetAddressesEntity.update [self address]
  (var (try_ok try_error try_value) (pcall (fn []
      (var addressHashMap (address:toHashMap))
      (var whereKeyValuePairs (: (StdUtil.getInstance) "createHashMap"))
      (whereKeyValuePairs:put StreetAddressData.ID (address:getId))
      (whereKeyValuePairs:put UserData.USERNAME self.userName)
      ((java_super AbSqlBean "updateWhere" 2) self whereKeyValuePairs addressHashMap)
      (self:setDefault (address:getId))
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
          (self.logUtil:put self.commonStrings.FAILURE self "add" e))))))
(do
  (java_overload StreetAddressesEntity "update" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "StreetAddress"))))))
(fn StreetAddressesEntity.getLastId [self]
  ((java_super AbSqlBean "getLargestIntegerInColumnWhere" 3) self StreetAddressData.ID UserData.USERNAME self.userName))
(java_overload StreetAddressesEntity "getLastId" 0)
(fn StreetAddressesEntity.get_j0 [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var streetAddressVector (BasicArrayListD.new))
      (var keyAndValue (: (StdUtil.getInstance) "createHashMap"))
      (keyAndValue:put UserData.USERNAME self.userName)
      (var addressList ((java_super AbSqlBean "getRows" 1) self keyAndValue))
      (var size (addressList:size))
      (for [index 0 (- size 1)]
        (var addressHashMap (addressList:get index))
        (var streetAddress (StreetAddress.new addressHashMap))
        (if (not (rawequal streetAddress nil))
          (do
            (streetAddressVector:add streetAddress))))
      (do
        (values "__jreturn" streetAddressVector)))))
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
(fn StreetAddressesEntity.get_j1 [self index]
  (var (try_ok try_error try_value) (pcall (fn []
      (var keyAndValue (: (StdUtil.getInstance) "createHashMap"))
      (keyAndValue:put UserData.USERNAME self.userName)
      (keyAndValue:put StreetAddressData.ID (tostring index))
      (var addressHashMap ((java_super AbSqlBean "getRow" 1) self keyAndValue))
      (if (not (rawequal addressHashMap nil))
        (do
          (do
            (values "__jreturn" (StreetAddress.new addressHashMap))))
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
          (self.logUtil:put self.commonStrings.FAILURE self self.commonStrings.GET e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn StreetAddressesEntity.get [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (self:get_j0 ...))
    (do
      (if (= count 1)
        (do
          (self:get_j1 ...))
        (do
          (var parent (. (getmetatable StreetAddressesEntity) "__index"))
          (if parent.get
            (do
              (parent.get self ...))
            (do
              (error (.. "No method get takes " (.. count " arguments")))
              (values))))))))
(set StreetAddressesEntity.get__jdispatcher StreetAddressesEntity.get)
(fn StreetAddressesEntity.getDefault [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var addressHashMap (: (StdUtil.getInstance) "createHashMap"))
      (var updateKeyAndValue (: (StdUtil.getInstance) "createHashMap"))
      (updateKeyAndValue:put StreetAddressData.DEFAULT StreetAddressData.DEFAULT)
      (updateKeyAndValue:put UserData.USERNAME self.userName)
      (set addressHashMap ((java_super AbSqlBean "getRow" 1) self updateKeyAndValue))
      (if (not (rawequal addressHashMap nil))
        (do
          (var streetAddress (StreetAddress.new addressHashMap))
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
            (do
              (self.logUtil:putF self.commonStrings.SUCCESS self "getDefault")))
          (do
            (values "__jreturn" streetAddress)))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
            (do
              (self.logUtil:putF "No Default Address Found" self "getDefault")))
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
(java_overload StreetAddressesEntity "getDefault" 0)
(fn StreetAddressesEntity.setDefault [self value]
  (var (try_ok try_error try_value) (pcall (fn []
      (var updateKeyAndValue (: (StdUtil.getInstance) "createHashMap"))
      (var whereKeyAndValue (: (StdUtil.getInstance) "createHashMap"))
      (whereKeyAndValue:put UserData.USERNAME self.userName)
      (var streetAddress (self:getDefault))
      (if (not (rawequal streetAddress nil))
        (do
          (updateKeyAndValue:put StreetAddressData.DEFAULT (. (StringUtil.getInstance) "EMPTY_STRING"))
          (whereKeyAndValue:put StreetAddressData.ID (streetAddress:getId))
          ((java_super AbSqlBean "updateWhere" 2) self whereKeyAndValue updateKeyAndValue)))
      (whereKeyAndValue:put StreetAddressData.ID value)
      (updateKeyAndValue:put StreetAddressData.DEFAULT StreetAddressData.DEFAULT)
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
          (self.logUtil:put self.commonStrings.FAILURE self "setShippingAddress" e))))))
(do
  (java_overload StreetAddressesEntity "setDefault" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn StreetAddressesEntity.getUserName [self]
  self.userName)
(java_overload StreetAddressesEntity "getUserName" 0)
(fn StreetAddressesEntity.createTableStatement [self]
  (var stringBuffer (StringMaker.new))
  (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (stringBuffer:append self.sqlStrings.CREATE_TABLE) "append" (self:getTableName)) "append" self.sqlStrings.START) "append" StreetAddressData.ID) "append" self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL) "append" UserData.USERNAME) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" StreetAddressData.DEFAULT) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" StreetAddressData.NAME) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" StreetAddressData.STREET) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN) "append" StreetAddressData.CITY) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN) "append" StreetAddressData.STATE) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN) "append" StreetAddressData.CODE) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN) "append" StreetAddressData.COUNTRY) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN) "append" (. (EntryData.getInstance) "TIMECREATED")) "append" self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) "append" self.sqlStrings.PRIMARY_KEY) "append" StreetAddressData.ID) "append" self.sqlStrings.END)
  (tostring stringBuffer))
(java_overload StreetAddressesEntity "createTableStatement" 0)
(fn StreetAddressesEntity.createTable [self]
  ((java_super AbSqlBean "createTable" 1) self (self:createTableStatement)))
(java_overload StreetAddressesEntity "createTable" 0)
(fn StreetAddressesEntity.drop [self]
  ((java_super AbSqlBean "dropTable" 0) self))
(java_overload StreetAddressesEntity "drop" 0)
(fn StreetAddressesEntity.dropTable [self]
  ((java_super AbSqlBean "dropTable" 0) self))
(java_overload StreetAddressesEntity "dropTable" 0)
StreetAddressesEntity

