;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2026 AllBinary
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
;; package org.allbinary.util
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ABVector {})
(tset package.loaded "org.allbinary.util.ABVector" ABVector)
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
(var Vector (require "java.util.Vector"))
(var JsType (java_lazy "jsinterop.annotations.JsType"))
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
(var java_super_found (setmetatable {} {"__mode" "k"}))
(fn java_super [class name count]
  (var byName (. java_super_found class))
  (var byCount (and byName (. byName name)))
  (var found (and byCount (. byCount count)))
  (if (not= found nil)
    (do
      found)
    (do
      (var mangled (.. name (.. "_j" count)))
      (var current class)
      (var jf_brk_20 false)
      (while (and (not jf_brk_20) (= (type current) "table"))
        (var method (rawget current mangled))
        (if (= method nil)
          (do
            (set method (rawget current name))
            (if (and (not= method nil) (= method (rawget current (.. name "__jdispatcher"))))
              (do
                (set method nil)))))
        (if (not= method nil)
          (do
            (set found method)
            (set jf_brk_20 true)))
        (when (not jf_brk_20)
          (var parent (getmetatable current))
          (var index (and parent parent.__index))
          (if (= index current)
            (do
              (set index nil)))
          (set current index)))
      (if (= found nil)
        (do
          (. class name))
        (do
          (if (= byName nil)
            (do
              (set byName {})
              (tset java_super_found class byName)))
          (if (= byCount nil)
            (do
              (set byCount {})
              (tset byName name byCount)))
          (tset byCount count found)
          found)))))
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
(set ABVector.__index ABVector)
(set ABVector.className "ABVector")
(set ABVector.javaClassName "org.allbinary.util.ABVector")
(setmetatable ABVector {"__index" Vector})
(fn ABVector._jinit [self]
  (java_super_init Vector self)
  self)
(fn ABVector.new []
  (ABVector._jinit (setmetatable {} ABVector)))
(fn ABVector.ensureCapacity [self minCapacity]
  ((java_super Vector "ensureCapacity" 1) self minCapacity)
  (values))
(do
  (java_overload ABVector "ensureCapacity" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn ABVector.capacity [self]
  ((java_super Vector "capacity" 0) self))
(java_overload ABVector "capacity" 0 nil "")
(fn ABVector.size [self]
  ((java_super Vector "size" 0) self))
(java_overload ABVector "size" 0 nil "")
(fn ABVector.isEmpty [self]
  ((java_super Vector "isEmpty" 0) self))
(java_overload ABVector "isEmpty" 0 nil "")
(fn ABVector.contains [self obj]
  ((java_super Vector "contains" 1) self obj))
(java_overload ABVector "contains" 1 nil "ClassOrInterfaceType:Any")
(fn ABVector.indexOf [self obj]
  ((java_super Vector "indexOf" 1) self obj))
(java_overload ABVector "indexOf" 1 nil "ClassOrInterfaceType:Any")
(fn ABVector.lastIndexOf [self obj]
  ((java_super Vector "lastIndexOf" 1) self obj))
(java_overload ABVector "lastIndexOf" 1 nil "ClassOrInterfaceType:Any")
(fn ABVector.elementAt [self index]
  ((java_super Vector "elementAt" 1) self index))
(do
  (java_overload ABVector "elementAt" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn ABVector.firstElement [self]
  ((java_super Vector "firstElement" 0) self))
(java_overload ABVector "firstElement" 0 nil "")
(fn ABVector.lastElement [self]
  ((java_super Vector "lastElement" 0) self))
(java_overload ABVector "lastElement" 0 nil "")
(fn ABVector.setElementAt [self obj index]
  ((java_super Vector "setElementAt" 2) self obj index)
  (values))
(do
  (java_overload ABVector "setElementAt" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "E"))) (= (type java_a2) "number"))) "ClassOrInterfaceType:E,INT:"))
(fn ABVector.removeElementAt [self index]
  ((java_super Vector "removeElementAt" 1) self index)
  (values))
(do
  (java_overload ABVector "removeElementAt" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn ABVector.addElement [self obj]
  ((java_super Vector "addElement" 1) self obj)
  (values))
(do
  (java_overload ABVector "addElement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "E")))) "ClassOrInterfaceType:E"))
(fn ABVector.insertElementAt [self obj index]
  ((java_super Vector "insertElementAt" 2) self obj index)
  (values))
(do
  (java_overload ABVector "insertElementAt" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "E"))) (= (type java_a2) "number"))) "ClassOrInterfaceType:E,INT:"))
(fn ABVector.removeElement [self obj]
  ((java_super Vector "removeElement" 1) self obj))
(java_overload ABVector "removeElement" 1 nil "ClassOrInterfaceType:Any")
(fn ABVector.removeAllElements [self]
  ((java_super Vector "removeAllElements" 0) self)
  (values))
(java_overload ABVector "removeAllElements" 0 nil "")
(fn ABVector.clone [self]
  ((java_super Vector "clone" 0) self))
(java_overload ABVector "clone" 0 nil "")
(fn ABVector.toArray [self]
  ((java_super Vector "toArray" 0) self))
(java_overload ABVector "toArray" 0 nil "")
(tset ABVector "set" (fn [self index element]
  ((java_super Vector "set" 2) self index element)))
(do
  (java_overload ABVector "set" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (or (= java_a2 nil) (java_is java_a2 "E")))) "INT:,ClassOrInterfaceType:E"))
(fn ABVector.add_j1 [self element]
  ((java_super Vector "add" 1) self element))
(fn ABVector.remove_j1_1 [self obj]
  ((java_super Vector "remove" 1) self obj))
(fn ABVector.add_j2 [self index element]
  ((java_super Vector "add" 2) self index element)
  (values))
(fn ABVector.add [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:add_j1 ...))
    (do
      (if (= count 2)
        (do
          (self:add_j2 ...))
        (do
          (var parent (. (getmetatable ABVector) "__index"))
          (if parent.add
            (do
              (parent.add self ...))
            (do
              (error (.. "No method add takes " (.. count " arguments")))
              (values))))))))
(set ABVector.add__jdispatcher ABVector.add)
(fn ABVector.remove_j1_2 [self index]
  ((java_super Vector "remove" 1) self index))
(fn ABVector.remove [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:remove_j1 ...))
    (do
      (var parent (. (getmetatable ABVector) "__index"))
      (if parent.remove
        (do
          (parent.remove self ...))
        (do
          (error (.. "No method remove takes " (.. count " arguments")))
          (values))))))
(set ABVector.remove__jdispatcher ABVector.remove)
(fn ABVector.remove_j1 [self ...]
  (var java_a1 ...)
  (if (and true (= (math.type java_a1) "integer"))
    (do
      (ABVector.remove_j1_2 self ...))
    (do
      (ABVector.remove_j1_1 self ...))))
(fn ABVector.clear [self]
  ((java_super Vector "clear" 0) self)
  (values))
(java_overload ABVector "clear" 0 nil "")
(fn ABVector.equals [self obj]
  ((java_super Vector "equals" 1) self obj))
(java_overload ABVector "equals" 1 nil "ClassOrInterfaceType:Any")
(do
  (set ABVector.__eq (fn [self other]
      (self:equals other))))
(fn ABVector.hashCode [self]
  ((java_super Vector "hashCode" 0) self))
(java_overload ABVector "hashCode" 0 nil "")
(fn ABVector.toString [self]
  (tostring Vector))
(java_overload ABVector "toString" 0 nil "")
(do
  (set ABVector.__tostring (fn [self]
      (self:toString))))
(fn ABVector.removeRange [self fromIndex toIndex]
  ((java_super Vector "removeRange" 2) self fromIndex toIndex)
  (values))
(do
  (java_overload ABVector "removeRange" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
ABVector

