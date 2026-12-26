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
(var SQLException (java_lazy "java.sql.SQLException"))
(var HashMap (java_lazy "java.util.HashMap"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set SqlConnectionPool.__index SqlConnectionPool)
(set SqlConnectionPool.className "SqlConnectionPool")
(set SqlConnectionPool.javaClassName "org.allbinary.logic.communication.sql.connection.pool.SqlConnectionPool")
(fn SqlConnectionPool._init_fields [self]
  (set self.lockObject_pSqlConnectionPool {})
  (set self.logUtil (LogUtil.getInstance))
  (set self.stdUtil (StdUtil.getInstance))
  (set self.connectionHashMap_pSqlConnectionPool nil)
  (set self.FIRST_NEW_CONNECTION_CREATED_pSqlConnectionPool "First New Connection Created: ")
  (set self.FIRST_pSqlConnectionPool "First ")
  (set self.NEW_CONNECTION_FOR_pSqlConnectionPool "New Connection For ")
  (set self.CREATED_pSqlConnectionPool " Created")
  (set self.NUMBER_OF_SQL_CONNECTIONS_FOR_pSqlConnectionPool "Number Of Sql Connections for: ")
  (set self.NUMBER_OF_SQL_CONNECTION_VECTORS_pSqlConnectionPool "Number Of Sql Connection Vectors: ")
  (set self.IS_pSqlConnectionPool " is ")
  (set self.CONNECTION_ALLREADY_CLOSED_pSqlConnectionPool "Connection AllReady Closed")
  (set self.METHOD_GET_pSqlConnectionPool "get()")
  (set self.METHOD_ADD_pSqlConnectionPool "add()"))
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
  (var jf_ret_19 false)
  (var jf_val_19 nil)
  (var jf_pack_19 nil)
  (do
    (if (= self.lockObject_pSqlConnectionPool nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if (rawequal self.connectionHashMap_pSqlConnectionPool nil)
      (do
        (set self.connectionHashMap_pSqlConnectionPool (self.stdUtil:createHashMap))
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGPOOL"))
          (do
            (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.FIRST_NEW_CONNECTION_CREATED_pSqlConnectionPool) ((. (require "allbinary_java") "to_string") url)) self self.METHOD_GET_pSqlConnectionPool)))
        (set jf_ret_19 true) (set jf_pack_19 (table.pack (DriverManager.getConnection url))))
      (do
        (var connectionVector (self.connectionHashMap_pSqlConnectionPool:get url))
        (if (rawequal connectionVector nil)
          (do
            (set connectionVector (BasicArrayListD.new))
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGPOOL"))
              (do
                (var stringBuffer (StringMaker.new))
                (stringBuffer:append self.FIRST_pSqlConnectionPool)
                (stringBuffer:append self.NEW_CONNECTION_FOR_pSqlConnectionPool)
                (stringBuffer:append url)
                (stringBuffer:append self.CREATED_pSqlConnectionPool)
                (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self self.METHOD_GET_pSqlConnectionPool)))
            (set jf_ret_19 true) (set jf_pack_19 (table.pack (DriverManager.getConnection url)))) (rawequal (connectionVector:size) 0)
          (do
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGPOOL"))
              (do
                (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (: (StringMaker.new) "append" self.NEW_CONNECTION_FOR_pSqlConnectionPool) "append" url) "append" self.CREATED_pSqlConnectionPool)) self self.METHOD_GET_pSqlConnectionPool)))
            (set jf_ret_19 true) (set jf_pack_19 (table.pack (DriverManager.getConnection url))))
          (do
            (var stringBuffer (StringMaker.new))
            (var size (connectionVector:size))
            (for [i 0 (- size 1) &until jf_ret_19]
              (var sqlConnection (connectionVector:get i))
              (if (not (pick-values 1 (sqlConnection:isClosed)))
                (do
                  (connectionVector:remove sqlConnection)
                  (self.connectionHashMap_pSqlConnectionPool:put url connectionVector)
                  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGPOOL"))
                    (do
                      (stringBuffer:delete 0 (: stringBuffer "length"))
                      (stringBuffer:append self.NUMBER_OF_SQL_CONNECTIONS_FOR_pSqlConnectionPool)
                      (stringBuffer:append url)
                      (stringBuffer:append self.IS_pSqlConnectionPool)
                      (stringBuffer:appendint (connectionVector:size))
                      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.NUMBER_OF_SQL_CONNECTION_VECTORS_pSqlConnectionPool) ((. (require "allbinary_java") "to_string") (self.connectionHashMap_pSqlConnectionPool:size))) self self.METHOD_GET_pSqlConnectionPool)
                      (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self self.METHOD_GET_pSqlConnectionPool)))
                  (set jf_ret_19 true) (set jf_val_19 sqlConnection))))))))
    (if jf_ret_19 (if jf_pack_19 (table.unpack jf_pack_19 1 jf_pack_19.n) jf_val_19)
      (do
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGPOOL"))
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append self.NEW_CONNECTION_FOR_pSqlConnectionPool)
          (stringBuffer:append url)
          (stringBuffer:append self.CREATED_pSqlConnectionPool)
          (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self self.METHOD_GET_pSqlConnectionPool)))
      (DriverManager.getConnection url)))))
(fn SqlConnectionPool.add [self url sqlConnection]
  (do
    (if (= self.lockObject_pSqlConnectionPool nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if (not (pick-values 1 (sqlConnection:isClosed)))
      (do
        (var connectionVector nil)
        (if (rawequal self.connectionHashMap_pSqlConnectionPool nil)
          (do
            (set self.connectionHashMap_pSqlConnectionPool (self.stdUtil:createHashMap))
            (set connectionVector (BasicArrayListD.new))
            (connectionVector:add sqlConnection))
          (do
            (set connectionVector (self.connectionHashMap_pSqlConnectionPool:get url))
            (if (rawequal connectionVector nil)
              (do
                (set connectionVector (BasicArrayListD.new))))
            (connectionVector:add sqlConnection)
            (self.connectionHashMap_pSqlConnectionPool:put url connectionVector)))
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGPOOL"))
          (do
            (var stringBuffer (StringMaker.new))
            (stringBuffer:append self.NUMBER_OF_SQL_CONNECTIONS_FOR_pSqlConnectionPool)
            (stringBuffer:append url)
            (stringBuffer:append self.IS_pSqlConnectionPool)
            (stringBuffer:appendint (connectionVector:size))
            (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.NUMBER_OF_SQL_CONNECTION_VECTORS_pSqlConnectionPool) ((. (require "allbinary_java") "to_string") (self.connectionHashMap_pSqlConnectionPool:size))) self self.METHOD_ADD_pSqlConnectionPool)
            (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self self.METHOD_ADD_pSqlConnectionPool)))))
    (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGPOOL"))
      (do
        (self.logUtil:putF self.CONNECTION_ALLREADY_CLOSED_pSqlConnectionPool self self.METHOD_ADD_pSqlConnectionPool)))))
(set SqlConnectionPool.instance_f (SqlConnectionPool.new))
SqlConnectionPool

