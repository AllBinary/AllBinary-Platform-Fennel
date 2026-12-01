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
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var AbeLicenseInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeLicenseInterface"))
(var PrintLicenseInitInfo (java_lazy "org.allbinary.logic.system.security.licensing.PrintLicenseInitInfo"))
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
(set LicenseClientAndServerTest.__index LicenseClientAndServerTest)
(set LicenseClientAndServerTest.className "LicenseClientAndServerTest")
(set LicenseClientAndServerTest.javaClassName "org.allbinary.logic.system.security.licensing.LicenseClientAndServerTest")
(fn LicenseClientAndServerTest._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.vector (BasicArrayListD.new)))
(fn LicenseClientAndServerTest._jinit [self options]
  (LicenseClientAndServerTest._init_fields self)
  (: (LicenseInitInfoUtil.getInstance) "setFilePath" (+ PrintLicenseInitInfo.PATH (. (PATH_GLOBALS.getInstance) "INIT_PATH")))
  (for [index 1 (- (or options.n (length options)) 1)]
    (self.vector:add (. options (+ index 1))))
  (if (< (or options.n (length options)) 2)
    (do
      (var file (File.new (.. ((. (require "allbinary_java") "to_string") PrintLicenseInitInfo.PATH) ((. (require "allbinary_java") "to_string") "testlicenseservers.txt"))))
      (var reader (FileReader.new file))
      (var lineNumberReader (LineNumberReader.new reader))
      (while (lineNumberReader:ready)
        (self.vector:add (lineNumberReader:readLine)))))
  self)
(fn LicenseClientAndServerTest.new [...]
  (var self (setmetatable {} LicenseClientAndServerTest))
  (LicenseClientAndServerTest._jinit self ...)
  self)
(fn LicenseClientAndServerTest.test [self]
  (var stringBuffer (StringMaker.new))
  (var (try_ok try_error try_value) (pcall (fn []
      (var list_jf (BasicArrayListD.new))
      (var TESTING "Testing with new licence:<br/>")
      (var PROCESSING "Processing: <br/>")
      (var END "<br/>End<br/>")
      (var RESULT "Test Result: ")
      (var size (self.vector:size))
      (for [index 0 (- size 1)]
        (stringBuffer:append TESTING)
        (var serverName (self.vector:get index))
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
          (stringBuffer:append (tostring abeLicenseInterface))))
      (stringBuffer:append END)
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") RESULT) ((. (require "allbinary_java") "to_string") (tostring stringBuffer))) self "test")
      (stringBuffer:delete 0 (: stringBuffer "length"))
      (values))))
        (if (not try_ok)
          (do
            (var e try_error)
            (if (not= (type e) "table")
              (do
                (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
            (list_jf:add serverName)
            (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") "Test Error: ") ((. (require "allbinary_java") "to_string") (tostring stringBuffer))) self "test" e))))
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Total Servers Failed: ") ((. (require "allbinary_java") "to_string") (list_jf:size)))) ((. (require "allbinary_java") "to_string") " Failed Servers: "))) ((. (require "allbinary_java") "to_string") (tostring list_jf))) self "test")
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") "Test Error: ") ((. (require "allbinary_java") "to_string") (tostring stringBuffer))) self "test" e))))
(fn LicenseClientAndServerTest.main [args]
  (var (try_ok try_error try_value) (pcall (fn []
      (var licensingTest (LicenseClientAndServerTest.new args))
      (licensingTest:test)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var logUtil (LogUtil.getInstance))
      (logUtil:put (. (CommonStrings.getInstance) "EXCEPTION") "main()" "main()" e))))
LicenseClientAndServerTest

