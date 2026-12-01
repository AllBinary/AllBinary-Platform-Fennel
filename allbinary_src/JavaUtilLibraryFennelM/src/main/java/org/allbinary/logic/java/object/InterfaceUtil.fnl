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
;; package org.allbinary.logic.java.anyType
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var InterfaceUtil {})
(tset package.loaded "org.allbinary.logic.java.anyType.InterfaceUtil" InterfaceUtil)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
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
(set InterfaceUtil.__index InterfaceUtil)
(set InterfaceUtil.className "InterfaceUtil")
(set InterfaceUtil.javaClassName "org.allbinary.logic.java.anyType.InterfaceUtil")
(fn InterfaceUtil._jinit [self]
  self)
(fn InterfaceUtil.new [...]
  (var self (setmetatable {} InterfaceUtil))
  (InterfaceUtil._jinit self ...)
  self)
(fn InterfaceUtil.viewAll [myClass lineBreak]
  (var stringBuffer (StringMaker.new))
  (var interfaces (myClass:getInterfaces))
  (stringBuffer:append lineBreak)
  (stringBuffer:append "Interfaces: ")
  (stringBuffer:append lineBreak)
  (for [index 0 (- (or interfaces.n (length interfaces)) 1)]
    (stringBuffer:append "Interface: ")
    (stringBuffer:append (: (. interfaces (+ index 1)) "getName"))
    (stringBuffer:append lineBreak))
  (tostring stringBuffer))
(fn InterfaceUtil.getClass [interfaceName interfaces]
  (var jf_ret_18 false)
  (var jf_val_18 nil)
  (if (and (and (not (rawequal interfaceName nil)) (not (rawequal interfaces nil))) (> (or interfaces.n (length interfaces)) 0))
    (do
      (for [index 0 (- (or interfaces.n (length interfaces)) 1) &until jf_ret_18]
        (if (>= (: (: (. interfaces (+ index 1)) "getName") "indexOf" interfaceName) 0)
          (do
            (set jf_ret_18 true) (set jf_val_18 (. interfaces (+ index 1))))))))
  (if jf_ret_18 jf_val_18
    (do
    nil)))
(fn InterfaceUtil.isImplemented_j2_1 [clazz anyType]
  (var jf_ret_20 false)
  (var jf_val_20 nil)
  (var classes (: (getmetatable anyType) "getInterfaces"))
  (for [index 0 (- (or classes.n (length classes)) 1) &until jf_ret_20]
    (if (rawequal (: (or clazz.javaClassName clazz.className) "compareTo" (: (. classes (+ index 1)) "getName")) 0)
      (do
        (set jf_ret_20 true) (set jf_val_20 true))))
  (if jf_ret_20 jf_val_20
    (do
    false)))
(fn InterfaceUtil.isImplemented_j2_2 [className anyType]
  (var jf_ret_22 false)
  (var jf_val_22 nil)
  (var classes (: (getmetatable anyType) "getInterfaces"))
  (for [index 0 (- (or classes.n (length classes)) 1) &until jf_ret_22]
    (if (rawequal (: (: (. classes (+ index 1)) "getName") "indexOf" className) 0)
      (do
        (set jf_ret_22 true) (set jf_val_22 true))))
  (if jf_ret_22 jf_val_22
    (do
    false)))
(fn InterfaceUtil.isImplemented [...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (InterfaceUtil.isImplemented_j2 ...))
    (do
      (error (.. "No method isImplemented takes " (.. count " arguments")))
      (values))))
(set InterfaceUtil.isImplemented__jdispatcher InterfaceUtil.isImplemented)
(fn InterfaceUtil.isImplemented_j2 [...]
  (var (java_a1 java_a2) ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "Class")))
    (do
      (InterfaceUtil.isImplemented_j2_1 ...))
    (do
      (InterfaceUtil.isImplemented_j2_2 ...))))
(fn InterfaceUtil.isImplementedView [clazz anyType]
  (var stringBuffer (StringMaker.new))
  (var classes (: (getmetatable anyType) "getInterfaces"))
  (stringBuffer:append "isImplementedView: \n")
  (for [index 0 (- (or classes.n (length classes)) 1)]
    (stringBuffer:append (or clazz.javaClassName clazz.className))
    (stringBuffer:append " should be = ")
    (stringBuffer:append (: (. classes (+ index 1)) "getName"))
    (stringBuffer:append (: (. classes (+ index 1)) "getName"))
    (stringBuffer:append (. (CommonSeps.getInstance) "NEW_LINE")))
  (tostring stringBuffer))
InterfaceUtil

