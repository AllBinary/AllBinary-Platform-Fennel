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
(set Initializer.__index Initializer)
(set Initializer.className "Initializer")
(set Initializer.javaClassName "org.allbinary.business.installer.Initializer")
(fn Initializer._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.userJdbcDriver_pInitializer nil)
    (do
      (set self.userJdbcDriver_pInitializer nil)))
  (if (= self.userName_pInitializer nil)
    (do
      (set self.userName_pInitializer nil)))
  (if (= self.userUserName_pInitializer nil)
    (do
      (set self.userUserName_pInitializer nil)))
  (if (= self.userPassword_pInitializer nil)
    (do
      (set self.userPassword_pInitializer nil)))
  (if (= self.userSchema_pInitializer nil)
    (do
      (set self.userSchema_pInitializer nil)))
  (if (= self.userServer_pInitializer nil)
    (do
      (set self.userServer_pInitializer nil)))
  (if (= self.userPort_pInitializer nil)
    (do
      (set self.userPort_pInitializer nil)))
  (if (= self.historyJdbcDriver_pInitializer nil)
    (do
      (set self.historyJdbcDriver_pInitializer nil)))
  (if (= self.historyName_pInitializer nil)
    (do
      (set self.historyName_pInitializer nil)))
  (if (= self.historyUserName_pInitializer nil)
    (do
      (set self.historyUserName_pInitializer nil)))
  (if (= self.historyPassword_pInitializer nil)
    (do
      (set self.historyPassword_pInitializer nil)))
  (if (= self.historySchema_pInitializer nil)
    (do
      (set self.historySchema_pInitializer nil)))
  (if (= self.historyServer_pInitializer nil)
    (do
      (set self.historyServer_pInitializer nil)))
  (if (= self.historyPort_pInitializer nil)
    (do
      (set self.historyPort_pInitializer nil)))
  (if (= self.logJdbcDriver_pInitializer nil)
    (do
      (set self.logJdbcDriver_pInitializer nil)))
  (if (= self.logName_pInitializer nil)
    (do
      (set self.logName_pInitializer nil)))
  (if (= self.logUserName_pInitializer nil)
    (do
      (set self.logUserName_pInitializer nil)))
  (if (= self.logPassword_pInitializer nil)
    (do
      (set self.logPassword_pInitializer nil)))
  (if (= self.logSchema_pInitializer nil)
    (do
      (set self.logSchema_pInitializer nil)))
  (if (= self.logServer_pInitializer nil)
    (do
      (set self.logServer_pInitializer nil)))
  (if (= self.logPort_pInitializer nil)
    (do
      (set self.logPort_pInitializer nil)))
  (if (= self.inventoryJdbcDriver_pInitializer nil)
    (do
      (set self.inventoryJdbcDriver_pInitializer nil)))
  (if (= self.inventoryName_pInitializer nil)
    (do
      (set self.inventoryName_pInitializer nil)))
  (if (= self.inventoryUserName_pInitializer nil)
    (do
      (set self.inventoryUserName_pInitializer nil)))
  (if (= self.inventoryPassword_pInitializer nil)
    (do
      (set self.inventoryPassword_pInitializer nil)))
  (if (= self.inventorySchema_pInitializer nil)
    (do
      (set self.inventorySchema_pInitializer nil)))
  (if (= self.inventoryServer_pInitializer nil)
    (do
      (set self.inventoryServer_pInitializer nil)))
  (if (= self.inventoryPort_pInitializer nil)
    (do
      (set self.inventoryPort_pInitializer nil)))
  (if (= self.staticPagesJdbcDriver_pInitializer nil)
    (do
      (set self.staticPagesJdbcDriver_pInitializer nil)))
  (if (= self.staticPagesName_pInitializer nil)
    (do
      (set self.staticPagesName_pInitializer nil)))
  (if (= self.staticPagesUserName_pInitializer nil)
    (do
      (set self.staticPagesUserName_pInitializer nil)))
  (if (= self.staticPagesPassword_pInitializer nil)
    (do
      (set self.staticPagesPassword_pInitializer nil)))
  (if (= self.staticPagesSchema_pInitializer nil)
    (do
      (set self.staticPagesSchema_pInitializer nil)))
  (if (= self.staticPagesServer_pInitializer nil)
    (do
      (set self.staticPagesServer_pInitializer nil)))
  (if (= self.staticPagesPort_pInitializer nil)
    (do
      (set self.staticPagesPort_pInitializer nil))))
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
    (hashMap:put ((. (require "allbinary_java") "new_string") key) ((. (require "allbinary_java") "new_string") (. values_jf 1)))
    (stringBuffer:delete 0 (: stringBuffer "length"))
    (stringBuffer:append "key: ")
    (stringBuffer:append key)
    (stringBuffer:append " Value: ")
    (stringBuffer:append (. values_jf 1))
    (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "getFormData()"))
  (self:getFormData hashMap)
  self)
(fn Initializer._new1_2 [self initHashMap]
  (Initializer._init_fields self)
  (self:getFormData initHashMap)
  self)
(fn Initializer.getFormData [self hashMap]
  (var (try_ok try_error try_value) (pcall (fn []
      (var initializerData (InitializerData.getInstance))
      (set self.userJdbcDriver_pInitializer (hashMap:get initializerData.CUSTOMERJDBCDRIVER))
      (set self.userName_pInitializer (hashMap:get initializerData.CUSTOMERNAME))
      (set self.userUserName_pInitializer (hashMap:get initializerData.CUSTOMERUSERNAME))
      (set self.userPassword_pInitializer (hashMap:get initializerData.CUSTOMERPASSWORD))
      (set self.userSchema_pInitializer (hashMap:get initializerData.CUSTOMERSCHEMA))
      (set self.userServer_pInitializer (hashMap:get initializerData.CUSTOMERSERVER))
      (set self.userPort_pInitializer (hashMap:get initializerData.CUSTOMERPORT))
      (set self.historyJdbcDriver_pInitializer (hashMap:get initializerData.HISTORYJDBCDRIVER))
      (set self.historyName_pInitializer (hashMap:get initializerData.HISTORYNAME))
      (set self.historyUserName_pInitializer (hashMap:get initializerData.HISTORYUSERNAME))
      (set self.historyPassword_pInitializer (hashMap:get initializerData.HISTORYPASSWORD))
      (set self.historySchema_pInitializer (hashMap:get initializerData.HISTORYSCHEMA))
      (set self.historyServer_pInitializer (hashMap:get initializerData.HISTORYSERVER))
      (set self.historyPort_pInitializer (hashMap:get initializerData.HISTORYPORT))
      (set self.logJdbcDriver_pInitializer (hashMap:get initializerData.LOGJDBCDRIVER))
      (set self.logName_pInitializer (hashMap:get initializerData.LOGNAME))
      (set self.logUserName_pInitializer (hashMap:get initializerData.LOGUSERNAME))
      (set self.logPassword_pInitializer (hashMap:get initializerData.LOGPASSWORD))
      (set self.logSchema_pInitializer (hashMap:get initializerData.LOGSCHEMA))
      (set self.logServer_pInitializer (hashMap:get initializerData.LOGSERVER))
      (set self.logPort_pInitializer (hashMap:get initializerData.LOGPORT))
      (set self.inventoryJdbcDriver_pInitializer (hashMap:get initializerData.INVENTORYJDBCDRIVER))
      (set self.inventoryName_pInitializer (hashMap:get initializerData.INVENTORYNAME))
      (set self.inventoryUserName_pInitializer (hashMap:get initializerData.INVENTORYUSERNAME))
      (set self.inventoryPassword_pInitializer (hashMap:get initializerData.INVENTORYPASSWORD))
      (set self.inventorySchema_pInitializer (hashMap:get initializerData.INVENTORYSCHEMA))
      (set self.inventoryServer_pInitializer (hashMap:get initializerData.INVENTORYSERVER))
      (set self.inventoryPort_pInitializer (hashMap:get initializerData.INVENTORYPORT))
      (set self.staticPagesJdbcDriver_pInitializer (hashMap:get initializerData.STATICPAGESJDBCDRIVER))
      (set self.staticPagesName_pInitializer (hashMap:get initializerData.STATICPAGESNAME))
      (set self.staticPagesUserName_pInitializer (hashMap:get initializerData.STATICPAGESUSERNAME))
      (set self.staticPagesPassword_pInitializer (hashMap:get initializerData.STATICPAGESPASSWORD))
      (set self.staticPagesSchema_pInitializer (hashMap:get initializerData.STATICPAGESSCHEMA))
      (set self.staticPagesServer_pInitializer (hashMap:get initializerData.STATICPAGESSERVER))
      (set self.staticPagesPort_pInitializer (hashMap:get initializerData.STATICPAGESPORT)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put "Unable to get form data" self "getFormData()" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn Initializer.isJdbcDriverValid [self jdbcDriverClassPathString]
  (var jf_ret_30 false)
  (var jf_val_30 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (: ((. (require "java.lang.ClassLoader") "forName") jdbcDriverClassPathString) "newInstance")
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADERERROR"))
            (do
              (var commonStrings (CommonStrings.getInstance))
              (self.logUtil:put commonStrings.EXCEPTION self commonStrings.IS_VALID e)))
          (set jf_ret_30 true) (set jf_val_30 false)))))
  (if jf_ret_30 jf_val_30
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn Initializer.isValid [self]
  (var isValid true)
  (if (not (pick-values 1 (self:isJdbcDriverValid self.userJdbcDriver_pInitializer)))
    (do
      (set isValid false)))
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.userName_pInitializer Initializer.MIN Initializer.MAXDB)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.userUserName_pInitializer Initializer.MIN Initializer.MAX)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.userPassword_pInitializer Initializer.MINPASSWORD Initializer.MAX)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (self:isJdbcDriverValid self.historyJdbcDriver_pInitializer)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.historyName_pInitializer Initializer.MIN Initializer.MAXDB)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.historyUserName_pInitializer Initializer.MIN Initializer.MAX)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.historyPassword_pInitializer Initializer.MINPASSWORD Initializer.MAX)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (self:isJdbcDriverValid self.logJdbcDriver_pInitializer)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.logName_pInitializer Initializer.MIN Initializer.MAXDB)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.logUserName_pInitializer Initializer.MIN Initializer.MAX)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.logPassword_pInitializer Initializer.MINPASSWORD Initializer.MAX)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (self:isJdbcDriverValid self.inventoryJdbcDriver_pInitializer)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.inventoryName_pInitializer Initializer.MIN Initializer.MAXDB)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.inventoryUserName_pInitializer Initializer.MIN Initializer.MAX)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.inventoryPassword_pInitializer Initializer.MINPASSWORD Initializer.MAX)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (self:isJdbcDriverValid self.staticPagesJdbcDriver_pInitializer)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.staticPagesName_pInitializer Initializer.MIN Initializer.MAXDB)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.staticPagesUserName_pInitializer Initializer.MIN Initializer.MAX)))
    (do
      (set isValid false)))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.staticPagesPassword_pInitializer Initializer.MINPASSWORD Initializer.MAX)))
    (do
      (set isValid false)))
  isValid)
(fn Initializer.getJdbcDriverValidationInfo [self jdbcDriver]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "The JDBC driver (")
  (stringBuffer:append jdbcDriver)
  (stringBuffer:append ") you have provided is not valid.<br/>")
  ((. (require "allbinary_java") "to_string") stringBuffer))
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
  ((. (require "allbinary_java") "to_string") stringBuffer))
(fn Initializer.getInvalidInfo [self]
  (var isJdbcDriversValid true)
  (var stringBuffer (StringMaker.new))
  (if (not (pick-values 1 (self:isJdbcDriverValid self.userJdbcDriver_pInitializer)))
    (do
      (set isJdbcDriversValid false)
      (stringBuffer:append (self:getJdbcDriverValidationInfo self.userJdbcDriver_pInitializer))))
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.userName_pInitializer Initializer.MIN Initializer.MAXDB)))
    (do
      (stringBuffer:append (.. "User db name should be < " (.. ((. (require "allbinary_java") "to_string") Initializer.MAXDB) (.. " and > " (.. ((. (require "allbinary_java") "to_string") Initializer.MIN) " characters in length.<br />")))))))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.userUserName_pInitializer Initializer.MIN Initializer.MAX)))
    (do
      (stringBuffer:append (.. "User db username should be < " (.. ((. (require "allbinary_java") "to_string") Initializer.MAX) (.. " and > " (.. ((. (require "allbinary_java") "to_string") Initializer.MIN) " characters in length.<br />")))))))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.userPassword_pInitializer Initializer.MINPASSWORD Initializer.MAX)))
    (do
      (stringBuffer:append (.. "User DB password should be < " (.. ((. (require "allbinary_java") "to_string") Initializer.MAX) (.. " and > " (.. ((. (require "allbinary_java") "to_string") Initializer.MINPASSWORD) " characters in length.<br />")))))))
  (if (not (pick-values 1 (self:isJdbcDriverValid self.historyJdbcDriver_pInitializer)))
    (do
      (set isJdbcDriversValid false)
      (stringBuffer:append (self:getJdbcDriverValidationInfo self.historyJdbcDriver_pInitializer))))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.historyName_pInitializer Initializer.MIN Initializer.MAXDB)))
    (do
      (stringBuffer:append (.. "History db should be < " (.. ((. (require "allbinary_java") "to_string") Initializer.MAXDB) (.. " and > " (.. ((. (require "allbinary_java") "to_string") Initializer.MIN) " characters in length.<br />")))))))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.historyUserName_pInitializer Initializer.MIN Initializer.MAX)))
    (do
      (stringBuffer:append (.. "History db username should be < " (.. ((. (require "allbinary_java") "to_string") Initializer.MAX) (.. " and > " (.. ((. (require "allbinary_java") "to_string") Initializer.MIN) " characters in length.<br />")))))))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.historyPassword_pInitializer Initializer.MINPASSWORD Initializer.MAX)))
    (do
      (stringBuffer:append (.. "History db password should be < " (.. ((. (require "allbinary_java") "to_string") Initializer.MAX) (.. " and > " (.. ((. (require "allbinary_java") "to_string") Initializer.MINPASSWORD) " characters in length.<br />")))))))
  (if (not (pick-values 1 (self:isJdbcDriverValid self.logJdbcDriver_pInitializer)))
    (do
      (set isJdbcDriversValid false)
      (stringBuffer:append (self:getJdbcDriverValidationInfo self.logJdbcDriver_pInitializer))))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.logName_pInitializer Initializer.MIN Initializer.MAXDB)))
    (do
      (stringBuffer:append (.. "Log db should be < " (.. ((. (require "allbinary_java") "to_string") Initializer.MAXDB) (.. " and > " (.. ((. (require "allbinary_java") "to_string") Initializer.MIN) " characters in length.<br />")))))))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.logUserName_pInitializer Initializer.MIN Initializer.MAX)))
    (do
      (stringBuffer:append (.. "Log db username should be < " (.. ((. (require "allbinary_java") "to_string") Initializer.MAX) (.. " and > " (.. ((. (require "allbinary_java") "to_string") Initializer.MIN) " characters in length.<br />")))))))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.logPassword_pInitializer Initializer.MINPASSWORD Initializer.MAX)))
    (do
      (stringBuffer:append (.. "Log db password should be < " (.. ((. (require "allbinary_java") "to_string") Initializer.MAX) (.. " and > " (.. ((. (require "allbinary_java") "to_string") Initializer.MINPASSWORD) " characters in length.<br />")))))))
  (if (not (pick-values 1 (self:isJdbcDriverValid self.inventoryJdbcDriver_pInitializer)))
    (do
      (set isJdbcDriversValid false)
      (stringBuffer:append (self:getJdbcDriverValidationInfo self.inventoryJdbcDriver_pInitializer))))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.inventoryName_pInitializer Initializer.MIN Initializer.MAXDB)))
    (do
      (stringBuffer:append (.. "Inventory db should be < " (.. ((. (require "allbinary_java") "to_string") Initializer.MAXDB) (.. " and > " (.. ((. (require "allbinary_java") "to_string") Initializer.MIN) " characters in length.<br />")))))))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.inventoryUserName_pInitializer Initializer.MIN Initializer.MAX)))
    (do
      (stringBuffer:append (.. "Inventory db username should be < " (.. ((. (require "allbinary_java") "to_string") Initializer.MAX) (.. " and > " (.. ((. (require "allbinary_java") "to_string") Initializer.MIN) " characters in length.<br />")))))))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.inventoryPassword_pInitializer Initializer.MINPASSWORD Initializer.MAX)))
    (do
      (stringBuffer:append (.. "Inventory DB password should be < " (.. ((. (require "allbinary_java") "to_string") Initializer.MAX) (.. " and > " (.. ((. (require "allbinary_java") "to_string") Initializer.MINPASSWORD) " characters in length.<br />")))))))
  (if (not (pick-values 1 (self:isJdbcDriverValid self.staticPagesJdbcDriver_pInitializer)))
    (do
      (set isJdbcDriversValid false)
      (stringBuffer:append (self:getJdbcDriverValidationInfo self.staticPagesJdbcDriver_pInitializer))))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.staticPagesName_pInitializer Initializer.MIN Initializer.MAXDB)))
    (do
      (stringBuffer:append (.. "Static Pages db should be < " (.. ((. (require "allbinary_java") "to_string") Initializer.MAXDB) (.. " and > " (.. ((. (require "allbinary_java") "to_string") Initializer.MIN) " characters in length.<br />")))))))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired self.staticPagesUserName_pInitializer Initializer.MIN Initializer.MAX)))
    (do
      (stringBuffer:append (.. "Static Pages db username should be < " (.. ((. (require "allbinary_java") "to_string") Initializer.MAX) (.. " and > " (.. ((. (require "allbinary_java") "to_string") Initializer.MIN) " characters in length.<br />")))))))
  (if (not (pick-values 1 (stringValidationUtil:isValidNotRequired self.staticPagesPassword_pInitializer Initializer.MINPASSWORD Initializer.MAX)))
    (do
      (stringBuffer:append (.. "Static Pages DB password should be < " (.. ((. (require "allbinary_java") "to_string") Initializer.MAX) (.. " and > " (.. ((. (require "allbinary_java") "to_string") Initializer.MINPASSWORD) " characters in length.<br />")))))))
  (if (not isJdbcDriversValid)
    (do
      (stringBuffer:append (self:getJdbcDriverSolutionInfo))))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(tset Initializer "set" (fn [self]
  (self.logUtil:putF "Creating DB connection files" self "set()")
  (var userDbInitInfo (UserDbInitInfo.new false))
  (userDbInitInfo:setJdbcDriver self.userJdbcDriver_pInitializer)
  (userDbInitInfo:setName self.userName_pInitializer)
  (userDbInitInfo:setUserName self.userUserName_pInitializer)
  (userDbInitInfo:setPassword self.userPassword_pInitializer)
  (userDbInitInfo:setSchema self.userSchema_pInitializer)
  (userDbInitInfo:setServer self.userServer_pInitializer)
  (userDbInitInfo:setPort self.userPort_pInitializer)
  (userDbInitInfo:setHasRead true)
  (userDbInitInfo:write)
  (var historyDbInitInfo (HistoryDbInitInfo.new false))
  (historyDbInitInfo:setJdbcDriver self.historyJdbcDriver_pInitializer)
  (historyDbInitInfo:setName self.historyName_pInitializer)
  (historyDbInitInfo:setUserName self.historyUserName_pInitializer)
  (historyDbInitInfo:setPassword self.historyPassword_pInitializer)
  (historyDbInitInfo:setSchema self.historySchema_pInitializer)
  (historyDbInitInfo:setServer self.historyServer_pInitializer)
  (historyDbInitInfo:setPort self.historyPort_pInitializer)
  (historyDbInitInfo:setHasRead true)
  (historyDbInitInfo:write)
  (var logDbInitInfo (LogDbInitInfo.new false))
  (logDbInitInfo:setJdbcDriver self.logJdbcDriver_pInitializer)
  (logDbInitInfo:setName self.logName_pInitializer)
  (logDbInitInfo:setUserName self.logUserName_pInitializer)
  (logDbInitInfo:setPassword self.logPassword_pInitializer)
  (logDbInitInfo:setSchema self.logSchema_pInitializer)
  (logDbInitInfo:setServer self.logServer_pInitializer)
  (logDbInitInfo:setPort self.logPort_pInitializer)
  (logDbInitInfo:setHasRead true)
  (logDbInitInfo:write)
  (var staticPagesDbInitInfo (StaticPagesDbInitInfo.new false))
  (staticPagesDbInitInfo:setJdbcDriver self.staticPagesJdbcDriver_pInitializer)
  (staticPagesDbInitInfo:setName self.staticPagesName_pInitializer)
  (staticPagesDbInitInfo:setUserName self.staticPagesUserName_pInitializer)
  (staticPagesDbInitInfo:setPassword self.staticPagesPassword_pInitializer)
  (staticPagesDbInitInfo:setSchema self.staticPagesSchema_pInitializer)
  (staticPagesDbInitInfo:setServer self.staticPagesServer_pInitializer)
  (staticPagesDbInitInfo:setPort self.staticPagesPort_pInitializer)
  (staticPagesDbInitInfo:setHasRead true)
  (staticPagesDbInitInfo:write)
  (var inventoryDbInitInfo (InventoryDbInitInfo.new false))
  (inventoryDbInitInfo:setJdbcDriver self.inventoryJdbcDriver_pInitializer)
  (inventoryDbInitInfo:setName self.inventoryName_pInitializer)
  (inventoryDbInitInfo:setUserName self.inventoryUserName_pInitializer)
  (inventoryDbInitInfo:setPassword self.inventoryPassword_pInitializer)
  (inventoryDbInitInfo:setSchema self.inventorySchema_pInitializer)
  (inventoryDbInitInfo:setServer self.inventoryServer_pInitializer)
  (inventoryDbInitInfo:setPort self.inventoryPort_pInitializer)
  (inventoryDbInitInfo:setHasRead true)
  (inventoryDbInitInfo:write)
  (self.logUtil:putF "Created DB connection files" self "set()")
  (values)))
(set Initializer.MAXDB 30)
(set Initializer.MAX 16)
(set Initializer.MIN 4)
(set Initializer.MINPASSWORD 0)
Initializer

