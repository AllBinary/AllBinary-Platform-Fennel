;; 
;; To change this license header, choose License Headers in Project Properties.
;; To change this template file, choose Tools | Templates
;; and open the template in the editor.
;; Generated Code Do Not Modify
;; package org.allbinary.logic.communication.sql
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var AbDatabaseManagement {})
(tset package.loaded "org.allbinary.logic.communication.sql.AbDatabaseManagement" AbDatabaseManagement)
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
(var InetAddress (java_lazy "java.net.InetAddress"))
(var DatabaseConnectionInfoInterface (java_lazy "org.allbinary.business.init.db.DatabaseConnectionInfoInterface"))
(var DbConnectionInfo (java_lazy "org.allbinary.business.init.db.DbConnectionInfo"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var AbSqlBean (require "org.allbinary.logic.communication.sql.AbSqlBean"))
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
(fn java_super [class name count]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
    (do
    (. class name))))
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
(set AbDatabaseManagement.__index AbDatabaseManagement)
(set AbDatabaseManagement.className "AbDatabaseManagement")
(set AbDatabaseManagement.javaClassName "org.allbinary.logic.communication.sql.AbDatabaseManagement")
(setmetatable AbDatabaseManagement {"__index" AbSqlBean})
(fn AbDatabaseManagement._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.sqlCommandLog (StringMaker.new))
  (set self.GRANT_ALL "GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON ")
  (set self.DOT_STAR ".*")
  (set self.TO " TO ")
  (set self.AT_LOCALHOST "@localhost")
  (set self.IDENTIFIED_BY " IDENTIFIED BY '")
  (set self.WITH_GRANT_OPTION "' WITH GRANT OPTION")
  (set self.FAILED "Failed")
  (set self.GET_HOST_NAME "getHostName()")
  (set self.METHOD_ADD_USER "addUser()")
  (set self.METHOD_ADD_USERS "addUsers()")
  (set self.METHOD_ADD_DB "addDb()")
  (set self.METHOD_ADD_DATABASES "addDatabases()")
  (set self.METHOD_ADD_TABLES "addTables()")
  (set self.UNABLE_TO_CREATE_USER "Unable to Create User: ")
  (set self.UNABLE_TO_CREATE_DATABASE "Unable to Create Database: ")
  (set self.UNABLE_TO_CREATE_TABLES "Unable to Create Tables")
  (set self.ADD_TABLES_RESULTS_LABEL "Add Table Results: "))
(fn AbDatabaseManagement._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (AbDatabaseManagement._new1 self ...))
    (do
      (error (.. "No constructor of AbDatabaseManagement takes " (.. count " arguments")))
      (values))))
(fn AbDatabaseManagement.new [...]
  (var self (setmetatable {} AbDatabaseManagement))
  (AbDatabaseManagement._jinit self ...)
  self)
(fn AbDatabaseManagement._new1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "DatabaseConnectionInfoInterface")))
    (do
      (AbDatabaseManagement._new1_1 self ...))
    (do
      (AbDatabaseManagement._new1_2 self ...))))
(fn AbDatabaseManagement._new1_1 [self databaseConnectionInfoInterface]
  (java_super_init AbSqlBean self databaseConnectionInfoInterface)
  (AbDatabaseManagement._init_fields self)
  self)
(fn AbDatabaseManagement._new1_2 [self connectionInfo]
  (java_super_init AbSqlBean self connectionInfo)
  (AbDatabaseManagement._init_fields self)
  self)
(fn AbDatabaseManagement.getHostName [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var addr (InetAddress.getLocalHost))
      (do
        (values "__jreturn" (addr:getHostName))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.FAILED self self.GET_HOST_NAME e)
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload AbDatabaseManagement "getHostName" 0)
(fn AbDatabaseManagement.addDbUser_j4 [self hostName db userName password]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.GRANT_ALL)
  (stringBuffer:append db)
  (stringBuffer:append self.DOT_STAR)
  (stringBuffer:append self.TO)
  (stringBuffer:append userName)
  (stringBuffer:append hostName)
  (stringBuffer:append self.IDENTIFIED_BY)
  (stringBuffer:append password)
  (stringBuffer:append self.WITH_GRANT_OPTION)
  (var sqlStatement (tostring stringBuffer))
  (self.sqlCommandLog:append sqlStatement)
  (self.sqlCommandLog:append self.commonSeps.NEW_LINE)
  ((java_super AbSqlBean "executeSQLStatement" 1) self sqlStatement)
  true)
(fn AbDatabaseManagement.addDbUser_j3 [self db userName password]
  (var (try_ok try_error try_value) (pcall (fn []
      (self:addDbUser self.AT_LOCALHOST db userName password)
      (var hostName (self:getHostName))
      (if (not (rawequal hostName nil))
        (do
          (self:addDbUser hostName db userName password)))
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") self.UNABLE_TO_CREATE_USER) ((. (require "allbinary_java") "to_string") userName)) self self.METHOD_ADD_USER e)
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn AbDatabaseManagement.addDbUser [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:addDbUser_j4 ...))
    (do
      (if (= count 3)
        (do
          (self:addDbUser_j3 ...))
        (do
          (var parent (. (getmetatable AbDatabaseManagement) "__index"))
          (if parent.addDbUser
            (do
              (parent.addDbUser self ...))
            (do
              (error (.. "No method addDbUser takes " (.. count " arguments")))
              (values))))))))
(set AbDatabaseManagement.addDbUser__jdispatcher AbDatabaseManagement.addDbUser)
(fn AbDatabaseManagement.addDb [self db]
  (var (try_ok try_error try_value) (pcall (fn []
      (var sqlStatement (.. ((. (require "allbinary_java") "to_string") self.sqlStrings.CREATE_DATABASE) ((. (require "allbinary_java") "to_string") db)))
      (self.sqlCommandLog:append sqlStatement)
      (self.sqlCommandLog:append self.commonSeps.NEW_LINE)
      ((java_super AbSqlBean "executeSQLStatement" 1) self sqlStatement)
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") self.UNABLE_TO_CREATE_DATABASE) ((. (require "allbinary_java") "to_string") db)) self self.METHOD_ADD_DB e)
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(do
  (java_overload AbDatabaseManagement "addDb" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
AbDatabaseManagement

