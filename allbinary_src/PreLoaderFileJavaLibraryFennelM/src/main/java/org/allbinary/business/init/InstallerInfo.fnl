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
(set InstallerInfo.__index InstallerInfo)
(set InstallerInfo.className "InstallerInfo")
(set InstallerInfo.javaClassName "org.allbinary.business.init.InstallerInfo")
(fn InstallerInfo._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn InstallerInfo._jinit [self]
  (InstallerInfo._init_fields self)
  self)
(fn InstallerInfo.new [...]
  (var self (setmetatable {} InstallerInfo))
  (InstallerInfo._jinit self ...)
  self)
(fn InstallerInfo.write [self]
  (var FILEABPATH (AbPath.new (+ (URLGLOBALS.getMainPath) InstallerInfo.PACKAGE) InstallerInfo.INITFILENAME))
  (var (try_ok try_error try_value) (pcall (fn []
      (var newFile (AbFile.createAbFileFromAbPath FILEABPATH))
      (newFile:createNewFile)
      (var dataOutputStream (: (DataOutputStreamFactory.getInstance) "getInstanceForAbFile" newFile))
      (var cryptedUserName (: (: (WeakCrypt.new 1) "encrypt" (self:getUserName)) "getBytes"))
      (var cryptedPassword (: (: (WeakCrypt.new 2) "encrypt" (self:getPassword)) "getBytes"))
      (dataOutputStream:writeUTF (DatabaseEncoder.encode cryptedUserName))
      (dataOutputStream:writeUTF (DatabaseEncoder.encode cryptedPassword))
      (set InstallerInfo.hasRead false))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADERERROR"))
        (do
          (self.logUtil:putF "Failed" self "write")))
      (error e 0))))
(fn InstallerInfo.read [self]
  (var FILEABPATH (AbPath.new (+ (URLGLOBALS.getMainPath) InstallerInfo.PACKAGE) InstallerInfo.INITFILENAME))
  (var (try_ok try_error try_value) (pcall (fn []
      (var file (AbFile.createAbFileFromAbPath FILEABPATH))
      (if (file:isFile)
        (do
          (var iFile (AbFileLocalInputStream.new file))
          (var iData (AbDataInputStream.new iFile))
          (var decryptedUserName (tostring (DatabaseEncoder.decode (iData:readUTF))))
          (var decryptedPassword (tostring (DatabaseEncoder.decode (iData:readUTF))))
          (self:setUserName (: (WeakCrypt.new 1) "decrypt" decryptedUserName))
          (self:setPassword (: (WeakCrypt.new 2) "decrypt" decryptedPassword)))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADER"))
            (do
              (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Not a File - Failed Loading: ") ((. (require "allbinary_java") "to_string") (tostring FILEABPATH))) self "read"))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADERERROR"))
        (do
          (self.logUtil:putF "Failed" self "read"))))))
(fn InstallerInfo.setHasRead [value]
  (set InstallerInfo.hasRead value))
(fn InstallerInfo.setUserName [self userName]
  (set InstallerInfo.userName userName))
(fn InstallerInfo.setPassword [self password]
  (set InstallerInfo.password password))
(fn InstallerInfo.updateIfNeeded [self]
  (if (not InstallerInfo.hasRead)
    (do
      (set InstallerInfo.hasRead true)
      (self:read)
      (if (or (rawequal InstallerInfo.userName nil) (rawequal InstallerInfo.password nil))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADER"))
            (do
              (self.logUtil:putF "Failed" self "updateIfNeeded"))))))))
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
(set InstallerInfo.instance_f (InstallerInfo.new))
(set InstallerInfo.INITFILENAME "installerdata.dat")
(set InstallerInfo.PACKAGE (. (PATH_GLOBALS.getInstance) "INIT_PATH"))
(set InstallerInfo.userName (. (StringUtil.getInstance) "EMPTY_STRING"))
(set InstallerInfo.password (. (StringUtil.getInstance) "EMPTY_STRING"))
(set InstallerInfo.hasRead false)
InstallerInfo

