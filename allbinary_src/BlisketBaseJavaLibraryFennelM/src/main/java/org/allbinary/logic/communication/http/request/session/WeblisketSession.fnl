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
;; package org.allbinary.logic.communication.http.request.session
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var WeblisketSession {})
(tset package.loaded "org.allbinary.logic.communication.http.request.session.WeblisketSession" WeblisketSession)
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
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var HttpSession (java_lazy "javax.servlet.http.HttpSession"))
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var StoreFrontFactory (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontFactory"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var UserData (java_lazy "org.allbinary.business.user.UserData"))
(var Basket (java_lazy "org.allbinary.business.user.commerce.inventory.basket.Basket"))
(var Order (java_lazy "org.allbinary.business.user.commerce.inventory.order.Order"))
(var OrderInterface (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderInterface"))
(var PaymentGatewayData (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData"))
(var UserRole (java_lazy "org.allbinary.business.user.role.UserRole"))
(var UserRoleB (java_lazy "org.allbinary.business.user.role.UserRoleB"))
(var UserRoleData (java_lazy "org.allbinary.business.user.role.UserRoleData"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var GLOBALS2 (java_lazy "org.allbinary.globals.GLOBALS2"))
(var WeblisketSessionInterface (require "org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface"))
(var WeblisketSessionData (java_lazy "org.allbinary.logic.communication.http.request.session.WeblisketSessionData"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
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
  (if jf_ret_13 jf_val_13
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
(set WeblisketSession.__index WeblisketSession)
(set WeblisketSession.className "WeblisketSession")
(set WeblisketSession.javaClassName "org.allbinary.logic.communication.http.request.session.WeblisketSession")
(set WeblisketSession.java_implements " WeblisketSessionInterface ")
(do
  (set WeblisketSession.java_interfaces (fn []
      [WeblisketSessionInterface])))
(fn WeblisketSession._init_fields [self]
  (if (= self.session_pWeblisketSession nil)
    (do
      (set self.session_pWeblisketSession nil))))
(fn WeblisketSession._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (WeblisketSession._new2 self ...))
    (do
      (error (.. "No constructor of WeblisketSession takes " (.. count " arguments")))
      (values))))
(fn WeblisketSession.new [...]
  (var self (setmetatable {} WeblisketSession))
  (WeblisketSession._jinit self ...)
  self)
(fn WeblisketSession._new2 [self ...]
  (var (java_a1 java_a2) ...)
  (if (and (and true (or (= java_a1 nil) (java_is java_a1 "HashMap"))) (or (= java_a2 nil) (java_is java_a2 "PageContext")))
    (do
      (WeblisketSession._new2_1 self ...))
    (do
      (WeblisketSession._new2_2 self ...))))
(fn WeblisketSession._new2_1 [self hashMap pageContext]
  (WeblisketSession._jinit self hashMap (pageContext:getRequest))
  self)
(fn WeblisketSession._new2_2 [self hashMap httpServletRequest]
  (WeblisketSession._init_fields self)
  (var propertiesHashMap hashMap)
  (var request httpServletRequest)
  (set self.session_pWeblisketSession (request:getSession true))
  (if (rawequal (self:getStoreName) nil)
    (do
      (self:setStoreName (propertiesHashMap:get (. (StoreFrontData.getInstance) "NAME")))))
  self)
(fn WeblisketSession.getId [self]
  (self.session_pWeblisketSession:getId))
(fn WeblisketSession.setPassword [self password]
  (self.session_pWeblisketSession:setAttribute UserData.PASSWORD password)
  (values))
(fn WeblisketSession.setUserName [self userName]
  (self.session_pWeblisketSession:setAttribute UserData.USERNAME userName)
  (values))
(fn WeblisketSession.setPaymentMethod [self value]
  (self.session_pWeblisketSession:setAttribute ((. (require "allbinary_java") "to_string") PaymentGatewayData.NAME) value)
  (values))
(fn WeblisketSession.setAuthenticated_j0 [self]
  (self.session_pWeblisketSession:setAttribute WeblisketSessionData.AUTHENTICATED (. (BooleanFactory.getInstance) "TRUE_STRING"))
  (values))
(fn WeblisketSession.setRole [self aRole]
  (self.session_pWeblisketSession:setAttribute UserRoleData.NAME aRole)
  (values))
(fn WeblisketSession.setAttempts [self value]
  (self.session_pWeblisketSession:setAttribute WeblisketSessionData.ATTEMPTS value)
  (values))
(fn WeblisketSession.setTimeout [self value]
  (self.session_pWeblisketSession:setAttribute WeblisketSessionData.TIMEOUT value)
  (values))
(fn WeblisketSession.setStoreName [self value]
  (self.session_pWeblisketSession:setAttribute (. (StoreFrontData.getInstance) "NAME") value)
  (values))
(fn WeblisketSession.getWebAppPath [self]
  (self.session_pWeblisketSession:getAttribute GLOBALS2.WEBAPPPATH))
(fn WeblisketSession.getUserName [self]
  (self.session_pWeblisketSession:getAttribute UserData.USERNAME))
(fn WeblisketSession.getPassword [self]
  (self.session_pWeblisketSession:getAttribute UserData.PASSWORD))
(fn WeblisketSession.getPaymentMethod [self]
  (self.session_pWeblisketSession:getAttribute ((. (require "allbinary_java") "to_string") PaymentGatewayData.NAME)))
(fn WeblisketSession.getAuthentication [self]
  (self.session_pWeblisketSession:getAttribute WeblisketSessionData.AUTHENTICATED))
(fn WeblisketSession.getAttempts [self]
  (self.session_pWeblisketSession:getAttribute WeblisketSessionData.ATTEMPTS))
(fn WeblisketSession.getTimeout [self]
  (self.session_pWeblisketSession:getAttribute WeblisketSessionData.TIMEOUT))
(fn WeblisketSession.getStoreName [self]
  (self.session_pWeblisketSession:getAttribute (. (StoreFrontData.getInstance) "NAME")))
(fn WeblisketSession.getRole [self]
  (var userRole (self.session_pWeblisketSession:getAttribute UserRoleData.NAME))
  (if (not (rawequal userRole nil))
    (do
      (UserRoleB.getRole (: (userRole:getBasicUserRole) "getRole")))
    (do
      nil)))
(fn WeblisketSession.getOrder [self]
  (var storeFrontInterface (StoreFrontFactory.getInstance (self:getStoreName)))
  (var basketName (storeFrontInterface:getBasketName))
  (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" basketName)))
    (do
      (var orderInterface (self.session_pWeblisketSession:getAttribute basketName))
      (if (rawequal orderInterface nil)
        (do
          (set orderInterface (Order.new (Basket.new)))))
      (self.session_pWeblisketSession:setAttribute basketName orderInterface)
      orderInterface)
    (do
      (error ((. (require "java.lang.Exception") "new") "Basket Name Not Found") 0)
      (values))))
(fn WeblisketSession.setAuthenticated_j1 [self value]
  (self.session_pWeblisketSession:setAttribute WeblisketSessionData.AUTHENTICATED (. (BooleanFactory.getInstance) "FALSE_STRING"))
  (values))
(fn WeblisketSession.setAuthenticated [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (self:setAuthenticated_j0 ...))
    (do
      (if (= count 1)
        (do
          (self:setAuthenticated_j1 ...))
        (do
          (error (.. "No method setAuthenticated takes " (.. count " arguments")))
          (values))))))
(set WeblisketSession.setAuthenticated__jdispatcher WeblisketSession.setAuthenticated)
(fn WeblisketSession.clear [self]
  (self.session_pWeblisketSession:removeAttribute WeblisketSessionData.AUTHENTICATED)
  (self.session_pWeblisketSession:removeAttribute WeblisketSessionData.TIMEOUT)
  (self.session_pWeblisketSession:removeAttribute UserRoleData.NAME)
  (self.session_pWeblisketSession:removeAttribute UserData.USERNAME)
  (values))
(fn WeblisketSession.getCreationTime [self]
  (self.session_pWeblisketSession:getCreationTime))
(fn WeblisketSession.getLastAccessedTime [self]
  (self.session_pWeblisketSession:getLastAccessedTime))
(fn WeblisketSession.removeBasket [self]
  (var storeFrontInterface (StoreFrontFactory.getInstance (self:getStoreName)))
  (var basketName (storeFrontInterface:getBasketName))
  (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" basketName)))
    (do
      (self.session_pWeblisketSession:removeAttribute basketName))))
WeblisketSession

