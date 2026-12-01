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
;; package org.allbinary.business.init
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var InitSql {})
(tset package.loaded "org.allbinary.business.init.InitSql" InitSql)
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
(var Connection (java_lazy "java.sql.Connection"))
(var DriverManager (java_lazy "java.sql.DriverManager"))
(var ResultSet (java_lazy "java.sql.ResultSet"))
(var ResultSetMetaData (java_lazy "java.sql.ResultSetMetaData"))
(var SQLException (java_lazy "java.sql.SQLException"))
(var Statement (java_lazy "java.sql.Statement"))
(var HashMap (java_lazy "java.util.HashMap"))
(var Set (java_lazy "java.util.Set"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var DatabaseConnectionInfoInterface (java_lazy "org.allbinary.business.init.db.DatabaseConnectionInfoInterface"))
(var DbConnectionInfo (java_lazy "org.allbinary.business.init.db.DbConnectionInfo"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var SqlStrings (java_lazy "org.allbinary.logic.communication.sql.SqlStrings"))
(var SqlTypeStrings (java_lazy "org.allbinary.logic.communication.sql.SqlTypeStrings"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set InitSql.__index InitSql)
(set InitSql.className "InitSql")
(set InitSql.javaClassName "org.allbinary.business.init.InitSql")
(fn InitSql._init_fields [self]
  (set self.stringUtil (StringUtil.getInstance))
  (set self.commonSeps (CommonSeps.getInstance))
  (set self.sqlTypeStrings (SqlTypeStrings.getInstance))
  (set self.sqlStrings (SqlStrings.getInstance))
  (set self.stdUtil (StdUtil.getInstance))
  (set self.INSERT "insert")
  (set self.UPDATE "update")
  (if (= self.databaseConnectionInfoInterface nil)
    (do
      (set self.databaseConnectionInfoInterface nil)))
  (if (= self.userid nil)
    (do
      (set self.userid nil)))
  (if (= self.password nil)
    (do
      (set self.password nil)))
  (if (= self.tableName nil)
    (do
      (set self.tableName nil)))
  (if (= self.conn nil)
    (do
      (set self.conn nil)))
  (if (= self.useridAndPassword nil)
    (do
      (set self.useridAndPassword false)))
  (set self.SUCCESS_SQL_STATEMENT "Success\nSQL Statement: ")
  (set self.FAILED_SQL_STATEMENT "Failed\nSQL Statement: ")
  (set self.INIT_SQL "InitSql")
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.EQUAL_QUOTE "=\"")
  (set self.METHOD_GET_ROW "getRow()")
  (set self.METHOD_UPDATE_WHERE "updateWhere()")
  (set self.ROW_VALUE_LABEL "Row Value: ")
  (set self.NO_RESULTS_IN_RESULT_SET "No Results in ResultSet")
  (set self.INSERT_END "')"))
(fn InitSql._jinit [self databaseConnectionInfoInterface]
  (InitSql._init_fields self)
  (self:setDatabaseConnectionInfoInterface databaseConnectionInfoInterface)
  self)
(fn InitSql.new [...]
  (var self (setmetatable {} InitSql))
  (InitSql._jinit self ...)
  self)
(fn InitSql.setTable [self tableName]
  (set self.tableName tableName))
(fn InitSql.setDatabaseConnectionInfoInterface [self databaseConnectionInfoInterface]
  (set self.databaseConnectionInfoInterface databaseConnectionInfoInterface))
(fn InitSql.createTable [self tableData]
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "Creating Table: ")
      (stringBuffer:append tableData)
      (PreLogUtil.put (tostring stringBuffer) self.INIT_SQL "createTable()")
      (self:executeSQLStatement tableData)
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
        (do
          (PreLogUtil.putOE self.commonStrings.EXCEPTION self.INIT_SQL "createTable()" e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn InitSql.dropTable [self]
  (var sqlStatement (.. ((. (require "allbinary_java") "to_string") self.sqlStrings.DROP_TABLE) ((. (require "allbinary_java") "to_string") self.tableName)))
  (var (try_ok try_error try_value) (pcall (fn []
      (self:executeSQLStatement sqlStatement)
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
        (do
          (PreLogUtil.putOE self.commonStrings.EXCEPTION self.INIT_SQL "dropTables()" e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn InitSql.getRow [self keysAndValues]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.sqlStrings.SELECT_ALL_FROM)
  (stringBuffer:append self.tableName)
  (stringBuffer:append self.sqlStrings.WHERE)
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_18 false)
      (var jf_pack_18 nil)
      (var result nil)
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
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") self.sqlStrings.SQL_STATEMENT_LABEL) ((. (require "allbinary_java") "to_string") sqlStatement)) self.INIT_SQL self.METHOD_GET_ROW)))
      (var rset (self:executeSQLStatement sqlStatement))
      (var resultSetMetaData (rset:getMetaData))
      (while (and (not jf_ret_18) (rset:next))
        (set result (self.stdUtil:createHashMap))
        (var columnCount (resultSetMetaData:getColumnCount))
        (for [index 1 columnCount]
          (var columnName (resultSetMetaData:getColumnName index))
          (var field (rset:getString columnName))
          (result:put columnName field))
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
          (do
            (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") self.ROW_VALUE_LABEL) ((. (require "allbinary_java") "to_string") (tostring result))) self.INIT_SQL self.METHOD_GET_ROW)))
        (do
          (set jf_ret_18 true) (set jf_pack_18 (table.pack "__jreturn" result))))
      (if jf_ret_18 (if jf_pack_18 (table.unpack jf_pack_18 1 jf_pack_18.n))
        (do
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
          (do
            (PreLogUtil.put self.NO_RESULTS_IN_RESULT_SET self.INIT_SQL self.METHOD_GET_ROW)))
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
          (PreLogUtil.putOE (.. ((. (require "allbinary_java") "to_string") self.FAILED_SQL_STATEMENT) ((. (require "allbinary_java") "to_string") stringBuffer)) self.INIT_SQL self.METHOD_GET_ROW e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn InitSql.updateWhere [self key value updatedKeyValuePairs]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.sqlStrings.UPDATE)
  (stringBuffer:append self.tableName)
  (stringBuffer:append self.sqlStrings.SET)
  (var (try_ok try_error try_value) (pcall (fn []
      (var columnArray (: (updatedKeyValuePairs:keySet) "toArray"))
      (var size (or columnArray.n (length columnArray)))
      (for [i 0 (- size 1)]
        (var columnName (tostring (. columnArray (+ i 1))))
        (stringBuffer:append self.commonSeps.SPACE)
        (stringBuffer:append columnName)
        (stringBuffer:append self.EQUAL_QUOTE)
        (var columnValue (updatedKeyValuePairs:get columnName))
        (if (rawequal columnValue nil)
          (do
            (set columnValue self.stringUtil.EMPTY_STRING)))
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
          (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") self.SUCCESS_SQL_STATEMENT) ((. (require "allbinary_java") "to_string") sqlStatement)) self.INIT_SQL self.METHOD_UPDATE_WHERE))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
        (do
          (PreLogUtil.putOE (.. ((. (require "allbinary_java") "to_string") self.FAILED_SQL_STATEMENT) ((. (require "allbinary_java") "to_string") stringBuffer)) self.INIT_SQL self.METHOD_UPDATE_WHERE e))))))
(fn InitSql.insert [self values_jf]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.sqlStrings.INSERT_INTO)
  (stringBuffer:append self.tableName)
  (stringBuffer:append self.sqlStrings.VALUES)
  (var (try_ok try_error try_value) (pcall (fn []
      (var size (values_jf:size))
      (for [i 0 (- (- size 1) 1)]
        (var value (self:getValue (values_jf:get i)))
        (stringBuffer:append value)
        (stringBuffer:append self.sqlStrings.SINGLE_QUOTE_COMMA_SEP))
      (var value (self:getValue (values_jf:get (- (values_jf:size) 1))))
      (stringBuffer:append value)
      (stringBuffer:append self.INSERT_END)
      (var sqlStatement (tostring stringBuffer))
      (self:executeSQLStatement sqlStatement)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") self.SUCCESS_SQL_STATEMENT) ((. (require "allbinary_java") "to_string") sqlStatement)) self.INIT_SQL self.INSERT))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
        (do
          (PreLogUtil.putOE (.. ((. (require "allbinary_java") "to_string") self.FAILED_SQL_STATEMENT) ((. (require "allbinary_java") "to_string") (tostring stringBuffer))) self.INIT_SQL self.INSERT e))))))
(fn InitSql.getValue [self value]
  (if (: (StringValidationUtil.getInstance) "isEmpty" value)
    (do
      self.stringUtil.EMPTY_STRING)
    (do
      value)))
(fn InitSql.executeSQLStatement [self statement]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (rawequal self.conn nil)
        (do
          (self:initialize)))
      (var stmt (self.conn:createStatement))
      (stmt:execute statement)
      (var rset (stmt:getResultSet))
      (stmt:close)
      (do
        (values "__jreturn" rset)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
        (do
          (PreLogUtil.putOE self.commonStrings.EXCEPTION self.INIT_SQL "executeSQLStatement()" e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn InitSql.createConnection [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (rawequal self.useridAndPassword true)
        (do
          (set self.conn (DriverManager.getConnection (self.databaseConnectionInfoInterface:getUrl) self.userid self.password)))
        (do
          (set self.conn (DriverManager.getConnection (self.databaseConnectionInfoInterface:getUrl))))))))
  (if (not try_ok)
    (do
      (var se try_error)
      (if (not= (type se) "table")
        (do
          (set se ((. (require "java.lang.RuntimeException") "new") (tostring se)))))
      (PreLogUtil.putOE self.commonStrings.EXCEPTION self.INIT_SQL "createConnection()" se)
      (error se 0))))
(fn InitSql.initialize [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var (try_ok try_error try_value) (pcall (fn []
      (var jdbcDriver (self.databaseConnectionInfoInterface:getJdbcDriver))
      (PreLogUtil.put (tostring (: (: (: (: (StringMaker.new) "append" "Loading DbConnnectionInfo: ") "append" (or (. (getmetatable self.databaseConnectionInfoInterface) "javaClassName") (. (getmetatable self.databaseConnectionInfoInterface) "className"))) "append" " Driver: ") "append" jdbcDriver)) self.INIT_SQL "initialize()")
      (: (require jdbcDriver) "newInstance")
      (values))))
      (if (not try_ok)
        (do
          (var e try_error)
          (if (not= (type e) "table")
            (do
              (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
            (do
              (PreLogUtil.putOE (.. ((. (require "allbinary_java") "to_string") "LoadDriver Failed: ") ((. (require "allbinary_java") "to_string") (self.databaseConnectionInfoInterface:getJdbcDriver))) self.INIT_SQL "initialize()" e)))
          (error e 0)))
      (if (and (rawequal self.userid nil) (rawequal self.password nil))
        (do
          (set self.useridAndPassword true)))
      (self:createConnection)
      (values))))
  (if (not try_ok)
    (do
      (var se try_error)
      (if (not= (type se) "table")
        (do
          (set se ((. (require "java.lang.RuntimeException") "new") (tostring se)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
        (do
          (PreLogUtil.putOE self.commonStrings.EXCEPTION self.INIT_SQL "initialize()" se)))
      (error se 0))))
(fn InitSql.getDatabaseConnectionInfoInterface [self]
  self.databaseConnectionInfoInterface)
InitSql

