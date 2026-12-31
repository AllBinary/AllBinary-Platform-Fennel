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
(set BasicStoreFront.__index BasicStoreFront)
(set BasicStoreFront.className "BasicStoreFront")
(set BasicStoreFront.javaClassName "org.allbinary.business.context.modules.storefronts.BasicStoreFront")
(set BasicStoreFront.java_implements " BasicStoreFrontInterface ")
(do
  (set BasicStoreFront.java_interfaces (fn []
      [BasicStoreFrontInterface])))
(fn BasicStoreFront._init_fields [self]
  (if (= self.name_f_pBasicStoreFront nil)
    (do
      (set self.name_f_pBasicStoreFront nil)))
  (if (= self.userName_pBasicStoreFront nil)
    (do
      (set self.userName_pBasicStoreFront nil)))
  (if (= self.basketName_pBasicStoreFront nil)
    (do
      (set self.basketName_pBasicStoreFront nil)))
  (if (= self.homeHostName_pBasicStoreFront nil)
    (do
      (set self.homeHostName_pBasicStoreFront nil)))
  (if (= self.homeHostNamePath_pBasicStoreFront nil)
    (do
      (set self.homeHostNamePath_pBasicStoreFront nil)))
  (if (= self.hostName_pBasicStoreFront nil)
    (do
      (set self.hostName_pBasicStoreFront nil)))
  (if (= self.hostNamePath_pBasicStoreFront nil)
    (do
      (set self.hostNamePath_pBasicStoreFront nil)))
  (if (= self.testHomeHostName_pBasicStoreFront nil)
    (do
      (set self.testHomeHostName_pBasicStoreFront nil)))
  (if (= self.testHomeHostNamePath_pBasicStoreFront nil)
    (do
      (set self.testHomeHostNamePath_pBasicStoreFront nil)))
  (if (= self.testHostName_pBasicStoreFront nil)
    (do
      (set self.testHostName_pBasicStoreFront nil)))
  (if (= self.testHostNamePath_pBasicStoreFront nil)
    (do
      (set self.testHostNamePath_pBasicStoreFront nil)))
  (if (= self.imagePath_pBasicStoreFront nil)
    (do
      (set self.imagePath_pBasicStoreFront nil)))
  (if (= self.staticPath_pBasicStoreFront nil)
    (do
      (set self.staticPath_pBasicStoreFront nil)))
  (if (= self.categoryPath_pBasicStoreFront nil)
    (do
      (set self.categoryPath_pBasicStoreFront nil)))
  (if (= self.inventoryControl_pBasicStoreFront nil)
    (do
      (set self.inventoryControl_pBasicStoreFront nil)))
  (if (= self.subStores_pBasicStoreFront nil)
    (do
      (set self.subStores_pBasicStoreFront nil)))
  (if (= self.tagLocation_pBasicStoreFront nil)
    (do
      (set self.tagLocation_pBasicStoreFront nil)))
  (if (= self.packageLocation_pBasicStoreFront nil)
    (do
      (set self.packageLocation_pBasicStoreFront nil)))
  (if (= self.ftp_pBasicStoreFront nil)
    (do
      (set self.ftp_pBasicStoreFront nil)))
  (if (= self.ftpPath_pBasicStoreFront nil)
    (do
      (set self.ftpPath_pBasicStoreFront nil)))
  (if (= self.ftpUserName_pBasicStoreFront nil)
    (do
      (set self.ftpUserName_pBasicStoreFront nil)))
  (if (= self.ftpPassword_pBasicStoreFront nil)
    (do
      (set self.ftpPassword_pBasicStoreFront nil)))
  (if (= self.testFtp_pBasicStoreFront nil)
    (do
      (set self.testFtp_pBasicStoreFront nil)))
  (if (= self.testFtpPath_pBasicStoreFront nil)
    (do
      (set self.testFtpPath_pBasicStoreFront nil)))
  (if (= self.testFtpUserName_pBasicStoreFront nil)
    (do
      (set self.testFtpUserName_pBasicStoreFront nil)))
  (if (= self.testFtpPassword_pBasicStoreFront nil)
    (do
      (set self.testFtpPassword_pBasicStoreFront nil)))
  (if (= self.timeCreated_pBasicStoreFront nil)
    (do
      (set self.timeCreated_pBasicStoreFront nil)))
  (if (= self.lastModified_pBasicStoreFront nil)
    (do
      (set self.lastModified_pBasicStoreFront nil))))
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
  (set self.name_f_pBasicStoreFront (storeHashMap:get storeFrontData.NAME))
  (set self.userName_pBasicStoreFront (storeHashMap:get UserData.USERNAME))
  (set self.basketName_pBasicStoreFront (storeHashMap:get storeFrontData.NAME))
  (set self.homeHostName_pBasicStoreFront (storeHashMap:get storeFrontData.HOMEHOSTNAME))
  (set self.homeHostNamePath_pBasicStoreFront (storeHashMap:get storeFrontData.HOMEHOSTNAMEPATH))
  (set self.hostName_pBasicStoreFront (storeHashMap:get storeFrontData.HOSTNAME))
  (set self.hostNamePath_pBasicStoreFront (storeHashMap:get storeFrontData.HOSTNAMEPATH))
  (set self.testHomeHostName_pBasicStoreFront (storeHashMap:get storeFrontData.TESTHOMEHOSTNAME))
  (set self.testHomeHostNamePath_pBasicStoreFront (storeHashMap:get storeFrontData.TESTHOMEHOSTNAMEPATH))
  (set self.testHostName_pBasicStoreFront (storeHashMap:get storeFrontData.TESTHOSTNAME))
  (set self.testHostNamePath_pBasicStoreFront (storeHashMap:get storeFrontData.TESTHOSTNAMEPATH))
  (set self.imagePath_pBasicStoreFront (storeHashMap:get storeFrontData.IMAGEPATH))
  (set self.staticPath_pBasicStoreFront (storeHashMap:get storeFrontData.STATICPATH))
  (set self.categoryPath_pBasicStoreFront (storeHashMap:get storeFrontData.CATEGORYPATH))
  (set self.inventoryControl_pBasicStoreFront (storeHashMap:get storeFrontData.INVENTORYCONTROL))
  (set self.subStores_pBasicStoreFront (storeHashMap:get storeFrontData.SUBSTORES))
  (set self.tagLocation_pBasicStoreFront (storeHashMap:get storeFrontData.TAGLOCATION))
  (set self.packageLocation_pBasicStoreFront (storeHashMap:get storeFrontData.PACKAGELOCATION))
  (set self.ftp_pBasicStoreFront (storeHashMap:get storeFrontData.FTP))
  (set self.ftpPath_pBasicStoreFront (storeHashMap:get storeFrontData.FTPPATH))
  (set self.ftpUserName_pBasicStoreFront (storeHashMap:get storeFrontData.FTPUSERNAME))
  (set self.ftpPassword_pBasicStoreFront (storeHashMap:get storeFrontData.FTPPASSWORD))
  (set self.testFtp_pBasicStoreFront (storeHashMap:get storeFrontData.TESTFTP))
  (set self.testFtpPath_pBasicStoreFront (storeHashMap:get storeFrontData.TESTFTPPATH))
  (set self.testFtpUserName_pBasicStoreFront (storeHashMap:get storeFrontData.TESTFTPUSERNAME))
  (set self.testFtpPassword_pBasicStoreFront (storeHashMap:get storeFrontData.TESTFTPPASSWORD))
  (set self.timeCreated_pBasicStoreFront (storeHashMap:get (. (EntryData.getInstance) "TIMECREATED")))
  (set self.lastModified_pBasicStoreFront (storeHashMap:get (. (EntryData.getInstance) "LASTMODIFIED")))
  self)
(fn BasicStoreFront.getTestHtmlPath [self]
  (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getTestHtmlPath)) ((. (require "allbinary_java") "to_string") (self:getCurrentHostNamePath))))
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
  self.name_f_pBasicStoreFront)
(fn BasicStoreFront.getUserName [self]
  self.userName_pBasicStoreFront)
(fn BasicStoreFront.getBasketName [self]
  self.basketName_pBasicStoreFront)
(fn BasicStoreFront.getHomeHostName [self]
  self.homeHostName_pBasicStoreFront)
(fn BasicStoreFront.getHomeHostNamePath [self]
  self.homeHostNamePath_pBasicStoreFront)
(fn BasicStoreFront.getHostName [self]
  self.hostName_pBasicStoreFront)
(fn BasicStoreFront.getHostNamePath [self]
  self.hostNamePath_pBasicStoreFront)
(fn BasicStoreFront.getTestHomeHostName [self]
  self.testHomeHostName_pBasicStoreFront)
(fn BasicStoreFront.getTestHomeHostNamePath [self]
  self.testHomeHostNamePath_pBasicStoreFront)
(fn BasicStoreFront.getTestHostName [self]
  self.testHostName_pBasicStoreFront)
(fn BasicStoreFront.getTestHostNamePath [self]
  self.testHostNamePath_pBasicStoreFront)
(fn BasicStoreFront.getStaticPath [self]
  self.staticPath_pBasicStoreFront)
(fn BasicStoreFront.getCategoryPath [self]
  self.categoryPath_pBasicStoreFront)
(fn BasicStoreFront.getInventoryControl [self]
  self.inventoryControl_pBasicStoreFront)
(fn BasicStoreFront.getSubStores [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var tokenizer (Tokenizer.new (. (CommonSeps.getInstance) "SEMICOLON")))
      (var subStoreVector (tokenizer:getTokensFromString self.subStores_pBasicStoreFront (BasicArrayListD.new)))
      (do
        (values "__jreturn" subStoreVector)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn BasicStoreFront.getTagLocation [self]
  self.tagLocation_pBasicStoreFront)
(fn BasicStoreFront.getPackageLocation [self]
  self.packageLocation_pBasicStoreFront)
(fn BasicStoreFront.getFtp [self]
  self.ftp_pBasicStoreFront)
(fn BasicStoreFront.getFtpUserName [self]
  self.ftpUserName_pBasicStoreFront)
(fn BasicStoreFront.getFtpPassword [self]
  self.ftpPassword_pBasicStoreFront)
(fn BasicStoreFront.getTestFtp [self]
  self.testFtp_pBasicStoreFront)
(fn BasicStoreFront.getTestFtpUserName [self]
  self.testFtpUserName_pBasicStoreFront)
(fn BasicStoreFront.getTestFtpPassword [self]
  self.testFtpPassword_pBasicStoreFront)
(fn BasicStoreFront.getFtpPath [self]
  self.ftpPath_pBasicStoreFront)
(fn BasicStoreFront.getTestFtpPath [self]
  self.testFtpPath_pBasicStoreFront)
(fn BasicStoreFront.getTimeCreated [self]
  self.timeCreated_pBasicStoreFront)
(fn BasicStoreFront.getLastModified [self]
  self.lastModified_pBasicStoreFront)
BasicStoreFront

