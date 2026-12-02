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
;; package org.allbinary.data.tables.user
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var UserEntity {})
(tset package.loaded "org.allbinary.data.tables.user.UserEntity" UserEntity)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var UserDbInitInfo (java_lazy "org.allbinary.business.init.db.UserDbInitInfo"))
(var CreateUserFactory (java_lazy "org.allbinary.business.user.CreateUserFactory"))
(var UserData (java_lazy "org.allbinary.business.user.UserData"))
(var UserInterface (java_lazy "org.allbinary.business.user.UserInterface"))
(var User (java_lazy "org.allbinary.business.user.modules.User"))
(var UserRole (java_lazy "org.allbinary.business.user.role.UserRole"))
(var UserRoleData (java_lazy "org.allbinary.business.user.role.UserRoleData"))
(var UserRoleFactory (java_lazy "org.allbinary.business.user.role.UserRoleFactory"))
(var GLOBALS2 (java_lazy "org.allbinary.globals.GLOBALS2"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbSqlBean (require "org.allbinary.logic.communication.sql.AbSqlBean"))
(var SuperCrypt (java_lazy "org.allbinary.logic.control.crypt.SuperCrypt"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var UserEntityInterface (require "org.allbinary.data.tables.user.UserEntityInterface"))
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
(set UserEntity.__index UserEntity)
(set UserEntity.className "UserEntity")
(set UserEntity.javaClassName "org.allbinary.data.tables.user.UserEntity")
(setmetatable UserEntity {"__index" AbSqlBean})
(set UserEntity.java_implements " UserEntityInterface ")
(do
  (set UserEntity.java_interfaces (fn []
      [UserEntityInterface])))
(fn UserEntity._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.tableName "user")
  (set self.COMMAND_SUCCESS_FOR_USER "Command Success for user: ")
  (set self.PASSWORD_LABEL " Password: ")
  (set self.EQUALS "==")
  (set self.COMMAND_SUCCESS_BUT_LOGIN_FAILED "Command Success but login failed for user: ")
  (set self.INVALID_PASSWORD_LABEL " Password: \n\"")
  (set self.NOT_EQUAL "\"!=\"")
  (set self.END_QUOTES (. (CommonSeps.getInstance) "QUOTE")))
(fn UserEntity._jinit [self]
  (java_super_init AbSqlBean self (UserDbInitInfo.new))
  (UserEntity._init_fields self)
  (self:setTableName self.tableName)
  self)
(fn UserEntity.new [...]
  (var self (setmetatable {} UserEntity))
  (UserEntity._jinit self ...)
  self)
(fn UserEntity.insert [self values_jf]
  (var (try_ok try_error try_value) (pcall (fn []
      ((java_super AbSqlBean "insert" 1) self values_jf)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF self.commonStrings.SUCCESS self self.INSERT))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self self.INSERT e))))))
(do
  (java_overload UserEntity "insert" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))))))
(fn UserEntity.getAdministrators [self]
  (self:getUsersWithRole (. (UserRoleFactory.getInstance) "ADMINISTRATOR")))
(java_overload UserEntity "getAdministrators" 0)
(fn UserEntity.getStoreManagers [self storeFrontInterface]
  (var keysAndValues (: (StdUtil.getInstance) "createHashMap"))
  (var usersVector (BasicArrayListD.new))
  (keysAndValues:put (tostring UserRoleData.NAME) (tostring (. (UserRoleFactory.getInstance) "STOREMANAGER")))
  (keysAndValues:put UserData.PERMISSIONS (storeFrontInterface:getName))
  (var usersHashMapVector ((java_super AbSqlBean "getRows" 1) self keysAndValues))
  (var size (usersHashMapVector:size))
  (for [i 0 (- size 1)]
    (var userHashMap (usersHashMapVector:get i))
    (if (not (rawequal userHashMap nil))
      (do
        (usersVector:add (User.new userHashMap)))))
  usersVector)
(do
  (java_overload UserEntity "getStoreManagers" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "StoreFrontInterface"))))))
(fn UserEntity.getCustomers [self]
  (self:getUsersWithRole (. (UserRoleFactory.getInstance) "CUSTOMER")))
(java_overload UserEntity "getCustomers" 0)
(fn UserEntity.getUsersWithRole [self userRole]
  (var keysAndValues (: (StdUtil.getInstance) "createHashMap"))
  (var usersVector (BasicArrayListD.new))
  (keysAndValues:put (tostring UserRoleData.NAME) (tostring userRole))
  (var usersHashMapVector ((java_super AbSqlBean "getRows" 1) self keysAndValues))
  (var size (usersHashMapVector:size))
  (for [index 0 (- size 1)]
    (var userHashMap (usersHashMapVector:get index))
    (if (not (rawequal userHashMap nil))
      (do
        (usersVector:add (User.new userHashMap)))))
  usersVector)
(do
  (java_overload UserEntity "getUsersWithRole" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "UserRole"))))))
(fn UserEntity.getUsers [self storeFrontInterface]
  (var keysAndValues (: (StdUtil.getInstance) "createHashMap"))
  (var usersVector (BasicArrayListD.new))
  (keysAndValues:put (. (StoreFrontData.getInstance) "NAME") (storeFrontInterface:getName))
  (var usersHashMapVector ((java_super AbSqlBean "getRows" 1) self keysAndValues))
  (var size (usersHashMapVector:size))
  (for [index 0 (- size 1)]
    (var userHashMap (usersHashMapVector:get index))
    (if (not (rawequal userHashMap nil))
      (do
        (usersVector:add (User.new userHashMap)))))
  usersVector)
(do
  (java_overload UserEntity "getUsers" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "StoreFrontInterface"))))))
(fn UserEntity.getUser [self userName]
  (var row (: (StdUtil.getInstance) "createHashMap"))
  (row:put UserData.USERNAME userName)
  (var userHashMap ((java_super AbSqlBean "getRow" 1) self row))
  (if (not (rawequal userHashMap nil))
    (do
      (CreateUserFactory.getInstance userHashMap))
    (do
      nil)))
(do
  (java_overload UserEntity "getUser" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn UserEntity.deleteWhere [self key value]
  (var (try_ok try_error try_value) (pcall (fn []
      ((java_super AbSqlBean "deleteWhere" 2) self key value)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF self.commonStrings.SUCCESS self "deleteWhere"))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self "deleteWhere" e))))))
(do
  (java_overload UserEntity "deleteWhere" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (= (type java_a2) "string"))))))
(fn UserEntity.login [self userName password]
  (var (try_ok try_error try_value) (pcall (fn []
      (var isUserNameAndPasswordCorrect 0)
      (var result ((java_super AbSqlBean "getField" 3) self UserData.USERNAME userName UserData.PASSWORD))
      (var encryption ((java_super AbSqlBean "getField" 3) self UserData.USERNAME userName (. (EntryData.getInstance) "ENCRYPTION")))
      (if (and (not (rawequal encryption nil)) (not (rawequal (or (or (and (< encryption self.stringUtil.EMPTY_STRING) (- 1)) (and (> encryption self.stringUtil.EMPTY_STRING) 1)) 0) 0)))
        (do
          (set isUserNameAndPasswordCorrect (or (or (and (< result (: (SuperCrypt.new ((. (require "allbinary_java") "number_value") encryption "intValue")) "encrypt" password)) (- 1)) (and (> result (: (SuperCrypt.new ((. (require "allbinary_java") "number_value") encryption "intValue")) "encrypt" password)) 1)) 0))
          (if (rawequal isUserNameAndPasswordCorrect 0)
            (do
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
                (do
                  (var stringBuffer (StringMaker.new))
                  (stringBuffer:append self.COMMAND_SUCCESS_FOR_USER)
                  (stringBuffer:append userName)
                  (stringBuffer:append self.PASSWORD_LABEL)
                  (stringBuffer:append password)
                  (stringBuffer:append self.EQUALS)
                  (stringBuffer:append result)
                  (self.logUtil:putF (tostring stringBuffer) self "login")))
              (do
                (values "__jreturn" GLOBALS2.LOGINSUCCESS)))
            (do
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
                (do
                  (var stringBuffer (StringMaker.new))
                  (stringBuffer:append self.COMMAND_SUCCESS_BUT_LOGIN_FAILED)
                  (stringBuffer:append userName)
                  (stringBuffer:append self.INVALID_PASSWORD_LABEL)
                  (stringBuffer:append (: (SuperCrypt.new ((. (require "allbinary_java") "number_value") encryption "intValue")) "encrypt" password))
                  (stringBuffer:append self.NOT_EQUAL)
                  (stringBuffer:append result)
                  (stringBuffer:append self.END_QUOTES)
                  (self.logUtil:putF (tostring stringBuffer) self "login")))
              (do
                (values "__jreturn" GLOBALS2.LOGINFAILED)))))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
            (do
              (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Command Success but login failed for user: ") ((. (require "allbinary_java") "to_string") userName))) ((. (require "allbinary_java") "to_string") " because user did not exist")) self "login")))
          (do
            (values "__jreturn" GLOBALS2.LOGINFAILED)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self "login" e)))
      "Error")
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(do
  (java_overload UserEntity "login" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (= (type java_a2) "string"))))))
(fn UserEntity.update [self userName updatedValues]
  ((java_super AbSqlBean "updateWhere" 3) self UserData.USERNAME userName updatedValues)
  (values))
(do
  (java_overload UserEntity "update" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (java_is java_a2 "HashMap"))))))
(fn UserEntity.dropTables [self]
  ((java_super AbSqlBean "dropTable" 0) self))
(java_overload UserEntity "dropTables" 0)
(fn UserEntity.createTableStatement [self]
  (var entryData (EntryData.getInstance))
  (var stringBuffer (StringMaker.new))
  (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (stringBuffer:append self.sqlStrings.CREATE_TABLE) "append" self.tableName) "append" self.sqlStrings.START) "append" UserData.USERNAME) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" UserData.PREFIXNAME) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN) "append" UserData.FIRSTNAME) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN) "append" UserData.LASTNAME) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN) "append" UserData.MIDDLENAME) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN) "append" UserData.SUFFIXNAME) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN) "append" UserData.COMPANY) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN) "append" UserData.POSITIONATCOMPANY) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN) "append" UserData.MAINEMAIL) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" UserData.SECONDARYEMAIL) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN) "append" UserData.HOMEPHONE) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN) "append" UserData.CELLPHONE) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN) "append" UserData.WORKPHONE) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN) "append" UserData.OTHERCONTACT) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN) "append" UserData.ELECTRONICDEVICE) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN) "append" UserData.FAX) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN) "append" (tostring UserRoleData.NAME)) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" UserData.CONFIGURATION) "append" self.sqlTypeStrings.BLOB_NOT_NULL) "append" UserData.PERMISSIONS) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN) "append" entryData.ENCRYPTION) "append" self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) "append" UserData.SECRET) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN) "append" UserData.PASSWORD) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) "append" entryData.ENABLE) "append" self.sqlTypeStrings.MAX_CHAR_COLUMN) "append" entryData.TIMECREATED) "append" self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) "append" entryData.LASTMODIFIED) "append" self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) "append" self.sqlStrings.PRIMARY_KEY) "append" UserData.USERNAME) "append" self.sqlStrings.END)
  (tostring stringBuffer))
(java_overload UserEntity "createTableStatement" 0)
(fn UserEntity.createTable [self]
  ((java_super AbSqlBean "createTable" 1) self (self:createTableStatement)))
(java_overload UserEntity "createTable" 0)
(fn UserEntity.dropTable [self]
  ((java_super AbSqlBean "dropTable" 0) self))
(java_overload UserEntity "dropTable" 0)
UserEntity

