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
;; package org.allbinary.business.user.commerce.money.payment.types
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var BasicPaymentType {})
(tset package.loaded "org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType" BasicPaymentType)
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
(var PaymentGatewayData (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData"))
(var PaymentGatewayInterfaceFactoryInterface (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactoryInterface"))
(var PaymentGatewayDomNodeFactoryInterface (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.modules.gateway.PaymentGatewayDomNodeFactoryInterface"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var Replace (java_lazy "org.allbinary.logic.string.regex.replace.Replace"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var BasicPaymentTypeUtil (java_lazy "org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil"))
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
(set BasicPaymentType.__index BasicPaymentType)
(set BasicPaymentType.className "BasicPaymentType")
(set BasicPaymentType.javaClassName "org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType")
(fn BasicPaymentType._init_fields [self]
  (if (= self.name_f_pBasicPaymentType nil)
    (do
      (set self.name_f_pBasicPaymentType nil)))
  (if (= self.value_pBasicPaymentType nil)
    (do
      (set self.value_pBasicPaymentType nil)))
  (if (= self.paymentGatewayInterfaceFactoryInterface_pBasicPaymentType nil)
    (do
      (set self.paymentGatewayInterfaceFactoryInterface_pBasicPaymentType nil)))
  (if (= self.paymentGatewayDomNodeFactoryInterface_pBasicPaymentType nil)
    (do
      (set self.paymentGatewayDomNodeFactoryInterface_pBasicPaymentType nil))))
(fn BasicPaymentType._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (BasicPaymentType._new1 self ...)) (= count 3)
    (do
      (BasicPaymentType._new3 self ...))
    (do
      (error (.. "No constructor of BasicPaymentType takes " (.. count " arguments")))
      (values))))
(fn BasicPaymentType.new [...]
  (var self (setmetatable {} BasicPaymentType))
  (BasicPaymentType._jinit self ...)
  self)
(fn BasicPaymentType._new1 [self paymentMethod]
  (BasicPaymentType._init_fields self)
  (self:init paymentMethod)
  self)
(fn BasicPaymentType._new3 [self paymentMethod paymentGatewayInterfaceFactoryInterface paymentGatewayDomNodeFactoryInterface]
  (BasicPaymentType._init_fields self)
  (self:init paymentMethod)
  (set self.paymentGatewayInterfaceFactoryInterface_pBasicPaymentType paymentGatewayInterfaceFactoryInterface)
  (set self.paymentGatewayDomNodeFactoryInterface_pBasicPaymentType paymentGatewayDomNodeFactoryInterface)
  self)
(fn BasicPaymentType.init [self paymentMethod]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (var UNDERSCORE "_")
  (hashMap:put (. (CommonSeps.getInstance) "SPACE") UNDERSCORE)
  (hashMap:put (. (AbPathData.getInstance) "EXTENSION_SEP") UNDERSCORE)
  (hashMap:put "-" UNDERSCORE)
  (var replace (Replace.new hashMap))
  (set self.name_f_pBasicPaymentType (replace:all paymentMethod))
  (set self.value_pBasicPaymentType paymentMethod)
  (: (BasicPaymentTypeUtil.getInstance) "add" self)
  (values))
(fn BasicPaymentType.getName [self]
  self.name_f_pBasicPaymentType)
(fn BasicPaymentType.getValue [self]
  self.value_pBasicPaymentType)
(fn BasicPaymentType.getPaymentGatewayInterfaceFactoryInterface [self]
  (if (rawequal self.paymentGatewayInterfaceFactoryInterface_pBasicPaymentType nil)
    (do
      (error ((. (require "java.lang.Exception") "new") "PaymentGatewayInterfaceFactoryInterface is Null") 0)))
  self.paymentGatewayInterfaceFactoryInterface_pBasicPaymentType)
(fn BasicPaymentType.getPaymentGatewayDomNodeFactoryInterface [self]
  (if (rawequal self.paymentGatewayDomNodeFactoryInterface_pBasicPaymentType nil)
    (do
      (error ((. (require "java.lang.Exception") "new") "PaymentGatewayDomNodeFactoryInterface is Null") 0)))
  self.paymentGatewayDomNodeFactoryInterface_pBasicPaymentType)
(fn BasicPaymentType.getKey [self]
  (self:getName))
(fn BasicPaymentType.toVector [self]
  (var vector (BasicArrayListD.new))
  (vector:add self.name_f_pBasicPaymentType)
  (vector:add self.value_pBasicPaymentType)
  vector)
(fn BasicPaymentType.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.NAME) self.name_f_pBasicPaymentType)
  (hashMap:put ((. (require "allbinary_java") "to_string") PaymentGatewayData.VALUE) self.value_pBasicPaymentType)
  hashMap)
(fn BasicPaymentType.toString [self]
  self.name_f_pBasicPaymentType)
(do
  (set BasicPaymentType.__tostring (fn [self]
      (self:toString))))
BasicPaymentType

