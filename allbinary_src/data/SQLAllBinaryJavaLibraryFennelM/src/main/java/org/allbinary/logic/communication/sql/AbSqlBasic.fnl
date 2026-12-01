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
(fn java_sleep [milliseconds]
  (var finish (+ (os.clock) (/ milliseconds 1000)))
  (while (< (os.clock) finish) nil))
(set AbSqlBasic.__index AbSqlBasic)
(set AbSqlBasic.className "AbSqlBasic")
(set AbSqlBasic.javaClassName "org.allbinary.logic.communication.sql.AbSqlBasic")
(fn AbSqlBasic._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.sqlConnectionPool (SqlConnectionPool.getInstance))
  (if (= self.databaseConnectionInfoInterface nil)
    (do
      (set self.databaseConnectionInfoInterface nil)))
  (if (= self.connectAttemptCounter nil)
    (do
      (set self.connectAttemptCounter 0)))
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
  (set self.METHOD_EXECUTED_SQL_STATEMENT "executedSQLStatement")
  (set self.METHOD_CREATE "create")
  (set self.DATABASE_CREATED_LABEL "Database Created: ")
  (set self.DATABASE_CREATION_FAILED_LABEL "Database Creation Failed: ")
  (set self.SQL_CONNECTION_FAILED "SQL Connection Failed")
  (set self.SQL_CONNECTION_RETRYING "SQL Connection Retrying")
  (set self.SQL_CONNECTION_RETRY "SQL Connection Retry")
  (set self.METHOD_CREATE_CONNECTION "createConnection()")
  (set self.METHOD_INITIALIZE "initialize")
  (set self.LOAD_JDBC_DRIVER_FAILED_LABEL "Load JDBC Driver Failed: "))
(fn AbSqlBasic._jinit [self databaseConnectionInfoInterface]
  (AbSqlBasic._init_fields self)
  (set self.databaseConnectionInfoInterface databaseConnectionInfoInterface)
  (set self.connectAttemptCounter 0)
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
      (self.sqlConnectionPool:add (: (self:getDatabaseConnectionInfoInterface) "getUrl") tempConnection)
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
          (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") self.FAILED_SQL_STATEMENT) ((. (require "allbinary_java") "to_string") statement)) self self.METHOD_EXECUTED_SQL_STATEMENT e)))
      (self.conn:close)
      (set self.conn nil)
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn AbSqlBasic.create [self databaseName]
  (var (try_ok try_error try_value) (pcall (fn []
      (self:executeSQLStatement (.. ((. (require "allbinary_java") "to_string") self.sqlStrings.CREATE_DATABASE) ((. (require "allbinary_java") "to_string") databaseName)))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.DATABASE_CREATED_LABEL) ((. (require "allbinary_java") "to_string") databaseName)) self self.METHOD_CREATE)))
      (do
        (values "__jreturn" (.. ((. (require "allbinary_java") "to_string") databaseName) ((. (require "allbinary_java") "to_string") self.sqlStrings.CREATE_RETURN)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
        (do
          (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") self.DATABASE_CREATION_FAILED_LABEL) ((. (require "allbinary_java") "to_string") databaseName)) self self.METHOD_CREATE e)))
      (.. ((. (require "allbinary_java") "to_string") self.DATABASE_CREATION_FAILED_LABEL) ((. (require "allbinary_java") "to_string") databaseName)))
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn AbSqlBasic.createConnection [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (set self.conn (self.sqlConnectionPool:get (: (self:getDatabaseConnectionInfoInterface) "getUrl"))))))
  (if (not try_ok)
    (do
      (var se try_error)
      (if (not= (type se) "table")
        (do
          (set se ((. (require "java.lang.RuntimeException") "new") (tostring se)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
        (do
          (self.logUtil:put self.SQL_CONNECTION_RETRYING self self.METHOD_CREATE_CONNECTION se)))
      (var (try_ok try_error try_value) (pcall (fn []
      (: ((. (require "java.lang.Thread") "currentThread")) "sleep" 2000)
      (if (< self.connectAttemptCounter 10)
        (do
          (set self.connectAttemptCounter (+ self.connectAttemptCounter 1))
          (self:initialize))))))
      (if (not try_ok)
        (do
          (var e try_error)
          (if (not= (type e) "table")
            (do
              (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
            (do
              (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") self.SQL_CONNECTION_RETRY) ((. (require "allbinary_java") "to_string") (tostring se))) self self.METHOD_CREATE_CONNECTION e))))))))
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
            (var e try_error)
            (if (not= (type e) "table")
              (do
                (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
              (do
                (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") self.LOAD_JDBC_DRIVER_FAILED_LABEL) ((. (require "allbinary_java") "to_string") (: (self:getDatabaseConnectionInfoInterface) "getJdbcDriver"))) self self.METHOD_INITIALIZE e))))))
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
          (self.logUtil:put self.SQL_CONNECTION_FAILED self self.METHOD_INITIALIZE se))))))
(fn AbSqlBasic.getDatabaseConnectionInfoInterface [self]
  self.databaseConnectionInfoInterface)
(fn AbSqlBasic.setDatabaseConnectionInfoInterface [self databaseConnectionInfoInterface]
  (set self.databaseConnectionInfoInterface databaseConnectionInfoInterface))
AbSqlBasic

