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
;; package org.allbinary.logic.communication.sql
(var AbSqlTable {})
(tset package.loaded "org.allbinary.logic.communication.sql.AbSqlTable" AbSqlTable)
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
(var DbConnectionInfo (java_lazy "org.allbinary.business.init.db.DbConnectionInfo"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var AbSqlBasic (require "org.allbinary.logic.communication.sql.AbSqlBasic"))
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
(set AbSqlTable.__index AbSqlTable)
(set AbSqlTable.className "AbSqlTable")
(set AbSqlTable.javaClassName "org.allbinary.logic.communication.sql.AbSqlTable")
(setmetatable AbSqlTable {"__index" AbSqlBasic})
(fn AbSqlTable._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.tableName nil)
    (do
      (set self.tableName nil)))
  (set self.METHOD_CREATED_TABLE "createTable()")
  (set self.METHOD_DROP_TABLE "dropTable()")
  (set self.TABLE_CREATION_SUCCESS "Table Creation Successful: ")
  (set self.DROPPED_SUCCESS " Dropped Successfully"))
(fn AbSqlTable._jinit [self databaseConnectionInfoInterface]
  (java_super_init AbSqlBasic self databaseConnectionInfoInterface)
  (AbSqlTable._init_fields self)
  self)
(fn AbSqlTable.new [...]
  (var self (setmetatable {} AbSqlTable))
  (AbSqlTable._jinit self ...)
  self)
(fn AbSqlTable.setTableName [self tableName]
  (set self.tableName tableName))
(do
  (java_overload AbSqlTable "setTableName" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn AbSqlTable.getTableName [self]
  self.tableName)
(java_overload AbSqlTable "getTableName" 0)
(fn AbSqlTable.createTable [self data]
  (var (try_ok try_error try_value) (pcall (fn []
      (self:executeSQLStatement data)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") self.TABLE_CREATION_SUCCESS) ((. (require "allbinary_java") "to_string") self.tableName))) ((. (require "allbinary_java") "to_string") " with statement: "))) ((. (require "allbinary_java") "to_string") data)) self self.METHOD_CREATED_TABLE)))
      (do
        (values "__jreturn" (.. ((. (require "allbinary_java") "to_string") self.tableName) ((. (require "allbinary_java") "to_string") self.sqlStrings.CREATE_RETURN)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
        (do
          (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Table Creation Failed: ") ((. (require "allbinary_java") "to_string") self.tableName))) ((. (require "allbinary_java") "to_string") " with statement: "))) ((. (require "allbinary_java") "to_string") data)) self self.METHOD_CREATED_TABLE e)))
      (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Failed to Create ") ((. (require "allbinary_java") "to_string") self.tableName))) ((. (require "allbinary_java") "to_string") " table.")))
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(do
  (java_overload AbSqlTable "createTable" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn AbSqlTable.dropTable [self]
  (var sqlStatement (.. ((. (require "allbinary_java") "to_string") self.sqlStrings.DROP_TABLE) ((. (require "allbinary_java") "to_string") self.tableName)))
  (var (try_ok try_error try_value) (pcall (fn []
      (self:executeSQLStatement sqlStatement)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.SUCCESS_SQL_STATEMENT) ((. (require "allbinary_java") "to_string") sqlStatement)) self self.METHOD_DROP_TABLE)))
      (do
        (values "__jreturn" (.. ((. (require "allbinary_java") "to_string") self.tableName) ((. (require "allbinary_java") "to_string") self.DROPPED_SUCCESS)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
        (do
          (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") self.FAILED_SQL_STATEMENT) ((. (require "allbinary_java") "to_string") sqlStatement)) self self.METHOD_DROP_TABLE e)))
      (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Failed to Drop ") ((. (require "allbinary_java") "to_string") self.tableName))) ((. (require "allbinary_java") "to_string") " table.")))
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload AbSqlTable "dropTable" 0)
AbSqlTable

