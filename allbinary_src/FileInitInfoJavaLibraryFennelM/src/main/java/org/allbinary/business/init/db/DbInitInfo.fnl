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
;; package org.allbinary.business.init.db
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var DbInitInfo {})
(tset package.loaded "org.allbinary.business.init.db.DbInitInfo" DbInitInfo)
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
(var FREEBLISKET_PATH_GLOBALS (java_lazy "org.allbinary.globals.FREEBLISKET_PATH_GLOBALS"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var HttpData (java_lazy "org.allbinary.logic.communication.http.HttpData"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var AbDataInputStream (java_lazy "org.allbinary.logic.io.AbDataInputStream"))
(var AbDataOutputStream (java_lazy "org.allbinary.logic.io.AbDataOutputStream"))
(var AbFileInputStream (java_lazy "org.allbinary.logic.io.AbFileInputStream"))
(var DataOutputStreamFactory (java_lazy "org.allbinary.logic.io.DataOutputStreamFactory"))
(var StreamUtil (java_lazy "org.allbinary.logic.io.StreamUtil"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var Directory (java_lazy "org.allbinary.logic.io.file.directory.Directory"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var DatabaseEncoder (java_lazy "org.allbinary.logic.system.security.crypt.DatabaseEncoder"))
(var WeakCrypt (java_lazy "org.allbinary.logic.system.security.crypt.WeakCrypt"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var DbConnectionInfo (require "org.allbinary.business.init.db.DbConnectionInfo"))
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
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
(fn java_super [class name count]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
    (do
    (. class name))))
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
(set DbInitInfo.__index DbInitInfo)
(set DbInitInfo.className "DbInitInfo")
(set DbInitInfo.javaClassName "org.allbinary.business.init.db.DbInitInfo")
(setmetatable DbInitInfo {"__index" DbConnectionInfo})
(fn DbInitInfo._init_fields [self]
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.directory (Directory.getInstance))
  (set self.httpData (HttpData.getInstance))
  (set self.GET_URL "getUrl")
  (set self.PACKAGE (. (FREEBLISKET_PATH_GLOBALS.getInstance) "DBINITPATH"))
  (if (= self.initFileName nil)
    (do
      (set self.initFileName nil)))
  (set self.hasRead false))
(fn DbInitInfo._jinit [self initFileName read]
  (java_super_init DbConnectionInfo self)
  (DbInitInfo._init_fields self)
  (set self.initFileName initFileName)
  (if read
    (do
      (self:updateIfNeeded))
    (do
      (self:setHasRead true)))
  self)
(fn DbInitInfo.new [...]
  (var self (setmetatable {} DbInitInfo))
  (DbInitInfo._jinit self ...)
  self)
(fn DbInitInfo.getUrl [self]
  (var url ((java_super DbConnectionInfo "getUrl" 0) self))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADER"))
    (do
      (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") self.httpData.URL_LABEL) ((. (require "allbinary_java") "to_string") url)) self self.GET_URL)))
  url)
(java_overload DbInitInfo "getUrl" 0)
(fn DbInitInfo.write [self]
  (var PATH (AbPath.new (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getWebappPath)) ((. (require "allbinary_java") "to_string") self.PACKAGE)) (. (StringUtil.getInstance) "EMPTY_STRING")))
  (self.directory:create PATH)
  (var FILEABPATH (AbPath.new (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getWebappPath)) ((. (require "allbinary_java") "to_string") self.PACKAGE)) self.initFileName))
  (var (try_ok try_error try_value) (pcall (fn []
      (var newFile (AbFile.createAbFileFromAbPath FILEABPATH))
      (newFile:createNewFile)
      (var dataOutputStream (: (DataOutputStreamFactory.getInstance) "getInstanceForAbFile" newFile))
      (var (try_ok try_error try_value) (pcall (fn []
      (var cryptedJdbcDriver (: (: (WeakCrypt.new 1) "encrypt" (self:getJdbcDriver)) "getBytes"))
      (var cryptedName (: (: (WeakCrypt.new 2) "encrypt" (self:getName)) "getBytes"))
      (var cryptedUserName (: (: (WeakCrypt.new 3) "encrypt" (self:getUserName)) "getBytes"))
      (var cryptedPassword (: (: (WeakCrypt.new 4) "encrypt" (self:getPassword)) "getBytes"))
      (var cryptedSchema (: (: (WeakCrypt.new 5) "encrypt" (self:getSchema)) "getBytes"))
      (var cryptedServer (: (: (WeakCrypt.new 6) "encrypt" (self:getServer)) "getBytes"))
      (var cryptedPort (: (: (WeakCrypt.new 7) "encrypt" (self:getPort)) "getBytes"))
      (dataOutputStream:writeUTF (DatabaseEncoder.encode cryptedJdbcDriver))
      (dataOutputStream:writeUTF (DatabaseEncoder.encode cryptedName))
      (dataOutputStream:writeUTF (DatabaseEncoder.encode cryptedUserName))
      (dataOutputStream:writeUTF (DatabaseEncoder.encode cryptedPassword))
      (dataOutputStream:writeUTF (DatabaseEncoder.encode cryptedSchema))
      (dataOutputStream:writeUTF (DatabaseEncoder.encode cryptedServer))
      (dataOutputStream:writeUTF (DatabaseEncoder.encode cryptedPort))
      (set self.hasRead false))))
      (do
        (: (StreamUtil.getInstance) "close" dataOutputStream))
      (if (not try_ok)
        (do
          (error try_error 0))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADERERROR"))
        (do
          (PreLogUtil.putOE (.. ((. (require "allbinary_java") "to_string") "Failed Write: ") ((. (require "allbinary_java") "to_string") (tostring FILEABPATH))) self "write" e))))))
(java_overload DbInitInfo "write" 0)
(fn DbInitInfo.load [self]
  (var FILEABPATH (AbPath.new (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getWebappPath)) ((. (require "allbinary_java") "to_string") self.PACKAGE)) self.initFileName))
  (var (try_ok try_error try_value) (pcall (fn []
      (var file (AbFile.createAbFileFromAbPath FILEABPATH))
      (if (file:isFile)
        (do
          (var iFile (AbFileInputStream.createFromAbFile file))
          (var iData (AbDataInputStream.new iFile))
          (var (try_ok try_error try_value) (pcall (fn []
      (var decryptedJdbcDriver (tostring (DatabaseEncoder.decode (iData:readUTF))))
      (var decryptedName (tostring (DatabaseEncoder.decode (iData:readUTF))))
      (var decryptedUserName (tostring (DatabaseEncoder.decode (iData:readUTF))))
      (var decryptedPassword (tostring (DatabaseEncoder.decode (iData:readUTF))))
      (var decryptedSchema (tostring (DatabaseEncoder.decode (iData:readUTF))))
      (var decryptedServer (tostring (DatabaseEncoder.decode (iData:readUTF))))
      (var decryptedPort (tostring (DatabaseEncoder.decode (iData:readUTF))))
      (self:setJdbcDriver (: (WeakCrypt.new 1) "decrypt" decryptedJdbcDriver))
      (self:setName (: (WeakCrypt.new 2) "decrypt" decryptedName))
      (self:setUserName (: (WeakCrypt.new 3) "decrypt" decryptedUserName))
      (self:setPassword (: (WeakCrypt.new 4) "decrypt" decryptedPassword))
      (self:setSchema (: (WeakCrypt.new 5) "decrypt" decryptedSchema))
      (self:setServer (: (WeakCrypt.new 6) "decrypt" decryptedServer))
      (self:setPort (: (WeakCrypt.new 7) "decrypt" decryptedPort))
      (var stringUtil (StringUtil.getInstance)))))
          (do
            (: (StreamUtil.getInstance) "close" iData))
          (if (not try_ok)
            (do
              (error try_error 0))))
        (do
          (set self.hasRead false)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADER"))
            (do
              (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") "Not a File - Failed Loading: ") ((. (require "allbinary_java") "to_string") (tostring FILEABPATH))) self self.commonStrings.LOAD))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADERERROR"))
        (do
          (PreLogUtil.putOE (.. ((. (require "allbinary_java") "to_string") "Failed Loading: ") ((. (require "allbinary_java") "to_string") (tostring FILEABPATH))) self self.commonStrings.LOAD e))))))
(java_overload DbInitInfo "load" 0)
(fn DbInitInfo.setHasRead [self value]
  (set self.hasRead value))
(do
  (java_overload DbInitInfo "setHasRead" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean")))))
(fn DbInitInfo.updateIfNeeded [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (not self.hasRead)
        (do
          (set self.hasRead true)
          (self:load))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADERERROR"))
        (do
          (PreLogUtil.putOE self.commonStrings.EXCEPTION self "updateIfNeeded" e))))))
(java_overload DbInitInfo "updateIfNeeded" 0)
(fn DbInitInfo.getName [self]
  (self:updateIfNeeded)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADER"))
    (do
      (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") "Name: ") ((. (require "allbinary_java") "to_string") ((java_super DbConnectionInfo "getName" 0) self))) self "getName")))
  ((java_super DbConnectionInfo "getName" 0) self))
(java_overload DbInitInfo "getName" 0)
(fn DbInitInfo.getUserName [self]
  (self:updateIfNeeded)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADER"))
    (do
      (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") "Name: ") ((. (require "allbinary_java") "to_string") ((java_super DbConnectionInfo "getUserName" 0) self))) self "getUserName")))
  ((java_super DbConnectionInfo "getUserName" 0) self))
(java_overload DbInitInfo "getUserName" 0)
(fn DbInitInfo.getPassword [self]
  (self:updateIfNeeded)
  ((java_super DbConnectionInfo "getPassword" 0) self))
(java_overload DbInitInfo "getPassword" 0)
(fn DbInitInfo.getSchema [self]
  (self:updateIfNeeded)
  ((java_super DbConnectionInfo "getSchema" 0) self))
(java_overload DbInitInfo "getSchema" 0)
(fn DbInitInfo.getServer [self]
  (self:updateIfNeeded)
  ((java_super DbConnectionInfo "getServer" 0) self))
(java_overload DbInitInfo "getServer" 0)
(fn DbInitInfo.getPort [self]
  (self:updateIfNeeded)
  ((java_super DbConnectionInfo "getPort" 0) self))
(java_overload DbInitInfo "getPort" 0)
DbInitInfo

