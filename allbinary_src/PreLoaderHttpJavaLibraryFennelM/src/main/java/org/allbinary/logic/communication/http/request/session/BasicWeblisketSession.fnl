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
(var BasicWeblisketSession {})
(tset package.loaded "org.allbinary.logic.communication.http.request.session.BasicWeblisketSession" BasicWeblisketSession)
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
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var HttpSession (java_lazy "javax.servlet.http.HttpSession"))
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var UserData (java_lazy "org.allbinary.business.user.UserData"))
(var PaymentGatewayData (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData"))
(var BasicUserRole (java_lazy "org.allbinary.business.user.role.BasicUserRole"))
(var BasicUserRoleData (java_lazy "org.allbinary.business.user.role.BasicUserRoleData"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
(var GLOBALS2 (java_lazy "org.allbinary.globals.GLOBALS2"))
(var WeblisketSessionData (java_lazy "org.allbinary.logic.communication.http.request.session.WeblisketSessionData"))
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
(set BasicWeblisketSession.__index BasicWeblisketSession)
(set BasicWeblisketSession.className "BasicWeblisketSession")
(set BasicWeblisketSession.javaClassName "org.allbinary.logic.communication.http.request.session.BasicWeblisketSession")
(fn BasicWeblisketSession._init_fields [self]
  (if (= self.session nil)
    (do
      (set self.session nil)))
  (if (= self.pageContext nil)
    (do
      (set self.pageContext nil))))
(fn BasicWeblisketSession._jinit [self pageContext]
  (BasicWeblisketSession._init_fields self)
  (set self.pageContext pageContext)
  (var request (pageContext:getRequest))
  (set self.session (request:getSession true))
  self)
(fn BasicWeblisketSession.new [...]
  (var self (setmetatable {} BasicWeblisketSession))
  (BasicWeblisketSession._jinit self ...)
  self)
(fn BasicWeblisketSession.setRole [self aRole]
  (self.session:setAttribute (tostring BasicUserRoleData.NAME) aRole)
  (values))
(fn BasicWeblisketSession.getRole [self]
  (self.session:getAttribute (tostring BasicUserRoleData.NAME)))
(fn BasicWeblisketSession.setPassword [self password]
  (self.session:setAttribute UserData.PASSWORD password)
  (values))
(fn BasicWeblisketSession.setUserName [self userName]
  (self.session:setAttribute UserData.USERNAME userName)
  (values))
(fn BasicWeblisketSession.setPaymentMethod [self value]
  (self.session:setAttribute (tostring PaymentGatewayData.NAME) value)
  (values))
(fn BasicWeblisketSession.setAuthenticated_j0 [self]
  (self.session:setAttribute WeblisketSessionData.AUTHENTICATED (. (BooleanFactory.getInstance) "TRUE_STRING"))
  (values))
(fn BasicWeblisketSession.setAttempts [self value]
  (self.session:setAttribute WeblisketSessionData.ATTEMPTS value)
  (values))
(fn BasicWeblisketSession.setTimeout [self value]
  (self.session:setAttribute WeblisketSessionData.TIMEOUT value)
  (values))
(fn BasicWeblisketSession.setStoreName [self value]
  (self.session:setAttribute (. (StoreFrontData.getInstance) "NAME") value)
  (values))
(fn BasicWeblisketSession.getWebAppPath [self]
  (self.session:getAttribute GLOBALS2.WEBAPPPATH))
(fn BasicWeblisketSession.getUserName [self]
  (self.session:getAttribute UserData.USERNAME))
(fn BasicWeblisketSession.getPassword [self]
  (self.session:getAttribute UserData.PASSWORD))
(fn BasicWeblisketSession.getPaymentMethod [self]
  (self.session:getAttribute (tostring PaymentGatewayData.NAME)))
(fn BasicWeblisketSession.getAuthentication [self]
  (self.session:getAttribute WeblisketSessionData.AUTHENTICATED))
(fn BasicWeblisketSession.getAttempts [self]
  (self.session:getAttribute WeblisketSessionData.ATTEMPTS))
(fn BasicWeblisketSession.getTimeout [self]
  (self.session:getAttribute WeblisketSessionData.TIMEOUT))
(fn BasicWeblisketSession.getStoreName [self]
  (self.session:getAttribute (. (StoreFrontData.getInstance) "NAME")))
(fn BasicWeblisketSession.setAuthenticated_j1 [self value]
  (self.session:setAttribute WeblisketSessionData.AUTHENTICATED (. (BooleanFactory.getInstance) "FALSE_STRING"))
  (values))
(fn BasicWeblisketSession.setAuthenticated [self ...]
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
(set BasicWeblisketSession.setAuthenticated__jdispatcher BasicWeblisketSession.setAuthenticated)
(fn BasicWeblisketSession.clear [self]
  (self.session:removeAttribute WeblisketSessionData.AUTHENTICATED)
  (self.session:removeAttribute WeblisketSessionData.TIMEOUT)
  (self.session:removeAttribute (tostring BasicUserRoleData.NAME))
  (self.session:removeAttribute UserData.USERNAME)
  (values))
(fn BasicWeblisketSession.getCreationTime [self]
  (self.session:getCreationTime))
(fn BasicWeblisketSession.getLastAccessedTime [self]
  (var lastAccessedTime (self.session:getLastAccessedTime))
  lastAccessedTime)
BasicWeblisketSession

