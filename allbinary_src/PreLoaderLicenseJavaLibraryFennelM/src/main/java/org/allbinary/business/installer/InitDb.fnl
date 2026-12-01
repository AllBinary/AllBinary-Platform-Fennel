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
(set InitDb.__index InitDb)
(set InitDb.className "InitDb")
(set InitDb.javaClassName "org.allbinary.business.installer.InitDb")
(fn InitDb._init_fields [self]
  (if (= self.anyType nil)
    (do
      (set self.anyType nil)))
  (set self.METHOD_CALL_GET_HOST_NAME "getHostName")
  (set self.METHOD_CALL_ADD_USERS "addUsers")
  (set self.METHOD_CALL_ADD_DATABASES "addDatabases")
  (set self.METHOD_CALL_ADD_TABLES "addTables")
  (set self.METHOD_CALL_TEMP_MAIN_PATH "useTemporaryMainPath")
  (set self.METHOD_CALL_MAIN_PATH "useNormalMainPath"))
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
  (set self.anyType anyType))
(fn InitDb.getHelper [self]
  self.anyType)
(fn InitDb.getHostName [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var dynamicClass (getmetatable self.anyType))
      (var method (dynamicClass:getMethod self.METHOD_CALL_GET_HOST_NAME nil))
      (var result (method:invoke self.anyType nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn InitDb.addUsers [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var dynamicClass (getmetatable self.anyType))
      (var method (dynamicClass:getMethod self.METHOD_CALL_ADD_USERS nil))
      (var result (method:invoke self.anyType nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn InitDb.addDatabases [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var dynamicClass (getmetatable self.anyType))
      (var method (dynamicClass:getMethod self.METHOD_CALL_ADD_DATABASES nil))
      (var result (method:invoke self.anyType nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn InitDb.addTables [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var dynamicClass (getmetatable self.anyType))
      (var method (dynamicClass:getMethod self.METHOD_CALL_ADD_TABLES nil))
      (var result (method:invoke self.anyType nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn InitDb.useTemporaryMainPath [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var dynamicClass (getmetatable self.anyType))
      (var method (dynamicClass:getMethod self.METHOD_CALL_TEMP_MAIN_PATH nil))
      (var result (method:invoke self.anyType nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn InitDb.useNormalMainPath [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var dynamicClass (getmetatable self.anyType))
      (var method (dynamicClass:getMethod self.METHOD_CALL_MAIN_PATH nil))
      (var result (method:invoke self.anyType nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
InitDb

