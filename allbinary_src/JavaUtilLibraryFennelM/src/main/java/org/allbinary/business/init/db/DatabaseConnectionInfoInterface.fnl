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
(var DatabaseConnectionInfoInterface {})
(tset package.loaded "org.allbinary.business.init.db.DatabaseConnectionInfoInterface" DatabaseConnectionInfoInterface)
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
(set DatabaseConnectionInfoInterface.__index DatabaseConnectionInfoInterface)
(set DatabaseConnectionInfoInterface.className "DatabaseConnectionInfoInterface")
(set DatabaseConnectionInfoInterface.javaClassName "org.allbinary.business.init.db.DatabaseConnectionInfoInterface")
(fn DatabaseConnectionInfoInterface.getUrl [self]
  (error "abstract method getUrl")
  (values))
(fn DatabaseConnectionInfoInterface.getJdbcDriver [self]
  (error "abstract method getJdbcDriver")
  (values))
(fn DatabaseConnectionInfoInterface.getName [self]
  (error "abstract method getName")
  (values))
(fn DatabaseConnectionInfoInterface.getUserName [self]
  (error "abstract method getUserName")
  (values))
(fn DatabaseConnectionInfoInterface.getPassword [self]
  (error "abstract method getPassword")
  (values))
(fn DatabaseConnectionInfoInterface.getHost [self]
  (error "abstract method getHost")
  (values))
(fn DatabaseConnectionInfoInterface.getSchema [self]
  (error "abstract method getSchema")
  (values))
(fn DatabaseConnectionInfoInterface.getServer [self]
  (error "abstract method getServer")
  (values))
(fn DatabaseConnectionInfoInterface.getPort [self]
  (error "abstract method getPort")
  (values))
(fn DatabaseConnectionInfoInterface.setJdbcDriver [self value]
  (error "abstract method setJdbcDriver")
  (values))
(fn DatabaseConnectionInfoInterface.setName [self value]
  (error "abstract method setName")
  (values))
(fn DatabaseConnectionInfoInterface.setUserName [self value]
  (error "abstract method setUserName")
  (values))
(fn DatabaseConnectionInfoInterface.setPassword [self value]
  (error "abstract method setPassword")
  (values))
(fn DatabaseConnectionInfoInterface.setSchema [self value]
  (error "abstract method setSchema")
  (values))
(fn DatabaseConnectionInfoInterface.setServer [self value]
  (error "abstract method setServer")
  (values))
(fn DatabaseConnectionInfoInterface.setPort [self value]
  (error "abstract method setPort")
  (values))
(fn DatabaseConnectionInfoInterface.getUserNameKey [self]
  (error "abstract method getUserNameKey")
  (values))
(fn DatabaseConnectionInfoInterface.getPasswordKey [self]
  (error "abstract method getPasswordKey")
  (values))
DatabaseConnectionInfoInterface

