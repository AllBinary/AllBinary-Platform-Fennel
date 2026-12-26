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
(var AbSqlBasic {})
(tset package.loaded "org.allbinary.logic.communication.sql.AbSqlBasic" AbSqlBasic)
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
(var ResultSet (java_lazy "java.sql.ResultSet"))
(var SQLException (java_lazy "java.sql.SQLException"))
(var Statement (java_lazy "java.sql.Statement"))
(var DatabaseConnectionInfoInterface (java_lazy "org.allbinary.business.init.db.DatabaseConnectionInfoInterface"))
(var DbConnectionInfo (java_lazy "org.allbinary.business.init.db.DbConnectionInfo"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var SqlConnectionPool (java_lazy "org.allbinary.logic.communication.sql.connection.pool.SqlConnectionPool"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var SqlStrings (java_lazy "org.allbinary.logic.communication.sql.SqlStrings"))
(var SqlTypeStrings (java_lazy "org.allbinary.logic.communication.sql.SqlTypeStrings"))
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
(fn java_sleep [milliseconds]
  (var finish (+ (os.clock) (/ milliseconds 1000)))
  (while (< (os.clock) finish) nil))
(set AbSqlBasic.__index AbSqlBasic)
(set AbSqlBasic.className "AbSqlBasic")
(set AbSqlBasic.javaClassName "org.allbinary.logic.communication.sql.AbSqlBasic")
(fn AbSqlBasic._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.sqlConnectionPool_pAbSqlBasic (SqlConnectionPool.getInstance))
  (if (= self.databaseConnectionInfoInterface_pAbSqlBasic nil)
    (do
      (set self.databaseConnectionInfoInterface_pAbSqlBasic nil)))
  (if (= self.connectAttemptCounter_pAbSqlBasic nil)
    (do
      (set self.connectAttemptCounter_pAbSqlBasic 0)))
  (if (= self.conn nil)
    (do
      (set self.conn nil)))
  (set self.stringUtil (StringUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.commonSeps (CommonSeps.getInstance))
  (set self.stdUtil (StdUtil.getInstance))
  (set self.sqlTypeStrings (SqlTypeStrings.getInstance))
  (set self.sqlStrings (SqlStrings.getInstance))
  (set self.INSERT "insert")
  (set self.UPDATE "update")
  (set self.FAILED_SQL_STATEMENT "Failed\nSQL Statement: ")
  (set self.SUCCESS_SQL_STATEMENT "Success\nSQL Statement: ")
  (set self.METHOD_EXECUTED_SQL_STATEMENT_pAbSqlBasic "executedSQLStatement")
  (set self.METHOD_CREATE_pAbSqlBasic "create")
  (set self.DATABASE_CREATED_LABEL_pAbSqlBasic "Database Created: ")
  (set self.DATABASE_CREATION_FAILED_LABEL_pAbSqlBasic "Database Creation Failed: ")
  (set self.SQL_CONNECTION_FAILED_pAbSqlBasic "SQL Connection Failed")
  (set self.SQL_CONNECTION_RETRYING_pAbSqlBasic "SQL Connection Retrying")
  (set self.SQL_CONNECTION_RETRY_pAbSqlBasic "SQL Connection Retry")
  (set self.METHOD_CREATE_CONNECTION_pAbSqlBasic "createConnection()")
  (set self.METHOD_INITIALIZE_pAbSqlBasic "initialize")
  (set self.LOAD_JDBC_DRIVER_FAILED_LABEL_pAbSqlBasic "Load JDBC Driver Failed: "))
(fn AbSqlBasic._jinit [self databaseConnectionInfoInterface]
  (AbSqlBasic._init_fields self)
  (set self.databaseConnectionInfoInterface_pAbSqlBasic databaseConnectionInfoInterface)
  (set self.connectAttemptCounter_pAbSqlBasic 0)
  (set self.conn nil)
  self)
(fn AbSqlBasic.new [...]
  (var self (setmetatable {} AbSqlBasic))
  (AbSqlBasic._jinit self ...)
  self)
(fn AbSqlBasic.executeSQLStatement [self statement]
  (var (try_ok try_error try_value) (pcall (fn []
      (self:initialize)
      (var stmt (self.conn:createStatement))
      (stmt:execute statement)
      (var rset (stmt:getResultSet))
      (stmt:close)
      (var tempConnection self.conn)
      (set self.conn nil)
      (self.sqlConnectionPool_pAbSqlBasic:add (: (self:getDatabaseConnectionInfoInterface) "getUrl") tempConnection)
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
              (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") self.FAILED_SQL_STATEMENT) ((. (require "allbinary_java") "to_string") statement)) self self.METHOD_EXECUTED_SQL_STATEMENT_pAbSqlBasic e)))
          (self.conn:close)
          (set self.conn nil)
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn AbSqlBasic.create [self databaseName]
  (var jf_ret_22 false)
  (var jf_val_22 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (self:executeSQLStatement (.. ((. (require "allbinary_java") "to_string") self.sqlStrings.CREATE_DATABASE) ((. (require "allbinary_java") "to_string") databaseName)))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.DATABASE_CREATED_LABEL_pAbSqlBasic) ((. (require "allbinary_java") "to_string") databaseName)) self self.METHOD_CREATE_pAbSqlBasic)))
      (do
        (values "__jreturn" (.. ((. (require "allbinary_java") "to_string") databaseName) ((. (require "allbinary_java") "to_string") self.sqlStrings.CREATE_RETURN)))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
            (do
              (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") self.DATABASE_CREATION_FAILED_LABEL_pAbSqlBasic) ((. (require "allbinary_java") "to_string") databaseName)) self self.METHOD_CREATE_pAbSqlBasic e)))
          (set jf_ret_22 true) (set jf_val_22 (.. ((. (require "allbinary_java") "to_string") self.DATABASE_CREATION_FAILED_LABEL_pAbSqlBasic) ((. (require "allbinary_java") "to_string") databaseName)))))))
  (if jf_ret_22 jf_val_22
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn AbSqlBasic.createConnection [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (set self.conn (self.sqlConnectionPool_pAbSqlBasic:get (: (self:getDatabaseConnectionInfoInterface) "getUrl"))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "SQLException")
        (do
          (set try_ok true)
          (var se try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
            (do
              (self.logUtil:put self.SQL_CONNECTION_RETRYING_pAbSqlBasic self self.METHOD_CREATE_CONNECTION_pAbSqlBasic se)))
          (var (try_ok try_error try_value) (pcall (fn []
      (: ((. (require "java.lang.Thread") "currentThread")) "sleep" 2000)
      (if (< self.connectAttemptCounter_pAbSqlBasic 10)
        (do
          (set self.connectAttemptCounter_pAbSqlBasic (- (band (+ (+ self.connectAttemptCounter_pAbSqlBasic 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (self:initialize))))))
          (if (not try_ok)
            (do
              (set try_error ((. (require "allbinary_java") "throwable") try_error))
              (if ((. (require "allbinary_java") "catches") try_error "Exception")
                (do
                  (set try_ok true)
                  (var e try_error)
                  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
                    (do
                      (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") self.SQL_CONNECTION_RETRY_pAbSqlBasic) ((. (require "allbinary_java") "to_string") (se:getMessage))) self self.METHOD_CREATE_CONNECTION_pAbSqlBasic e)))))))
          (if (not try_ok)
            (do
              (error try_error 0)))))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn AbSqlBasic.initialize [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (var (try_ok try_error try_value) (pcall (fn []
      (var loader (: ((. (require "java.lang.Thread") "currentThread")) "getContextClassLoader"))
      (var jdbcDriverClass (loader:loadClass (: (self:getDatabaseConnectionInfoInterface) "getJdbcDriver")))
      (jdbcDriverClass.new)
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
                    (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") self.LOAD_JDBC_DRIVER_FAILED_LABEL_pAbSqlBasic) ((. (require "allbinary_java") "to_string") (: (self:getDatabaseConnectionInfoInterface) "getJdbcDriver"))) self self.METHOD_INITIALIZE_pAbSqlBasic e)))))))
        (if (not try_ok)
          (do
            (error try_error 0))))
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
              (self.logUtil:put self.SQL_CONNECTION_FAILED_pAbSqlBasic self self.METHOD_INITIALIZE_pAbSqlBasic se)))))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn AbSqlBasic.getDatabaseConnectionInfoInterface [self]
  self.databaseConnectionInfoInterface_pAbSqlBasic)
(fn AbSqlBasic.setDatabaseConnectionInfoInterface [self databaseConnectionInfoInterface]
  (set self.databaseConnectionInfoInterface_pAbSqlBasic databaseConnectionInfoInterface))
AbSqlBasic

