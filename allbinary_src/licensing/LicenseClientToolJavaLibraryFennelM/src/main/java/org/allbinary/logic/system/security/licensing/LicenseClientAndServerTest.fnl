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
;; package org.allbinary.logic.system.security.licensing
(var LicenseClientAndServerTest {})
(tset package.loaded "org.allbinary.logic.system.security.licensing.LicenseClientAndServerTest" LicenseClientAndServerTest)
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
(var File (java_lazy "java.io.File"))
(var FileReader (java_lazy "java.io.FileReader"))
(var LineNumberReader (java_lazy "java.io.LineNumberReader"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var LicenseInitInfo (java_lazy "org.allbinary.business.init.LicenseInitInfo"))
(var LicenseInitInfoUtil (java_lazy "org.allbinary.business.init.LicenseInitInfoUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var XmlRpcAbeLicenseRetrievalClient (java_lazy "org.allbinary.logic.system.security.licensing.client.XmlRpcAbeLicenseRetrievalClient"))
(var PATH_GLOBALS (java_lazy "org.allbinary.globals.PATH_GLOBALS"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var SynchObject (java_lazy "org.allbinary.thread.SynchObject"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var AbeLicenseInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeLicenseInterface"))
(var PrintLicenseInitInfo (java_lazy "org.allbinary.logic.system.security.licensing.PrintLicenseInitInfo"))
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
(set LicenseClientAndServerTest.__index LicenseClientAndServerTest)
(set LicenseClientAndServerTest.className "LicenseClientAndServerTest")
(set LicenseClientAndServerTest.javaClassName "org.allbinary.logic.system.security.licensing.LicenseClientAndServerTest")
(fn LicenseClientAndServerTest._init_fields [self]
  (set self.lockObject_pLicenseClientAndServerTest (SynchObject.new))
  (set self.logUtil (LogUtil.getInstance))
  (set self.vector_pLicenseClientAndServerTest (BasicArrayListD.new)))
(fn LicenseClientAndServerTest._jinit [self options]
  (LicenseClientAndServerTest._init_fields self)
  (: (LicenseInitInfoUtil.getInstance) "setFilePath" (.. ((. (require "allbinary_java") "to_string") PrintLicenseInitInfo.PATH) ((. (require "allbinary_java") "to_string") (. (PATH_GLOBALS.getInstance) "INIT_PATH"))))
  (for [index 1 (- (or options.n (length options)) 1)]
    (self.vector_pLicenseClientAndServerTest:add (. options (+ index 1))))
  (if (< (or options.n (length options)) 2)
    (do
      (var file (File.new (.. ((. (require "allbinary_java") "to_string") PrintLicenseInitInfo.PATH) "testlicenseservers.txt")))
      (var reader (FileReader.new file))
      (var lineNumberReader (LineNumberReader.new reader))
      (while (lineNumberReader:ready)
        (self.vector_pLicenseClientAndServerTest:add (lineNumberReader:readLine)))))
  self)
(fn LicenseClientAndServerTest.new [...]
  (var self (setmetatable {} LicenseClientAndServerTest))
  (LicenseClientAndServerTest._jinit self ...)
  self)
(fn LicenseClientAndServerTest.test [self]
  (do
    (if (= self.lockObject_pLicenseClientAndServerTest nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var stringBuffer (StringMaker.new))
    (var (try_ok try_error try_value) (pcall (fn []
      (var list_jf (BasicArrayListD.new))
      (var TESTING "Testing with new licence:<br/>")
      (var PROCESSING "Processing: <br/>")
      (var END "<br/>End<br/>")
      (var RESULT "Test Result: ")
      (var size (self.vector_pLicenseClientAndServerTest:size))
      (for [index 0 (- size 1)]
        (stringBuffer:append TESTING)
        (var serverName (self.vector_pLicenseClientAndServerTest:get index))
        (var (try_ok try_error try_value) (pcall (fn []
      (var licenseInitInfo (LicenseInitInfo.new))
      (licenseInitInfo:addServer serverName)
      (: (LicenseInitInfoUtil.getInstance) "write" licenseInitInfo)
      (var abeClientInformation (AbeClientInformationInterfaceFactory.getInstance))
      (var xmlRpcAbeLicenseClient (XmlRpcAbeLicenseRetrievalClient.new abeClientInformation))
      (var abeLicenseInterface (xmlRpcAbeLicenseClient:get nil))
      (if (not (rawequal abeLicenseInterface nil))
        (do
          (stringBuffer:append PROCESSING)
          (stringBuffer:append ((. (require "allbinary_java") "to_string") abeLicenseInterface))))
      (stringBuffer:append END)
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") RESULT) ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") stringBuffer))) self "test")
      (stringBuffer:delete 0 (: stringBuffer "length"))
      (values))))
        (if (not try_ok)
          (do
            (set try_error ((. (require "allbinary_java") "throwable") try_error))
            (if ((. (require "allbinary_java") "catches") try_error "Exception")
              (do
                (set try_ok true)
                (var e try_error)
                (list_jf:add serverName)
                (self.logUtil:put (.. "Test Error: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") stringBuffer))) self "test" e)))))
        (if (not try_ok)
          (do
            (error try_error 0))))
      (self.logUtil:putF (.. "Total Servers Failed: " (.. ((. (require "allbinary_java") "to_string") (list_jf:size)) (.. " Failed Servers: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") list_jf))))) self "test")
      (values))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (self.logUtil:put (.. "Test Error: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") stringBuffer))) self "test" e)))))
    (if (not try_ok)
      (do
        (error try_error 0)))))
(fn LicenseClientAndServerTest.main [args]
  (var (try_ok try_error try_value) (pcall (fn []
      (var licensingTest (LicenseClientAndServerTest.new args))
      (licensingTest:test)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var logUtil (LogUtil.getInstance))
          (logUtil:put (. (CommonStrings.getInstance) "EXCEPTION") "main()" "main()" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
LicenseClientAndServerTest

