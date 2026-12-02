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
;; package org.allbinary.business.user.commerce.money.payment.gateway
(var PaymentGateway {})
(tset package.loaded "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGateway" PaymentGateway)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var UserData (java_lazy "org.allbinary.business.user.UserData"))
(var PaymentData (java_lazy "org.allbinary.business.user.commerce.money.payment.PaymentData"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var SuperCrypt (java_lazy "org.allbinary.logic.control.crypt.SuperCrypt"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var PaymentGatewayInterface (require "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface"))
(var PaymentGatewayData (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData"))
(var PaymentGatewayPrimaryKey (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPrimaryKey"))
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
(set PaymentGateway.__index PaymentGateway)
(set PaymentGateway.className "PaymentGateway")
(set PaymentGateway.javaClassName "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGateway")
(set PaymentGateway.java_implements " PaymentGatewayInterface ")
(do
  (set PaymentGateway.java_interfaces (fn []
      [PaymentGatewayInterface])))
(fn PaymentGateway._init_fields [self]
  (if (= self.storeName nil)
    (do
      (set self.storeName nil)))
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.enable_f nil)
    (do
      (set self.enable_f nil)))
  (if (= self.paymentMethod nil)
    (do
      (set self.paymentMethod nil)))
  (if (= self.mode nil)
    (do
      (set self.mode nil)))
  (if (= self.testProtocol nil)
    (do
      (set self.testProtocol nil)))
  (if (= self.testServer nil)
    (do
      (set self.testServer nil)))
  (if (= self.testPort nil)
    (do
      (set self.testPort nil)))
  (if (= self.testPath nil)
    (do
      (set self.testPath nil)))
  (if (= self.serverProtocol nil)
    (do
      (set self.serverProtocol nil)))
  (if (= self.server nil)
    (do
      (set self.server nil)))
  (if (= self.serverPort nil)
    (do
      (set self.serverPort nil)))
  (if (= self.serverPath nil)
    (do
      (set self.serverPath nil)))
  (if (= self.timeout nil)
    (do
      (set self.timeout nil)))
  (if (= self.userName nil)
    (do
      (set self.userName nil)))
  (if (= self.password nil)
    (do
      (set self.password nil)))
  (if (= self.proxyProtocol nil)
    (do
      (set self.proxyProtocol nil)))
  (if (= self.proxyServer nil)
    (do
      (set self.proxyServer nil)))
  (if (= self.proxyPort nil)
    (do
      (set self.proxyPort nil)))
  (if (= self.proxyPath nil)
    (do
      (set self.proxyPath nil)))
  (if (= self.proxyUserName nil)
    (do
      (set self.proxyUserName nil)))
  (if (= self.proxyPassword nil)
    (do
      (set self.proxyPassword nil)))
  (if (= self.proxyTimeout nil)
    (do
      (set self.proxyTimeout nil)))
  (if (= self.special1 nil)
    (do
      (set self.special1 nil)))
  (if (= self.special2 nil)
    (do
      (set self.special2 nil)))
  (if (= self.special3 nil)
    (do
      (set self.special3 nil)))
  (if (= self.special4 nil)
    (do
      (set self.special4 nil)))
  (if (= self.special5 nil)
    (do
      (set self.special5 nil)))
  (if (= self.special6 nil)
    (do
      (set self.special6 nil)))
  (if (= self.special7 nil)
    (do
      (set self.special7 nil)))
  (if (= self.special8 nil)
    (do
      (set self.special8 nil)))
  (if (= self.special9 nil)
    (do
      (set self.special9 nil)))
  (if (= self.lastModified nil)
    (do
      (set self.lastModified nil)))
  (if (= self.timeEntered nil)
    (do
      (set self.timeEntered nil))))
(fn PaymentGateway._jinit [self hashMap]
  (PaymentGateway._init_fields self)
  (self:getFormData hashMap)
  self)
(fn PaymentGateway.new [...]
  (var self (setmetatable {} PaymentGateway))
  (PaymentGateway._jinit self ...)
  self)
(fn PaymentGateway.getFormData [self hashMap]
  (var stringUtil (StringUtil.getInstance))
  (var empty stringUtil.EMPTY_STRING)
  (set self.storeName (hashMap:get (tostring (. (StoreFrontData.getInstance) "NAME"))))
  (set self.name_f (hashMap:get (tostring PaymentGatewayData.NAME)))
  (set self.enable_f (stringUtil:getNonNull (hashMap:get (tostring (. (EntryData.getInstance) "ENABLE")))))
  (set self.paymentMethod (stringUtil:getNonNull (hashMap:get (tostring PaymentData.METHOD))))
  (set self.mode (stringUtil:getNonNull (hashMap:get (tostring PaymentGatewayData.MODE))))
  (set self.testProtocol (stringUtil:getNonNull (hashMap:get (tostring PaymentGatewayData.TESTPROTOCOL))))
  (set self.testServer (stringUtil:getNonNull (hashMap:get (tostring PaymentGatewayData.TESTSERVER))))
  (set self.testPort (stringUtil:getNonNull (hashMap:get (tostring PaymentGatewayData.TESTPORT))))
  (set self.testPath (hashMap:get (tostring PaymentGatewayData.TESTPATH)))
  (if (rawequal self.testPath nil)
    (do
      (set self.testPath empty)))
  (set self.serverProtocol (hashMap:get (tostring PaymentGatewayData.SERVERPROTOCOL)))
  (if (rawequal self.serverProtocol nil)
    (do
      (set self.serverProtocol empty)))
  (set self.server (hashMap:get (tostring PaymentGatewayData.SERVER)))
  (if (rawequal self.server nil)
    (do
      (set self.server empty)))
  (set self.serverPort (hashMap:get (tostring PaymentGatewayData.SERVERPORT)))
  (if (rawequal self.serverPort nil)
    (do
      (set self.serverPort empty)))
  (set self.serverPath (hashMap:get (tostring PaymentGatewayData.SERVERPATH)))
  (if (rawequal self.serverPath nil)
    (do
      (set self.serverPath empty)))
  (set self.userName (hashMap:get (tostring UserData.USERNAME)))
  (if (rawequal self.userName nil)
    (do
      (set self.userName empty)))
  (set self.password (hashMap:get (tostring UserData.PASSWORD)))
  (if (rawequal self.password nil)
    (do
      (set self.password empty)))
  (set self.timeout (hashMap:get (tostring PaymentGatewayData.TIMEOUT)))
  (if (rawequal self.timeout nil)
    (do
      (set self.timeout empty)))
  (set self.proxyProtocol (hashMap:get (tostring PaymentGatewayData.PROXYPROTOCOL)))
  (if (rawequal self.proxyProtocol nil)
    (do
      (set self.proxyProtocol empty)))
  (set self.proxyServer (hashMap:get (tostring PaymentGatewayData.PROXYSERVER)))
  (if (rawequal self.proxyServer nil)
    (do
      (set self.proxyServer empty)))
  (set self.proxyPort (hashMap:get (tostring PaymentGatewayData.PROXYPORT)))
  (if (rawequal self.proxyPort nil)
    (do
      (set self.proxyPort empty)))
  (set self.proxyPath (hashMap:get (tostring PaymentGatewayData.PROXYPATH)))
  (if (rawequal self.proxyPath nil)
    (do
      (set self.proxyPath empty)))
  (set self.proxyUserName (hashMap:get (tostring PaymentGatewayData.PROXYUSERNAME)))
  (if (rawequal self.proxyUserName nil)
    (do
      (set self.proxyUserName empty)))
  (set self.proxyPassword (hashMap:get (tostring PaymentGatewayData.PROXYPASSWORD)))
  (if (rawequal self.proxyPassword nil)
    (do
      (set self.proxyPassword empty)))
  (set self.proxyTimeout (hashMap:get (tostring PaymentGatewayData.PROXYTIMEOUT)))
  (if (rawequal self.proxyTimeout nil)
    (do
      (set self.proxyTimeout empty)))
  (set self.special1 (hashMap:get (tostring PaymentGatewayData.SPECIAL1)))
  (if (rawequal self.special1 nil)
    (do
      (set self.special1 empty)))
  (set self.special2 (hashMap:get (tostring PaymentGatewayData.SPECIAL2)))
  (if (rawequal self.special2 nil)
    (do
      (set self.special2 empty)))
  (set self.special3 (hashMap:get (tostring PaymentGatewayData.SPECIAL3)))
  (if (rawequal self.special3 nil)
    (do
      (set self.special3 empty)))
  (set self.special4 (hashMap:get (tostring PaymentGatewayData.SPECIAL4)))
  (if (rawequal self.special4 nil)
    (do
      (set self.special4 empty)))
  (set self.special5 (hashMap:get (tostring PaymentGatewayData.SPECIAL5)))
  (if (rawequal self.special5 nil)
    (do
      (set self.special5 empty)))
  (set self.special6 (hashMap:get (tostring PaymentGatewayData.SPECIAL6)))
  (if (rawequal self.special6 nil)
    (do
      (set self.special6 empty)))
  (set self.special7 (hashMap:get (tostring PaymentGatewayData.SPECIAL7)))
  (if (rawequal self.special7 nil)
    (do
      (set self.special7 empty)))
  (set self.special8 (hashMap:get (tostring PaymentGatewayData.SPECIAL8)))
  (if (rawequal self.special8 nil)
    (do
      (set self.special8 empty)))
  (set self.special9 (hashMap:get (tostring PaymentGatewayData.SPECIAL9)))
  (if (rawequal self.special9 nil)
    (do
      (set self.special9 empty)))
  (set self.lastModified (hashMap:get (tostring (. (EntryData.getInstance) "LASTMODIFIED"))))
  (if (rawequal self.lastModified nil)
    (do
      (set self.lastModified empty)))
  (set self.timeEntered (hashMap:get (tostring (. (EntryData.getInstance) "TIMECREATED"))))
  (if (rawequal self.timeEntered nil)
    (do
      (set self.timeEntered empty))))
(fn PaymentGateway.getStoreName [self]
  self.storeName)
(fn PaymentGateway.getName [self]
  self.name_f)
(fn PaymentGateway.getEnable [self]
  self.enable_f)
(fn PaymentGateway.getPaymentMethod [self]
  self.paymentMethod)
(fn PaymentGateway.getMode [self]
  self.mode)
(fn PaymentGateway.getTestProtocol [self]
  self.testProtocol)
(fn PaymentGateway.getTestServer [self]
  self.testServer)
(fn PaymentGateway.getTestPort [self]
  self.testPort)
(fn PaymentGateway.getTestPath [self]
  self.testPath)
(fn PaymentGateway.getServerProtocol [self]
  self.serverProtocol)
(fn PaymentGateway.getServer [self]
  self.server)
(fn PaymentGateway.getServerPort [self]
  self.serverPort)
(fn PaymentGateway.getServerPath [self]
  self.serverPath)
(fn PaymentGateway.getUserName [self]
  self.userName)
(fn PaymentGateway.getPassword [self]
  self.password)
(fn PaymentGateway.getProxyProtocol [self]
  self.proxyProtocol)
(fn PaymentGateway.getProxyServer [self]
  self.proxyServer)
(fn PaymentGateway.getProxyPath [self]
  self.proxyPath)
(fn PaymentGateway.getProxyPort [self]
  self.proxyPort)
(fn PaymentGateway.getProxyUserName [self]
  self.proxyUserName)
(fn PaymentGateway.getProxyPassword [self]
  self.proxyPassword)
(fn PaymentGateway.getTimeout [self]
  self.timeout)
(fn PaymentGateway.getProxyTimeout [self]
  self.proxyTimeout)
(fn PaymentGateway.getSpecial1 [self]
  self.special1)
(fn PaymentGateway.getSpecial2 [self]
  self.special2)
(fn PaymentGateway.getSpecial3 [self]
  self.special3)
(fn PaymentGateway.getSpecial4 [self]
  self.special4)
(fn PaymentGateway.getSpecial5 [self]
  self.special5)
(fn PaymentGateway.getSpecial6 [self]
  self.special6)
(fn PaymentGateway.getSpecial7 [self]
  self.special7)
(fn PaymentGateway.getSpecial8 [self]
  self.special8)
(fn PaymentGateway.getSpecial9 [self]
  self.special9)
(fn PaymentGateway.getLastModified [self]
  self.lastModified)
(fn PaymentGateway.getTimeEntered [self]
  self.timeEntered)
(fn PaymentGateway.setEnable [self value]
  (set self.enable_f value))
(fn PaymentGateway.setStoreName [self value]
  (set self.storeName value))
(fn PaymentGateway.setName [self value]
  (set self.name_f value))
(fn PaymentGateway.setPaymentMethod [self value]
  (set self.paymentMethod value))
(fn PaymentGateway.setMode [self value]
  (set self.mode value))
(fn PaymentGateway.setTestProtocol [self value]
  (set self.testProtocol value))
(fn PaymentGateway.setTestServer [self value]
  (set self.testServer value))
(fn PaymentGateway.setTestPort [self value]
  (set self.testPort value))
(fn PaymentGateway.setTestPath [self value]
  (set self.testPath value))
(fn PaymentGateway.setServerProtocol [self value]
  (set self.serverProtocol value))
(fn PaymentGateway.setServer [self value]
  (set self.server value))
(fn PaymentGateway.setServerPort [self value]
  (set self.serverPort value))
(fn PaymentGateway.setServerPath [self value]
  (set self.serverPath value))
(fn PaymentGateway.setTimeout [self value]
  (set self.timeout value))
(fn PaymentGateway.setUserName [self value]
  (set self.userName value))
(fn PaymentGateway.setPassword [self value]
  (set self.password value))
(fn PaymentGateway.setProxyProtocol [self value]
  (set self.proxyProtocol value))
(fn PaymentGateway.setProxyServer [self value]
  (set self.proxyServer value))
(fn PaymentGateway.setProxyPort [self value]
  (set self.proxyPort value))
(fn PaymentGateway.setProxyPath [self value]
  (set self.proxyPath value))
(fn PaymentGateway.setProxyUserName [self value]
  (set self.proxyUserName value))
(fn PaymentGateway.setProxyPassword [self value]
  (set self.proxyPassword value))
(fn PaymentGateway.setProxyTimeout [self value]
  (set self.proxyTimeout value))
(fn PaymentGateway.setSpecial1 [self value]
  (set self.special1 value))
(fn PaymentGateway.setSpecial2 [self value]
  (set self.special2 value))
(fn PaymentGateway.setSpecial3 [self value]
  (set self.special3 value))
(fn PaymentGateway.setSpecial4 [self value]
  (set self.special4 value))
(fn PaymentGateway.setSpecial5 [self value]
  (set self.special5 value))
(fn PaymentGateway.setSpecial6 [self value]
  (set self.special6 value))
(fn PaymentGateway.setSpecial7 [self value]
  (set self.special7 value))
(fn PaymentGateway.setSpecial8 [self value]
  (set self.special8 value))
(fn PaymentGateway.setSpecial9 [self value]
  (set self.special9 value))
(fn PaymentGateway.setLastModified [self value]
  (set self.lastModified value))
(fn PaymentGateway.setTimeEntered [self value]
  (set self.timeEntered value))
(fn PaymentGateway.toHashMap_j0 [self]
  (self:toHashMap true))
(fn PaymentGateway.toHashMap_j1 [self isEncrypted]
  (var paymentGatewayHashMap (: (StdUtil.getInstance) "createHashMap"))
  (paymentGatewayHashMap:put (. (EntryData.getInstance) "ENABLE") self.enable_f)
  (paymentGatewayHashMap:put (tostring (. (StoreFrontData.getInstance) "NAME")) self.storeName)
  (paymentGatewayHashMap:put (tostring PaymentGatewayData.NAME) (self:getName))
  (paymentGatewayHashMap:put (tostring PaymentData.METHOD) self.paymentMethod)
  (paymentGatewayHashMap:put (tostring PaymentGatewayData.MODE) self.mode)
  (paymentGatewayHashMap:put (tostring PaymentGatewayData.TESTPROTOCOL) self.testProtocol)
  (paymentGatewayHashMap:put (tostring PaymentGatewayData.TESTSERVER) self.testServer)
  (paymentGatewayHashMap:put (tostring PaymentGatewayData.TESTPORT) self.testPort)
  (paymentGatewayHashMap:put (tostring PaymentGatewayData.TESTPATH) self.testPath)
  (paymentGatewayHashMap:put (tostring PaymentGatewayData.SERVERPROTOCOL) self.serverProtocol)
  (paymentGatewayHashMap:put (tostring PaymentGatewayData.SERVER) self.server)
  (paymentGatewayHashMap:put (tostring PaymentGatewayData.SERVERPORT) self.serverPort)
  (paymentGatewayHashMap:put (tostring PaymentGatewayData.SERVERPATH) self.serverPath)
  (if isEncrypted
    (do
      (var superCrypt (SuperCrypt.new PaymentGatewayData.CRYPTNUM))
      (paymentGatewayHashMap:put (tostring UserData.USERNAME) (superCrypt:encrypt self.userName))
      (paymentGatewayHashMap:put (tostring UserData.PASSWORD) (superCrypt:encrypt self.password)))
    (do
      (paymentGatewayHashMap:put (tostring UserData.USERNAME) self.userName)
      (paymentGatewayHashMap:put (tostring UserData.PASSWORD) self.password)))
  (paymentGatewayHashMap:put (tostring PaymentGatewayData.TIMEOUT) self.timeout)
  (paymentGatewayHashMap:put (tostring PaymentGatewayData.PROXYPROTOCOL) self.proxyProtocol)
  (paymentGatewayHashMap:put (tostring PaymentGatewayData.PROXYSERVER) self.proxyServer)
  (paymentGatewayHashMap:put (tostring PaymentGatewayData.PROXYPORT) self.proxyPort)
  (paymentGatewayHashMap:put (tostring PaymentGatewayData.PROXYPATH) self.proxyPath)
  (paymentGatewayHashMap:put (tostring PaymentGatewayData.PROXYUSERNAME) self.proxyUserName)
  (paymentGatewayHashMap:put (tostring PaymentGatewayData.PROXYPASSWORD) self.proxyPassword)
  (paymentGatewayHashMap:put (tostring PaymentGatewayData.PROXYTIMEOUT) self.proxyTimeout)
  (if isEncrypted
    (do
      (var superCrypt (SuperCrypt.new PaymentGatewayData.CRYPTNUM))
      (paymentGatewayHashMap:put (tostring PaymentGatewayData.SPECIAL1) (superCrypt:encrypt self.special1))
      (paymentGatewayHashMap:put (tostring PaymentGatewayData.SPECIAL2) (superCrypt:encrypt self.special2))
      (paymentGatewayHashMap:put (tostring PaymentGatewayData.SPECIAL3) (superCrypt:encrypt self.special3))
      (paymentGatewayHashMap:put (tostring PaymentGatewayData.SPECIAL4) (superCrypt:encrypt self.special4))
      (paymentGatewayHashMap:put (tostring PaymentGatewayData.SPECIAL5) (superCrypt:encrypt self.special5))
      (paymentGatewayHashMap:put (tostring PaymentGatewayData.SPECIAL6) (superCrypt:encrypt self.special6))
      (paymentGatewayHashMap:put (tostring PaymentGatewayData.SPECIAL7) (superCrypt:encrypt self.special7))
      (paymentGatewayHashMap:put (tostring PaymentGatewayData.SPECIAL8) (superCrypt:encrypt self.special8)))
    (do
      (paymentGatewayHashMap:put (tostring PaymentGatewayData.SPECIAL1) self.special1)
      (paymentGatewayHashMap:put (tostring PaymentGatewayData.SPECIAL2) self.special2)
      (paymentGatewayHashMap:put (tostring PaymentGatewayData.SPECIAL3) self.special3)
      (paymentGatewayHashMap:put (tostring PaymentGatewayData.SPECIAL4) self.special4)
      (paymentGatewayHashMap:put (tostring PaymentGatewayData.SPECIAL5) self.special5)
      (paymentGatewayHashMap:put (tostring PaymentGatewayData.SPECIAL6) self.special6)
      (paymentGatewayHashMap:put (tostring PaymentGatewayData.SPECIAL7) self.special7)
      (paymentGatewayHashMap:put (tostring PaymentGatewayData.SPECIAL8) self.special8)
      (paymentGatewayHashMap:put (tostring PaymentGatewayData.SPECIAL9) self.special9)))
  (paymentGatewayHashMap:put (tostring (. (EntryData.getInstance) "LASTMODIFIED")) self.lastModified)
  paymentGatewayHashMap)
(fn PaymentGateway.toHashMap [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (self:toHashMap_j0 ...))
    (do
      (if (= count 1)
        (do
          (self:toHashMap_j1 ...))
        (do
          (error (.. "No method toHashMap takes " (.. count " arguments")))
          (values))))))
(set PaymentGateway.toHashMap__jdispatcher PaymentGateway.toHashMap)
(fn PaymentGateway.toVector_j0 [self]
  (self:toVector true))
(fn PaymentGateway.toVector_j1 [self isEncrypted]
  (var updateVector (BasicArrayListD.new))
  (updateVector:add self.enable_f)
  (updateVector:add self.storeName)
  (updateVector:add (self:getName))
  (updateVector:add self.paymentMethod)
  (updateVector:add self.mode)
  (updateVector:add self.testProtocol)
  (updateVector:add self.testServer)
  (updateVector:add self.testPort)
  (updateVector:add self.testPath)
  (updateVector:add self.serverProtocol)
  (updateVector:add self.server)
  (updateVector:add self.serverPort)
  (updateVector:add self.serverPath)
  (if isEncrypted
    (do
      (var superCrypt (SuperCrypt.new PaymentGatewayData.CRYPTNUM))
      (updateVector:add (superCrypt:encrypt self.userName))
      (updateVector:add (superCrypt:encrypt self.password)))
    (do
      (updateVector:add self.userName)
      (updateVector:add self.password)))
  (updateVector:add self.timeout)
  (updateVector:add self.proxyProtocol)
  (updateVector:add self.proxyServer)
  (updateVector:add self.proxyPort)
  (updateVector:add self.proxyPath)
  (updateVector:add self.proxyUserName)
  (updateVector:add self.proxyPassword)
  (updateVector:add self.proxyTimeout)
  (if isEncrypted
    (do
      (var superCrypt (SuperCrypt.new PaymentGatewayData.CRYPTNUM))
      (updateVector:add (superCrypt:encrypt self.special1))
      (updateVector:add (superCrypt:encrypt self.special2))
      (updateVector:add (superCrypt:encrypt self.special3))
      (updateVector:add (superCrypt:encrypt self.special4))
      (updateVector:add (superCrypt:encrypt self.special5))
      (updateVector:add (superCrypt:encrypt self.special6))
      (updateVector:add (superCrypt:encrypt self.special7))
      (updateVector:add (superCrypt:encrypt self.special8))
      (updateVector:add (superCrypt:encrypt self.special9)))
    (do
      (updateVector:add self.special1)
      (updateVector:add self.special2)
      (updateVector:add self.special3)
      (updateVector:add self.special4)
      (updateVector:add self.special5)
      (updateVector:add self.special6)
      (updateVector:add self.special7)
      (updateVector:add self.special8)
      (updateVector:add self.special9)))
  updateVector)
(fn PaymentGateway.toVector [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (self:toVector_j0 ...))
    (do
      (if (= count 1)
        (do
          (self:toVector_j1 ...))
        (do
          (error (.. "No method toVector takes " (.. count " arguments")))
          (values))))))
(set PaymentGateway.toVector__jdispatcher PaymentGateway.toVector)
(fn PaymentGateway.getKey [self]
  (PaymentGatewayPrimaryKey.new (self:getStoreName) (self:getName)))
PaymentGateway

