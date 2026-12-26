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
;; package org.allbinary.business.init.db
(var DbConnectionInfo {})
(tset package.loaded "org.allbinary.business.init.db.DbConnectionInfo" DbConnectionInfo)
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
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var DatabaseConnectionInfoInterface (require "org.allbinary.business.init.db.DatabaseConnectionInfoInterface"))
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
(set DbConnectionInfo.__index DbConnectionInfo)
(set DbConnectionInfo.className "DbConnectionInfo")
(set DbConnectionInfo.javaClassName "org.allbinary.business.init.db.DbConnectionInfo")
(set DbConnectionInfo.java_implements " DatabaseConnectionInfoInterface ")
(do
  (set DbConnectionInfo.java_interfaces (fn []
      [DatabaseConnectionInfoInterface])))
(fn DbConnectionInfo._init_fields [self]
  (if (= self.jdbcDriver_pDbConnectionInfo nil)
    (do
      (set self.jdbcDriver_pDbConnectionInfo nil)))
  (if (= self.name_f_pDbConnectionInfo nil)
    (do
      (set self.name_f_pDbConnectionInfo nil)))
  (if (= self.userName_pDbConnectionInfo nil)
    (do
      (set self.userName_pDbConnectionInfo nil)))
  (if (= self.password_pDbConnectionInfo nil)
    (do
      (set self.password_pDbConnectionInfo nil)))
  (if (= self.schema_pDbConnectionInfo nil)
    (do
      (set self.schema_pDbConnectionInfo nil)))
  (if (= self.server_pDbConnectionInfo nil)
    (do
      (set self.server_pDbConnectionInfo nil)))
  (if (= self.port_pDbConnectionInfo nil)
    (do
      (set self.port_pDbConnectionInfo nil)))
  (if (= self.url_pDbConnectionInfo nil)
    (do
      (set self.url_pDbConnectionInfo nil)))
  (if (= self.host_pDbConnectionInfo nil)
    (do
      (set self.host_pDbConnectionInfo nil)))
  (set self.SCHEMA_SEP_pDbConnectionInfo "://")
  (set self.USER_NAME_KEY_pDbConnectionInfo "?user=")
  (set self.PASSWORD_KEY_pDbConnectionInfo "&password="))
(fn DbConnectionInfo._jinit [self]
  (DbConnectionInfo._init_fields self)
  self)
(fn DbConnectionInfo.new [...]
  (var self (setmetatable {} DbConnectionInfo))
  (DbConnectionInfo._jinit self ...)
  self)
(fn DbConnectionInfo.updateUrl [self]
  (self:updateHost)
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (self:getHost))
  (stringBuffer:append (self:getName))
  (stringBuffer:append (self:getUserNameKey))
  (stringBuffer:append (self:getUserName))
  (stringBuffer:append (self:getPasswordKey))
  (stringBuffer:append (self:getPassword))
  (set self.url_pDbConnectionInfo ((. (require "allbinary_java") "to_string") stringBuffer)))
(fn DbConnectionInfo.getUrl [self]
  self.url_pDbConnectionInfo)
(fn DbConnectionInfo.getJdbcDriver [self]
  self.jdbcDriver_pDbConnectionInfo)
(fn DbConnectionInfo.getName [self]
  self.name_f_pDbConnectionInfo)
(fn DbConnectionInfo.getUserName [self]
  self.userName_pDbConnectionInfo)
(fn DbConnectionInfo.getPassword [self]
  self.password_pDbConnectionInfo)
(fn DbConnectionInfo.updateHost [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (self:getSchema))
  (stringBuffer:append self.SCHEMA_SEP_pDbConnectionInfo)
  (stringBuffer:append (self:getServer))
  (if (and (not (rawequal (self:getPort) nil)) (> (length (self:getPort)) 1))
    (do
      (stringBuffer:append (. (CommonSeps.getInstance) "COLON"))
      (stringBuffer:append (self:getPort))))
  (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
  (set self.host_pDbConnectionInfo ((. (require "allbinary_java") "to_string") stringBuffer)))
(fn DbConnectionInfo.getHost [self]
  self.host_pDbConnectionInfo)
(fn DbConnectionInfo.getSchema [self]
  self.schema_pDbConnectionInfo)
(fn DbConnectionInfo.getServer [self]
  self.server_pDbConnectionInfo)
(fn DbConnectionInfo.getPort [self]
  self.port_pDbConnectionInfo)
(fn DbConnectionInfo.setJdbcDriver [self value]
  (set self.jdbcDriver_pDbConnectionInfo value))
(fn DbConnectionInfo.setName [self value]
  (set self.name_f_pDbConnectionInfo value)
  (self:updateUrl)
  (values))
(fn DbConnectionInfo.setUserName [self value]
  (set self.userName_pDbConnectionInfo value)
  (self:updateUrl)
  (values))
(fn DbConnectionInfo.setPassword [self value]
  (set self.password_pDbConnectionInfo value)
  (self:updateUrl)
  (values))
(fn DbConnectionInfo.setSchema [self value]
  (set self.schema_pDbConnectionInfo value)
  (self:updateUrl)
  (values))
(fn DbConnectionInfo.setServer [self value]
  (set self.server_pDbConnectionInfo value)
  (self:updateUrl)
  (values))
(fn DbConnectionInfo.setPort [self value]
  (set self.port_pDbConnectionInfo value)
  (self:updateUrl)
  (values))
(fn DbConnectionInfo.getUserNameKey [self]
  self.USER_NAME_KEY_pDbConnectionInfo)
(fn DbConnectionInfo.getPasswordKey [self]
  self.PASSWORD_KEY_pDbConnectionInfo)
DbConnectionInfo

