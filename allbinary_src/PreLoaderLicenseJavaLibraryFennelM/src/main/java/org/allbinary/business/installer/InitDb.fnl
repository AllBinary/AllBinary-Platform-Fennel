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
;; package org.allbinary.business.installer
(var InitDb {})
(tset package.loaded "org.allbinary.business.installer.InitDb" InitDb)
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
(var Method (java_lazy "java.lang.reflect.Method"))
(var DbConnectionInfo (java_lazy "org.allbinary.business.init.db.DbConnectionInfo"))
(var LicensingException (java_lazy "org.allbinary.logic.system.security.licensing.LicensingException"))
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
(set InitDb.__index InitDb)
(set InitDb.className "InitDb")
(set InitDb.javaClassName "org.allbinary.business.installer.InitDb")
(fn InitDb._init_fields [self]
  (if (= self.anyType_pInitDb nil)
    (do
      (set self.anyType_pInitDb nil)))
  (set self.METHOD_CALL_GET_HOST_NAME_pInitDb "getHostName")
  (set self.METHOD_CALL_ADD_USERS_pInitDb "addUsers")
  (set self.METHOD_CALL_ADD_DATABASES_pInitDb "addDatabases")
  (set self.METHOD_CALL_ADD_TABLES_pInitDb "addTables")
  (set self.METHOD_CALL_TEMP_MAIN_PATH_pInitDb "useTemporaryMainPath")
  (set self.METHOD_CALL_MAIN_PATH_pInitDb "useNormalMainPath"))
(fn InitDb._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (InitDb._new0 self ...)) (= count 1)
    (do
      (InitDb._new1 self ...))
    (do
      (error (.. "No constructor of InitDb takes " (.. count " arguments")))
      (values))))
(fn InitDb.new [...]
  (var self (setmetatable {} InitDb))
  (InitDb._jinit self ...)
  self)
(fn InitDb._new0 [self]
  (InitDb._init_fields self)
  self)
(fn InitDb._new1 [self dbConnectionInfo]
  (InitDb._init_fields self)
  self)
(fn InitDb.setHelper [self anyType]
  (set self.anyType_pInitDb anyType))
(fn InitDb.getHelper [self]
  self.anyType_pInitDb)
(fn InitDb.getHostName [self]
  (var jf_ret_28 false)
  (var jf_val_28 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var dynamicClass ((. (require "allbinary_java") "get_class") self.anyType_pInitDb))
      (var method (dynamicClass:getMethod self.METHOD_CALL_GET_HOST_NAME_pInitDb nil))
      (var result (method:invoke self.anyType_pInitDb nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (set jf_ret_28 true) (set jf_val_28 nil)))))
  (if jf_ret_28 jf_val_28
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn InitDb.addUsers [self]
  (var jf_ret_30 false)
  (var jf_val_30 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var dynamicClass ((. (require "allbinary_java") "get_class") self.anyType_pInitDb))
      (var method (dynamicClass:getMethod self.METHOD_CALL_ADD_USERS_pInitDb nil))
      (var result (method:invoke self.anyType_pInitDb nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (set jf_ret_30 true) (set jf_val_30 false)))))
  (if jf_ret_30 jf_val_30
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn InitDb.addDatabases [self]
  (var jf_ret_32 false)
  (var jf_val_32 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var dynamicClass ((. (require "allbinary_java") "get_class") self.anyType_pInitDb))
      (var method (dynamicClass:getMethod self.METHOD_CALL_ADD_DATABASES_pInitDb nil))
      (var result (method:invoke self.anyType_pInitDb nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (set jf_ret_32 true) (set jf_val_32 false)))))
  (if jf_ret_32 jf_val_32
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn InitDb.addTables [self]
  (var jf_ret_34 false)
  (var jf_val_34 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var dynamicClass ((. (require "allbinary_java") "get_class") self.anyType_pInitDb))
      (var method (dynamicClass:getMethod self.METHOD_CALL_ADD_TABLES_pInitDb nil))
      (var result (method:invoke self.anyType_pInitDb nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (set jf_ret_34 true) (set jf_val_34 false)))))
  (if jf_ret_34 jf_val_34
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn InitDb.useTemporaryMainPath [self]
  (var jf_ret_36 false)
  (var jf_val_36 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var dynamicClass ((. (require "allbinary_java") "get_class") self.anyType_pInitDb))
      (var method (dynamicClass:getMethod self.METHOD_CALL_TEMP_MAIN_PATH_pInitDb nil))
      (var result (method:invoke self.anyType_pInitDb nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (set jf_ret_36 true) (set jf_val_36 false)))))
  (if jf_ret_36 jf_val_36
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn InitDb.useNormalMainPath [self]
  (var jf_ret_38 false)
  (var jf_val_38 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var dynamicClass ((. (require "allbinary_java") "get_class") self.anyType_pInitDb))
      (var method (dynamicClass:getMethod self.METHOD_CALL_MAIN_PATH_pInitDb nil))
      (var result (method:invoke self.anyType_pInitDb nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (set jf_ret_38 true) (set jf_val_38 false)))))
  (if jf_ret_38 jf_val_38
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
InitDb

