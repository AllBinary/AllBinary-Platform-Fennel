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
(var Initializer {})
(tset package.loaded "org.allbinary.business.installer.Initializer" Initializer)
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
(var HistoryDbInitInfo (java_lazy "org.allbinary.business.init.db.HistoryDbInitInfo"))
(var InventoryDbInitInfo (java_lazy "org.allbinary.business.init.db.InventoryDbInitInfo"))
(var LogDbInitInfo (java_lazy "org.allbinary.business.init.db.LogDbInitInfo"))
(var StaticPagesDbInitInfo (java_lazy "org.allbinary.business.init.db.StaticPagesDbInitInfo"))
(var UserDbInitInfo (java_lazy "org.allbinary.business.init.db.UserDbInitInfo"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set Initializer.__index Initializer)
(set Initializer.className "Initializer")
(set Initializer.javaClassName "org.allbinary.business.installer.Initializer")
(fn Initializer._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.userJdbcDriver nil)
    (do
      (set self.userJdbcDriver nil)))
  (if (= self.userName nil)
    (do
      (set self.userName nil)))
  (if (= self.userUserName nil)
    (do
      (set self.userUserName nil)))
  (if (= self.userPassword nil)
    (do
      (set self.userPassword nil)))
  (if (= self.userSchema nil)
    (do
      (set self.userSchema nil)))
  (if (= self.userServer nil)
    (do
      (set self.userServer nil)))
  (if (= self.userPort nil)
    (do
      (set self.userPort nil)))
  (if (= self.historyJdbcDriver nil)
    (do
      (set self.historyJdbcDriver nil)))
  (if (= self.historyName nil)
    (do
      (set self.historyName nil)))
  (if (= self.historyUserName nil)
    (do
      (set self.historyUserName nil)))
  (if (= self.historyPassword nil)
    (do
      (set self.historyPassword nil)))
  (if (= self.historySchema nil)
    (do
      (set self.historySchema nil)))
  (if (= self.historyServer nil)
    (do
      (set self.historyServer nil)))
  (if (= self.historyPort nil)
    (do
      (set self.historyPort nil)))
  (if (= self.logJdbcDriver nil)
    (do
      (set self.logJdbcDriver nil)))
  (if (= self.logName nil)
    (do
      (set self.logName nil)))
  (if (= self.logUserName nil)
    (do
      (set self.logUserName nil)))
  (if (= self.logPassword nil)
    (do
      (set self.logPassword nil)))
  (if (= self.logSchema nil)
    (do
      (set self.logSchema nil)))
  (if (= self.logServer nil)
    (do
      (set self.logServer nil)))
  (if (= self.logPort nil)
    (do
      (set self.logPort nil)))
  (if (= self.inventoryJdbcDriver nil)
    (do
      (set self.inventoryJdbcDriver nil)))
  (if (= self.inventoryName nil)
    (do
      (set self.inventoryName nil)))
  (if (= self.inventoryUserName nil)
    (do
      (set self.inventoryUserName nil)))
  (if (= self.inventoryPassword nil)
    (do
      (set self.inventoryPassword nil)))
  (if (= self.inventorySchema nil)
    (do
      (set self.inventorySchema nil)))
  (if (= self.inventoryServer nil)
    (do
      (set self.inventoryServer nil)))
  (if (= self.inventoryPort nil)
    (do
      (set self.inventoryPort nil)))
  (if (= self.staticPagesJdbcDriver nil)
    (do
      (set self.staticPagesJdbcDriver nil)))
  (if (= self.staticPagesName nil)
    (do
      (set self.staticPagesName nil)))
  (if (= self.staticPagesUserName nil)
    (do
      (set self.staticPagesUserName nil)))
  (if (= self.staticPagesPassword nil)
    (do
      (set self.staticPagesPassword nil)))
  (if (= self.staticPagesSchema nil)
    (do
      (set self.staticPagesSchema nil)))
  (if (= self.staticPagesServer nil)
    (do
      (set self.staticPagesServer nil)))
  (if (= self.staticPagesPort nil)
    (do
      (set self.staticPagesPort nil))))
(fn Initializer._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (Initializer._new1 self ...))
    (do
      (error (.. "No constructor of Initializer takes " (.. count " arguments")))
      (values))))
(fn Initializer.new [...]
  (var self (setmetatable {} Initializer))
  (Initializer._jinit self ...)
  self)
(fn Initializer._new1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "Map")))
    (do
      (Initializer._new1_1 self ...))
    (do
      (Initializer._new1_2 self ...))))
(fn Initializer._new1_1 [self map]
  (Initializer._init_fields self)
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
  (self:getFormData hashMap)
  self)
(fn Initializer._new1_2 [self initHashMap]
  (Initializer._init_fields self)
  (self:getFormData initHashMap)
  self)
(fn Initializer.getFormData [self hashMap]
  (var (try_ok try_error try_value) (pcall (fn []
      (var initializerData (InitializerData.getInstance))
      (set self.userJdbcDriver (hashMap:get initializerData.CUSTOMERJDBCDRIVER))
      (set self.userName (hashMap:get initializerData.CUSTOMERNAME))
      (set self.userUserName (hashMap:get initializerData.CUSTOMERUSERNAME))
      (set self.userPassword (hashMap:get initializerData.CUSTOMERPASSWORD))
      (set self.userSchema (hashMap:get initializerData.CUSTOMERSCHEMA))
      (set self.userServer (hashMap:get initializerData.CUSTOMERSERVER))
      (set self.userPort (hashMap:get initializerData.CUSTOMERPORT))
      (set self.historyJdbcDriver (hashMap:get initializerData.HISTORYJDBCDRIVER))
      (set self.historyName (hashMap:get initializerData.HISTORYNAME))
      (set self.historyUserName (hashMap:get initializerData.HISTORYUSERNAME))
      (set self.historyPassword (hashMap:get initializerData.HISTORYPASSWORD))
      (set self.historySchema (hashMap:get initializerData.HISTORYSCHEMA))
      (set self.historyServer (hashMap:get initializerData.HISTORYSERVER))
      (set self.historyPort (hashMap:get initializerData.HISTORYPORT))
      (set self.logJdbcDriver (hashMap:get initializerData.LOGJDBCDRIVER))
      (set self.logName (hashMap:get initializerData.LOGNAME))
      (set self.logUserName (hashMap:get initializerData.LOGUSERNAME))
      (set self.logPassword (hashMap:get initializerData.LOGPASSWORD))
      (set self.logSchema (hashMap:get initializerData.LOGSCHEMA))
      (set self.logServer (hashMap:get initializerData.LOGSERVER))
      (set self.logPort (hashMap:get initializerData.LOGPORT))
      (set self.inventoryJdbcDriver (hashMap:get initializerData.INVENTORYJDBCDRIVER))
      (set self.inventoryName (hashMap:get initializerData.INVENTORYNAME))
      (set self.inventoryUserName (hashMap:get initializerData.INVENTORYUSERNAME))
      (set self.inventoryPassword (hashMap:get initializerData.INVENTORYPASSWORD))
      (set self.inventorySchema (hashMap:get initializerData.INVENTORYSCHEMA))
      (set self.inventoryServer (hashMap:get initializerData.INVENTORYSERVER))
      (set self.inventoryPort (hashMap:get initializerData.INVENTORYPORT))
      (set self.staticPagesJdbcDriver (hashMap:get initializerData.STATICPAGESJDBCDRIVER))
      (set self.staticPagesName (hashMap:get initializerData.STATICPAGESNAME))
      (set self.staticPagesUserName (hashMap:get initializerData.STATICPAGESUSERNAME))
      (set self.staticPagesPassword (hashMap:get initializerData.STATICPAGESPASSWORD))
      (set self.staticPagesSchema (hashMap:get initializerData.STATICPAGESSCHEMA))
      (set self.staticPagesServer (hashMap:get initializerData.STATICPAGESSERVER))
      (set self.staticPagesPort (hashMap:get initializerData.STATICPAGESPORT)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put "Unable to get form data" self "getFormData()" e))))
(fn Initializer.isJdbcDriverValid [self jdbcDriverClassPathString]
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
(fn Initializer.isValid [self]
  (var isValid true)
  (if (not (pick-values 1 (self:isJdbcDriverValid self.userJdbcDriver)))
    (do
      (set isValid false)))
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.userName Initializer.MIN Initializer.MAXDB)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.userUserName Initializer.MIN Initializer.MAX)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.userPassword Initializer.MINPASSWORD Initializer.MAX)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (self:isJdbcDriverValid self.historyJdbcDriver)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.historyName Initializer.MIN Initializer.MAXDB)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.historyUserName Initializer.MIN Initializer.MAX)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.historyPassword Initializer.MINPASSWORD Initializer.MAX)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (self:isJdbcDriverValid self.logJdbcDriver)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.logName Initializer.MIN Initializer.MAXDB)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.logUserName Initializer.MIN Initializer.MAX)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.logPassword Initializer.MINPASSWORD Initializer.MAX)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (self:isJdbcDriverValid self.inventoryJdbcDriver)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.inventoryName Initializer.MIN Initializer.MAXDB)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.inventoryUserName Initializer.MIN Initializer.MAX)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.inventoryPassword Initializer.MINPASSWORD Initializer.MAX)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (self:isJdbcDriverValid self.staticPagesJdbcDriver)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.staticPagesName Initializer.MIN Initializer.MAXDB)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.staticPagesUserName Initializer.MIN Initializer.MAX)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.staticPagesPassword Initializer.MINPASSWORD Initializer.MAX)))
    (do
      (set isValid false)))
  isValid)
(fn Initializer.getJdbcDriverValidationInfo [self jdbcDriver]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "The JDBC driver (")
  (stringBuffer:append jdbcDriver)
  (stringBuffer:append ") you have provided is not valid.<br/>")
  (tostring stringBuffer))
(fn Initializer.getJdbcDriverSolutionInfo [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>")
  (stringBuffer:append "1. A JDBC driver you specified is not in your classpath.<br/>")
  (stringBuffer:append "Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>")
  (stringBuffer:append "Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>")
  (stringBuffer:append "Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>")
  (stringBuffer:append "2. The JDBC driver you specified does not exit.<br/>")
  (stringBuffer:append "Solution: Get a JDBC driver. <br/>")
  (stringBuffer:append "3. The JDBC driver you specified is not valid.<br/>")
  (stringBuffer:append "Solution: Use a valid JDBC driver.<p/>")
  (tostring stringBuffer))
(fn Initializer.getInvalidInfo [self]
  (var isJdbcDriversValid true)
  (var stringBuffer (StringMaker.new))
  (if (not (pick-values 1 (self:isJdbcDriverValid self.userJdbcDriver)))
    (do
      (set isJdbcDriversValid false)
      (stringBuffer:append (self:getJdbcDriverValidationInfo self.userJdbcDriver))))
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.userName Initializer.MIN Initializer.MAXDB)))
    (do
      (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "User db name should be < ") ((. (require "allbinary_java") "to_string") Initializer.MAXDB))) ((. (require "allbinary_java") "to_string") " and > "))) ((. (require "allbinary_java") "to_string") Initializer.MIN))) ((. (require "allbinary_java") "to_string") " characters in length.<br />")))))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.userUserName Initializer.MIN Initializer.MAX)))
    (do
      (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "User db username should be < ") ((. (require "allbinary_java") "to_string") Initializer.MAX))) ((. (require "allbinary_java") "to_string") " and > "))) ((. (require "allbinary_java") "to_string") Initializer.MIN))) ((. (require "allbinary_java") "to_string") " characters in length.<br />")))))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.userPassword Initializer.MINPASSWORD Initializer.MAX)))
    (do
      (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "User DB password should be < ") ((. (require "allbinary_java") "to_string") Initializer.MAX))) ((. (require "allbinary_java") "to_string") " and > "))) ((. (require "allbinary_java") "to_string") Initializer.MINPASSWORD))) ((. (require "allbinary_java") "to_string") " characters in length.<br />")))))
  (if (not (pick-values 1 (self:isJdbcDriverValid self.historyJdbcDriver)))
    (do
      (set isJdbcDriversValid false)
      (stringBuffer:append (self:getJdbcDriverValidationInfo self.historyJdbcDriver))))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.historyName Initializer.MIN Initializer.MAXDB)))
    (do
      (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "History db should be < ") ((. (require "allbinary_java") "to_string") Initializer.MAXDB))) ((. (require "allbinary_java") "to_string") " and > "))) ((. (require "allbinary_java") "to_string") Initializer.MIN))) ((. (require "allbinary_java") "to_string") " characters in length.<br />")))))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.historyUserName Initializer.MIN Initializer.MAX)))
    (do
      (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "History db username should be < ") ((. (require "allbinary_java") "to_string") Initializer.MAX))) ((. (require "allbinary_java") "to_string") " and > "))) ((. (require "allbinary_java") "to_string") Initializer.MIN))) ((. (require "allbinary_java") "to_string") " characters in length.<br />")))))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.historyPassword Initializer.MINPASSWORD Initializer.MAX)))
    (do
      (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "History db password should be < ") ((. (require "allbinary_java") "to_string") Initializer.MAX))) ((. (require "allbinary_java") "to_string") " and > "))) ((. (require "allbinary_java") "to_string") Initializer.MINPASSWORD))) ((. (require "allbinary_java") "to_string") " characters in length.<br />")))))
  (if (not (pick-values 1 (self:isJdbcDriverValid self.logJdbcDriver)))
    (do
      (set isJdbcDriversValid false)
      (stringBuffer:append (self:getJdbcDriverValidationInfo self.logJdbcDriver))))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.logName Initializer.MIN Initializer.MAXDB)))
    (do
      (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Log db should be < ") ((. (require "allbinary_java") "to_string") Initializer.MAXDB))) ((. (require "allbinary_java") "to_string") " and > "))) ((. (require "allbinary_java") "to_string") Initializer.MIN))) ((. (require "allbinary_java") "to_string") " characters in length.<br />")))))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.logUserName Initializer.MIN Initializer.MAX)))
    (do
      (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Log db username should be < ") ((. (require "allbinary_java") "to_string") Initializer.MAX))) ((. (require "allbinary_java") "to_string") " and > "))) ((. (require "allbinary_java") "to_string") Initializer.MIN))) ((. (require "allbinary_java") "to_string") " characters in length.<br />")))))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.logPassword Initializer.MINPASSWORD Initializer.MAX)))
    (do
      (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Log db password should be < ") ((. (require "allbinary_java") "to_string") Initializer.MAX))) ((. (require "allbinary_java") "to_string") " and > "))) ((. (require "allbinary_java") "to_string") Initializer.MINPASSWORD))) ((. (require "allbinary_java") "to_string") " characters in length.<br />")))))
  (if (not (pick-values 1 (self:isJdbcDriverValid self.inventoryJdbcDriver)))
    (do
      (set isJdbcDriversValid false)
      (stringBuffer:append (self:getJdbcDriverValidationInfo self.inventoryJdbcDriver))))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.inventoryName Initializer.MIN Initializer.MAXDB)))
    (do
      (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Inventory db should be < ") ((. (require "allbinary_java") "to_string") Initializer.MAXDB))) ((. (require "allbinary_java") "to_string") " and > "))) ((. (require "allbinary_java") "to_string") Initializer.MIN))) ((. (require "allbinary_java") "to_string") " characters in length.<br />")))))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.inventoryUserName Initializer.MIN Initializer.MAX)))
    (do
      (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Inventory db username should be < ") ((. (require "allbinary_java") "to_string") Initializer.MAX))) ((. (require "allbinary_java") "to_string") " and > "))) ((. (require "allbinary_java") "to_string") Initializer.MIN))) ((. (require "allbinary_java") "to_string") " characters in length.<br />")))))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.inventoryPassword Initializer.MINPASSWORD Initializer.MAX)))
    (do
      (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Inventory DB password should be < ") ((. (require "allbinary_java") "to_string") Initializer.MAX))) ((. (require "allbinary_java") "to_string") " and > "))) ((. (require "allbinary_java") "to_string") Initializer.MINPASSWORD))) ((. (require "allbinary_java") "to_string") " characters in length.<br />")))))
  (if (not (pick-values 1 (self:isJdbcDriverValid self.staticPagesJdbcDriver)))
    (do
      (set isJdbcDriversValid false)
      (stringBuffer:append (self:getJdbcDriverValidationInfo self.staticPagesJdbcDriver))))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.staticPagesName Initializer.MIN Initializer.MAXDB)))
    (do
      (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Static Pages db should be < ") ((. (require "allbinary_java") "to_string") Initializer.MAXDB))) ((. (require "allbinary_java") "to_string") " and > "))) ((. (require "allbinary_java") "to_string") Initializer.MIN))) ((. (require "allbinary_java") "to_string") " characters in length.<br />")))))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.staticPagesUserName Initializer.MIN Initializer.MAX)))
    (do
      (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Static Pages db username should be < ") ((. (require "allbinary_java") "to_string") Initializer.MAX))) ((. (require "allbinary_java") "to_string") " and > "))) ((. (require "allbinary_java") "to_string") Initializer.MIN))) ((. (require "allbinary_java") "to_string") " characters in length.<br />")))))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.staticPagesPassword Initializer.MINPASSWORD Initializer.MAX)))
    (do
      (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Static Pages DB password should be < ") ((. (require "allbinary_java") "to_string") Initializer.MAX))) ((. (require "allbinary_java") "to_string") " and > "))) ((. (require "allbinary_java") "to_string") Initializer.MINPASSWORD))) ((. (require "allbinary_java") "to_string") " characters in length.<br />")))))
  (if (not isJdbcDriversValid)
    (do
      (stringBuffer:append (self:getJdbcDriverSolutionInfo))))
  (tostring stringBuffer))
(tset Initializer "set" (fn [self]
  (self.logUtil:putF "Creating DB connection files" self "set()")
  (var userDbInitInfo (UserDbInitInfo.new false))
  (userDbInitInfo:setJdbcDriver self.userJdbcDriver)
  (userDbInitInfo:setName self.userName)
  (userDbInitInfo:setUserName self.userUserName)
  (userDbInitInfo:setPassword self.userPassword)
  (userDbInitInfo:setSchema self.userSchema)
  (userDbInitInfo:setServer self.userServer)
  (userDbInitInfo:setPort self.userPort)
  (userDbInitInfo:setHasRead true)
  (userDbInitInfo:write)
  (var historyDbInitInfo (HistoryDbInitInfo.new false))
  (historyDbInitInfo:setJdbcDriver self.historyJdbcDriver)
  (historyDbInitInfo:setName self.historyName)
  (historyDbInitInfo:setUserName self.historyUserName)
  (historyDbInitInfo:setPassword self.historyPassword)
  (historyDbInitInfo:setSchema self.historySchema)
  (historyDbInitInfo:setServer self.historyServer)
  (historyDbInitInfo:setPort self.historyPort)
  (historyDbInitInfo:setHasRead true)
  (historyDbInitInfo:write)
  (var logDbInitInfo (LogDbInitInfo.new false))
  (logDbInitInfo:setJdbcDriver self.logJdbcDriver)
  (logDbInitInfo:setName self.logName)
  (logDbInitInfo:setUserName self.logUserName)
  (logDbInitInfo:setPassword self.logPassword)
  (logDbInitInfo:setSchema self.logSchema)
  (logDbInitInfo:setServer self.logServer)
  (logDbInitInfo:setPort self.logPort)
  (logDbInitInfo:setHasRead true)
  (logDbInitInfo:write)
  (var staticPagesDbInitInfo (StaticPagesDbInitInfo.new false))
  (staticPagesDbInitInfo:setJdbcDriver self.staticPagesJdbcDriver)
  (staticPagesDbInitInfo:setName self.staticPagesName)
  (staticPagesDbInitInfo:setUserName self.staticPagesUserName)
  (staticPagesDbInitInfo:setPassword self.staticPagesPassword)
  (staticPagesDbInitInfo:setSchema self.staticPagesSchema)
  (staticPagesDbInitInfo:setServer self.staticPagesServer)
  (staticPagesDbInitInfo:setPort self.staticPagesPort)
  (staticPagesDbInitInfo:setHasRead true)
  (staticPagesDbInitInfo:write)
  (var inventoryDbInitInfo (InventoryDbInitInfo.new false))
  (inventoryDbInitInfo:setJdbcDriver self.inventoryJdbcDriver)
  (inventoryDbInitInfo:setName self.inventoryName)
  (inventoryDbInitInfo:setUserName self.inventoryUserName)
  (inventoryDbInitInfo:setPassword self.inventoryPassword)
  (inventoryDbInitInfo:setSchema self.inventorySchema)
  (inventoryDbInitInfo:setServer self.inventoryServer)
  (inventoryDbInitInfo:setPort self.inventoryPort)
  (inventoryDbInitInfo:setHasRead true)
  (inventoryDbInitInfo:write)
  (self.logUtil:putF "Created DB connection files" self "set()")
  (values)))
(set Initializer.MAXDB 30)
(set Initializer.MAX 16)
(set Initializer.MIN 4)
(set Initializer.MINPASSWORD 0)
Initializer

