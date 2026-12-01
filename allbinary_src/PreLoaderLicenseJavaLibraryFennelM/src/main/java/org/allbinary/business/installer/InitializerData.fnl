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
(var InitializerData {})
(tset package.loaded "org.allbinary.business.installer.InitializerData" InitializerData)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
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
(set InitializerData.__index InitializerData)
(set InitializerData.className "InitializerData")
(set InitializerData.javaClassName "org.allbinary.business.installer.InitializerData")
(fn InitializerData._init_fields [self]
  (set self.DBUSER "DBUSER")
  (set self.DBPASSWORD "DBPASSWORD")
  (set self.ADMINJDBCDRIVER "ADMIN_JDBCDRIVER")
  (set self.ADMINSCHEMA "ADMINSCHEMA")
  (set self.ADMINSERVER "ADMINSERVER")
  (set self.ADMINPORT "ADMINPORT")
  (set self.CUSTOMERJDBCDRIVER "CUSTOMER_JDBCDRIVER")
  (set self.CUSTOMERNAME "CUSTOMERNAME")
  (set self.CUSTOMERUSERNAME "CUSTOMERUSERNAME")
  (set self.CUSTOMERPASSWORD "CUSTOMERPASSWORD")
  (set self.CUSTOMERSCHEMA "CUSTOMERSCHEMA")
  (set self.CUSTOMERSERVER "CUSTOMERSERVER")
  (set self.CUSTOMERPORT "CUSTOMERPORT")
  (set self.HISTORYJDBCDRIVER "HISTORY_JDBCDRIVER")
  (set self.HISTORYNAME "HISTORYNAME")
  (set self.HISTORYUSERNAME "HISTORYUSERNAME")
  (set self.HISTORYPASSWORD "HISTORYPASSWORD")
  (set self.HISTORYSCHEMA "HISTORYSCHEMA")
  (set self.HISTORYSERVER "HISTORYSERVER")
  (set self.HISTORYPORT "HISTORYPORT")
  (set self.LOGJDBCDRIVER "LOG_JDBCDRIVER")
  (set self.LOGNAME "LOGNAME")
  (set self.LOGUSERNAME "LOGUSERNAME")
  (set self.LOGPASSWORD "LOGPASSWORD")
  (set self.LOGSCHEMA "LOGSCHEMA")
  (set self.LOGSERVER "LOGSERVER")
  (set self.LOGPORT "LOGPORT")
  (set self.INVENTORYJDBCDRIVER "INVENTORY_JDBCDRIVER")
  (set self.INVENTORYNAME "INVENTORYNAME")
  (set self.INVENTORYUSERNAME "INVENTORYUSERNAME")
  (set self.INVENTORYPASSWORD "INVENTORYPASSWORD")
  (set self.INVENTORYSCHEMA "INVENTORYSCHEMA")
  (set self.INVENTORYSERVER "INVENTORYSERVER")
  (set self.INVENTORYPORT "INVENTORYPORT")
  (set self.STATICPAGESJDBCDRIVER "STATICPAGES_JDBCDRIVER")
  (set self.STATICPAGESNAME "STATICPAGESNAME")
  (set self.STATICPAGESUSERNAME "STATICPAGESUSERNAME")
  (set self.STATICPAGESPASSWORD "STATICPAGESPASSWORD")
  (set self.STATICPAGESSCHEMA "STATICPAGESSCHEMA")
  (set self.STATICPAGESSERVER "STATICPAGESSERVER")
  (set self.STATICPAGESPORT "STATICPAGESPORT"))
(fn InitializerData._jinit [self]
  (InitializerData._init_fields self)
  self)
(fn InitializerData.new []
  (InitializerData._jinit (setmetatable {} InitializerData)))
(fn InitializerData.getInstance []
  InitializerData.instance_f)
(fn InitializerData.getJdbcDriverSolutionInfo [self]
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
(set InitializerData.instance_f (InitializerData.new))
InitializerData

