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
;; package org.allbinary.business.user.commerce.money.payment.gateway.transaction
(var TransactionResult {})
(tset package.loaded "org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResult" TransactionResult)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var Tokenizer (java_lazy "org.allbinary.logic.string.tokens.Tokenizer"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var TransactionResultInterface (require "org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResultInterface"))
(var PaymentTransactionKeysFactory (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory"))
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
(set TransactionResult.__index TransactionResult)
(set TransactionResult.className "TransactionResult")
(set TransactionResult.javaClassName "org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResult")
(set TransactionResult.java_implements " TransactionResultInterface ")
(do
  (set TransactionResult.java_interfaces (fn []
      [TransactionResultInterface])))
(fn TransactionResult._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.keyValuePairs nil)
    (do
      (set self.keyValuePairs nil)))
  (if (= self.result nil)
    (do
      (set self.result nil))))
(fn TransactionResult._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (TransactionResult._new1 self ...))
    (do
      (error (.. "No constructor of TransactionResult takes " (.. count " arguments")))
      (values))))
(fn TransactionResult.new [...]
  (var self (setmetatable {} TransactionResult))
  (TransactionResult._jinit self ...)
  self)
(fn TransactionResult._new1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (= (type java_a1) "string")))
    (do
      (TransactionResult._new1_1 self ...))
    (do
      (TransactionResult._new1_2 self ...))))
(fn TransactionResult._new1_1 [self result]
  (TransactionResult._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (set self.result result)
      (var tokenizer (Tokenizer.new (. (CommonSeps.getInstance) "AMPERSAND")))
      (var tokens (tokenizer:getTokensFromString result (BasicArrayListD.new)))
      (var tokenizer2 (Tokenizer.new (. (CommonSeps.getInstance) "EQUALS")))
      (var hashtable (tokenizer2:getTokens tokens))
      (self.keyValuePairs:putAll hashtable)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var exceptionMessage "TransactionResult Constructor Failed")
      (self.logUtil:putF exceptionMessage self self.commonStrings.CONSTRUCTOR)))
  self)
(fn TransactionResult._new1_2 [self keyValuePairs]
  (var keyValuePairs keyValuePairs)
  (TransactionResult._init_fields self)
  (set keyValuePairs keyValuePairs)
  (set self.result "Needs to have the hashmap converted to string for other constructor")
  self)
(fn TransactionResult.toString [self]
  self.result)
(do
  (set TransactionResult.__tostring (fn [self]
      (self:toString))))
(fn TransactionResult.toHashMap [self]
  self.keyValuePairs)
(fn TransactionResult.getAllPossibleKeys [self]
  (var paymentTransactionKeysFactory (PaymentTransactionKeysFactory.getInstance))
  (var verisignResponseKeys (BasicArrayListD.new))
  (verisignResponseKeys:add (tostring paymentTransactionKeysFactory.RESULT))
  (verisignResponseKeys:add (tostring paymentTransactionKeysFactory.PNREF))
  (verisignResponseKeys:add (tostring paymentTransactionKeysFactory.RESPMSG))
  (verisignResponseKeys:add (tostring paymentTransactionKeysFactory.AUTHCODE))
  (verisignResponseKeys:add (tostring paymentTransactionKeysFactory.AVSADDR))
  (verisignResponseKeys:add (tostring paymentTransactionKeysFactory.AVSZIP))
  (verisignResponseKeys:add (tostring paymentTransactionKeysFactory.ORIGRESULT))
  (verisignResponseKeys:add (tostring paymentTransactionKeysFactory.STATUS))
  (verisignResponseKeys:add (tostring paymentTransactionKeysFactory.FRAUDCODE))
  (verisignResponseKeys:add (tostring paymentTransactionKeysFactory.FRAUDMSG))
  (verisignResponseKeys:add (tostring paymentTransactionKeysFactory.ERRCODE))
  (verisignResponseKeys:add (tostring paymentTransactionKeysFactory.SCORE))
  (verisignResponseKeys:add (tostring paymentTransactionKeysFactory.REASON1))
  (verisignResponseKeys:add (tostring paymentTransactionKeysFactory.REASON2))
  (verisignResponseKeys:add (tostring paymentTransactionKeysFactory.REASON3))
  (verisignResponseKeys:add (tostring paymentTransactionKeysFactory.EXCEPTION1))
  (verisignResponseKeys:add (tostring paymentTransactionKeysFactory.EXCEPTION2))
  (verisignResponseKeys:add (tostring paymentTransactionKeysFactory.EXCEPTION3))
  (verisignResponseKeys:add (tostring paymentTransactionKeysFactory.EXCEPTION4))
  (verisignResponseKeys:add (tostring paymentTransactionKeysFactory.EXCEPTION5))
  (verisignResponseKeys:add (tostring paymentTransactionKeysFactory.EXCEPTION6))
  (verisignResponseKeys:add (tostring paymentTransactionKeysFactory.EXCEPTION7))
  verisignResponseKeys)
(fn TransactionResult.getValues [self]
  (var keyVector (self:getAllPossibleKeys))
  (var valueVector (BasicArrayListD.new))
  (var size (keyVector:size))
  (for [i 0 (- size 1)]
    (var key (keyVector:get i))
    (if (self.keyValuePairs:containsKey key)
      (do
        (valueVector:add (self.keyValuePairs:get key)))
      (do
        (var stringUtil (StringUtil.getInstance))
        (valueVector:add stringUtil.EMPTY_STRING))))
  valueVector)
(fn TransactionResult.getPnRef [self]
  (self.keyValuePairs:get (tostring (. (PaymentTransactionKeysFactory.getInstance) "PNREF"))))
(fn TransactionResult.getRespMsg [self]
  (self.keyValuePairs:get (tostring (. (PaymentTransactionKeysFactory.getInstance) "RESPMSG"))))
(fn TransactionResult.getResult [self]
  (self.keyValuePairs:get (tostring (. (PaymentTransactionKeysFactory.getInstance) "RESULT"))))
(fn TransactionResult.getScore [self]
  (self.keyValuePairs:get (tostring (. (PaymentTransactionKeysFactory.getInstance) "SCORE"))))
(fn TransactionResult.getStatus [self]
  (self.keyValuePairs:get (tostring (. (PaymentTransactionKeysFactory.getInstance) "STATUS"))))
(fn TransactionResult.getFraudCode [self]
  (self.keyValuePairs:get (tostring (. (PaymentTransactionKeysFactory.getInstance) "FRAUDCODE"))))
(fn TransactionResult.getFraudMsg [self]
  (self.keyValuePairs:get (tostring (. (PaymentTransactionKeysFactory.getInstance) "FRAUDMSG"))))
(fn TransactionResult.getOrigResult [self]
  (self.keyValuePairs:get (tostring (. (PaymentTransactionKeysFactory.getInstance) "ORIGRESULT"))))
(fn TransactionResult.getAvsAddr [self]
  (self.keyValuePairs:get (tostring (. (PaymentTransactionKeysFactory.getInstance) "AVSADDR"))))
(fn TransactionResult.getAvsZip [self]
  (self.keyValuePairs:get (tostring (. (PaymentTransactionKeysFactory.getInstance) "AVSZIP"))))
(fn TransactionResult.getErrCode [self]
  (self.keyValuePairs:get (tostring (. (PaymentTransactionKeysFactory.getInstance) "ERRCODE"))))
(fn TransactionResult.getException1 [self]
  (self.keyValuePairs:get (tostring (. (PaymentTransactionKeysFactory.getInstance) "EXCEPTION1"))))
(fn TransactionResult.getException2 [self]
  (self.keyValuePairs:get (tostring (. (PaymentTransactionKeysFactory.getInstance) "EXCEPTION2"))))
(fn TransactionResult.getException3 [self]
  (self.keyValuePairs:get (tostring (. (PaymentTransactionKeysFactory.getInstance) "EXCEPTION3"))))
(fn TransactionResult.getException4 [self]
  (self.keyValuePairs:get (tostring (. (PaymentTransactionKeysFactory.getInstance) "EXCEPTION4"))))
(fn TransactionResult.getException5 [self]
  (self.keyValuePairs:get (tostring (. (PaymentTransactionKeysFactory.getInstance) "EXCEPTION5"))))
(fn TransactionResult.getException6 [self]
  (self.keyValuePairs:get (tostring (. (PaymentTransactionKeysFactory.getInstance) "EXCEPTION6"))))
(fn TransactionResult.getException7 [self]
  (self.keyValuePairs:get (tostring (. (PaymentTransactionKeysFactory.getInstance) "EXCEPTION7"))))
(fn TransactionResult.getReason1 [self]
  (self.keyValuePairs:get (tostring (. (PaymentTransactionKeysFactory.getInstance) "REASON1"))))
(fn TransactionResult.getReason2 [self]
  (self.keyValuePairs:get (tostring (. (PaymentTransactionKeysFactory.getInstance) "REASON2"))))
(fn TransactionResult.getReason3 [self]
  (self.keyValuePairs:get (tostring (. (PaymentTransactionKeysFactory.getInstance) "REASON3"))))
TransactionResult

