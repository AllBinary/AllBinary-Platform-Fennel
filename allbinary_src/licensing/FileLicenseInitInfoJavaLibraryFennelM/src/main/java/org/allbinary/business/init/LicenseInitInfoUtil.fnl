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
(set LicenseInitInfoUtil.__index LicenseInitInfoUtil)
(set LicenseInitInfoUtil.className "LicenseInitInfoUtil")
(set LicenseInitInfoUtil.javaClassName "org.allbinary.business.init.LicenseInitInfoUtil")
(fn LicenseInitInfoUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.stringUtil (StringUtil.getInstance))
  (set self.INITFILENAME "licenseinitdata.dat")
  (set self.ABOUT "about")
  (set self.PRIVACY_POLICY "privacy_policy")
  (set self.filePath self.stringUtil.EMPTY_STRING))
(fn LicenseInitInfoUtil._jinit [self]
  (LicenseInitInfoUtil._init_fields self)
  self)
(fn LicenseInitInfoUtil.new []
  (LicenseInitInfoUtil._jinit (setmetatable {} LicenseInitInfoUtil)))
(fn LicenseInitInfoUtil.getInstance []
  LicenseInitInfoUtil.instance_f)
(fn LicenseInitInfoUtil.setFilePath [self filePath]
  (set self.filePath filePath))
(fn LicenseInitInfoUtil.write [self initData]
  (if (rawequal self.filePath self.stringUtil.EMPTY_STRING)
    (do
      (set self.filePath (+ (URLGLOBALS.getMainPath) (. (PATH_GLOBALS.getInstance) "INIT_PATH")))))
  (var (try_ok try_error try_value) (pcall (fn []
      (var tsUtil (TsUtil.getInstance))
      (var dataOutputStream (: (DataOutputStreamFactory.getInstance) "getInstance" self.filePath self.INITFILENAME))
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
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") "Command Failed: ") ((. (require "allbinary_java") "to_string") self.INITFILENAME)) self "write" e)
      (: (FileStreamFactory.getInstance) "delete" self.filePath self.INITFILENAME)
      (error e 0))))
(fn LicenseInitInfoUtil.read [self]
  (self:readAgain 0))
(fn LicenseInitInfoUtil.readAgain [self initializeCounter]
  (var METHOD_NAME "readAgain")
  (if (rawequal self.filePath self.stringUtil.EMPTY_STRING)
    (do
      (set self.filePath (+ (URLGLOBALS.getMainPath) (. (PATH_GLOBALS.getInstance) "INIT_PATH")))))
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "LicenseInitInfo File: ") ((. (require "allbinary_java") "to_string") self.INITFILENAME)) self METHOD_NAME)
      (var fileStreamFactory (FileStreamFactory.getInstance))
      (var iFile (fileStreamFactory:getFileInputStreamInstance self.filePath self.INITFILENAME))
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
          (var NEXT_FILE (tostring (: (: (StringMaker.new) "append" (. (CommonLabels.getInstance) "NEXT")) "append" " License Server From File: ")))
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
          (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "Could Not Load License InitInfo: ") ((. (require "allbinary_java") "to_string") self.INITFILENAME))) 0)
          (values))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") "Command Failed: ") ((. (require "allbinary_java") "to_string") self.INITFILENAME)) self METHOD_NAME e)
      (values))))
      (if (not try_ok)
        (do
          (var e2 try_error)
          (if (not= (type e2) "table")
            (do
              (set e2 ((. (require "java.lang.RuntimeException") "new") (tostring e2)))))
          (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") "LicenseInitInfo Read Retry: ") ((. (require "allbinary_java") "to_string") self.INITFILENAME)) self "readAgain()" e2)))
      (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "LicenseInitInfo Read Error: ") ((. (require "allbinary_java") "to_string") self.INITFILENAME))) 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn LicenseInitInfoUtil.getFilePath [self]
  self.filePath)
(set LicenseInitInfoUtil.instance_f (LicenseInitInfoUtil.new))
LicenseInitInfoUtil

