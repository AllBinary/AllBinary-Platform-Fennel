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
(var AbSqlColumn {})
(tset package.loaded "org.allbinary.logic.communication.sql.AbSqlColumn" AbSqlColumn)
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
(var ResultSet (java_lazy "java.sql.ResultSet"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var DbConnectionInfo (java_lazy "org.allbinary.business.init.db.DbConnectionInfo"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var AbSqlTable (require "org.allbinary.logic.communication.sql.AbSqlTable"))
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
(set AbSqlColumn.__index AbSqlColumn)
(set AbSqlColumn.className "AbSqlColumn")
(set AbSqlColumn.javaClassName "org.allbinary.logic.communication.sql.AbSqlColumn")
(setmetatable AbSqlColumn {"__index" AbSqlTable})
(fn AbSqlColumn._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.LARGEST_INT_VALUE_IN_COLUMN "\nLargest Int Value in column: ")
  (set self.METHOD_GET_LARGETS_INTEGER_IN_COLUMN "getLargestIntegerInColumn")
  (set self.METHOD_GET_COLUMN "getColumn")
  (set self.METHOD_GET_COLUMN_WHERE "getColumnWhere")
  (set self.INVALID_RESULT "-1"))
(fn AbSqlColumn._jinit [self databaseConnectionInfoInterface]
  (java_super_init AbSqlTable self databaseConnectionInfoInterface)
  (AbSqlColumn._init_fields self)
  self)
(fn AbSqlColumn.new [...]
  (var self (setmetatable {} AbSqlColumn))
  (AbSqlColumn._jinit self ...)
  self)
(fn AbSqlColumn.getLargestIntegerInColumnWhere [self columnName key value]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.sqlStrings.SELECT)
  (stringBuffer:append columnName)
  (stringBuffer:append self.sqlStrings.FROM)
  (stringBuffer:append (self:getTableName))
  (stringBuffer:append self.sqlStrings.WHERE)
  (stringBuffer:append key)
  (stringBuffer:append self.sqlStrings.EQUAL_QUOTE)
  (stringBuffer:append value)
  (stringBuffer:append self.sqlStrings.CLOSE_QUOTE)
  (var sqlStatement (tostring stringBuffer))
  (var (try_ok try_error try_value) (pcall (fn []
      (var largest 0)
      (var rset (self:executeSQLStatement sqlStatement))
      (while (rset:next)
        (var intValue (rset:getInt columnName))
        (if (> intValue largest)
          (do
            (set largest intValue))))
      (var largestAsString (tostring largest))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (stringBuffer:delete 0 (: stringBuffer "length"))
          (stringBuffer:append self.sqlStrings.SQL_STATEMENT_LABEL)
          (stringBuffer:append sqlStatement)
          (stringBuffer:append self.LARGEST_INT_VALUE_IN_COLUMN)
          (stringBuffer:append largestAsString)
          (self.logUtil:putF (tostring stringBuffer) self self.METHOD_GET_LARGETS_INTEGER_IN_COLUMN)))
      (do
        (values "__jreturn" largestAsString)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
        (do
          (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") self.FAILED_SQL_STATEMENT) ((. (require "allbinary_java") "to_string") sqlStatement)) self self.METHOD_GET_LARGETS_INTEGER_IN_COLUMN e)))
      self.INVALID_RESULT)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(do
  (java_overload AbSqlColumn "getLargestIntegerInColumnWhere" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (or (= java_a3 nil) (= (type java_a3) "string"))))))
(fn AbSqlColumn.getColumn [self columnName]
  (var column (BasicArrayListD.new))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.sqlStrings.SELECT)
  (stringBuffer:append columnName)
  (stringBuffer:append self.sqlStrings.FROM)
  (stringBuffer:append (self:getTableName))
  (var sqlStatement (tostring stringBuffer))
  (var (try_ok try_error try_value) (pcall (fn []
      (var rset (self:executeSQLStatement sqlStatement))
      (while (rset:next)
        (var field (tostring (rset:getObject columnName)))
        (column:add field))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (stringBuffer:delete 0 (: stringBuffer "length"))
          (stringBuffer:append self.sqlStrings.SQL_STATEMENT_LABEL)
          (stringBuffer:append sqlStatement)
          (stringBuffer:append self.sqlStrings.COLUMN_VALUE)
          (stringBuffer:append (tostring column))
          (self.logUtil:putF (tostring stringBuffer) self self.METHOD_GET_COLUMN)))
      (do
        (values "__jreturn" column)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
        (do
          (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") self.FAILED_SQL_STATEMENT) ((. (require "allbinary_java") "to_string") sqlStatement)) self self.METHOD_GET_COLUMN e)))
      column)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(do
  (java_overload AbSqlColumn "getColumn" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn AbSqlColumn.getColumnWhere [self columnName key value]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.sqlStrings.SELECT)
  (stringBuffer:append columnName)
  (stringBuffer:append self.sqlStrings.FROM)
  (stringBuffer:append (self:getTableName))
  (stringBuffer:append self.sqlStrings.WHERE)
  (stringBuffer:append key)
  (stringBuffer:append self.sqlStrings.EQUAL_QUOTE)
  (stringBuffer:append value)
  (stringBuffer:append self.sqlStrings.CLOSE_QUOTE)
  (var sqlStatement (tostring stringBuffer))
  (var column (BasicArrayListD.new))
  (var rset nil)
  (var field nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (set rset (self:executeSQLStatement sqlStatement))
      (while (rset:next)
        (set field (tostring (rset:getObject columnName)))
        (column:add field))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (stringBuffer:delete 0 (: stringBuffer "length"))
          (stringBuffer:append self.sqlStrings.SQL_STATEMENT_LABEL)
          (stringBuffer:append sqlStatement)
          (stringBuffer:append self.sqlStrings.COLUMN_VALUE)
          (stringBuffer:append (tostring column))
          (self.logUtil:putF (tostring stringBuffer) self self.METHOD_GET_COLUMN_WHERE)))
      (do
        (values "__jreturn" column)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
        (do
          (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") self.FAILED_SQL_STATEMENT) ((. (require "allbinary_java") "to_string") sqlStatement)) self self.METHOD_GET_COLUMN_WHERE e)))
      column)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(do
  (java_overload AbSqlColumn "getColumnWhere" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (or (= java_a3 nil) (= (type java_a3) "string"))))))
AbSqlColumn

