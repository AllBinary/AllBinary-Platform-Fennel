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
(var NumberTextFieldItemValidator {})
(tset package.loaded "org.allbinary.graphics.form.item.validation.NumberTextFieldItemValidator" NumberTextFieldItemValidator)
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
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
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
(set NumberTextFieldItemValidator.__index NumberTextFieldItemValidator)
(set NumberTextFieldItemValidator.className "NumberTextFieldItemValidator")
(set NumberTextFieldItemValidator.javaClassName "org.allbinary.graphics.form.item.validation.NumberTextFieldItemValidator")
(setmetatable NumberTextFieldItemValidator {"__index" ValidatorBase})
(fn NumberTextFieldItemValidator._init_fields [self]
  (if (= self.textFieldItem nil)
    (do
      (set self.textFieldItem nil)))
  (if (= self.min nil)
    (do
      (set self.min 0)))
  (if (= self.max nil)
    (do
      (set self.max 0)))
  (if (= self.maxChars nil)
    (do
      (set self.maxChars 0))))
(fn NumberTextFieldItemValidator._jinit [self textFieldItem maxChars min max]
  (java_super_init ValidatorBase self)
  (NumberTextFieldItemValidator._init_fields self)
  (set self.textFieldItem textFieldItem)
  (set self.min min)
  (set self.max max)
  (set self.maxChars maxChars)
  self)
(fn NumberTextFieldItemValidator.new [...]
  (var self (setmetatable {} NumberTextFieldItemValidator))
  (NumberTextFieldItemValidator._jinit self ...)
  self)
(fn NumberTextFieldItemValidator.isNumberValid [self value]
  (. (BooleanFactory.getInstance) "TRUE"))
(do
  (java_overload NumberTextFieldItemValidator "isNumberValid" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer"))))))
(fn NumberTextFieldItemValidator.toNumberVector [self value]
  (BasicArrayListD.new))
(do
  (java_overload NumberTextFieldItemValidator "toNumberVector" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer"))))))
(fn NumberTextFieldItemValidator.isValid [self]
  (var result (. (BooleanFactory.getInstance) "TRUE"))
  (var string_ (self.textFieldItem:getString))
  (var textLength (length string_))
  (if (and (> textLength 0) (< textLength self.maxChars))
    (do
      (var (try_ok try_error try_value) (pcall (fn []
      (math.tointeger (tonumber (self.textFieldItem:getString)))
      (values))))
      (if (not try_ok)
        (do
          (var e try_error)
          (if (not= (type e) "table")
            (do
              (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
          (set result (. (BooleanFactory.getInstance) "FALSE")))))
    (do
      (if (< textLength 1)
        (do
          (set result (. (BooleanFactory.getInstance) "FALSE"))) (> textLength self.maxChars)
        (do
          (set result (. (BooleanFactory.getInstance) "FALSE"))))))
  result)
(java_overload NumberTextFieldItemValidator "isValid" 0)
(fn NumberTextFieldItemValidator.toList [self]
  (var list_jf (BasicArrayListD.new))
  (var string_ (self.textFieldItem:getString))
  (var textLength (length string_))
  (var label (self.textFieldItem:getLabel))
  (var name (string.sub label (+ 0 1) (- (length label) 2)))
  (var smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
  (var stringMaker (StringMaker.new))
  (if (and (> textLength 0) (< textLength self.maxChars))
    (do
      (var (try_ok try_error try_value) (pcall (fn []
      (var number (smallIntegerSingletonFactory:createInstance (math.tointeger (tonumber (self.textFieldItem:getString)))))
      (if (> ((. (require "allbinary_java") "number_value") number "intValue") self.min)
        (do
          (stringMaker:delete 0 (: stringMaker "length"))
          (list_jf:add (tostring (: (stringMaker:append name) "append" " is to small")))) (> ((. (require "allbinary_java") "number_value") number "intValue") self.max)
        (do
          (stringMaker:delete 0 (: stringMaker "length"))
          (list_jf:add (tostring (: (stringMaker:append name) "append" " is to large"))))))))
      (if (not try_ok)
        (do
          (var e try_error)
          (if (not= (type e) "table")
            (do
              (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
          (stringMaker:delete 0 (: stringMaker "length"))
          (list_jf:add (tostring (: (stringMaker:append name) "append" " is not a number"))))))
    (do
      (if (< textLength 1)
        (do
          (stringMaker:delete 0 (: stringMaker "length"))
          (list_jf:add (tostring (: (stringMaker:append name) "append" " is to short")))) (> textLength self.maxChars)
        (do
          (stringMaker:delete 0 (: stringMaker "length"))
          (list_jf:add (tostring (: (stringMaker:append name) "append" " is to long")))))))
  list_jf)
(java_overload NumberTextFieldItemValidator "toList" 0)
NumberTextFieldItemValidator

