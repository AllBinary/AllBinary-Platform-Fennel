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
;; package org.allbinary.logic.communication.sql.connection.pool
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var SqlConnectionPool {})
(tset package.loaded "org.allbinary.logic.communication.sql.connection.pool.SqlConnectionPool" SqlConnectionPool)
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
(var SQLException (java_lazy "java.sql.SQLException"))
(var HashMap (java_lazy "java.util.HashMap"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set SqlConnectionPool.__index SqlConnectionPool)
(set SqlConnectionPool.className "SqlConnectionPool")
(set SqlConnectionPool.javaClassName "org.allbinary.logic.communication.sql.connection.pool.SqlConnectionPool")
(fn SqlConnectionPool._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.stdUtil (StdUtil.getInstance))
  (set self.connectionHashMap nil)
  (set self.FIRST_NEW_CONNECTION_CREATED "First New Connection Created: ")
  (set self.FIRST "First ")
  (set self.NEW_CONNECTION_FOR "New Connection For ")
  (set self.CREATED " Created")
  (set self.NUMBER_OF_SQL_CONNECTIONS_FOR "Number Of Sql Connections for: ")
  (set self.NUMBER_OF_SQL_CONNECTION_VECTORS "Number Of Sql Connection Vectors: ")
  (set self.IS " is ")
  (set self.CONNECTION_ALLREADY_CLOSED "Connection AllReady Closed")
  (set self.METHOD_GET "get()")
  (set self.METHOD_ADD "add()"))
(fn SqlConnectionPool.getInstance []
  SqlConnectionPool.instance_f)
(fn SqlConnectionPool._jinit [self]
  (SqlConnectionPool._init_fields self)
  self)
(fn SqlConnectionPool.new [...]
  (var self (setmetatable {} SqlConnectionPool))
  (SqlConnectionPool._jinit self ...)
  self)
(fn SqlConnectionPool.get [self url]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var jf_pack_12 nil)
  (if (rawequal self.connectionHashMap nil)
    (do
      (set self.connectionHashMap (self.stdUtil:createHashMap))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGPOOL"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.FIRST_NEW_CONNECTION_CREATED) ((. (require "allbinary_java") "to_string") url)) self self.METHOD_GET)))
      (set jf_ret_12 true) (set jf_pack_12 (table.pack (DriverManager.getConnection url))))
    (do
      (var connectionVector (self.connectionHashMap:get url))
      (if (rawequal connectionVector nil)
        (do
          (set connectionVector (BasicArrayListD.new))
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGPOOL"))
            (do
              (var stringBuffer (StringMaker.new))
              (stringBuffer:append self.FIRST)
              (stringBuffer:append self.NEW_CONNECTION_FOR)
              (stringBuffer:append url)
              (stringBuffer:append self.CREATED)
              (self.logUtil:putF (tostring stringBuffer) self self.METHOD_GET)))
          (set jf_ret_12 true) (set jf_pack_12 (table.pack (DriverManager.getConnection url)))) (rawequal (connectionVector:size) 0)
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGPOOL"))
            (do
              (self.logUtil:putF (tostring (: (: (: (StringMaker.new) "append" self.NEW_CONNECTION_FOR) "append" url) "append" self.CREATED)) self self.METHOD_GET)))
          (set jf_ret_12 true) (set jf_pack_12 (table.pack (DriverManager.getConnection url))))
        (do
          (var stringBuffer (StringMaker.new))
          (var size (connectionVector:size))
          (for [i 0 (- size 1) &until jf_ret_12]
            (var sqlConnection (connectionVector:get i))
            (if (not (pick-values 1 (sqlConnection:isClosed)))
              (do
                (connectionVector:remove sqlConnection)
                (self.connectionHashMap:put url connectionVector)
                (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGPOOL"))
                  (do
                    (stringBuffer:delete 0 (: stringBuffer "length"))
                    (stringBuffer:append self.NUMBER_OF_SQL_CONNECTIONS_FOR)
                    (stringBuffer:append url)
                    (stringBuffer:append self.IS)
                    (stringBuffer:appendint (connectionVector:size))
                    (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.NUMBER_OF_SQL_CONNECTION_VECTORS) ((. (require "allbinary_java") "to_string") (self.connectionHashMap:size))) self self.METHOD_GET)
                    (self.logUtil:putF (tostring stringBuffer) self self.METHOD_GET)))
                (set jf_ret_12 true) (set jf_val_12 sqlConnection))))))))
  (if jf_ret_12 (if jf_pack_12 (table.unpack jf_pack_12 1 jf_pack_12.n) jf_val_12)
    (do
    (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGPOOL"))
      (do
        (var stringBuffer (StringMaker.new))
        (stringBuffer:append self.NEW_CONNECTION_FOR)
        (stringBuffer:append url)
        (stringBuffer:append self.CREATED)
        (self.logUtil:putF (tostring stringBuffer) self self.METHOD_GET)))
    (DriverManager.getConnection url))))
(fn SqlConnectionPool.add [self url sqlConnection]
  (if (not (pick-values 1 (sqlConnection:isClosed)))
    (do
      (var connectionVector nil)
      (if (rawequal self.connectionHashMap nil)
        (do
          (set self.connectionHashMap (self.stdUtil:createHashMap))
          (set connectionVector (BasicArrayListD.new))
          (connectionVector:add sqlConnection))
        (do
          (set connectionVector (self.connectionHashMap:get url))
          (if (rawequal connectionVector nil)
            (do
              (set connectionVector (BasicArrayListD.new))))
          (connectionVector:add sqlConnection)
          (self.connectionHashMap:put url connectionVector)))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGPOOL"))
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append self.NUMBER_OF_SQL_CONNECTIONS_FOR)
          (stringBuffer:append url)
          (stringBuffer:append self.IS)
          (stringBuffer:appendint (connectionVector:size))
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.NUMBER_OF_SQL_CONNECTION_VECTORS) ((. (require "allbinary_java") "to_string") (self.connectionHashMap:size))) self self.METHOD_ADD)
          (self.logUtil:putF (tostring stringBuffer) self self.METHOD_ADD)))))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGPOOL"))
    (do
      (self.logUtil:putF self.CONNECTION_ALLREADY_CLOSED self self.METHOD_ADD))))
(set SqlConnectionPool.instance_f (SqlConnectionPool.new))
SqlConnectionPool

