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
;; package org.allbinary.business.init
(var LicenseInitInfoUtil {})
(tset package.loaded "org.allbinary.business.init.LicenseInitInfoUtil" LicenseInitInfoUtil)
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
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var PATH_GLOBALS (java_lazy "org.allbinary.globals.PATH_GLOBALS"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbDataInputStream (java_lazy "org.allbinary.logic.io.AbDataInputStream"))
(var AbDataOutputStream (java_lazy "org.allbinary.logic.io.AbDataOutputStream"))
(var AbFileInputStream (java_lazy "org.allbinary.logic.io.AbFileInputStream"))
(var DataOutputStreamFactory (java_lazy "org.allbinary.logic.io.DataOutputStreamFactory"))
(var FileStreamFactory (java_lazy "org.allbinary.logic.io.FileStreamFactory"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var DatabaseEncoder (java_lazy "org.allbinary.logic.system.security.crypt.DatabaseEncoder"))
(var WeakCrypt (java_lazy "org.allbinary.logic.system.security.crypt.WeakCrypt"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var SynchObject (java_lazy "org.allbinary.thread.SynchObject"))
(var LicenseInitInfo (java_lazy "org.allbinary.business.init.LicenseInitInfo"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set LicenseInitInfoUtil.__index LicenseInitInfoUtil)
(set LicenseInitInfoUtil.className "LicenseInitInfoUtil")
(set LicenseInitInfoUtil.javaClassName "org.allbinary.business.init.LicenseInitInfoUtil")
(fn LicenseInitInfoUtil._init_fields [self]
  (set self.lockObject_pLicenseInitInfoUtil (SynchObject.new))
  (set self.logUtil (LogUtil.getInstance))
  (set self.stringUtil_pLicenseInitInfoUtil (StringUtil.getInstance))
  (set self.INITFILENAME "licenseinitdata.dat")
  (set self.ABOUT "about")
  (set self.PRIVACY_POLICY "privacy_policy")
  (set self.filePath_pLicenseInitInfoUtil self.stringUtil_pLicenseInitInfoUtil.EMPTY_STRING))
(fn LicenseInitInfoUtil._jinit [self]
  (LicenseInitInfoUtil._init_fields self)
  self)
(fn LicenseInitInfoUtil.new []
  (LicenseInitInfoUtil._jinit (setmetatable {} LicenseInitInfoUtil)))
(fn LicenseInitInfoUtil.getInstance []
  LicenseInitInfoUtil.instance_f)
(fn LicenseInitInfoUtil.setFilePath [self filePath]
  (do
    (if (= self.lockObject_pLicenseInitInfoUtil nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (set self.filePath_pLicenseInitInfoUtil filePath)))
(fn LicenseInitInfoUtil.write [self initData]
  (do
    (if (= self.lockObject_pLicenseInitInfoUtil nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if (rawequal self.filePath_pLicenseInitInfoUtil self.stringUtil_pLicenseInitInfoUtil.EMPTY_STRING)
      (do
        (set self.filePath_pLicenseInitInfoUtil (+ (URLGLOBALS.getMainPath) (. (PATH_GLOBALS.getInstance) "INIT_PATH")))))
    (var (try_ok try_error try_value) (pcall (fn []
      (var tsUtil (TsUtil.getInstance))
      (var dataOutputStream (: (DataOutputStreamFactory.getInstance) "getInstance" self.filePath_pLicenseInitInfoUtil self.INITFILENAME))
      (var licenseIdCrypted (tsUtil:getByteArray (: (WeakCrypt.new 1) "encrypt" (initData:getLicenseId))))
      (dataOutputStream:writeUTF (DatabaseEncoder.encode licenseIdCrypted))
      (var numberOfLicenseServers (initData:getNumberOfServers))
      (dataOutputStream:writeInt numberOfLicenseServers)
      (var licenseServerCrypted nil)
      (for [index 0 (- numberOfLicenseServers 1)]
        (set licenseServerCrypted (tsUtil:getByteArray (: (WeakCrypt.new 3) "encrypt" (initData:getServer index))))
        (dataOutputStream:writeUTF (DatabaseEncoder.encode licenseServerCrypted))))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (self.logUtil:put (.. "Command Failed: " ((. (require "allbinary_java") "to_string") self.INITFILENAME)) self "write" e)
            (: (FileStreamFactory.getInstance) "delete" self.filePath_pLicenseInitInfoUtil self.INITFILENAME)
            (error e 0)))))
    (if (not try_ok)
      (do
        (error try_error 0)))))
(fn LicenseInitInfoUtil.read [self]
  (do
    (if (= self.lockObject_pLicenseInitInfoUtil nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (self:readAgain 0)))
(fn LicenseInitInfoUtil.readAgain [self initializeCounter]
  (do
    (if (= self.lockObject_pLicenseInitInfoUtil nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var METHOD_NAME "readAgain")
    (if (rawequal self.filePath_pLicenseInitInfoUtil self.stringUtil_pLicenseInitInfoUtil.EMPTY_STRING)
      (do
        (set self.filePath_pLicenseInitInfoUtil (+ (URLGLOBALS.getMainPath) (. (PATH_GLOBALS.getInstance) "INIT_PATH")))))
    (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF (.. "LicenseInitInfo File: " ((. (require "allbinary_java") "to_string") self.INITFILENAME)) self METHOD_NAME)
      (var fileStreamFactory (FileStreamFactory.getInstance))
      (var iFile (fileStreamFactory:getFileInputStreamInstance self.filePath_pLicenseInitInfoUtil self.INITFILENAME))
      (if (not (rawequal iFile nil))
        (do
          (var iData (AbDataInputStream.new iFile))
          (var initInfo (LicenseInitInfo.new))
          (var decodedByteArray (DatabaseEncoder.decode (iData:readUTF)))
          (var licenseIdDecoded ((fn [value]
      (var parts {})
      (for [index 1 (or value.n (length value))]
        (tset parts index (string.char (band (. value index) 0xFF))))
      (table.concat parts)) decodedByteArray))
          (initInfo:setLicenseId (: (WeakCrypt.new 1) "decrypt" licenseIdDecoded))
          (var numberOfLicenseServers (iData:readInt))
          (var NEXT_FILE ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" (. (CommonLabels.getInstance) "NEXT")) "append" " License Server From File: ")))
          (var licenseServerDecoded nil)
          (for [index 0 (- numberOfLicenseServers 1)]
            (set decodedByteArray (DatabaseEncoder.decode (iData:readUTF)))
            (set licenseServerDecoded ((fn [value]
      (var parts {})
      (for [index 1 (or value.n (length value))]
        (tset parts index (string.char (band (. value index) 0xFF))))
      (table.concat parts)) decodedByteArray))
            (initInfo:setServer (: (WeakCrypt.new 3) "decrypt" licenseServerDecoded) index)
            (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") NEXT_FILE) ((. (require "allbinary_java") "to_string") (initInfo:getServer index))) self METHOD_NAME))
          (do
            (values "__jreturn" initInfo)))
        (do
          (error ((. (require "java.lang.Exception") "new") (.. "Could Not Load License InitInfo: " ((. (require "allbinary_java") "to_string") self.INITFILENAME))) 0)
          (values))))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:put (.. "Command Failed: " ((. (require "allbinary_java") "to_string") self.INITFILENAME)) self METHOD_NAME e)
      (values))))
            (if (not try_ok)
              (do
                (set try_error ((. (require "allbinary_java") "throwable") try_error))
                (if ((. (require "allbinary_java") "catches") try_error "Exception")
                  (do
                    (set try_ok true)
                    (var e2 try_error)
                    (self.logUtil:put (.. "LicenseInitInfo Read Retry: " ((. (require "allbinary_java") "to_string") self.INITFILENAME)) self "readAgain()" e2)))))
            (if (not try_ok)
              (do
                (error try_error 0)))
            (error ((. (require "java.lang.Exception") "new") (.. "LicenseInitInfo Read Error: " ((. (require "allbinary_java") "to_string") self.INITFILENAME))) 0)))))
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values))))
(fn LicenseInitInfoUtil.getFilePath [self]
  self.filePath_pLicenseInitInfoUtil)
(set LicenseInitInfoUtil.instance_f (LicenseInitInfoUtil.new))
LicenseInitInfoUtil

