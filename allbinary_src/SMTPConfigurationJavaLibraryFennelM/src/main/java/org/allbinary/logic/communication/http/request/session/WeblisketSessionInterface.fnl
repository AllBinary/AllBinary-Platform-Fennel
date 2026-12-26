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
(var WeblisketSessionInterface {})
(tset package.loaded "org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface" WeblisketSessionInterface)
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
(var OrderInterface (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderInterface"))
(var UserRole (java_lazy "org.allbinary.business.user.role.UserRole"))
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
(set WeblisketSessionInterface.__index WeblisketSessionInterface)
(set WeblisketSessionInterface.className "WeblisketSessionInterface")
(set WeblisketSessionInterface.javaClassName "org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface")
(fn WeblisketSessionInterface.clear [self]
  (error "abstract method clear")
  (values))
(fn WeblisketSessionInterface.getAttempts [self]
  (error "abstract method getAttempts")
  (values))
(fn WeblisketSessionInterface.getAuthentication [self]
  (error "abstract method getAuthentication")
  (values))
(fn WeblisketSessionInterface.getCreationTime [self]
  (error "abstract method getCreationTime")
  (values))
(fn WeblisketSessionInterface.getId [self]
  (error "abstract method getId")
  (values))
(fn WeblisketSessionInterface.getLastAccessedTime [self]
  (error "abstract method getLastAccessedTime")
  (values))
(fn WeblisketSessionInterface.getOrder [self]
  (error "abstract method getOrder")
  (values))
(fn WeblisketSessionInterface.getPassword [self]
  (error "abstract method getPassword")
  (values))
(fn WeblisketSessionInterface.getPaymentMethod [self]
  (error "abstract method getPaymentMethod")
  (values))
(fn WeblisketSessionInterface.getRole [self]
  (error "abstract method getRole")
  (values))
(fn WeblisketSessionInterface.getStoreName [self]
  (error "abstract method getStoreName")
  (values))
(fn WeblisketSessionInterface.getTimeout [self]
  (error "abstract method getTimeout")
  (values))
(fn WeblisketSessionInterface.getUserName [self]
  (error "abstract method getUserName")
  (values))
(fn WeblisketSessionInterface.getWebAppPath [self]
  (error "abstract method getWebAppPath")
  (values))
(fn WeblisketSessionInterface.removeBasket [self]
  (error "abstract method removeBasket")
  (values))
(fn WeblisketSessionInterface.setAttempts [self value]
  (error "abstract method setAttempts")
  (values))
(fn WeblisketSessionInterface.setAuthenticated_j0 [self]
  (error "abstract method setAuthenticated")
  (values))
(fn WeblisketSessionInterface.setAuthenticated_j1 [self value]
  (error "abstract method setAuthenticated")
  (values))
(fn WeblisketSessionInterface.setAuthenticated [self ...]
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
(set WeblisketSessionInterface.setAuthenticated__jdispatcher WeblisketSessionInterface.setAuthenticated)
(fn WeblisketSessionInterface.setPassword [self password]
  (error "abstract method setPassword")
  (values))
(fn WeblisketSessionInterface.setPaymentMethod [self value]
  (error "abstract method setPaymentMethod")
  (values))
(fn WeblisketSessionInterface.setRole [self aRole]
  (error "abstract method setRole")
  (values))
(fn WeblisketSessionInterface.setStoreName [self value]
  (error "abstract method setStoreName")
  (values))
(fn WeblisketSessionInterface.setTimeout [self value]
  (error "abstract method setTimeout")
  (values))
(fn WeblisketSessionInterface.setUserName [self userName]
  (error "abstract method setUserName")
  (values))
WeblisketSessionInterface

