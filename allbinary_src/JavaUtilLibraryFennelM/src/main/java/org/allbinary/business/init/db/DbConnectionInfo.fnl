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
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var DatabaseConnectionInfoInterface (require "org.allbinary.business.init.db.DatabaseConnectionInfoInterface"))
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
(set DbConnectionInfo.__index DbConnectionInfo)
(set DbConnectionInfo.className "DbConnectionInfo")
(set DbConnectionInfo.javaClassName "org.allbinary.business.init.db.DbConnectionInfo")
(set DbConnectionInfo.java_implements " DatabaseConnectionInfoInterface ")
(do
  (set DbConnectionInfo.java_interfaces (fn []
      [DatabaseConnectionInfoInterface])))
(fn DbConnectionInfo._init_fields [self]
  (if (= self.jdbcDriver nil)
    (do
      (set self.jdbcDriver nil)))
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.userName nil)
    (do
      (set self.userName nil)))
  (if (= self.password nil)
    (do
      (set self.password nil)))
  (if (= self.schema nil)
    (do
      (set self.schema nil)))
  (if (= self.server nil)
    (do
      (set self.server nil)))
  (if (= self.port nil)
    (do
      (set self.port nil)))
  (if (= self.url nil)
    (do
      (set self.url nil)))
  (if (= self.host nil)
    (do
      (set self.host nil)))
  (set self.SCHEMA_SEP "://")
  (set self.USER_NAME_KEY "?user=")
  (set self.PASSWORD_KEY "&password="))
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
  (set self.url (tostring stringBuffer)))
(fn DbConnectionInfo.getUrl [self]
  self.url)
(fn DbConnectionInfo.getJdbcDriver [self]
  self.jdbcDriver)
(fn DbConnectionInfo.getName [self]
  self.name_f)
(fn DbConnectionInfo.getUserName [self]
  self.userName)
(fn DbConnectionInfo.getPassword [self]
  self.password)
(fn DbConnectionInfo.updateHost [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (self:getSchema))
  (stringBuffer:append self.SCHEMA_SEP)
  (stringBuffer:append (self:getServer))
  (if (and (not (rawequal (self:getPort) nil)) (> (: (self:getPort) "length") 1))
    (do
      (stringBuffer:append (. (CommonSeps.getInstance) "COLON"))
      (stringBuffer:append (self:getPort))))
  (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
  (set self.host (tostring stringBuffer)))
(fn DbConnectionInfo.getHost [self]
  self.host)
(fn DbConnectionInfo.getSchema [self]
  self.schema)
(fn DbConnectionInfo.getServer [self]
  self.server)
(fn DbConnectionInfo.getPort [self]
  self.port)
(fn DbConnectionInfo.setJdbcDriver [self value]
  (set self.jdbcDriver value))
(fn DbConnectionInfo.setName [self value]
  (set self.name_f value)
  (self:updateUrl)
  (values))
(fn DbConnectionInfo.setUserName [self value]
  (set self.userName value)
  (self:updateUrl)
  (values))
(fn DbConnectionInfo.setPassword [self value]
  (set self.password value)
  (self:updateUrl)
  (values))
(fn DbConnectionInfo.setSchema [self value]
  (set self.schema value)
  (self:updateUrl)
  (values))
(fn DbConnectionInfo.setServer [self value]
  (set self.server value)
  (self:updateUrl)
  (values))
(fn DbConnectionInfo.setPort [self value]
  (set self.port value)
  (self:updateUrl)
  (values))
(fn DbConnectionInfo.getUserNameKey [self]
  self.USER_NAME_KEY)
(fn DbConnectionInfo.getPasswordKey [self]
  self.PASSWORD_KEY)
DbConnectionInfo

