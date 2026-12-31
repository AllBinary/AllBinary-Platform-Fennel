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
(var InstallerInfo {})
(tset package.loaded "org.allbinary.business.init.InstallerInfo" InstallerInfo)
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
(var PATH_GLOBALS (java_lazy "org.allbinary.globals.PATH_GLOBALS"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbDataInputStream (java_lazy "org.allbinary.logic.io.AbDataInputStream"))
(var AbDataOutputStream (java_lazy "org.allbinary.logic.io.AbDataOutputStream"))
(var AbFileLocalInputStream (java_lazy "org.allbinary.logic.io.AbFileLocalInputStream"))
(var DataOutputStreamFactory (java_lazy "org.allbinary.logic.io.DataOutputStreamFactory"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var DatabaseEncoder (java_lazy "org.allbinary.logic.system.security.crypt.DatabaseEncoder"))
(var WeakCrypt (java_lazy "org.allbinary.logic.system.security.crypt.WeakCrypt"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set InstallerInfo.__index InstallerInfo)
(set InstallerInfo.className "InstallerInfo")
(set InstallerInfo.javaClassName "org.allbinary.business.init.InstallerInfo")
(fn InstallerInfo._init_fields [self]
  (set self.lockObject_pInstallerInfo {})
  (set self.logUtil (LogUtil.getInstance)))
(fn InstallerInfo._jinit [self]
  (InstallerInfo._init_fields self)
  self)
(fn InstallerInfo.new [...]
  (var self (setmetatable {} InstallerInfo))
  (InstallerInfo._jinit self ...)
  self)
(fn InstallerInfo.write [self]
  (do
    (if (= self.lockObject_pInstallerInfo nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var FILEABPATH (AbPath.new (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getMainPath)) ((. (require "allbinary_java") "to_string") InstallerInfo.PACKAGE)) InstallerInfo.INITFILENAME))
    (var (try_ok try_error try_value) (pcall (fn []
      (var newFile (AbFile.createAbFileFromAbPath FILEABPATH))
      (newFile:createNewFile)
      (var dataOutputStream (: (DataOutputStreamFactory.getInstance) "getInstanceForAbFile" newFile))
      (var cryptedUserName [(string.byte (: (WeakCrypt.new 1) "encrypt" (self:getUserName)) 1 (- 1))])
      (var cryptedPassword [(string.byte (: (WeakCrypt.new 2) "encrypt" (self:getPassword)) 1 (- 1))])
      (dataOutputStream:writeUTF (DatabaseEncoder.encode cryptedUserName))
      (dataOutputStream:writeUTF (DatabaseEncoder.encode cryptedPassword))
      (set InstallerInfo.hasRead false))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADERERROR"))
              (do
                (self.logUtil:putF "Failed" self "write")))
            (error e 0)))))
    (if (not try_ok)
      (do
        (error try_error 0)))))
(fn InstallerInfo.read [self]
  (do
    (if (= self.lockObject_pInstallerInfo nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var FILEABPATH (AbPath.new (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getMainPath)) ((. (require "allbinary_java") "to_string") InstallerInfo.PACKAGE)) InstallerInfo.INITFILENAME))
    (var (try_ok try_error try_value) (pcall (fn []
      (var file (AbFile.createAbFileFromAbPath FILEABPATH))
      (if (file:isFile)
        (do
          (var iFile (AbFileLocalInputStream.new file))
          (var iData (AbDataInputStream.new iFile))
          (var decryptedUserName ((. (require "allbinary_java") "new_string") (DatabaseEncoder.decode (iData:readUTF))))
          (var decryptedPassword ((. (require "allbinary_java") "new_string") (DatabaseEncoder.decode (iData:readUTF))))
          (self:setUserName (: (WeakCrypt.new 1) "decrypt" decryptedUserName))
          (self:setPassword (: (WeakCrypt.new 2) "decrypt" decryptedPassword)))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADER"))
            (do
              (self.logUtil:putF (.. "Not a File - Failed Loading: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") FILEABPATH))) self "read"))))))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADERERROR"))
              (do
                (self.logUtil:putF "Failed" self "read")))))))
    (if (not try_ok)
      (do
        (error try_error 0)))))
(fn InstallerInfo.setHasRead [value]
  (do
    (if (= InstallerInfo.CLASS_LOCK_OBJECT nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (set InstallerInfo.hasRead value)))
(fn InstallerInfo.setUserName [self userName]
  (set InstallerInfo.userName userName))
(fn InstallerInfo.setPassword [self password]
  (set InstallerInfo.password password))
(fn InstallerInfo.updateIfNeeded [self]
  (do
    (if (= self.lockObject_pInstallerInfo nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if (not InstallerInfo.hasRead)
      (do
        (set InstallerInfo.hasRead true)
        (self:read)
        (if (or (rawequal InstallerInfo.userName nil) (rawequal InstallerInfo.password nil))
          (do
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADER"))
              (do
                (self.logUtil:putF "Failed" self "updateIfNeeded")))))))))
(fn InstallerInfo.getUserName [self]
  (self:updateIfNeeded)
  InstallerInfo.userName)
(fn InstallerInfo.getPassword [self]
  (self:updateIfNeeded)
  InstallerInfo.password)
(fn InstallerInfo.isValid [self userName password]
  (self:updateIfNeeded)
  (if (and (and (and (not (rawequal InstallerInfo.userName nil)) (rawequal (or (or (and (< InstallerInfo.userName userName) (- 1)) (and (> InstallerInfo.userName userName) 1)) 0) 0)) (not (rawequal InstallerInfo.password nil))) (rawequal (or (or (and (< InstallerInfo.password password) (- 1)) (and (> InstallerInfo.password password) 1)) 0) 0))
    (do
      true)
    (do
      false)))
(set InstallerInfo.CLASS_LOCK_OBJECT {})
(set InstallerInfo.instance_f (InstallerInfo.new))
(set InstallerInfo.INITFILENAME "installerdata.dat")
(set InstallerInfo.PACKAGE (. (PATH_GLOBALS.getInstance) "INIT_PATH"))
(set InstallerInfo.userName (. (StringUtil.getInstance) "EMPTY_STRING"))
(set InstallerInfo.password (. (StringUtil.getInstance) "EMPTY_STRING"))
(set InstallerInfo.hasRead false)
InstallerInfo

