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
;; package org.allbinary.logic.communication.smtp.event
(var UserEmailEventNameData {})
(tset package.loaded "org.allbinary.logic.communication.smtp.event.UserEmailEventNameData" UserEmailEventNameData)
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
(var OrderHistoryData (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderHistoryData"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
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
(set UserEmailEventNameData.__index UserEmailEventNameData)
(set UserEmailEventNameData.className "UserEmailEventNameData")
(set UserEmailEventNameData.javaClassName "org.allbinary.logic.communication.smtp.event.UserEmailEventNameData")
(fn UserEmailEventNameData._init_fields [self]
  (set self.lockObject_pUserEmailEventNameData {})
  (if (= self.eventNameId_pUserEmailEventNameData nil)
    (do
      (set self.eventNameId_pUserEmailEventNameData 0)))
  (if (= self.eventHandlerName_pUserEmailEventNameData nil)
    (do
      (set self.eventHandlerName_pUserEmailEventNameData nil))))
(fn UserEmailEventNameData._jinit [self eventHandlerName]
  (UserEmailEventNameData._init_fields self)
  (set self.eventHandlerName_pUserEmailEventNameData eventHandlerName)
  (self:initNextId)
  (UserEmailEventNameData.userNameEvenNameHashMap:put self.eventHandlerName_pUserEmailEventNameData self)
  self)
(fn UserEmailEventNameData.new [...]
  (var self (setmetatable {} UserEmailEventNameData))
  (UserEmailEventNameData._jinit self ...)
  self)
(fn UserEmailEventNameData.initNextId [self]
  (do
    (if (= self.lockObject_pUserEmailEventNameData nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (set self.eventNameId_pUserEmailEventNameData UserEmailEventNameData.nextId)
    (set UserEmailEventNameData.nextId (- (band (+ (+ UserEmailEventNameData.nextId 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
(fn UserEmailEventNameData.isEvent [self userEmailEventNameString]
  (UserEmailEventNameData.userNameEvenNameHashMap:containsKey userEmailEventNameString))
(fn UserEmailEventNameData.getInstance [userEmailEventNameString]
  (do
    (if (= UserEmailEventNameData.CLASS_LOCK_OBJECT nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var userEmailEventNameData (UserEmailEventNameData.userNameEvenNameHashMap:get userEmailEventNameString))
    (if (rawequal userEmailEventNameData nil)
      (do
        (error ((. (require "java.lang.Exception") "new")) 0)
        (values))
      (do
        userEmailEventNameData))))
(fn UserEmailEventNameData.toString [self]
  self.eventHandlerName_pUserEmailEventNameData)
(do
  (set UserEmailEventNameData.__tostring (fn [self]
      (self:toString))))
(set UserEmailEventNameData.CLASS_LOCK_OBJECT {})
(set UserEmailEventNameData.userNameEvenNameHashMap (: (StdUtil.getInstance) "createHashMap"))
(set UserEmailEventNameData.nextId 0)
(set UserEmailEventNameData.INSTALLER (UserEmailEventNameData.new "Installer"))
(set UserEmailEventNameData.EXCEPTION (UserEmailEventNameData.new "Exception"))
(set UserEmailEventNameData.LOGGEDEXCEPTION (UserEmailEventNameData.new "Logged Exception"))
(set UserEmailEventNameData.ERROR (UserEmailEventNameData.new "Error"))
(set UserEmailEventNameData.OUTOFMEMORY (UserEmailEventNameData.new "Out Of Memory Error"))
(set UserEmailEventNameData.ADMINGENERATINGSTATICPAGES (UserEmailEventNameData.new "Admin Generating Static Pages"))
(set UserEmailEventNameData.STOREERROROCCURRED (UserEmailEventNameData.new "Store Error Occurred"))
(set UserEmailEventNameData.STOREOUTOFMEMORY (UserEmailEventNameData.new "Store Out Of Memory Error"))
(set UserEmailEventNameData.STORECREATED (UserEmailEventNameData.new "Store Created"))
(set UserEmailEventNameData.STOREOPENED (UserEmailEventNameData.new "Store Opened"))
(set UserEmailEventNameData.STORECLOSED (UserEmailEventNameData.new "Store Closed"))
(set UserEmailEventNameData.STOREGENERATINGSTATICPAGES (UserEmailEventNameData.new "Store Generating Static Pages"))
(set UserEmailEventNameData.PRODUCTISOUT (UserEmailEventNameData.new "Product Is Out"))
(set UserEmailEventNameData.PRODUCTISAVAILABLE (UserEmailEventNameData.new "Product Is Available"))
(set UserEmailEventNameData.PRODUCTISOLD (UserEmailEventNameData.new "Product Is Old"))
(set UserEmailEventNameData.PRODUCTISONSALE (UserEmailEventNameData.new "Product Is On Sale"))
(set UserEmailEventNameData.PRODUCTSALEISOVER (UserEmailEventNameData.new "Product Sale Is Over"))
(set UserEmailEventNameData.ORDERPREPROCESSING (UserEmailEventNameData.new OrderHistoryData.PREPROCESSING))
(set UserEmailEventNameData.ORDERPROCESSING (UserEmailEventNameData.new OrderHistoryData.PROCESSING))
(set UserEmailEventNameData.ORDERCANCELLED (UserEmailEventNameData.new OrderHistoryData.CANCELLED))
(set UserEmailEventNameData.ORDERPARTIALLYSHIPPED (UserEmailEventNameData.new OrderHistoryData.PARTIALLYSHIPPED))
(set UserEmailEventNameData.ORDERSHIPPED (UserEmailEventNameData.new OrderHistoryData.SHIPPED))
(set UserEmailEventNameData.QUOTEREQUEST (UserEmailEventNameData.new "Quote Request"))
(set UserEmailEventNameData.NEWPASSWORD (UserEmailEventNameData.new "New Password"))
UserEmailEventNameData

