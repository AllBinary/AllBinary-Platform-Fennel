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
(var PaymentGatewayInterface {})
(tset package.loaded "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface" PaymentGatewayInterface)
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
(var TableMappingInterface (require "org.allbinary.data.tables.TableMappingInterface"))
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
(set PaymentGatewayInterface.__index PaymentGatewayInterface)
(set PaymentGatewayInterface.className "PaymentGatewayInterface")
(set PaymentGatewayInterface.javaClassName "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface")
(setmetatable PaymentGatewayInterface {"__index" TableMappingInterface})
(do
  (set PaymentGatewayInterface.java_interfaces (fn []
      [TableMappingInterface])))
(fn PaymentGatewayInterface.getEnable [self]
  (error "abstract method getEnable")
  (values))
(fn PaymentGatewayInterface.getStoreName [self]
  (error "abstract method getStoreName")
  (values))
(fn PaymentGatewayInterface.getName [self]
  (error "abstract method getName")
  (values))
(fn PaymentGatewayInterface.getPaymentMethod [self]
  (error "abstract method getPaymentMethod")
  (values))
(fn PaymentGatewayInterface.getMode [self]
  (error "abstract method getMode")
  (values))
(fn PaymentGatewayInterface.getTestProtocol [self]
  (error "abstract method getTestProtocol")
  (values))
(fn PaymentGatewayInterface.getTestServer [self]
  (error "abstract method getTestServer")
  (values))
(fn PaymentGatewayInterface.getTestPort [self]
  (error "abstract method getTestPort")
  (values))
(fn PaymentGatewayInterface.getTestPath [self]
  (error "abstract method getTestPath")
  (values))
(fn PaymentGatewayInterface.getServerProtocol [self]
  (error "abstract method getServerProtocol")
  (values))
(fn PaymentGatewayInterface.getServer [self]
  (error "abstract method getServer")
  (values))
(fn PaymentGatewayInterface.getServerPort [self]
  (error "abstract method getServerPort")
  (values))
(fn PaymentGatewayInterface.getServerPath [self]
  (error "abstract method getServerPath")
  (values))
(fn PaymentGatewayInterface.getUserName [self]
  (error "abstract method getUserName")
  (values))
(fn PaymentGatewayInterface.getPassword [self]
  (error "abstract method getPassword")
  (values))
(fn PaymentGatewayInterface.getProxyProtocol [self]
  (error "abstract method getProxyProtocol")
  (values))
(fn PaymentGatewayInterface.getProxyServer [self]
  (error "abstract method getProxyServer")
  (values))
(fn PaymentGatewayInterface.getProxyPath [self]
  (error "abstract method getProxyPath")
  (values))
(fn PaymentGatewayInterface.getProxyPort [self]
  (error "abstract method getProxyPort")
  (values))
(fn PaymentGatewayInterface.getProxyUserName [self]
  (error "abstract method getProxyUserName")
  (values))
(fn PaymentGatewayInterface.getProxyPassword [self]
  (error "abstract method getProxyPassword")
  (values))
(fn PaymentGatewayInterface.getTimeout [self]
  (error "abstract method getTimeout")
  (values))
(fn PaymentGatewayInterface.getProxyTimeout [self]
  (error "abstract method getProxyTimeout")
  (values))
(fn PaymentGatewayInterface.getSpecial1 [self]
  (error "abstract method getSpecial1")
  (values))
(fn PaymentGatewayInterface.getSpecial2 [self]
  (error "abstract method getSpecial2")
  (values))
(fn PaymentGatewayInterface.getSpecial3 [self]
  (error "abstract method getSpecial3")
  (values))
(fn PaymentGatewayInterface.getSpecial4 [self]
  (error "abstract method getSpecial4")
  (values))
(fn PaymentGatewayInterface.getSpecial5 [self]
  (error "abstract method getSpecial5")
  (values))
(fn PaymentGatewayInterface.getSpecial6 [self]
  (error "abstract method getSpecial6")
  (values))
(fn PaymentGatewayInterface.getSpecial7 [self]
  (error "abstract method getSpecial7")
  (values))
(fn PaymentGatewayInterface.getSpecial8 [self]
  (error "abstract method getSpecial8")
  (values))
(fn PaymentGatewayInterface.getSpecial9 [self]
  (error "abstract method getSpecial9")
  (values))
(fn PaymentGatewayInterface.getLastModified [self]
  (error "abstract method getLastModified")
  (values))
(fn PaymentGatewayInterface.getTimeEntered [self]
  (error "abstract method getTimeEntered")
  (values))
(fn PaymentGatewayInterface.setEnable [self value]
  (error "abstract method setEnable")
  (values))
(fn PaymentGatewayInterface.setStoreName [self value]
  (error "abstract method setStoreName")
  (values))
(fn PaymentGatewayInterface.setName [self value]
  (error "abstract method setName")
  (values))
(fn PaymentGatewayInterface.setPaymentMethod [self value]
  (error "abstract method setPaymentMethod")
  (values))
(fn PaymentGatewayInterface.setMode [self value]
  (error "abstract method setMode")
  (values))
(fn PaymentGatewayInterface.setTestProtocol [self value]
  (error "abstract method setTestProtocol")
  (values))
(fn PaymentGatewayInterface.setTestServer [self value]
  (error "abstract method setTestServer")
  (values))
(fn PaymentGatewayInterface.setTestPort [self value]
  (error "abstract method setTestPort")
  (values))
(fn PaymentGatewayInterface.setTestPath [self value]
  (error "abstract method setTestPath")
  (values))
(fn PaymentGatewayInterface.setServerProtocol [self value]
  (error "abstract method setServerProtocol")
  (values))
(fn PaymentGatewayInterface.setServer [self value]
  (error "abstract method setServer")
  (values))
(fn PaymentGatewayInterface.setServerPort [self value]
  (error "abstract method setServerPort")
  (values))
(fn PaymentGatewayInterface.setServerPath [self value]
  (error "abstract method setServerPath")
  (values))
(fn PaymentGatewayInterface.setUserName [self value]
  (error "abstract method setUserName")
  (values))
(fn PaymentGatewayInterface.setPassword [self value]
  (error "abstract method setPassword")
  (values))
(fn PaymentGatewayInterface.setProxyProtocol [self value]
  (error "abstract method setProxyProtocol")
  (values))
(fn PaymentGatewayInterface.setProxyServer [self value]
  (error "abstract method setProxyServer")
  (values))
(fn PaymentGatewayInterface.setProxyPath [self value]
  (error "abstract method setProxyPath")
  (values))
(fn PaymentGatewayInterface.setProxyPort [self value]
  (error "abstract method setProxyPort")
  (values))
(fn PaymentGatewayInterface.setProxyUserName [self value]
  (error "abstract method setProxyUserName")
  (values))
(fn PaymentGatewayInterface.setProxyPassword [self value]
  (error "abstract method setProxyPassword")
  (values))
(fn PaymentGatewayInterface.setTimeout [self value]
  (error "abstract method setTimeout")
  (values))
(fn PaymentGatewayInterface.setProxyTimeout [self value]
  (error "abstract method setProxyTimeout")
  (values))
(fn PaymentGatewayInterface.setSpecial1 [self value]
  (error "abstract method setSpecial1")
  (values))
(fn PaymentGatewayInterface.setSpecial2 [self value]
  (error "abstract method setSpecial2")
  (values))
(fn PaymentGatewayInterface.setSpecial3 [self value]
  (error "abstract method setSpecial3")
  (values))
(fn PaymentGatewayInterface.setSpecial4 [self value]
  (error "abstract method setSpecial4")
  (values))
(fn PaymentGatewayInterface.setSpecial5 [self value]
  (error "abstract method setSpecial5")
  (values))
(fn PaymentGatewayInterface.setSpecial6 [self value]
  (error "abstract method setSpecial6")
  (values))
(fn PaymentGatewayInterface.setSpecial7 [self value]
  (error "abstract method setSpecial7")
  (values))
(fn PaymentGatewayInterface.setSpecial8 [self value]
  (error "abstract method setSpecial8")
  (values))
(fn PaymentGatewayInterface.setSpecial9 [self value]
  (error "abstract method setSpecial9")
  (values))
(fn PaymentGatewayInterface.setLastModified [self value]
  (error "abstract method setLastModified")
  (values))
(fn PaymentGatewayInterface.setTimeEntered [self value]
  (error "abstract method setTimeEntered")
  (values))
(fn PaymentGatewayInterface.toHashMap [self isEncrypted]
  (error "abstract method toHashMap")
  (values))
(fn PaymentGatewayInterface.toVector [self isEncrypted]
  (error "abstract method toVector")
  (values))
PaymentGatewayInterface

