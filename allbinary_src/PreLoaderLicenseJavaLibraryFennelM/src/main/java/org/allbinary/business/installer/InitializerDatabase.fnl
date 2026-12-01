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
;; package org.allbinary.business.installer
(var InitializerDatabase {})
(tset package.loaded "org.allbinary.business.installer.InitializerDatabase" InitializerDatabase)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var Map (java_lazy "java.util.Map"))
(var Set (java_lazy "java.util.Set"))
(var DatabaseConnectionInfoInterface (java_lazy "org.allbinary.business.init.db.DatabaseConnectionInfoInterface"))
(var DbConnectionInfo (java_lazy "org.allbinary.business.init.db.DbConnectionInfo"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var DynamicInitDb (java_lazy "org.allbinary.business.installer.DynamicInitDb"))
(var InitializerData (java_lazy "org.allbinary.business.installer.InitializerData"))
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
(set InitializerDatabase.__index InitializerDatabase)
(set InitializerDatabase.className "InitializerDatabase")
(set InitializerDatabase.javaClassName "org.allbinary.business.installer.InitializerDatabase")
(fn InitializerDatabase._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.adminDbUserName nil)
    (do
      (set self.adminDbUserName nil)))
  (if (= self.adminDbPassword nil)
    (do
      (set self.adminDbPassword nil)))
  (if (= self.adminJdbcDriver nil)
    (do
      (set self.adminJdbcDriver nil)))
  (if (= self.adminSchema nil)
    (do
      (set self.adminSchema nil)))
  (if (= self.adminServer nil)
    (do
      (set self.adminServer nil)))
  (if (= self.adminPort nil)
    (do
      (set self.adminPort nil)))
  (if (= self.initDb nil)
    (do
      (set self.initDb nil))))
(fn InitializerDatabase._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (InitializerDatabase._new2 self ...))
    (do
      (error (.. "No constructor of InitializerDatabase takes " (.. count " arguments")))
      (values))))
(fn InitializerDatabase.new [...]
  (var self (setmetatable {} InitializerDatabase))
  (InitializerDatabase._jinit self ...)
  self)
(fn InitializerDatabase._new2 [self ...]
  (var (java_a1 java_a2) ...)
  (if (and (and true (or (= java_a1 nil) (java_is java_a1 "AbeClientInformationInterface"))) (or (= java_a2 nil) (java_is java_a2 "Map")))
    (do
      (InitializerDatabase._new2_1 self ...))
    (do
      (InitializerDatabase._new2_2 self ...))))
(fn InitializerDatabase._new2_1 [self abeClientInformation map]
  (InitializerDatabase._init_fields self)
  (var stringBuffer (StringMaker.new))
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (var keys (map:keySet))
  (var keyArray (keys:toArray))
  (var size (or keyArray.n (length keyArray)))
  (for [index 0 (- size 1)]
    (var key (. keyArray (+ index 1)))
    (var values_jf (map:get key))
    (hashMap:put (tostring key) (tostring (. values_jf 1)))
    (stringBuffer:delete 0 (: stringBuffer "length"))
    (stringBuffer:append "key: ")
    (stringBuffer:append key)
    (stringBuffer:append " Value: ")
    (stringBuffer:append (. values_jf 1))
    (self.logUtil:putF (tostring stringBuffer) self "getFormData()"))
  (self:getFormData abeClientInformation hashMap)
  self)
(fn InitializerDatabase._new2_2 [self abeClientInformation initHashMap]
  (InitializerDatabase._init_fields self)
  (self:getFormData abeClientInformation initHashMap)
  self)
(fn InitializerDatabase.getFormData [self abeClientInformation hashMap]
  (var (try_ok try_error try_value) (pcall (fn []
      (var initializerData (InitializerData.getInstance))
      (self:setAdminDbUserName (hashMap:get initializerData.DBUSER))
      (self:setAdminDbPassword (hashMap:get initializerData.DBPASSWORD))
      (self:setAdminJdbcDriver (hashMap:get initializerData.ADMINJDBCDRIVER))
      (self:setAdminSchema (hashMap:get initializerData.ADMINSCHEMA))
      (self:setAdminServer (hashMap:get initializerData.ADMINSERVER))
      (self:setAdminPort (hashMap:get initializerData.ADMINPORT))
      (var dbConnectionInfo (DbConnectionInfo.new))
      (var adminDbName (. (StringUtil.getInstance) "EMPTY_STRING"))
      (dbConnectionInfo:setJdbcDriver (self:getAdminJdbcDriver))
      (dbConnectionInfo:setName adminDbName)
      (dbConnectionInfo:setUserName (self:getAdminDbUserName))
      (dbConnectionInfo:setPassword (self:getAdminDbPassword))
      (dbConnectionInfo:setSchema (self:getAdminSchema))
      (dbConnectionInfo:setServer (self:getAdminServer))
      (dbConnectionInfo:setPort (self:getAdminPort))
      (set self.initDb (DynamicInitDb.new abeClientInformation dbConnectionInfo)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put "Unable to get form data" self "getFormData()" e))))
(fn InitializerDatabase.isJdbcDriverValid [self jdbcDriverClassPathString]
  (var (try_ok try_error try_value) (pcall (fn []
      (: (require jdbcDriverClassPathString) "newInstance")
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADERERROR"))
        (do
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self commonStrings.IS_VALID e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn InitializerDatabase.isValid [self]
  (var isValid true)
  (if (not (pick-values 1 (self:isJdbcDriverValid self.adminJdbcDriver)))
    (do
      (set isValid false)))
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.adminDbUserName InitializerDatabase.MIN InitializerDatabase.MAX)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.adminDbPassword InitializerDatabase.MINPASSWORD InitializerDatabase.MAX)))
    (do
      (set isValid false)))
  isValid)
(fn InitializerDatabase.getJdbcDriverValidationInfo [self jdbcDriver]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "The JDBC driver (")
  (stringBuffer:append jdbcDriver)
  (stringBuffer:append ") you have provided is not valid.<br/>")
  (tostring stringBuffer))
(fn InitializerDatabase.getInvalidInfo [self]
  (var isValid true)
  (var isJdbcDriversValid true)
  (var stringBuffer (StringMaker.new))
  (if (not (pick-values 1 (self:isJdbcDriverValid self.adminJdbcDriver)))
    (do
      (set isJdbcDriversValid false)
      (stringBuffer:append (self:getJdbcDriverValidationInfo (self:getAdminJdbcDriver)))))
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.adminDbUserName InitializerDatabase.MIN InitializerDatabase.MAX)))
    (do
      (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Admin username should be < ") ((. (require "allbinary_java") "to_string") InitializerDatabase.MAX))) ((. (require "allbinary_java") "to_string") " and > "))) ((. (require "allbinary_java") "to_string") InitializerDatabase.MIN))) ((. (require "allbinary_java") "to_string") " characters in length.<br />")))))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.adminDbPassword InitializerDatabase.MINPASSWORD InitializerDatabase.MAX)))
    (do
      (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Admin password should be < ") ((. (require "allbinary_java") "to_string") InitializerDatabase.MAX))) ((. (require "allbinary_java") "to_string") " and > "))) ((. (require "allbinary_java") "to_string") InitializerDatabase.MINPASSWORD))) ((. (require "allbinary_java") "to_string") " characters in length.<br />")))))
  (if (not isJdbcDriversValid)
    (do
      (stringBuffer:append (: (InitializerData.getInstance) "getJdbcDriverSolutionInfo"))))
  (tostring stringBuffer))
(fn InitializerDatabase.createUsers [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.initDb:addUsers)
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put "Unable to Create Users" self "createUsers()" e)
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn InitializerDatabase.createDatabases [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.initDb:addDatabases)
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put "Unable to Create Databases" self "createDatabases()" e)
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn InitializerDatabase.createTables [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.initDb:addTables)
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put "Unable to Create Tables" self "createTables()" e)
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn InitializerDatabase.getAdminDbUserName [self]
  self.adminDbUserName)
(fn InitializerDatabase.setAdminDbUserName [self adminDbUserName]
  (set self.adminDbUserName adminDbUserName))
(fn InitializerDatabase.getAdminDbPassword [self]
  self.adminDbPassword)
(fn InitializerDatabase.setAdminDbPassword [self adminDbPassword]
  (set self.adminDbPassword adminDbPassword))
(fn InitializerDatabase.getAdminJdbcDriver [self]
  self.adminJdbcDriver)
(fn InitializerDatabase.setAdminJdbcDriver [self adminJdbcDriver]
  (set self.adminJdbcDriver adminJdbcDriver))
(fn InitializerDatabase.getAdminSchema [self]
  self.adminSchema)
(fn InitializerDatabase.setAdminSchema [self adminSchema]
  (set self.adminSchema adminSchema))
(fn InitializerDatabase.getAdminServer [self]
  self.adminServer)
(fn InitializerDatabase.setAdminServer [self adminServer]
  (set self.adminServer adminServer))
(fn InitializerDatabase.getAdminPort [self]
  self.adminPort)
(fn InitializerDatabase.setAdminPort [self adminPort]
  (set self.adminPort adminPort))
(set InitializerDatabase.MAXDB 30)
(set InitializerDatabase.MAX 16)
(set InitializerDatabase.MIN 4)
(set InitializerDatabase.MINPASSWORD 0)
InitializerDatabase

