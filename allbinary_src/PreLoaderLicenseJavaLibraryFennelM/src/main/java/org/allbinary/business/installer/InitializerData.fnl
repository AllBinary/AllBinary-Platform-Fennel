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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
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
  ((. (require "allbinary_java") "to_string") stringBuffer))
(set InitializerData.instance_f (InitializerData.new))
InitializerData

