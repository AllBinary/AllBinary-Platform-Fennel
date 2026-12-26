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
;; package org.allbinary.graphics.form.item.validation
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var NumberTextFieldItemValidator {})
(tset package.loaded "org.allbinary.graphics.form.item.validation.NumberTextFieldItemValidator" NumberTextFieldItemValidator)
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
(var ABTextFieldItem (java_lazy "org.allbinary.graphics.form.item.ABTextFieldItem"))
(var ValidatorBase (require "org.allbinary.logic.control.validate.ValidatorBase"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(fn java_super_init [base self ...]
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_15 false)
        (var jf_val_15 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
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
(set NumberTextFieldItemValidator.__index NumberTextFieldItemValidator)
(set NumberTextFieldItemValidator.className "NumberTextFieldItemValidator")
(set NumberTextFieldItemValidator.javaClassName "org.allbinary.graphics.form.item.validation.NumberTextFieldItemValidator")
(setmetatable NumberTextFieldItemValidator {"__index" ValidatorBase})
(fn NumberTextFieldItemValidator._init_fields [self]
  (if (= self.textFieldItem_pNumberTextFieldItemValidator nil)
    (do
      (set self.textFieldItem_pNumberTextFieldItemValidator nil)))
  (if (= self.min_pNumberTextFieldItemValidator nil)
    (do
      (set self.min_pNumberTextFieldItemValidator 0)))
  (if (= self.max_pNumberTextFieldItemValidator nil)
    (do
      (set self.max_pNumberTextFieldItemValidator 0)))
  (if (= self.maxChars_pNumberTextFieldItemValidator nil)
    (do
      (set self.maxChars_pNumberTextFieldItemValidator 0))))
(fn NumberTextFieldItemValidator._jinit [self textFieldItem maxChars min max]
  (java_super_init ValidatorBase self)
  (NumberTextFieldItemValidator._init_fields self)
  (set self.textFieldItem_pNumberTextFieldItemValidator textFieldItem)
  (set self.min_pNumberTextFieldItemValidator min)
  (set self.max_pNumberTextFieldItemValidator max)
  (set self.maxChars_pNumberTextFieldItemValidator maxChars)
  self)
(fn NumberTextFieldItemValidator.new [...]
  (var self (setmetatable {} NumberTextFieldItemValidator))
  (NumberTextFieldItemValidator._jinit self ...)
  self)
(fn NumberTextFieldItemValidator.isNumberValid [self value]
  (. (BooleanFactory.getInstance) "TRUE"))
(do
  (java_overload NumberTextFieldItemValidator "isNumberValid" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer")))) "ClassOrInterfaceType:Integer"))
(fn NumberTextFieldItemValidator.toNumberVector [self value]
  (BasicArrayListD.new))
(do
  (java_overload NumberTextFieldItemValidator "toNumberVector" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer")))) "ClassOrInterfaceType:Integer"))
(fn NumberTextFieldItemValidator.isValid [self]
  (var result (. (BooleanFactory.getInstance) "TRUE"))
  (var string_ (self.textFieldItem_pNumberTextFieldItemValidator:getString))
  (var textLength (length string_))
  (if (and (> textLength 0) (< textLength self.maxChars_pNumberTextFieldItemValidator))
    (do
      (var (try_ok try_error try_value) (pcall (fn []
      ((. (require "java.lang.Integer") "parseInt") (self.textFieldItem_pNumberTextFieldItemValidator:getString))
      (values))))
      (if (not try_ok)
        (do
          (set try_error ((. (require "allbinary_java") "throwable") try_error))
          (if ((. (require "allbinary_java") "catches") try_error "NumberFormatException")
            (do
              (set try_ok true)
              (var e try_error)
              (set result (. (BooleanFactory.getInstance) "FALSE"))))))
      (if (not try_ok)
        (do
          (error try_error 0))))
    (do
      (if (< textLength 1)
        (do
          (set result (. (BooleanFactory.getInstance) "FALSE"))) (> textLength self.maxChars_pNumberTextFieldItemValidator)
        (do
          (set result (. (BooleanFactory.getInstance) "FALSE"))))))
  result)
(java_overload NumberTextFieldItemValidator "isValid" 0 nil "")
(fn NumberTextFieldItemValidator.toList [self]
  (var list_jf (BasicArrayListD.new))
  (var string_ (self.textFieldItem_pNumberTextFieldItemValidator:getString))
  (var textLength (length string_))
  (var label (self.textFieldItem_pNumberTextFieldItemValidator:getLabel))
  (var name (string.sub label (+ 0 1) (- (length label) 2)))
  (var smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
  (var stringMaker (StringMaker.new))
  (if (and (> textLength 0) (< textLength self.maxChars_pNumberTextFieldItemValidator))
    (do
      (var (try_ok try_error try_value) (pcall (fn []
      (var number (smallIntegerSingletonFactory:createInstance ((. (require "java.lang.Integer") "parseInt") (self.textFieldItem_pNumberTextFieldItemValidator:getString))))
      (if (> ((. (require "allbinary_java") "number_value") number "intValue") self.min_pNumberTextFieldItemValidator)
        (do
          (stringMaker:delete 0 (: stringMaker "length"))
          (list_jf:add ((. (require "allbinary_java") "to_string") (: (stringMaker:append name) "append" " is to small")))) (> ((. (require "allbinary_java") "number_value") number "intValue") self.max_pNumberTextFieldItemValidator)
        (do
          (stringMaker:delete 0 (: stringMaker "length"))
          (list_jf:add ((. (require "allbinary_java") "to_string") (: (stringMaker:append name) "append" " is to large"))))))))
      (if (not try_ok)
        (do
          (set try_error ((. (require "allbinary_java") "throwable") try_error))
          (if ((. (require "allbinary_java") "catches") try_error "NumberFormatException")
            (do
              (set try_ok true)
              (var e try_error)
              (stringMaker:delete 0 (: stringMaker "length"))
              (list_jf:add ((. (require "allbinary_java") "to_string") (: (stringMaker:append name) "append" " is not a number")))))))
      (if (not try_ok)
        (do
          (error try_error 0))))
    (do
      (if (< textLength 1)
        (do
          (stringMaker:delete 0 (: stringMaker "length"))
          (list_jf:add ((. (require "allbinary_java") "to_string") (: (stringMaker:append name) "append" " is to short")))) (> textLength self.maxChars_pNumberTextFieldItemValidator)
        (do
          (stringMaker:delete 0 (: stringMaker "length"))
          (list_jf:add ((. (require "allbinary_java") "to_string") (: (stringMaker:append name) "append" " is to long")))))))
  list_jf)
(java_overload NumberTextFieldItemValidator "toList" 0 nil "")
NumberTextFieldItemValidator

