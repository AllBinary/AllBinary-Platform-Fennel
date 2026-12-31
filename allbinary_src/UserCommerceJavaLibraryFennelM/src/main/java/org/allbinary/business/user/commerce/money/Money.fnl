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
;; package org.allbinary.business.user.commerce.money
(var Money {})
(tset package.loaded "org.allbinary.business.user.commerce.money.Money" Money)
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
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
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
(set Money.__index Money)
(set Money.className "Money")
(set Money.javaClassName "org.allbinary.business.user.commerce.money.Money")
(fn Money._init_fields [self]
  (if (= self.units_pMoney nil)
    (do
      (set self.units_pMoney nil)))
  (set self.DEFAULT_CURRENCY_pMoney "USD"))
(fn Money._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (Money._new1 self ...)) (= count 0)
    (do
      (Money._new0 self ...))
    (do
      (error (.. "No constructor of Money takes " (.. count " arguments")))
      (values))))
(fn Money.new [...]
  (var self (setmetatable {} Money))
  (Money._jinit self ...)
  self)
(fn Money._new1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "Money")))
    (do
      (Money._new1_1 self ...))
    (do
      (if (and true (or (= java_a1 nil) (= (type java_a1) "string")))
        (do
          (Money._new1_2 self ...))
        (do
          (Money._new1_3 self ...))))))
(fn Money._new1_1 [self money]
  (Money._init_fields self)
  (set self.units_pMoney (money:getUnits))
  self)
(fn Money._new0 [self]
  (Money._init_fields self)
  (set self.units_pMoney 0)
  self)
(fn Money._new1_2 [self usDollarStr]
  (Money._init_fields self)
  (if (and (not (rawequal usDollarStr nil)) (: (StringValidationUtil.getInstance) "isNumber" usDollarStr))
    (do
      (set self.units_pMoney (self:convertUsdToUnits usDollarStr))))
  self)
(fn Money._new1_3 [self units]
  (Money._init_fields self)
  (set self.units_pMoney units)
  self)
(fn Money.isValid [self]
  (if (and (and (not (rawequal self.units_pMoney nil)) (> ((. (require "allbinary_java") "number_value") self.units_pMoney "longValue") 0)) (< ((. (require "allbinary_java") "number_value") self.units_pMoney "longValue") (. (require "java.lang.Long") "MAX_VALUE")))
    (do
      true)
    (do
      false)))
(fn Money.add_j1_1 [self moreMoney]
  (self:add ((. (require "allbinary_java") "to_string") moreMoney))
  (values))
(fn Money.add_j1_2 [self usDollarStr]
  (set self.units_pMoney (+ ((. (require "allbinary_java") "number_value") self.units_pMoney "longValue") (self:convertUsdToUnits usDollarStr))))
(fn Money.add [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:add_j1 ...))
    (do
      (error (.. "No method add takes " (.. count " arguments")))
      (values))))
(set Money.add__jdispatcher Money.add)
(fn Money.add_j1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "Money")))
    (do
      (Money.add_j1_1 self ...))
    (do
      (Money.add_j1_2 self ...))))
(fn Money.subtract [self usDollarStr]
  (set self.units_pMoney (- ((. (require "allbinary_java") "number_value") self.units_pMoney "longValue") (self:convertUsdToUnits usDollarStr))))
(fn Money.multiply_j1_1 [self multiplier]
  (set self.units_pMoney ((. (require "allbinary_java") "number_value") (* (+ ((. (require "allbinary_java") "number_value") self.units_pMoney "longValue") 0.0) (+ multiplier 0.0)) "longValue")))
(fn Money.multiply_j1_2 [self multiplier]
  (set self.units_pMoney (* ((. (require "allbinary_java") "number_value") self.units_pMoney "longValue") multiplier)))
(fn Money.multiply [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:multiply_j1 ...))
    (do
      (error (.. "No method multiply takes " (.. count " arguments")))
      (values))))
(set Money.multiply__jdispatcher Money.multiply)
(fn Money.multiply_j1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (= (type java_a1) "number")))
    (do
      (Money.multiply_j1_1 self ...))
    (do
      (Money.multiply_j1_2 self ...))))
(fn Money.convertUnitsTo [self currency]
  (var stringBuffer (StringMaker.new))
  (if (rawequal (or (or (and (< currency self.DEFAULT_CURRENCY_pMoney) (- 1)) (and (> currency self.DEFAULT_CURRENCY_pMoney) 1)) 0) 0)
    (do
      (var dollar (java_ldiv ((. (require "allbinary_java") "number_value") self.units_pMoney "longValue") 100))
      (var cents (- ((. (require "allbinary_java") "number_value") self.units_pMoney "longValue") (* dollar 100)))
      (stringBuffer:append ((. (require "allbinary_java") "to_string") dollar))
      (stringBuffer:append (. (AbPathData.getInstance) "EXTENSION_SEP"))
      (if (< cents 10)
        (do
          (stringBuffer:append (. (CommonPhoneStrings.getInstance) "ZERO"))))
      (stringBuffer:append ((. (require "allbinary_java") "to_string") cents))))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(fn Money.convertUsdToUnits [self usDollarStr]
  (var localUnit 0)
  (var index (- (or (string.find usDollarStr (. (AbPathData.getInstance) "EXTENSION_SEP") 1 true) 0) 1))
  (var stringUtil (StringUtil.getInstance))
  (var dollarStr stringUtil.EMPTY_STRING)
  (var centsStr stringUtil.EMPTY_STRING)
  (if (< index 1)
    (do
      (set dollarStr ((. (require "allbinary_java") "new_string") usDollarStr))
      (set centsStr "00"))
    (do
      (set dollarStr ((. (require "allbinary_java") "new_string") (string.sub usDollarStr (+ 0 1) index)))
      (set centsStr ((. (require "allbinary_java") "new_string") (string.sub usDollarStr (+ (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 1))))))
  (set localUnit ((. (require "allbinary_java") "number_value") (* ((. (require "allbinary_java") "number_value") dollarStr "longValue") 100) "longValue"))
  (set localUnit (+ localUnit (pick-values 1 ((. (require "allbinary_java") "number_value") centsStr "longValue"))))
  localUnit)
(fn Money.getUnits [self]
  ((. (require "allbinary_java") "number_value") self.units_pMoney "longValue"))
(fn Money.getUnitsLong [self]
  self.units_pMoney)
(fn Money.toString [self]
  ((. (require "allbinary_java") "new_string") (self:convertUnitsTo self.DEFAULT_CURRENCY_pMoney)))
(do
  (set Money.__tostring (fn [self]
      (self:toString))))
Money

