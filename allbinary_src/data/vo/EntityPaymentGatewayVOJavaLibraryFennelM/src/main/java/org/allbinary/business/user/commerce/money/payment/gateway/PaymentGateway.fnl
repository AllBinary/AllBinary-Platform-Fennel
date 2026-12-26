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
(set PaymentGateway.__index PaymentGateway)
(set PaymentGateway.className "PaymentGateway")
(set PaymentGateway.javaClassName "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGateway")
(set PaymentGateway.java_implements " PaymentGatewayInterface ")
(do
  (set PaymentGateway.java_interfaces (fn []
      [PaymentGatewayInterface])))
(fn PaymentGateway._init_fields [self]
  (if (= self.storeName_pPaymentGateway nil)
    (do
      (set self.storeName_pPaymentGateway nil)))
  (if (= self.name_f_pPaymentGateway nil)
    (do
      (set self.name_f_pPaymentGateway nil)))
  (if (= self.enable_f_pPaymentGateway nil)
    (do
      (set self.enable_f_pPaymentGateway nil)))
  (if (= self.paymentMethod_pPaymentGateway nil)
    (do
      (set self.paymentMethod_pPaymentGateway nil)))
  (if (= self.mode_pPaymentGateway nil)
    (do
      (set self.mode_pPaymentGateway nil)))
  (if (= self.testProtocol_pPaymentGateway nil)
    (do
      (set self.testProtocol_pPaymentGateway nil)))
  (if (= self.testServer_pPaymentGateway nil)
    (do
      (set self.testServer_pPaymentGateway nil)))
  (if (= self.testPort_pPaymentGateway nil)
    (do
      (set self.testPort_pPaymentGateway nil)))
  (if (= self.testPath_pPaymentGateway nil)
    (do
      (set self.testPath_pPaymentGateway nil)))
  (if (= self.serverProtocol_pPaymentGateway nil)
    (do
      (set self.serverProtocol_pPaymentGateway nil)))
  (if (= self.server_pPaymentGateway nil)
    (do
      (set self.server_pPaymentGateway nil)))
  (if (= self.serverPort_pPaymentGateway nil)
    (do
      (set self.serverPort_pPaymentGateway nil)))
  (if (= self.serverPath_pPaymentGateway nil)
    (do
      (set self.serverPath_pPaymentGateway nil)))
  (if (= self.timeout_pPaymentGateway nil)
    (do
      (set self.timeout_pPaymentGateway nil)))
  (if (= self.userName_pPaymentGateway nil)
    (do
      (set self.userName_pPaymentGateway nil)))
  (if (= self.password_pPaymentGateway nil)
    (do
      (set self.password_pPaymentGateway nil)))
  (if (= self.proxyProtocol_pPaymentGateway nil)
    (do
      (set self.proxyProtocol_pPaymentGateway nil)))
  (if (= self.proxyServer_pPaymentGateway nil)
    (do
      (set self.proxyServer_pPaymentGateway nil)))
  (if (= self.proxyPort_pPaymentGateway nil)
    (do
      (set self.proxyPort_pPaymentGateway nil)))
  (if (= self.proxyPath_pPaymentGateway nil)
    (do
      (set self.proxyPath_pPaymentGateway nil)))
  (if (= self.proxyUserName_pPaymentGateway nil)
    (do
      (set self.proxyUserName_pPaymentGateway nil)))
  (if (= self.proxyPassword_pPaymentGateway nil)
    (do
      (set self.proxyPassword_pPaymentGateway nil)))
  (if (= self.proxyTimeout_pPaymentGateway nil)
    (do
      (set self.proxyTimeout_pPaymentGateway nil)))
  (if (= self.special1_pPaymentGateway nil)
    (do
      (set self.special1_pPaymentGateway nil)))
  (if (= self.special2_pPaymentGateway nil)
    (do
      (set self.special2_pPaymentGateway nil)))
  (if (= self.special3_pPaymentGateway nil)
    (do
      (set self.special3_pPaymentGateway nil)))
  (if (= self.special4_pPaymentGateway nil)
    (do
      (set self.special4_pPaymentGateway nil)))
  (if (= self.special5_pPaymentGateway nil)
    (do
      (set self.special5_pPaymentGateway nil)))
  (if (= self.special6_pPaymentGateway nil)
    (do
      (set self.special6_pPaymentGateway nil)))
  (if (= self.special7_pPaymentGateway nil)
    (do
      (set self.special7_pPaymentGateway nil)))
  (if (= self.special8_pPaymentGateway nil)
    (do
      (set self.special8_pPaymentGateway nil)))
  (if (= self.special9_pPaymentGateway nil)
    (do
      (set self.special9_pPaymentGateway nil)))
  (if (= self.lastModified_pPaymentGateway nil)
    (do
      (set self.lastModified_pPaymentGateway nil)))
  (if (= self.timeEntered_pPaymentGateway nil)
    (do
      (set self.timeEntered_pPaymentGateway nil))))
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
  (set self.storeName_pPaymentGateway (hashMap:get (. (StoreFrontData.getInstance) "NAME")))
  (set self.name_f_pPaymentGateway (hashMap:get ((. (require "allbinary_java") "to_string") PaymentGatewayData.NAME)))
  (set self.enable_f_pPaymentGateway (stringUtil:getNonNull (hashMap:get (. (EntryData.getInstance) "ENABLE"))))
  (set self.paymentMethod_pPaymentGateway (stringUtil:getNonNull (hashMap:get PaymentData.METHOD)))
  (set self.mode_pPaymentGateway (stringUtil:getNonNull (hashMap:get ((. (require "allbinary_java") "to_string") PaymentGatewayData.MODE))))
  (set self.testProtocol_pPaymentGateway (stringUtil:getNonNull (hashMap:get ((. (require "allbinary_java") "to_string") PaymentGatewayData.TESTPROTOCOL))))
  (set self.testServer_pPaymentGateway (stringUtil:getNonNull (hashMap:get ((. (require "allbinary_java") "to_string") PaymentGatewayData.TESTSERVER))))
  (set self.testPort_pPaymentGateway (stringUtil:getNonNull (hashMap:get ((. (require "allbinary_java") "to_string") PaymentGatewayData.TESTPORT))))
  (set self.testPath_pPaymentGateway (hashMap:get ((. (require "allbinary_java") "to_string") PaymentGatewayData.TESTPATH)))
  (if (rawequal self.testPath_pPaymentGateway nil)
    (do
      (set self.testPath_pPaymentGateway empty)))
  (set self.serverProtocol_pPaymentGateway (hashMap:get ((. (require "allbinary_java") "to_string") PaymentGatewayData.SERVERPROTOCOL)))
  (if (rawequal self.serverProtocol_pPaymentGateway nil)
    (do
      (set self.serverProtocol_pPaymentGateway empty)))
  (set self.server_pPaymentGateway (hashMap:get ((. (require "allbinary_java") "to_string") PaymentGatewayData.SERVER)))
  (if (rawequal self.server_pPaymentGateway nil)
    (do
      (set self.server_pPaymentGateway empty)))
  (set self.serverPort_pPaymentGateway (hashMap:get ((. (require "allbinary_java") "to_string") PaymentGatewayData.SERVERPORT)))
  (if (rawequal self.serverPort_pPaymentGateway nil)
    (do
      (set self.serverPort_pPaymentGateway empty)))
  (set self.serverPath_pPaymentGateway (hashMap:get ((. (require "allbinary_java") "to_string") PaymentGatewayData.SERVERPATH)))
  (if (rawequal self.serverPath_pPaymentGateway nil)
    (do
      (set self.serverPath_pPaymentGateway empty)))
  (set self.userName_pPaymentGateway (hashMap:get UserData.USERNAME))
  (if (rawequal self.userName_pPaymentGateway nil)
    (do
      (set self.userName_pPaymentGateway empty)))
  (set self.password_pPaymentGateway (hashMap:get UserData.PASSWORD))
  (if (rawequal self.password_pPaymentGateway nil)
    (do
      (set self.password_pPaymentGateway empty)))
  (set self.timeout_pPaymentGateway (hashMap:get ((. (require "allbinary_java") "to_string") PaymentGatewayData.TIMEOUT)))
  (if (rawequal self.timeout_pPaymentGateway nil)
    (do
      (set self.timeout_pPaymentGateway empty)))
  (set self.proxyProtocol_pPaymentGateway (hashMap:get ((. (require "allbinary_java") "to_string") PaymentGatewayData.PROXYPROTOCOL)))
  (if (rawequal self.proxyProtocol_pPaymentGateway nil)
    (do
      (set self.proxyProtocol_pPaymentGateway empty)))
  (set self.proxyServer_pPaymentGateway (hashMap:get ((. (require "allbinary_java") "to_string") PaymentGatewayData.PROXYSERVER)))
  (if (rawequal self.proxyServer_pPaymentGateway nil)
    (do
      (set self.proxyServer_pPaymentGateway empty)))
  (set self.proxyPort_pPaymentGateway (hashMap:get ((. (require "allbinary_java") "to_string") PaymentGatewayData.PROXYPORT)))
  (if (rawequal self.proxyPort_pPaymentGateway nil)
    (do
      (set self.proxyPort_pPaymentGateway empty)))
  (set self.proxyPath_pPaymentGateway (hashMap:get ((. (require "allbinary_java") "to_string") PaymentGatewayData.PROXYPATH)))
  (if (rawequal self.proxyPath_pPaymentGateway nil)
    (do
      (set self.proxyPath_pPaymentGateway empty)))
  (set self.proxyUserName_pPaymentGateway (hashMap:get ((. (require "allbinary_java") "to_string") PaymentGatewayData.PROXYUSERNAME)))
  (if (rawequal self.proxyUserName_pPaymentGateway nil)
    (do
      (set self.proxyUserName_pPaymentGateway empty)))
  (set self.proxyPassword_pPaymentGateway (hashMap:get ((. (require "allbinary_java") "to_string") PaymentGatewayData.PROXYPASSWORD)))
  (if (rawequal self.proxyPassword_pPaymentGateway nil)
    (do
      (set self.proxyPassword_pPaymentGateway empty)))
  (set self.proxyTimeout_pPaymentGateway (hashMap:get ((. (require "allbinary_java") "to_string") PaymentGatewayData.PROXYTIMEOUT)))
  (if (rawequal self.proxyTimeout_pPaymentGateway nil)
    (do
      (set self.proxyTimeout_pPaymentGateway empty)))
  (set self.special1_pPaymentGateway (hashMap:get ((. (require "allbinary_java") "to_string") PaymentGatewayData.SPECIAL1)))
  (if (rawequal self.special1_pPaymentGateway nil)
    (do
      (set self.special1_pPaymentGateway empty)))
  (set self.special2_pPaymentGateway (hashMap:get ((. (require "allbinary_java") "to_string") PaymentGatewayData.SPECIAL2)))
  (if (rawequal self.special2_pPaymentGateway nil)
    (do
      (set self.special2_pPaymentGateway empty)))
  (set self.special3_pPaymentGateway (hashMap:get ((. (require "allbinary_java") "to_string") PaymentGatewayData.SPECIAL3)))
  (if (rawequal self.special3_pPaymentGateway nil)
    (do
      (set self.special3_pPaymentGateway empty)))
  (set self.special4_pPaymentGateway (hashMap:get ((. (require "allbinary_java") "to_string") PaymentGatewayData.SPECIAL4)))
  (if (rawequal self.special4_pPaymentGateway nil)
    (do
      (set self.special4_pPaymentGateway empty)))
  (set self.special5_pPaymentGateway (hashMap:get ((. (require "allbinary_java") "to_string") PaymentGatewayData.SPECIAL5)))
  (if (rawequal self.special5_pPaymentGateway nil)
    (do
      (set self.special5_pPaymentGateway empty)))
  (set self.special6_pPaymentGateway (hashMap:get ((. (require "allbinary_java") "to_string") PaymentGatewayData.SPECIAL6)))
  (if (rawequal self.special6_pPaymentGateway nil)
    (do
      (set self.special6_pPaymentGateway empty)))
  (set self.special7_pPaymentGateway (hashMap:get ((. (require "allbinary_java") "to_string") PaymentGatewayData.SPECIAL7)))
  (if (rawequal self.special7_pPaymentGateway nil)
    (do
      (set self.special7_pPaymentGateway empty)))
  (set self.special8_pPaymentGateway (hashMap:get ((. (require "allbinary_java") "to_string") PaymentGatewayData.SPECIAL8)))
  (if (rawequal self.special8_pPaymentGateway nil)
    (do
      (set self.special8_pPaymentGateway empty)))
  (set self.special9_pPaymentGateway (hashMap:get ((. (require "allbinary_java") "to_string") PaymentGatewayData.SPECIAL9)))
  (if (rawequal self.special9_pPaymentGateway nil)
    (do
      (set self.special9_pPaymentGateway empty)))
  (set self.lastModified_pPaymentGateway (hashMap:get (. (EntryData.getInstance) "LASTMODIFIED")))
  (if (rawequal self.lastModified_pPaymentGateway nil)
    (do
      (set self.lastModified_pPaymentGateway empty)))
  (set self.timeEntered_pPaymentGateway (hashMap:get (. (EntryData.getInstance) "TIMECREATED")))
  (if (rawequal self.timeEntered_pPaymentGateway nil)
    (do
      (set self.timeEntered_pPaymentGateway empty))))
(fn PaymentGateway.getStoreName [self]
  self.storeName_pPaymentGateway)
(fn PaymentGateway.getName [self]
  self.name_f_pPaymentGateway)
(fn PaymentGateway.getEnable [self]
  self.enable_f_pPaymentGateway)
(fn PaymentGateway.getPaymentMethod [self]
  self.paymentMethod_pPaymentGateway)
(fn PaymentGateway.getMode [self]
  self.mode_pPaymentGateway)
(fn PaymentGateway.getTestProtocol [self]
  self.testProtocol_pPaymentGateway)
(fn PaymentGateway.getTestServer [self]
  self.testServer_pPaymentGateway)
(fn PaymentGateway.getTestPort [self]
  self.testPort_pPaymentGateway)
(fn PaymentGateway.getTestPath [self]
  self.testPath_pPaymentGateway)
(fn PaymentGateway.getServerProtocol [self]
  self.serverProtocol_pPaymentGateway)
(fn PaymentGateway.getServer [self]
  self.server_pPaymentGateway)
(fn PaymentGateway.getServerPort [self]
  self.serverPort_pPaymentGateway)
(fn PaymentGateway.getServerPath [self]
  self.serverPath_pPaymentGateway)
(fn PaymentGateway.getUserName [self]
  self.userName_pPaymentGateway)
(fn PaymentGateway.getPassword [self]
  self.password_pPaymentGateway)
(fn PaymentGateway.getProxyProtocol [self]
  self.proxyProtocol_pPaymentGateway)
(fn PaymentGateway.getProxyServer [self]
  self.proxyServer_pPaymentGateway)
(fn PaymentGateway.getProxyPath [self]
  self.proxyPath_pPaymentGateway)
(fn PaymentGateway.getProxyPort [self]
  self.proxyPort_pPaymentGateway)
(fn PaymentGateway.getProxyUserName [self]
  self.proxyUserName_pPaymentGateway)
(fn PaymentGateway.getProxyPassword [self]
  self.proxyPassword_pPaymentGateway)
(fn PaymentGateway.getTimeout [self]
  self.timeout_pPaymentGateway)
(fn PaymentGateway.getProxyTimeout [self]
  self.proxyTimeout_pPaymentGateway)
(fn PaymentGateway.getSpecial1 [self]
  self.special1_pPaymentGateway)
(fn PaymentGateway.getSpecial2 [self]
  self.special2_pPaymentGateway)
(fn PaymentGateway.getSpecial3 [self]
  self.special3_pPaymentGateway)
(fn PaymentGateway.getSpecial4 [self]
  self.special4_pPaymentGateway)
(fn PaymentGateway.getSpecial5 [self]
  self.special5_pPaymentGateway)
(fn PaymentGateway.getSpecial6 [self]
  self.special6_pPaymentGateway)
(fn PaymentGateway.getSpecial7 [self]
  self.special7_pPaymentGateway)
(fn PaymentGateway.getSpecial8 [self]
  self.special8_pPaymentGateway)
(fn PaymentGateway.getSpecial9 [self]
  self.special9_pPaymentGateway)
(fn PaymentGateway.getLastModified [self]
  self.lastModified_pPaymentGateway)
(fn PaymentGateway.getTimeEntered [self]
  self.timeEntered_pPaymentGateway)
(fn PaymentGateway.setEnable [self value]
  (set self.enable_f_pPaymentGateway value))
(fn PaymentGateway.setStoreName [self value]
  (set self.storeName_pPaymentGateway value))
(fn PaymentGateway.setName [self value]
  (set self.name_f_pPaymentGateway value))
(fn PaymentGateway.setPaymentMethod [self value]
  (set self.paymentMethod_pPaymentGateway value))
(fn PaymentGateway.setMode [self value]
  (set self.mode_pPaymentGateway value))
(fn PaymentGateway.setTestProtocol [self value]
  (set self.testProtocol_pPaymentGateway value))
(fn PaymentGateway.setTestServer [self value]
  (set self.testServer_pPaymentGateway value))
(fn PaymentGateway.setTestPort [self value]
  (set self.testPort_pPaymentGateway value))
(fn PaymentGateway.setTestPath [self value]
  (set self.testPath_pPaymentGateway value))
(fn PaymentGateway.setServerProtocol [self value]
  (set self.serverProtocol_pPaymentGateway value))
(fn PaymentGateway.setServer [self value]
  (set self.server_pPaymentGateway value))
(fn PaymentGateway.setServerPort [self value]
  (set self.serverPort_pPaymentGateway value))
(fn PaymentGateway.setServerPath [self value]
  (set self.serverPath_pPaymentGateway value))
(fn PaymentGateway.setTimeout [self value]
  (set self.timeout_pPaymentGateway value))
(fn PaymentGateway.setUserName [self value]
  (set self.userName_pPaymentGateway value))
(fn PaymentGateway.setPassword [self value]
  (set self.password_pPaymentGateway value))
(fn PaymentGateway.setProxyProtocol [self value]
  (set self.proxyProtocol_pPaymentGateway value))
(fn PaymentGateway.setProxyServer [self value]
  (set self.proxyServer_pPaymentGateway value))
(fn PaymentGateway.setProxyPort [self value]
  (set self.proxyPort_pPaymentGateway value))
(fn PaymentGateway.setProxyPath [self value]
  (set self.proxyPath_pPaymentGateway value))
(fn PaymentGateway.setProxyUserName [self value]
  (set self.proxyUserName_pPaymentGateway value))
(fn PaymentGateway.setProxyPassword [self value]
  (set self.proxyPassword_pPaymentGateway value))
(fn PaymentGateway.setProxyTimeout [self value]
  (set self.proxyTimeout_pPaymentGateway value))
(fn PaymentGateway.setSpecial1 [self value]
  (set self.special1_pPaymentGateway value))
(fn PaymentGateway.setSpecial2 [self value]
  (set self.special2_pPaymentGateway value))
(fn PaymentGateway.setSpecial3 [self value]
  (set self.special3_pPaymentGateway value))
(fn PaymentGateway.setSpecial4 [self value]
  (set self.special4_pPaymentGateway value))
(fn PaymentGateway.setSpecial5 [self value]
  (set self.special5_pPaymentGateway value))
(fn PaymentGateway.setSpecial6 [self value]
  (set self.special6_pPaymentGateway value))
(fn PaymentGateway.setSpecial7 [self value]
  (set self.special7_pPaymentGateway value))
(fn PaymentGateway.setSpecial8 [self value]
  (set self.special8_pPaymentGateway value))
(fn PaymentGateway.setSpecial9 [self value]
  (set self.special9_pPaymentGateway value))
(fn PaymentGateway.setLastModified [self value]
  (set self.lastModified_pPaymentGateway value))
(fn PaymentGateway.setTimeEntered [self value]
  (set self.timeEntered_pPaymentGateway value))
(fn PaymentGateway.toHashMap_j0 [self]
  (self:toHashMap true))
(fn PaymentGateway.toHashMap_j1 [self isEncrypted]
  (var paymentGatewayHashMap (: (StdUtil.getInstance) "createHashMap"))
  (paymentGatewayHashMap:put (. (EntryData.getInstance) "ENABLE") self.enable_f_pPaymentGateway)
  (paymentGatewayHashMap:put (. (StoreFrontData.getInstance) "NAME") self.storeName_pPaymentGateway)
  (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.NAME) (self:getName))
  (paymentGatewayHashMap:put PaymentData.METHOD self.paymentMethod_pPaymentGateway)
  (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.MODE) self.mode_pPaymentGateway)
  (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.TESTPROTOCOL) self.testProtocol_pPaymentGateway)
  (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.TESTSERVER) self.testServer_pPaymentGateway)
  (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.TESTPORT) self.testPort_pPaymentGateway)
  (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.TESTPATH) self.testPath_pPaymentGateway)
  (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.SERVERPROTOCOL) self.serverProtocol_pPaymentGateway)
  (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.SERVER) self.server_pPaymentGateway)
  (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.SERVERPORT) self.serverPort_pPaymentGateway)
  (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.SERVERPATH) self.serverPath_pPaymentGateway)
  (if isEncrypted
    (do
      (var superCrypt (SuperCrypt.new PaymentGatewayData.CRYPTNUM))
      (paymentGatewayHashMap:put UserData.USERNAME (superCrypt:encrypt self.userName_pPaymentGateway))
      (paymentGatewayHashMap:put UserData.PASSWORD (superCrypt:encrypt self.password_pPaymentGateway)))
    (do
      (paymentGatewayHashMap:put UserData.USERNAME self.userName_pPaymentGateway)
      (paymentGatewayHashMap:put UserData.PASSWORD self.password_pPaymentGateway)))
  (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.TIMEOUT) self.timeout_pPaymentGateway)
  (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.PROXYPROTOCOL) self.proxyProtocol_pPaymentGateway)
  (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.PROXYSERVER) self.proxyServer_pPaymentGateway)
  (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.PROXYPORT) self.proxyPort_pPaymentGateway)
  (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.PROXYPATH) self.proxyPath_pPaymentGateway)
  (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.PROXYUSERNAME) self.proxyUserName_pPaymentGateway)
  (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.PROXYPASSWORD) self.proxyPassword_pPaymentGateway)
  (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.PROXYTIMEOUT) self.proxyTimeout_pPaymentGateway)
  (if isEncrypted
    (do
      (var superCrypt (SuperCrypt.new PaymentGatewayData.CRYPTNUM))
      (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.SPECIAL1) (superCrypt:encrypt self.special1_pPaymentGateway))
      (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.SPECIAL2) (superCrypt:encrypt self.special2_pPaymentGateway))
      (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.SPECIAL3) (superCrypt:encrypt self.special3_pPaymentGateway))
      (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.SPECIAL4) (superCrypt:encrypt self.special4_pPaymentGateway))
      (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.SPECIAL5) (superCrypt:encrypt self.special5_pPaymentGateway))
      (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.SPECIAL6) (superCrypt:encrypt self.special6_pPaymentGateway))
      (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.SPECIAL7) (superCrypt:encrypt self.special7_pPaymentGateway))
      (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.SPECIAL8) (superCrypt:encrypt self.special8_pPaymentGateway)))
    (do
      (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.SPECIAL1) self.special1_pPaymentGateway)
      (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.SPECIAL2) self.special2_pPaymentGateway)
      (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.SPECIAL3) self.special3_pPaymentGateway)
      (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.SPECIAL4) self.special4_pPaymentGateway)
      (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.SPECIAL5) self.special5_pPaymentGateway)
      (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.SPECIAL6) self.special6_pPaymentGateway)
      (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.SPECIAL7) self.special7_pPaymentGateway)
      (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.SPECIAL8) self.special8_pPaymentGateway)
      (paymentGatewayHashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.SPECIAL9) self.special9_pPaymentGateway)))
  (paymentGatewayHashMap:put (. (EntryData.getInstance) "LASTMODIFIED") self.lastModified_pPaymentGateway)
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
  (updateVector:add self.enable_f_pPaymentGateway)
  (updateVector:add self.storeName_pPaymentGateway)
  (updateVector:add (self:getName))
  (updateVector:add self.paymentMethod_pPaymentGateway)
  (updateVector:add self.mode_pPaymentGateway)
  (updateVector:add self.testProtocol_pPaymentGateway)
  (updateVector:add self.testServer_pPaymentGateway)
  (updateVector:add self.testPort_pPaymentGateway)
  (updateVector:add self.testPath_pPaymentGateway)
  (updateVector:add self.serverProtocol_pPaymentGateway)
  (updateVector:add self.server_pPaymentGateway)
  (updateVector:add self.serverPort_pPaymentGateway)
  (updateVector:add self.serverPath_pPaymentGateway)
  (if isEncrypted
    (do
      (var superCrypt (SuperCrypt.new PaymentGatewayData.CRYPTNUM))
      (updateVector:add (superCrypt:encrypt self.userName_pPaymentGateway))
      (updateVector:add (superCrypt:encrypt self.password_pPaymentGateway)))
    (do
      (updateVector:add self.userName_pPaymentGateway)
      (updateVector:add self.password_pPaymentGateway)))
  (updateVector:add self.timeout_pPaymentGateway)
  (updateVector:add self.proxyProtocol_pPaymentGateway)
  (updateVector:add self.proxyServer_pPaymentGateway)
  (updateVector:add self.proxyPort_pPaymentGateway)
  (updateVector:add self.proxyPath_pPaymentGateway)
  (updateVector:add self.proxyUserName_pPaymentGateway)
  (updateVector:add self.proxyPassword_pPaymentGateway)
  (updateVector:add self.proxyTimeout_pPaymentGateway)
  (if isEncrypted
    (do
      (var superCrypt (SuperCrypt.new PaymentGatewayData.CRYPTNUM))
      (updateVector:add (superCrypt:encrypt self.special1_pPaymentGateway))
      (updateVector:add (superCrypt:encrypt self.special2_pPaymentGateway))
      (updateVector:add (superCrypt:encrypt self.special3_pPaymentGateway))
      (updateVector:add (superCrypt:encrypt self.special4_pPaymentGateway))
      (updateVector:add (superCrypt:encrypt self.special5_pPaymentGateway))
      (updateVector:add (superCrypt:encrypt self.special6_pPaymentGateway))
      (updateVector:add (superCrypt:encrypt self.special7_pPaymentGateway))
      (updateVector:add (superCrypt:encrypt self.special8_pPaymentGateway))
      (updateVector:add (superCrypt:encrypt self.special9_pPaymentGateway)))
    (do
      (updateVector:add self.special1_pPaymentGateway)
      (updateVector:add self.special2_pPaymentGateway)
      (updateVector:add self.special3_pPaymentGateway)
      (updateVector:add self.special4_pPaymentGateway)
      (updateVector:add self.special5_pPaymentGateway)
      (updateVector:add self.special6_pPaymentGateway)
      (updateVector:add self.special7_pPaymentGateway)
      (updateVector:add self.special8_pPaymentGateway)
      (updateVector:add self.special9_pPaymentGateway)))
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

