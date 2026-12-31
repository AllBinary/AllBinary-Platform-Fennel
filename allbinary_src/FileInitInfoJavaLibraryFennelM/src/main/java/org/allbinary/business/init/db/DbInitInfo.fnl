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
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_15 false)
        (var jf_val_15 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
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
(var java_super_found (setmetatable {} {"__mode" "k"}))
(fn java_super [class name count]
  (var byName (. java_super_found class))
  (var byCount (and byName (. byName name)))
  (var found (and byCount (. byCount count)))
  (if (not= found nil)
    (do
      found)
    (do
      (var mangled (.. name (.. "_j" count)))
      (var current class)
      (var jf_brk_20 false)
      (while (and (not jf_brk_20) (= (type current) "table"))
        (var method (rawget current mangled))
        (if (= method nil)
          (do
            (set method (rawget current name))
            (if (and (not= method nil) (= method (rawget current (.. name "__jdispatcher"))))
              (do
                (set method nil)))))
        (if (not= method nil)
          (do
            (set found method)
            (set jf_brk_20 true)))
        (when (not jf_brk_20)
          (var parent (getmetatable current))
          (var index (and parent parent.__index))
          (if (= index current)
            (do
              (set index nil)))
          (set current index)))
      (if (= found nil)
        (do
          (. class name))
        (do
          (if (= byName nil)
            (do
              (set byName {})
              (tset java_super_found class byName)))
          (if (= byCount nil)
            (do
              (set byCount {})
              (tset byName name byCount)))
          (tset byCount count found)
          found)))))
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
(set DbInitInfo.__index DbInitInfo)
(set DbInitInfo.className "DbInitInfo")
(set DbInitInfo.javaClassName "org.allbinary.business.init.db.DbInitInfo")
(setmetatable DbInitInfo {"__index" DbConnectionInfo})
(fn DbInitInfo._init_fields [self]
  (set self.commonStrings_pDbInitInfo (CommonStrings.getInstance))
  (set self.directory_pDbInitInfo (Directory.getInstance))
  (set self.httpData_pDbInitInfo (HttpData.getInstance))
  (set self.GET_URL_pDbInitInfo "getUrl")
  (set self.PACKAGE_pDbInitInfo (. (FREEBLISKET_PATH_GLOBALS.getInstance) "DBINITPATH"))
  (if (= self.initFileName_pDbInitInfo nil)
    (do
      (set self.initFileName_pDbInitInfo nil)))
  (set self.hasRead_pDbInitInfo false))
(fn DbInitInfo._jinit [self initFileName read]
  (java_super_init DbConnectionInfo self)
  (DbInitInfo._init_fields self)
  (set self.initFileName_pDbInitInfo initFileName)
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
      (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") self.httpData_pDbInitInfo.URL_LABEL) ((. (require "allbinary_java") "to_string") url)) self self.GET_URL_pDbInitInfo)))
  url)
(java_overload DbInitInfo "getUrl" 0 nil "")
(fn DbInitInfo.write [self]
  (var PATH (AbPath.new (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getWebappPath)) ((. (require "allbinary_java") "to_string") self.PACKAGE_pDbInitInfo)) (. (StringUtil.getInstance) "EMPTY_STRING")))
  (self.directory_pDbInitInfo:create PATH)
  (var FILEABPATH (AbPath.new (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getWebappPath)) ((. (require "allbinary_java") "to_string") self.PACKAGE_pDbInitInfo)) self.initFileName_pDbInitInfo))
  (var (try_ok try_error try_value) (pcall (fn []
      (var newFile (AbFile.createAbFileFromAbPath FILEABPATH))
      (newFile:createNewFile)
      (var dataOutputStream (: (DataOutputStreamFactory.getInstance) "getInstanceForAbFile" newFile))
      (var (try_ok try_error try_value) (pcall (fn []
      (var cryptedJdbcDriver [(string.byte (: (WeakCrypt.new 1) "encrypt" (self:getJdbcDriver)) 1 (- 1))])
      (var cryptedName [(string.byte (: (WeakCrypt.new 2) "encrypt" (self:getName)) 1 (- 1))])
      (var cryptedUserName [(string.byte (: (WeakCrypt.new 3) "encrypt" (self:getUserName)) 1 (- 1))])
      (var cryptedPassword [(string.byte (: (WeakCrypt.new 4) "encrypt" (self:getPassword)) 1 (- 1))])
      (var cryptedSchema [(string.byte (: (WeakCrypt.new 5) "encrypt" (self:getSchema)) 1 (- 1))])
      (var cryptedServer [(string.byte (: (WeakCrypt.new 6) "encrypt" (self:getServer)) 1 (- 1))])
      (var cryptedPort [(string.byte (: (WeakCrypt.new 7) "encrypt" (self:getPort)) 1 (- 1))])
      (dataOutputStream:writeUTF (DatabaseEncoder.encode cryptedJdbcDriver))
      (dataOutputStream:writeUTF (DatabaseEncoder.encode cryptedName))
      (dataOutputStream:writeUTF (DatabaseEncoder.encode cryptedUserName))
      (dataOutputStream:writeUTF (DatabaseEncoder.encode cryptedPassword))
      (dataOutputStream:writeUTF (DatabaseEncoder.encode cryptedSchema))
      (dataOutputStream:writeUTF (DatabaseEncoder.encode cryptedServer))
      (dataOutputStream:writeUTF (DatabaseEncoder.encode cryptedPort))
      (set self.hasRead_pDbInitInfo false))))
      (do
        (: (StreamUtil.getInstance) "close" dataOutputStream))
      (if (not try_ok)
        (do
          (error try_error 0))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADERERROR"))
            (do
              (PreLogUtil.putOE (.. "Failed Write: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") FILEABPATH))) self "write" e)))))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload DbInitInfo "write" 0 nil "")
(fn DbInitInfo.load [self]
  (var FILEABPATH (AbPath.new (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getWebappPath)) ((. (require "allbinary_java") "to_string") self.PACKAGE_pDbInitInfo)) self.initFileName_pDbInitInfo))
  (var (try_ok try_error try_value) (pcall (fn []
      (var file (AbFile.createAbFileFromAbPath FILEABPATH))
      (if (file:isFile)
        (do
          (var iFile (AbFileInputStream.createFromAbFile file))
          (var iData (AbDataInputStream.new iFile))
          (var (try_ok try_error try_value) (pcall (fn []
      (var decryptedJdbcDriver ((. (require "allbinary_java") "new_string") (DatabaseEncoder.decode (iData:readUTF))))
      (var decryptedName ((. (require "allbinary_java") "new_string") (DatabaseEncoder.decode (iData:readUTF))))
      (var decryptedUserName ((. (require "allbinary_java") "new_string") (DatabaseEncoder.decode (iData:readUTF))))
      (var decryptedPassword ((. (require "allbinary_java") "new_string") (DatabaseEncoder.decode (iData:readUTF))))
      (var decryptedSchema ((. (require "allbinary_java") "new_string") (DatabaseEncoder.decode (iData:readUTF))))
      (var decryptedServer ((. (require "allbinary_java") "new_string") (DatabaseEncoder.decode (iData:readUTF))))
      (var decryptedPort ((. (require "allbinary_java") "new_string") (DatabaseEncoder.decode (iData:readUTF))))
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
          (set self.hasRead_pDbInitInfo false)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADER"))
            (do
              (PreLogUtil.put (.. "Not a File - Failed Loading: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") FILEABPATH))) self self.commonStrings_pDbInitInfo.LOAD))))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADERERROR"))
            (do
              (PreLogUtil.putOE (.. "Failed Loading: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") FILEABPATH))) self self.commonStrings_pDbInitInfo.LOAD e)))))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload DbInitInfo "load" 0 nil "")
(fn DbInitInfo.setHasRead [self value]
  (set self.hasRead_pDbInitInfo value))
(do
  (java_overload DbInitInfo "setHasRead" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn DbInitInfo.updateIfNeeded [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (not self.hasRead_pDbInitInfo)
        (do
          (set self.hasRead_pDbInitInfo true)
          (self:load))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADERERROR"))
            (do
              (PreLogUtil.putOE self.commonStrings_pDbInitInfo.EXCEPTION self "updateIfNeeded" e)))))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload DbInitInfo "updateIfNeeded" 0 nil "")
(fn DbInitInfo.getName [self]
  (self:updateIfNeeded)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADER"))
    (do
      (PreLogUtil.put (.. "Name: " ((. (require "allbinary_java") "to_string") ((java_super DbConnectionInfo "getName" 0) self))) self "getName")))
  ((java_super DbConnectionInfo "getName" 0) self))
(java_overload DbInitInfo "getName" 0 nil "")
(fn DbInitInfo.getUserName [self]
  (self:updateIfNeeded)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADER"))
    (do
      (PreLogUtil.put (.. "Name: " ((. (require "allbinary_java") "to_string") ((java_super DbConnectionInfo "getUserName" 0) self))) self "getUserName")))
  ((java_super DbConnectionInfo "getUserName" 0) self))
(java_overload DbInitInfo "getUserName" 0 nil "")
(fn DbInitInfo.getPassword [self]
  (self:updateIfNeeded)
  ((java_super DbConnectionInfo "getPassword" 0) self))
(java_overload DbInitInfo "getPassword" 0 nil "")
(fn DbInitInfo.getSchema [self]
  (self:updateIfNeeded)
  ((java_super DbConnectionInfo "getSchema" 0) self))
(java_overload DbInitInfo "getSchema" 0 nil "")
(fn DbInitInfo.getServer [self]
  (self:updateIfNeeded)
  ((java_super DbConnectionInfo "getServer" 0) self))
(java_overload DbInitInfo "getServer" 0 nil "")
(fn DbInitInfo.getPort [self]
  (self:updateIfNeeded)
  ((java_super DbConnectionInfo "getPort" 0) self))
(java_overload DbInitInfo "getPort" 0 nil "")
DbInitInfo

