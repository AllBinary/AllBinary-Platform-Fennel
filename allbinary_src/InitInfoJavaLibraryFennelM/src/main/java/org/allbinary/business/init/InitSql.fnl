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
(var InitSql {})
(tset package.loaded "org.allbinary.business.init.InitSql" InitSql)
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
(set InitSql.__index InitSql)
(set InitSql.className "InitSql")
(set InitSql.javaClassName "org.allbinary.business.init.InitSql")
(fn InitSql._init_fields [self]
  (set self.lockObject_pInitSql {})
  (set self.stringUtil (StringUtil.getInstance))
  (set self.commonSeps (CommonSeps.getInstance))
  (set self.sqlTypeStrings (SqlTypeStrings.getInstance))
  (set self.sqlStrings (SqlStrings.getInstance))
  (set self.stdUtil (StdUtil.getInstance))
  (set self.INSERT "insert")
  (set self.UPDATE "update")
  (if (= self.databaseConnectionInfoInterface_pInitSql nil)
    (do
      (set self.databaseConnectionInfoInterface_pInitSql nil)))
  (if (= self.userid_pInitSql nil)
    (do
      (set self.userid_pInitSql nil)))
  (if (= self.password_pInitSql nil)
    (do
      (set self.password_pInitSql nil)))
  (if (= self.tableName_pInitSql nil)
    (do
      (set self.tableName_pInitSql nil)))
  (if (= self.conn_pInitSql nil)
    (do
      (set self.conn_pInitSql nil)))
  (if (= self.useridAndPassword_pInitSql nil)
    (do
      (set self.useridAndPassword_pInitSql false)))
  (set self.SUCCESS_SQL_STATEMENT "Success\nSQL Statement: ")
  (set self.FAILED_SQL_STATEMENT "Failed\nSQL Statement: ")
  (set self.INIT_SQL_pInitSql "InitSql")
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.EQUAL_QUOTE_pInitSql "=\"")
  (set self.METHOD_GET_ROW_pInitSql "getRow()")
  (set self.METHOD_UPDATE_WHERE_pInitSql "updateWhere()")
  (set self.ROW_VALUE_LABEL_pInitSql "Row Value: ")
  (set self.NO_RESULTS_IN_RESULT_SET_pInitSql "No Results in ResultSet")
  (set self.INSERT_END_pInitSql "')"))
(fn InitSql._jinit [self databaseConnectionInfoInterface]
  (InitSql._init_fields self)
  (self:setDatabaseConnectionInfoInterface databaseConnectionInfoInterface)
  self)
(fn InitSql.new [...]
  (var self (setmetatable {} InitSql))
  (InitSql._jinit self ...)
  self)
(fn InitSql.setTable [self tableName]
  (set self.tableName_pInitSql tableName))
(fn InitSql.setDatabaseConnectionInfoInterface [self databaseConnectionInfoInterface]
  (set self.databaseConnectionInfoInterface_pInitSql databaseConnectionInfoInterface))
(fn InitSql.createTable [self tableData]
  (var jf_ret_20 false)
  (var jf_val_20 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "Creating Table: ")
      (stringBuffer:append tableData)
      (PreLogUtil.put ((. (require "allbinary_java") "to_string") stringBuffer) self.INIT_SQL_pInitSql "createTable()")
      (self:executeSQLStatement tableData)
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
            (do
              (PreLogUtil.putOE self.commonStrings.EXCEPTION self.INIT_SQL_pInitSql "createTable()" e)))
          (set jf_ret_20 true) (set jf_val_20 false)))))
  (if jf_ret_20 jf_val_20
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn InitSql.dropTable [self]
  (var jf_ret_22 false)
  (var jf_val_22 nil)
  (var sqlStatement (.. ((. (require "allbinary_java") "to_string") self.sqlStrings.DROP_TABLE) ((. (require "allbinary_java") "to_string") self.tableName_pInitSql)))
  (var (try_ok try_error try_value) (pcall (fn []
      (self:executeSQLStatement sqlStatement)
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
            (do
              (PreLogUtil.putOE self.commonStrings.EXCEPTION self.INIT_SQL_pInitSql "dropTables()" e)))
          (set jf_ret_22 true) (set jf_val_22 false)))))
  (if jf_ret_22 jf_val_22
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn InitSql.getRow [self keysAndValues]
  (var jf_ret_24 false)
  (var jf_val_24 nil)
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.sqlStrings.SELECT_ALL_FROM)
  (stringBuffer:append self.tableName_pInitSql)
  (stringBuffer:append self.sqlStrings.WHERE)
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_25 false)
      (var jf_pack_25 nil)
      (var result nil)
      (var set_jf (keysAndValues:keySet))
      (var keyArray (set_jf:toArray))
      (var size (or keyArray.n (length keyArray)))
      (for [i 0 (- size 1)]
        (var key (. keyArray (+ i 1)))
        (var value ((. (require "allbinary_java") "new_string") (keysAndValues:get key)))
        (stringBuffer:append key)
        (stringBuffer:append self.sqlStrings.EQUAL_QUOTE)
        (stringBuffer:append (self:getValue value))
        (stringBuffer:append self.sqlStrings.CLOSE_QUOTE)
        (if (< i (- size 1))
          (do
            (stringBuffer:append self.sqlStrings.AND))))
      (var sqlStatement ((. (require "allbinary_java") "to_string") stringBuffer))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") self.sqlStrings.SQL_STATEMENT_LABEL) ((. (require "allbinary_java") "to_string") sqlStatement)) self.INIT_SQL_pInitSql self.METHOD_GET_ROW_pInitSql)))
      (var rset (self:executeSQLStatement sqlStatement))
      (var resultSetMetaData (rset:getMetaData))
      (while (and (not jf_ret_25) (rset:next))
        (set result (self.stdUtil:createHashMap))
        (var columnCount (resultSetMetaData:getColumnCount))
        (for [index 1 columnCount]
          (var columnName (resultSetMetaData:getColumnName index))
          (var field (rset:getString columnName))
          (result:put columnName field))
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
          (do
            (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") self.ROW_VALUE_LABEL_pInitSql) ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") result))) self.INIT_SQL_pInitSql self.METHOD_GET_ROW_pInitSql)))
        (do
          (set jf_ret_25 true) (set jf_pack_25 (table.pack "__jreturn" result))))
      (if jf_ret_25 (if jf_pack_25 (table.unpack jf_pack_25 1 jf_pack_25.n))
        (do
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
          (do
            (PreLogUtil.put self.NO_RESULTS_IN_RESULT_SET_pInitSql self.INIT_SQL_pInitSql self.METHOD_GET_ROW_pInitSql)))
        (do
          (values "__jreturn" nil)))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
            (do
              (PreLogUtil.putOE (.. ((. (require "allbinary_java") "to_string") self.FAILED_SQL_STATEMENT) ((. (require "allbinary_java") "to_string") stringBuffer)) self.INIT_SQL_pInitSql self.METHOD_GET_ROW_pInitSql e)))
          (set jf_ret_24 true) (set jf_val_24 nil)))))
  (if jf_ret_24 jf_val_24
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn InitSql.updateWhere [self key value updatedKeyValuePairs]
  (do
    (if (= self.lockObject_pInitSql nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var stringBuffer (StringMaker.new))
    (stringBuffer:append self.sqlStrings.UPDATE)
    (stringBuffer:append self.tableName_pInitSql)
    (stringBuffer:append self.sqlStrings.SET)
    (var (try_ok try_error try_value) (pcall (fn []
      (var columnArray (: (updatedKeyValuePairs:keySet) "toArray"))
      (var size (or columnArray.n (length columnArray)))
      (for [i 0 (- size 1)]
        (var columnName ((. (require "allbinary_java") "to_string") (. columnArray (+ i 1))))
        (stringBuffer:append self.commonSeps.SPACE)
        (stringBuffer:append columnName)
        (stringBuffer:append self.EQUAL_QUOTE_pInitSql)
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
      (var sqlStatement ((. (require "allbinary_java") "to_string") stringBuffer))
      (self:executeSQLStatement sqlStatement)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") self.SUCCESS_SQL_STATEMENT) ((. (require "allbinary_java") "to_string") sqlStatement)) self.INIT_SQL_pInitSql self.METHOD_UPDATE_WHERE_pInitSql))))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
              (do
                (PreLogUtil.putOE (.. ((. (require "allbinary_java") "to_string") self.FAILED_SQL_STATEMENT) ((. (require "allbinary_java") "to_string") stringBuffer)) self.INIT_SQL_pInitSql self.METHOD_UPDATE_WHERE_pInitSql e)))))))
    (if (not try_ok)
      (do
        (error try_error 0)))))
(fn InitSql.insert [self values_jf]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.sqlStrings.INSERT_INTO)
  (stringBuffer:append self.tableName_pInitSql)
  (stringBuffer:append self.sqlStrings.VALUES)
  (var (try_ok try_error try_value) (pcall (fn []
      (var size (values_jf:size))
      (for [i 0 (- (- size 1) 1)]
        (var value (self:getValue (values_jf:get i)))
        (stringBuffer:append value)
        (stringBuffer:append self.sqlStrings.SINGLE_QUOTE_COMMA_SEP))
      (var value (self:getValue (values_jf:get (- (values_jf:size) 1))))
      (stringBuffer:append value)
      (stringBuffer:append self.INSERT_END_pInitSql)
      (var sqlStatement ((. (require "allbinary_java") "to_string") stringBuffer))
      (self:executeSQLStatement sqlStatement)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") self.SUCCESS_SQL_STATEMENT) ((. (require "allbinary_java") "to_string") sqlStatement)) self.INIT_SQL_pInitSql self.INSERT))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
            (do
              (PreLogUtil.putOE (.. ((. (require "allbinary_java") "to_string") self.FAILED_SQL_STATEMENT) ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") stringBuffer))) self.INIT_SQL_pInitSql self.INSERT e)))))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn InitSql.getValue [self value]
  (do
    (if (= self.lockObject_pInitSql nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if (: (StringValidationUtil.getInstance) "isEmpty" value)
      (do
        self.stringUtil.EMPTY_STRING)
      (do
        value))))
(fn InitSql.executeSQLStatement [self statement]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (rawequal self.conn_pInitSql nil)
        (do
          (self:initialize)))
      (var stmt (self.conn_pInitSql:createStatement))
      (stmt:execute statement)
      (var rset (stmt:getResultSet))
      (stmt:close)
      (do
        (values "__jreturn" rset)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "SQLException")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
            (do
              (PreLogUtil.putOE self.commonStrings.EXCEPTION self.INIT_SQL_pInitSql "executeSQLStatement()" e)))
          (error e 0)) ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
            (do
              (PreLogUtil.putOE self.commonStrings.EXCEPTION self.INIT_SQL_pInitSql "executeSQLStatement()" e)))
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn InitSql.createConnection [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (rawequal self.useridAndPassword_pInitSql true)
        (do
          (set self.conn_pInitSql (DriverManager.getConnection (self.databaseConnectionInfoInterface_pInitSql:getUrl) self.userid_pInitSql self.password_pInitSql)))
        (do
          (set self.conn_pInitSql (DriverManager.getConnection (self.databaseConnectionInfoInterface_pInitSql:getUrl))))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "SQLException")
        (do
          (set try_ok true)
          (var se try_error)
          (PreLogUtil.putOE self.commonStrings.EXCEPTION self.INIT_SQL_pInitSql "createConnection()" se)
          (error se 0)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn InitSql.initialize [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var (try_ok try_error try_value) (pcall (fn []
      (var jdbcDriver (self.databaseConnectionInfoInterface_pInitSql:getJdbcDriver))
      (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" "Loading DbConnnectionInfo: ") "append" (or (. ((. (require "allbinary_java") "get_class") self.databaseConnectionInfoInterface_pInitSql) "javaClassName") (. ((. (require "allbinary_java") "get_class") self.databaseConnectionInfoInterface_pInitSql) "className"))) "append" " Driver: ") "append" jdbcDriver)) self.INIT_SQL_pInitSql "initialize()")
      (: ((. (require "java.lang.ClassLoader") "forName") jdbcDriver) "newInstance")
      (values))))
      (if (not try_ok)
        (do
          (set try_error ((. (require "allbinary_java") "throwable") try_error))
          (if ((. (require "allbinary_java") "catches") try_error "Exception")
            (do
              (set try_ok true)
              (var e try_error)
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
                (do
                  (PreLogUtil.putOE (.. "LoadDriver Failed: " ((. (require "allbinary_java") "to_string") (self.databaseConnectionInfoInterface_pInitSql:getJdbcDriver))) self.INIT_SQL_pInitSql "initialize()" e)))
              (error e 0)))))
      (if (not try_ok)
        (do
          (error try_error 0)))
      (if (and (rawequal self.userid_pInitSql nil) (rawequal self.password_pInitSql nil))
        (do
          (set self.useridAndPassword_pInitSql true)))
      (self:createConnection)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var se try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
            (do
              (PreLogUtil.putOE self.commonStrings.EXCEPTION self.INIT_SQL_pInitSql "initialize()" se)))
          (error se 0)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn InitSql.getDatabaseConnectionInfoInterface [self]
  self.databaseConnectionInfoInterface_pInitSql)
InitSql

