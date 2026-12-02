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
(var AbSqlRow {})
(tset package.loaded "org.allbinary.logic.communication.sql.AbSqlRow" AbSqlRow)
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
(var ResultSetMetaData (java_lazy "java.sql.ResultSetMetaData"))
(var HashMap (java_lazy "java.util.HashMap"))
(var Set (java_lazy "java.util.Set"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var DbConnectionInfo (java_lazy "org.allbinary.business.init.db.DbConnectionInfo"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var Replace (java_lazy "org.allbinary.logic.string.regex.replace.Replace"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var AbSqlColumn (require "org.allbinary.logic.communication.sql.AbSqlColumn"))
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
(set AbSqlRow.__index AbSqlRow)
(set AbSqlRow.className "AbSqlRow")
(set AbSqlRow.javaClassName "org.allbinary.logic.communication.sql.AbSqlRow")
(setmetatable AbSqlRow {"__index" AbSqlColumn})
(fn AbSqlRow._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.EQUAL_QUOTE "=\"")
  (set self.ESCAPE_QUOTES "\\\"")
  (set self.GET_ROW "Row Value: ")
  (set self.METHOD_GET_ROW "getRow()")
  (set self.METHOD_GET_ROWS "getRows()")
  (set self.METHOD_GET_ALL_ROWS "getAllRows()")
  (set self.METHOD_UPDATE_WHERE "updateWhere()")
  (set self.METHOD_GET_ROWS_WHERE_BETWEEN "getRowsWhereBetween()")
  (set self.METHOD_DELETE_WHERE "deleteWhere()")
  (set self.ROW_VALUE_LABEL "Row Value: ")
  (set self.ROW_VALUES_LABEL "Row Values: ")
  (set self.NO_RESULTS_IN_RESULT_SET "No Results in ResultSet")
  (set self.COLUMN_NAME_LABEL "columnName: ")
  (set self.INSERT_END "')"))
(fn AbSqlRow._jinit [self databaseConnectionInfoInterface]
  (java_super_init AbSqlColumn self databaseConnectionInfoInterface)
  (AbSqlRow._init_fields self)
  self)
(fn AbSqlRow.new [...]
  (var self (setmetatable {} AbSqlRow))
  (AbSqlRow._jinit self ...)
  self)
(fn AbSqlRow.getValue [self value]
  (if (: (StringValidationUtil.getInstance) "isEmpty" value)
    (do
      self.stringUtil.EMPTY_STRING)
    (do
      value)))
(do
  (java_overload AbSqlRow "getValue" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn AbSqlRow.updateWhere_j3 [self key value updatedKeyValuePairs]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.sqlStrings.UPDATE)
  (stringBuffer:append (self:getTableName))
  (stringBuffer:append self.sqlStrings.SET)
  (var (try_ok try_error try_value) (pcall (fn []
      (var keyArray (: (updatedKeyValuePairs:keySet) "toArray"))
      (var size (or keyArray.n (length keyArray)))
      (for [i 0 (- size 1)]
        (var columnName (tostring (. keyArray (+ i 1))))
        (stringBuffer:append self.commonSeps.SPACE)
        (stringBuffer:append columnName)
        (stringBuffer:append self.EQUAL_QUOTE)
        (var columnValue (updatedKeyValuePairs:get columnName))
        (if (rawequal columnValue nil)
          (do
            (set columnValue self.stringUtil.EMPTY_STRING))
          (do
            (set columnValue (: (Replace.new self.sqlStrings.CLOSE_QUOTE self.ESCAPE_QUOTES) "all" columnValue))))
        (stringBuffer:append (self:getValue columnValue))
        (stringBuffer:append self.sqlStrings.CLOSE_QUOTE)
        (if (< i (- size 1))
          (do
            (stringBuffer:append self.commonSeps.COMMA))))
      (stringBuffer:append self.sqlStrings.WHERE)
      (stringBuffer:append key)
      (stringBuffer:append self.sqlStrings.EQUAL_QUOTE)
      (stringBuffer:append (self:getValue value))
      (stringBuffer:append self.sqlStrings.CLOSE_QUOTE)
      (var sqlStatement (tostring stringBuffer))
      (self:executeSQLStatement sqlStatement)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.SUCCESS_SQL_STATEMENT) ((. (require "allbinary_java") "to_string") sqlStatement)) self self.METHOD_UPDATE_WHERE))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
        (do
          (self.logUtil:put (+ self.FAILED_SQL_STATEMENT stringBuffer) self self.METHOD_UPDATE_WHERE e))))))
(fn AbSqlRow.updateWhere_j2 [self whereKeyValuePairs updatedKeyValuePairs]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.sqlStrings.UPDATE)
  (stringBuffer:append (self:getTableName))
  (stringBuffer:append self.sqlStrings.SET)
  (var (try_ok try_error try_value) (pcall (fn []
      (var keyArray (: (updatedKeyValuePairs:keySet) "toArray"))
      (var size (or keyArray.n (length keyArray)))
      (for [i 0 (- size 1)]
        (var columnName (tostring (. keyArray (+ i 1))))
        (stringBuffer:append self.commonSeps.SPACE)
        (stringBuffer:append columnName)
        (stringBuffer:append self.EQUAL_QUOTE)
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
          (do
            (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.COLUMN_NAME_LABEL) ((. (require "allbinary_java") "to_string") columnName)) self self.METHOD_UPDATE_WHERE)))
        (var columnValue (updatedKeyValuePairs:get columnName))
        (if (rawequal columnValue nil)
          (do
            (set columnValue self.stringUtil.EMPTY_STRING))
          (do
            (set columnValue (: (Replace.new self.sqlStrings.CLOSE_QUOTE self.ESCAPE_QUOTES) "all" columnValue))))
        (stringBuffer:append (self:getValue columnValue))
        (stringBuffer:append self.sqlStrings.CLOSE_QUOTE)
        (if (< i (- size 1))
          (do
            (stringBuffer:append self.commonSeps.COMMA))))
      (stringBuffer:append self.sqlStrings.WHERE)
      (var set_jf (whereKeyValuePairs:keySet))
      (var keyArray2 (set_jf:toArray))
      (var size2 (or keyArray2.n (length keyArray2)))
      (for [i 0 (- size2 1)]
        (var key (. keyArray2 (+ i 1)))
        (var value (whereKeyValuePairs:get key))
        (do
          (stringBuffer:append key)
          (stringBuffer:append self.sqlStrings.EQUAL_QUOTE)
          (stringBuffer:append (self:getValue value))
          (stringBuffer:append self.sqlStrings.CLOSE_QUOTE)
          (if (< i (- size2 1))
            (do
              (stringBuffer:append self.sqlStrings.AND)))))
      (var sqlStatement (tostring stringBuffer))
      (self:executeSQLStatement sqlStatement)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.SUCCESS_SQL_STATEMENT) ((. (require "allbinary_java") "to_string") sqlStatement)) self self.METHOD_UPDATE_WHERE))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
        (do
          (self.logUtil:put (+ self.FAILED_SQL_STATEMENT stringBuffer) self self.METHOD_UPDATE_WHERE e)))
      (error e 0))))
(fn AbSqlRow.updateWhere [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:updateWhere_j3 ...))
    (do
      (if (= count 2)
        (do
          (self:updateWhere_j2 ...))
        (do
          (var parent (. (getmetatable AbSqlRow) "__index"))
          (if parent.updateWhere
            (do
              (parent.updateWhere self ...))
            (do
              (error (.. "No method updateWhere takes " (.. count " arguments")))
              (values))))))))
(set AbSqlRow.updateWhere__jdispatcher AbSqlRow.updateWhere)
(fn AbSqlRow.deleteWhere_j2 [self key value]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.sqlStrings.DELETE)
  (stringBuffer:append self.sqlStrings.FROM)
  (stringBuffer:append (self:getTableName))
  (stringBuffer:append self.sqlStrings.WHERE)
  (stringBuffer:append key)
  (stringBuffer:append self.sqlStrings.EQUAL_QUOTE)
  (stringBuffer:append value)
  (stringBuffer:append self.sqlStrings.CLOSE_QUOTE)
  (var (try_ok try_error try_value) (pcall (fn []
      (var sqlStatement (tostring stringBuffer))
      (self:executeSQLStatement sqlStatement)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.SUCCESS_SQL_STATEMENT) ((. (require "allbinary_java") "to_string") sqlStatement)) self self.METHOD_DELETE_WHERE))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
        (do
          (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") self.FAILED_SQL_STATEMENT) ((. (require "allbinary_java") "to_string") (tostring stringBuffer))) self self.METHOD_DELETE_WHERE e))))))
(fn AbSqlRow.deleteWhere_j1 [self keysAndValues]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.sqlStrings.DELETE)
  (stringBuffer:append self.sqlStrings.FROM)
  (stringBuffer:append (self:getTableName))
  (stringBuffer:append self.sqlStrings.WHERE)
  (var (try_ok try_error try_value) (pcall (fn []
      (var set_jf (keysAndValues:keySet))
      (var keyArray (set_jf:toArray))
      (var size (or keyArray.n (length keyArray)))
      (for [i 0 (- size 1)]
        (var key (. keyArray (+ i 1)))
        (var value (tostring (keysAndValues:get key)))
        (stringBuffer:append key)
        (stringBuffer:append self.sqlStrings.EQUAL_QUOTE)
        (stringBuffer:append (self:getValue value))
        (stringBuffer:append self.sqlStrings.CLOSE_QUOTE)
        (if (< i (- size 1))
          (do
            (stringBuffer:append self.sqlStrings.AND))))
      (var sqlStatement (tostring stringBuffer))
      (self:executeSQLStatement sqlStatement)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.SUCCESS_SQL_STATEMENT) ((. (require "allbinary_java") "to_string") sqlStatement)) self self.METHOD_DELETE_WHERE))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
        (do
          (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") self.FAILED_SQL_STATEMENT) ((. (require "allbinary_java") "to_string") (tostring stringBuffer))) self self.METHOD_DELETE_WHERE e))))))
(fn AbSqlRow.deleteWhere [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:deleteWhere_j2 ...))
    (do
      (if (= count 1)
        (do
          (self:deleteWhere_j1 ...))
        (do
          (var parent (. (getmetatable AbSqlRow) "__index"))
          (if parent.deleteWhere
            (do
              (parent.deleteWhere self ...))
            (do
              (error (.. "No method deleteWhere takes " (.. count " arguments")))
              (values))))))))
(set AbSqlRow.deleteWhere__jdispatcher AbSqlRow.deleteWhere)
(fn AbSqlRow.insert [self values_jf]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.sqlStrings.INSERT_INTO)
  (stringBuffer:append (self:getTableName))
  (stringBuffer:append self.sqlStrings.VALUES)
  (var (try_ok try_error try_value) (pcall (fn []
      (for [i 0 (- (- (values_jf:size) 1) 1)]
        (var value (self:getValue (values_jf:get i)))
        (set value (: (Replace.new self.sqlStrings.ESCAPE self.sqlStrings.DOUBLE_ESCAPE) "all" value))
        (stringBuffer:append value)
        (stringBuffer:append self.sqlStrings.SINGLE_QUOTE_COMMA_SEP))
      (var value (self:getValue (values_jf:get (- (values_jf:size) 1))))
      (set value (: (Replace.new self.sqlStrings.ESCAPE self.sqlStrings.DOUBLE_ESCAPE) "all" value))
      (stringBuffer:append value)
      (stringBuffer:append self.INSERT_END)
      (var sqlStatement (tostring stringBuffer))
      (self:executeSQLStatement sqlStatement)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.SUCCESS_SQL_STATEMENT) ((. (require "allbinary_java") "to_string") sqlStatement)) self self.INSERT))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
        (do
          (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") self.FAILED_SQL_STATEMENT) ((. (require "allbinary_java") "to_string") (tostring stringBuffer))) self self.INSERT e))))))
(do
  (java_overload AbSqlRow "insert" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))))))
(fn AbSqlRow.getRow [self keysAndValues]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.sqlStrings.SELECT_ALL_FROM)
  (stringBuffer:append (self:getTableName))
  (stringBuffer:append self.sqlStrings.WHERE)
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_45 false)
      (var jf_pack_45 nil)
      (var result nil)
      (var set_jf (keysAndValues:keySet))
      (var keyArray (set_jf:toArray))
      (var size (or keyArray.n (length keyArray)))
      (for [index 0 (- size 1)]
        (var key (. keyArray (+ index 1)))
        (var value (tostring (keysAndValues:get key)))
        (stringBuffer:append key)
        (stringBuffer:append self.sqlStrings.EQUAL_QUOTE)
        (stringBuffer:append (self:getValue value))
        (stringBuffer:append self.sqlStrings.CLOSE_QUOTE)
        (if (< index (- size 1))
          (do
            (stringBuffer:append self.sqlStrings.AND))))
      (var sqlStatement (tostring stringBuffer))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.sqlStrings.SQL_STATEMENT_LABEL) ((. (require "allbinary_java") "to_string") sqlStatement)) self self.METHOD_GET_ROW)))
      (var rset (self:executeSQLStatement sqlStatement))
      (var resultSetMetaData (rset:getMetaData))
      (while (and (not jf_ret_45) (rset:next))
        (set result (self.stdUtil:createHashMap))
        (var columnCount (resultSetMetaData:getColumnCount))
        (for [index 1 columnCount]
          (var columnName (resultSetMetaData:getColumnName index))
          (var field (rset:getString columnName))
          (result:put columnName field))
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
          (do
            (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.ROW_VALUE_LABEL) ((. (require "allbinary_java") "to_string") (tostring result))) self self.METHOD_GET_ROW)))
        (do
          (set jf_ret_45 true) (set jf_pack_45 (table.pack "__jreturn" result))))
      (if jf_ret_45 (if jf_pack_45 (table.unpack jf_pack_45 1 jf_pack_45.n))
        (do
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
          (do
            (self.logUtil:putF self.NO_RESULTS_IN_RESULT_SET self self.METHOD_GET_ROW)))
        (do
          (values "__jreturn" nil)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
        (do
          (self.logUtil:put (+ self.FAILED_SQL_STATEMENT stringBuffer) self self.METHOD_GET_ROW e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(do
  (java_overload AbSqlRow "getRow" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HashMap"))))))
(fn AbSqlRow.getRows_j1 [self keysAndValues]
  (self:getRows keysAndValues (. (StringUtil.getInstance) "EMPTY_STRING")))
(fn AbSqlRow.getRows_j2 [self keysAndValues more]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.sqlStrings.SELECT_ALL_FROM)
  (stringBuffer:append (self:getTableName))
  (stringBuffer:append self.sqlStrings.WHERE)
  (var (try_ok try_error try_value) (pcall (fn []
      (var rows (BasicArrayListD.new))
      (var set_jf (keysAndValues:keySet))
      (var keyArray (set_jf:toArray))
      (var size (or keyArray.n (length keyArray)))
      (for [index 0 (- size 1)]
        (var key (. keyArray (+ index 1)))
        (var value (tostring (keysAndValues:get key)))
        (stringBuffer:append key)
        (stringBuffer:append self.sqlStrings.EQUAL_QUOTE)
        (stringBuffer:append (self:getValue value))
        (stringBuffer:append self.sqlStrings.CLOSE_QUOTE)
        (if (< index (- size 1))
          (do
            (stringBuffer:append self.sqlStrings.AND))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF (+ self.sqlStrings.SQL_STATEMENT_LABEL stringBuffer) self self.METHOD_GET_ROWS)))
      (stringBuffer:append more)
      (var sqlStatement (tostring stringBuffer))
      (var rset (self:executeSQLStatement sqlStatement))
      (var resultSetMetaData (rset:getMetaData))
      (while (rset:next)
        (var result (self.stdUtil:createHashMap))
        (var columnCount (resultSetMetaData:getColumnCount))
        (for [index 1 columnCount]
          (var columnName (resultSetMetaData:getColumnName index))
          (var field (rset:getString columnName))
          (result:put columnName field))
        (var resultAsString (tostring result))
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
          (do
            (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.GET_ROW) ((. (require "allbinary_java") "to_string") resultAsString)) self self.METHOD_GET_ROWS)))
        (rows:add result))
      (do
        (values "__jreturn" rows)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
        (do
          (self.logUtil:put (+ self.FAILED_SQL_STATEMENT stringBuffer) self self.METHOD_GET_ROWS e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn AbSqlRow.getRows [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:getRows_j1 ...))
    (do
      (if (= count 2)
        (do
          (self:getRows_j2 ...))
        (do
          (var parent (. (getmetatable AbSqlRow) "__index"))
          (if parent.getRows
            (do
              (parent.getRows self ...))
            (do
              (error (.. "No method getRows takes " (.. count " arguments")))
              (values))))))))
(set AbSqlRow.getRows__jdispatcher AbSqlRow.getRows)
(fn AbSqlRow.getAllRows [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.sqlStrings.SELECT_ALL_FROM)
  (stringBuffer:append (self:getTableName))
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF (+ self.sqlStrings.SQL_STATEMENT_LABEL stringBuffer) self self.METHOD_GET_ALL_ROWS)))
      (var rows (BasicArrayListD.new))
      (var sqlStatement (tostring stringBuffer))
      (var rset (self:executeSQLStatement sqlStatement))
      (var resultSetMetaData (rset:getMetaData))
      (while (rset:next)
        (var result (self.stdUtil:createHashMap))
        (var columnCount (resultSetMetaData:getColumnCount))
        (for [index 1 columnCount]
          (var columnName (resultSetMetaData:getColumnName index))
          (var field (rset:getString columnName))
          (result:put columnName field))
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
          (do
            (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.ROW_VALUES_LABEL) ((. (require "allbinary_java") "to_string") (tostring result))) self self.METHOD_GET_ALL_ROWS)))
        (rows:add result))
      (do
        (values "__jreturn" rows)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
        (do
          (self.logUtil:put (+ self.FAILED_SQL_STATEMENT stringBuffer) self self.METHOD_GET_ALL_ROWS e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload AbSqlRow "getAllRows" 0)
(fn AbSqlRow.getRowsWhereBetween_j4 [self whereKeyValuePairs betweenColumn smallest largest]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.sqlStrings.SELECT_ALL_FROM)
  (stringBuffer:append (self:getTableName))
  (var (try_ok try_error try_value) (pcall (fn []
      (var rows (BasicArrayListD.new))
      (stringBuffer:append self.sqlStrings.WHERE)
      (var set_jf (whereKeyValuePairs:keySet))
      (var key nil)
      (var value nil)
      (var keyArray (set_jf:toArray))
      (var size (or keyArray.n (length keyArray)))
      (for [index 0 (- size 1)]
        (set key (. keyArray (+ index 1)))
        (set value (whereKeyValuePairs:get key))
        (stringBuffer:append key)
        (stringBuffer:append self.sqlStrings.EQUAL_QUOTE)
        (stringBuffer:append (self:getValue value))
        (stringBuffer:append self.sqlStrings.CLOSE_QUOTE)
        (stringBuffer:append self.sqlStrings.AND))
      (stringBuffer:append betweenColumn)
      (stringBuffer:append self.sqlStrings.MORE_THAN_QUOTE)
      (stringBuffer:append smallest)
      (stringBuffer:append self.sqlStrings.CLOSE_QUOTE)
      (stringBuffer:append self.sqlStrings.AND)
      (stringBuffer:append betweenColumn)
      (stringBuffer:append self.sqlStrings.LESS_THAN_QUOTE)
      (stringBuffer:append largest)
      (stringBuffer:append self.sqlStrings.CLOSE_QUOTE)
      (var sqlStatement (tostring stringBuffer))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.sqlStrings.SQL_STATEMENT_LABEL) ((. (require "allbinary_java") "to_string") sqlStatement)) self self.METHOD_GET_ROWS_WHERE_BETWEEN)))
      (var rset (self:executeSQLStatement sqlStatement))
      (var resultSetMetaData (rset:getMetaData))
      (var result nil)
      (var columnNames nil)
      (var columnCount 0)
      (var columnName nil)
      (var field nil)
      (while (rset:next)
        (set result (self.stdUtil:createHashMap))
        (set columnNames (BasicArrayListD.new))
        (set columnCount (resultSetMetaData:getColumnCount))
        (for [index 1 columnCount]
          (set columnName (resultSetMetaData:getColumnName index))
          (set field (rset:getString columnName))
          (result:put columnName field))
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
          (do
            (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.ROW_VALUE_LABEL) ((. (require "allbinary_java") "to_string") (tostring result))) self self.METHOD_GET_ROWS_WHERE_BETWEEN)))
        (rows:add result))
      (do
        (values "__jreturn" rows)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
        (do
          (self.logUtil:put (+ self.FAILED_SQL_STATEMENT stringBuffer) self self.METHOD_GET_ROWS_WHERE_BETWEEN e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn AbSqlRow.getRowsWhereBetween_j3 [self betweenColumn smallest largest]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.sqlStrings.SELECT_ALL_FROM)
  (stringBuffer:append (self:getTableName))
  (var (try_ok try_error try_value) (pcall (fn []
      (var rows (BasicArrayListD.new))
      (stringBuffer:append self.sqlStrings.WHERE)
      (stringBuffer:append betweenColumn)
      (stringBuffer:append self.sqlStrings.MORE_THAN_QUOTE)
      (stringBuffer:append smallest)
      (stringBuffer:append self.sqlStrings.CLOSE_QUOTE)
      (stringBuffer:append self.sqlStrings.AND)
      (stringBuffer:append betweenColumn)
      (stringBuffer:append self.sqlStrings.LESS_THAN_QUOTE)
      (stringBuffer:append largest)
      (stringBuffer:append self.sqlStrings.CLOSE_QUOTE)
      (var sqlStatement (tostring stringBuffer))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.sqlStrings.SQL_STATEMENT_LABEL) ((. (require "allbinary_java") "to_string") sqlStatement)) self self.METHOD_GET_ROWS_WHERE_BETWEEN)))
      (var rset (self:executeSQLStatement sqlStatement))
      (var resultSetMetaData (rset:getMetaData))
      (var columnName nil)
      (var field nil)
      (var result nil)
      (var columnNames nil)
      (var columnCount 0)
      (while (rset:next)
        (set result (self.stdUtil:createHashMap))
        (set columnNames (BasicArrayListD.new))
        (set columnCount (resultSetMetaData:getColumnCount))
        (for [index 1 columnCount]
          (set columnName (resultSetMetaData:getColumnName index))
          (set field (rset:getString columnName))
          (result:put columnName field))
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
          (do
            (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.ROW_VALUE_LABEL) ((. (require "allbinary_java") "to_string") (tostring result))) self self.METHOD_GET_ROWS_WHERE_BETWEEN)))
        (rows:add result))
      (do
        (values "__jreturn" rows)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
        (do
          (self.logUtil:put (+ self.FAILED_SQL_STATEMENT stringBuffer) self self.METHOD_GET_ROWS_WHERE_BETWEEN e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn AbSqlRow.getRowsWhereBetween [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:getRowsWhereBetween_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:getRowsWhereBetween_j3 ...))
        (do
          (var parent (. (getmetatable AbSqlRow) "__index"))
          (if parent.getRowsWhereBetween
            (do
              (parent.getRowsWhereBetween self ...))
            (do
              (error (.. "No method getRowsWhereBetween takes " (.. count " arguments")))
              (values))))))))
(set AbSqlRow.getRowsWhereBetween__jdispatcher AbSqlRow.getRowsWhereBetween)
AbSqlRow

