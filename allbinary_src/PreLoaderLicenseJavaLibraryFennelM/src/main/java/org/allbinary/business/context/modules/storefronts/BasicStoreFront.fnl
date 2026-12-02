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
;; package org.allbinary.business.context.modules.storefronts
(var BasicStoreFront {})
(tset package.loaded "org.allbinary.business.context.modules.storefronts.BasicStoreFront" BasicStoreFront)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var UserData (java_lazy "org.allbinary.business.user.UserData"))
(var Tokenizer (java_lazy "org.allbinary.logic.string.tokens.Tokenizer"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var BasicStoreFrontInterface (require "org.allbinary.business.context.modules.storefronts.BasicStoreFrontInterface"))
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
(set BasicStoreFront.__index BasicStoreFront)
(set BasicStoreFront.className "BasicStoreFront")
(set BasicStoreFront.javaClassName "org.allbinary.business.context.modules.storefronts.BasicStoreFront")
(set BasicStoreFront.java_implements " BasicStoreFrontInterface ")
(do
  (set BasicStoreFront.java_interfaces (fn []
      [BasicStoreFrontInterface])))
(fn BasicStoreFront._init_fields [self]
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.userName nil)
    (do
      (set self.userName nil)))
  (if (= self.basketName nil)
    (do
      (set self.basketName nil)))
  (if (= self.homeHostName nil)
    (do
      (set self.homeHostName nil)))
  (if (= self.homeHostNamePath nil)
    (do
      (set self.homeHostNamePath nil)))
  (if (= self.hostName nil)
    (do
      (set self.hostName nil)))
  (if (= self.hostNamePath nil)
    (do
      (set self.hostNamePath nil)))
  (if (= self.testHomeHostName nil)
    (do
      (set self.testHomeHostName nil)))
  (if (= self.testHomeHostNamePath nil)
    (do
      (set self.testHomeHostNamePath nil)))
  (if (= self.testHostName nil)
    (do
      (set self.testHostName nil)))
  (if (= self.testHostNamePath nil)
    (do
      (set self.testHostNamePath nil)))
  (if (= self.imagePath nil)
    (do
      (set self.imagePath nil)))
  (if (= self.staticPath nil)
    (do
      (set self.staticPath nil)))
  (if (= self.categoryPath nil)
    (do
      (set self.categoryPath nil)))
  (if (= self.inventoryControl nil)
    (do
      (set self.inventoryControl nil)))
  (if (= self.subStores nil)
    (do
      (set self.subStores nil)))
  (if (= self.tagLocation nil)
    (do
      (set self.tagLocation nil)))
  (if (= self.packageLocation nil)
    (do
      (set self.packageLocation nil)))
  (if (= self.ftp nil)
    (do
      (set self.ftp nil)))
  (if (= self.ftpPath nil)
    (do
      (set self.ftpPath nil)))
  (if (= self.ftpUserName nil)
    (do
      (set self.ftpUserName nil)))
  (if (= self.ftpPassword nil)
    (do
      (set self.ftpPassword nil)))
  (if (= self.testFtp nil)
    (do
      (set self.testFtp nil)))
  (if (= self.testFtpPath nil)
    (do
      (set self.testFtpPath nil)))
  (if (= self.testFtpUserName nil)
    (do
      (set self.testFtpUserName nil)))
  (if (= self.testFtpPassword nil)
    (do
      (set self.testFtpPassword nil)))
  (if (= self.timeCreated nil)
    (do
      (set self.timeCreated nil)))
  (if (= self.lastModified nil)
    (do
      (set self.lastModified nil))))
(fn BasicStoreFront._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (BasicStoreFront._new0 self ...)) (= count 1)
    (do
      (BasicStoreFront._new1 self ...))
    (do
      (error (.. "No constructor of BasicStoreFront takes " (.. count " arguments")))
      (values))))
(fn BasicStoreFront.new [...]
  (var self (setmetatable {} BasicStoreFront))
  (BasicStoreFront._jinit self ...)
  self)
(fn BasicStoreFront._new0 [self]
  (BasicStoreFront._init_fields self)
  self)
(fn BasicStoreFront._new1 [self storeHashMap]
  (BasicStoreFront._init_fields self)
  (var storeFrontData (StoreFrontData.getInstance))
  (set self.name_f (storeHashMap:get storeFrontData.NAME))
  (set self.userName (storeHashMap:get UserData.USERNAME))
  (set self.basketName (storeHashMap:get storeFrontData.NAME))
  (set self.homeHostName (storeHashMap:get storeFrontData.HOMEHOSTNAME))
  (set self.homeHostNamePath (storeHashMap:get storeFrontData.HOMEHOSTNAMEPATH))
  (set self.hostName (storeHashMap:get storeFrontData.HOSTNAME))
  (set self.hostNamePath (storeHashMap:get storeFrontData.HOSTNAMEPATH))
  (set self.testHomeHostName (storeHashMap:get storeFrontData.TESTHOMEHOSTNAME))
  (set self.testHomeHostNamePath (storeHashMap:get storeFrontData.TESTHOMEHOSTNAMEPATH))
  (set self.testHostName (storeHashMap:get storeFrontData.TESTHOSTNAME))
  (set self.testHostNamePath (storeHashMap:get storeFrontData.TESTHOSTNAMEPATH))
  (set self.imagePath (storeHashMap:get storeFrontData.IMAGEPATH))
  (set self.staticPath (storeHashMap:get storeFrontData.STATICPATH))
  (set self.categoryPath (storeHashMap:get storeFrontData.CATEGORYPATH))
  (set self.inventoryControl (storeHashMap:get storeFrontData.INVENTORYCONTROL))
  (set self.subStores (storeHashMap:get storeFrontData.SUBSTORES))
  (set self.tagLocation (storeHashMap:get storeFrontData.TAGLOCATION))
  (set self.packageLocation (storeHashMap:get storeFrontData.PACKAGELOCATION))
  (set self.ftp (storeHashMap:get storeFrontData.FTP))
  (set self.ftpPath (storeHashMap:get storeFrontData.FTPPATH))
  (set self.ftpUserName (storeHashMap:get storeFrontData.FTPUSERNAME))
  (set self.ftpPassword (storeHashMap:get storeFrontData.FTPPASSWORD))
  (set self.testFtp (storeHashMap:get storeFrontData.TESTFTP))
  (set self.testFtpPath (storeHashMap:get storeFrontData.TESTFTPPATH))
  (set self.testFtpUserName (storeHashMap:get storeFrontData.TESTFTPUSERNAME))
  (set self.testFtpPassword (storeHashMap:get storeFrontData.TESTFTPPASSWORD))
  (set self.timeCreated (storeHashMap:get (. (EntryData.getInstance) "TIMECREATED")))
  (set self.lastModified (storeHashMap:get (. (EntryData.getInstance) "LASTMODIFIED")))
  self)
(fn BasicStoreFront.getTestHtmlPath [self]
  (+ (URLGLOBALS.getTestHtmlPath) (self:getCurrentHostNamePath)))
(fn BasicStoreFront.getCurrentHostName [self]
  (var location nil)
  (if (URLGLOBALS.isTestingMode)
    (do
      (set location (self:getTestHostName)))
    (do
      (set location (self:getHostName))))
  location)
(fn BasicStoreFront.getCurrentHostNamePath [self]
  (var location nil)
  (if (URLGLOBALS.isTestingMode)
    (do
      (set location (self:getTestHostNamePath)))
    (do
      (set location (self:getHostNamePath))))
  location)
(fn BasicStoreFront.getCurrentHomeHostName [self]
  (var location nil)
  (if (URLGLOBALS.isTestingMode)
    (do
      (set location (self:getTestHomeHostName)))
    (do
      (set location (self:getHomeHostName))))
  location)
(fn BasicStoreFront.getCurrentHomeHostNamePath [self]
  (var location nil)
  (if (URLGLOBALS.isTestingMode)
    (do
      (set location (self:getTestHomeHostNamePath)))
    (do
      (set location (self:getHomeHostNamePath))))
  location)
(fn BasicStoreFront.getName [self]
  self.name_f)
(fn BasicStoreFront.getUserName [self]
  self.userName)
(fn BasicStoreFront.getBasketName [self]
  self.basketName)
(fn BasicStoreFront.getHomeHostName [self]
  self.homeHostName)
(fn BasicStoreFront.getHomeHostNamePath [self]
  self.homeHostNamePath)
(fn BasicStoreFront.getHostName [self]
  self.hostName)
(fn BasicStoreFront.getHostNamePath [self]
  self.hostNamePath)
(fn BasicStoreFront.getTestHomeHostName [self]
  self.testHomeHostName)
(fn BasicStoreFront.getTestHomeHostNamePath [self]
  self.testHomeHostNamePath)
(fn BasicStoreFront.getTestHostName [self]
  self.testHostName)
(fn BasicStoreFront.getTestHostNamePath [self]
  self.testHostNamePath)
(fn BasicStoreFront.getStaticPath [self]
  self.staticPath)
(fn BasicStoreFront.getCategoryPath [self]
  self.categoryPath)
(fn BasicStoreFront.getInventoryControl [self]
  self.inventoryControl)
(fn BasicStoreFront.getSubStores [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var tokenizer (Tokenizer.new (. (CommonSeps.getInstance) "SEMICOLON")))
      (var subStoreVector (tokenizer:getTokensFromString self.subStores (BasicArrayListD.new)))
      (do
        (values "__jreturn" subStoreVector)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn BasicStoreFront.getTagLocation [self]
  self.tagLocation)
(fn BasicStoreFront.getPackageLocation [self]
  self.packageLocation)
(fn BasicStoreFront.getFtp [self]
  self.ftp)
(fn BasicStoreFront.getFtpUserName [self]
  self.ftpUserName)
(fn BasicStoreFront.getFtpPassword [self]
  self.ftpPassword)
(fn BasicStoreFront.getTestFtp [self]
  self.testFtp)
(fn BasicStoreFront.getTestFtpUserName [self]
  self.testFtpUserName)
(fn BasicStoreFront.getTestFtpPassword [self]
  self.testFtpPassword)
(fn BasicStoreFront.getFtpPath [self]
  self.ftpPath)
(fn BasicStoreFront.getTestFtpPath [self]
  self.testFtpPath)
(fn BasicStoreFront.getTimeCreated [self]
  self.timeCreated)
(fn BasicStoreFront.getLastModified [self]
  self.lastModified)
BasicStoreFront

