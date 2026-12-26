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
;; package org.allbinary.data.tree.dom
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ModDomHelper {})
(tset package.loaded "org.allbinary.data.tree.dom.ModDomHelper" ModDomHelper)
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
(var Set (java_lazy "java.util.Set"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var ClassUtil (java_lazy "org.allbinary.logic.java.anyType.clazz.ClassUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var DomData (java_lazy "org.allbinary.data.tree.dom.DomData"))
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
(fn java_instanceof_interface [interface wanted depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (= interface wanted)
    (do
      true)
    (do
      (if (or (not= (type interface) "table") (> depth 32))
        (do
          false)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_instanceof_interface each_jf wanted (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            false)))))))
(fn java_instanceof [object class]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (set class (java_real class))
  (var metatable (getmetatable object))
  (while (and (not jf_ret_13) metatable)
    (if (= metatable class)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var interfaces (rawget metatable "java_interfaces"))
      (if (not= interfaces nil)
        (do
          (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
            (if (java_instanceof_interface each_jf class 0)
              (do
                (set jf_ret_13 true) (set jf_val_13 true))))))
      (when (not jf_ret_13)
        (var parent (getmetatable metatable))
        (set metatable (and parent (java_real parent.__index))))))
  (if jf_ret_13 jf_val_13
    (do
    false)))
(fn java_is_interface [interface name depth]
  (var jf_ret_16 false)
  (var jf_val_16 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_16]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_16 true) (set jf_val_16 true))))))
          (if jf_ret_16 jf_val_16
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_18 false)
  (var jf_val_18 nil)
  (var class class)
  (while (and (not jf_ret_18) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_18 true) (set jf_val_18 true)))
    (when (not jf_ret_18)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_18 true) (set jf_val_18 true)))
      (when (not jf_ret_18)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_18]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_18 true) (set jf_val_18 true))))))
        (when (not jf_ret_18)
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
  (if jf_ret_18 jf_val_18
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
(set ModDomHelper.__index ModDomHelper)
(set ModDomHelper.className "ModDomHelper")
(set ModDomHelper.javaClassName "org.allbinary.data.tree.dom.ModDomHelper")
(fn ModDomHelper._jinit [self]
  self)
(fn ModDomHelper.new [...]
  (var self (setmetatable {} ModDomHelper))
  (ModDomHelper._jinit self ...)
  self)
(fn ModDomHelper.createTextNode [document name text]
  (var newValueNode (document:createElement name))
  (var newValueTextNode (document:createTextNode text))
  (newValueNode:appendChild newValueTextNode)
  newValueNode)
(fn ModDomHelper.createValueNode [document text]
  (ModDomHelper.createTextNode document DomData.VALUE text))
(fn ModDomHelper.createNameNode [document text]
  (ModDomHelper.createTextNode document DomData.NAME text))
(fn ModDomHelper.createIndexNode [document index]
  (ModDomHelper.createTextNode document DomData.INDEX ((. (require "allbinary_java") "to_string") index)))
(fn ModDomHelper.createNameValueNodes_j4_1 [document elementName nameText valueText]
  (var newNode (document:createElement elementName))
  (newNode:appendChild (ModDomHelper.createNameNode document nameText))
  (newNode:appendChild (ModDomHelper.createValueNode document valueText))
  newNode)
(fn ModDomHelper.createNameValueNodes_j3_1 [document elementNameAndNameText valueText]
  (var newNode (ModDomHelper.createNameValueNodes document elementNameAndNameText elementNameAndNameText valueText))
  newNode)
(fn ModDomHelper.createNameValueIndexNodes_j4_1 [document elementNameAndNameText index valueText]
  (var newNode (ModDomHelper.createNameValueNodes document elementNameAndNameText valueText))
  (newNode:appendChild (ModDomHelper.createIndexNode document index))
  newNode)
(fn ModDomHelper.createNameValueNodes_j3_2 [document rootNode hashMap]
  (var node (document:createElement rootNode))
  (ModDomHelper.createNameValueNodes document node hashMap))
(fn ModDomHelper.createNameValueNodes_j3_3 [document node hashMap]
  (var stringUtil (StringUtil.getInstance))
  (var keySet (hashMap:keySet))
  (var keyArray (keySet:toArray))
  (var size (or keyArray.n (length keyArray)))
  (for [i 0 (- size 1)]
    (var objectKey (. keyArray (+ i 1)))
    (var name objectKey)
    (var anyType (hashMap:get objectKey))
    (if (rawequal anyType nil)
      (do
        (var value stringUtil.EMPTY_STRING)
        (node:appendChild (ModDomHelper.createNameValueNodes document name value))) (= (type anyType) "string")
      (do
        (var value (stringUtil:getNonNull anyType))
        (node:appendChild (ModDomHelper.createNameValueNodes document name value))) (java_instanceof anyType HashMap)
      (do
        (node:appendChild (ModDomHelper.createNameValueNodes document name hashMap)))
      (do
        (error ((. (require "java.lang.Exception") "new") (.. "HashMap value is the wrong instance and is: " ((. (require "allbinary_java") "to_string") (ClassUtil.viewAll anyType (. (CommonSeps.getInstance) "NEW_LINE"))))) 0))))
  node)
(fn ModDomHelper.createNameValueNodes_j4_2 [document rootNodeName duplicateNodeName valueVector]
  (var stringUtil (StringUtil.getInstance))
  (var node (document:createElement rootNodeName))
  (var size (valueVector:size))
  (for [i 0 (- size 1)]
    (var value (stringUtil:getNonNull (valueVector:get i)))
    (node:appendChild (ModDomHelper.createNameValueNodes document duplicateNodeName value)))
  node)
(fn ModDomHelper.createNameValueNodes [...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (ModDomHelper.createNameValueNodes_j4 ...))
    (do
      (if (= count 3)
        (do
          (ModDomHelper.createNameValueNodes_j3 ...))
        (do
          (error (.. "No method createNameValueNodes takes " (.. count " arguments")))
          (values))))))
(set ModDomHelper.createNameValueNodes__jdispatcher ModDomHelper.createNameValueNodes)
(fn ModDomHelper.createNameValueNodes_j4 [...]
  (var (java_a1 java_a2 java_a3 java_a4) ...)
  (if (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Document"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (or (= java_a3 nil) (= (type java_a3) "string"))) (or (= java_a4 nil) (= (type java_a4) "string")))
    (do
      (ModDomHelper.createNameValueNodes_j4_1 ...))
    (do
      (ModDomHelper.createNameValueNodes_j4_2 ...))))
(fn ModDomHelper.createNameValueNodes_j3 [...]
  (var (java_a1 java_a2 java_a3) ...)
  (if (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Document"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (or (= java_a3 nil) (= (type java_a3) "string")))
    (do
      (ModDomHelper.createNameValueNodes_j3_1 ...))
    (do
      (if (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Document"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (or (= java_a3 nil) (java_is java_a3 "HashMap")))
        (do
          (ModDomHelper.createNameValueNodes_j3_2 ...))
        (do
          (ModDomHelper.createNameValueNodes_j3_3 ...))))))
(fn ModDomHelper.createNameValueIndexNodes_j4_2 [document rootNodeName duplicateNodeName valueVector]
  (var stringUtil (StringUtil.getInstance))
  (var node (document:createElement rootNodeName))
  (var size (valueVector:size))
  (for [index 0 (- size 1)]
    (var value (stringUtil:getNonNull (valueVector:get index)))
    (node:appendChild (ModDomHelper.createNameValueIndexNodes document duplicateNodeName index value)))
  node)
(fn ModDomHelper.createNameValueIndexNodes [...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (ModDomHelper.createNameValueIndexNodes_j4 ...))
    (do
      (error (.. "No method createNameValueIndexNodes takes " (.. count " arguments")))
      (values))))
(set ModDomHelper.createNameValueIndexNodes__jdispatcher ModDomHelper.createNameValueIndexNodes)
(fn ModDomHelper.createNameValueIndexNodes_j4 [...]
  (var (java_a1 java_a2 java_a3 java_a4) ...)
  (if (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Document"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (= (math.type java_a3) "integer")) (or (= java_a4 nil) (= (type java_a4) "string")))
    (do
      (ModDomHelper.createNameValueIndexNodes_j4_1 ...))
    (do
      (ModDomHelper.createNameValueIndexNodes_j4_2 ...))))
(fn ModDomHelper.createNodeWithValueNodes_j3_1 [document rootNode hashMap]
  (var node (document:createElement rootNode))
  (ModDomHelper.createNodeWithValueNodes document node hashMap))
(fn ModDomHelper.createNodeWithValueNodes_j3_2 [document node hashMap]
  (var stringUtil (StringUtil.getInstance))
  (var keySet (hashMap:keySet))
  (var keyArray (keySet:toArray))
  (var size (or keyArray.n (length keyArray)))
  (for [i 0 (- size 1)]
    (var name (. keyArray (+ i 1)))
    (var anyType (hashMap:get name))
    (var value (stringUtil:getNonNull anyType))
    (node:appendChild (ModDomHelper.createTextNode document name value)))
  node)
(fn ModDomHelper.createNodeWithValueNodes [...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (ModDomHelper.createNodeWithValueNodes_j3 ...))
    (do
      (error (.. "No method createNodeWithValueNodes takes " (.. count " arguments")))
      (values))))
(set ModDomHelper.createNodeWithValueNodes__jdispatcher ModDomHelper.createNodeWithValueNodes)
(fn ModDomHelper.createNodeWithValueNodes_j3 [...]
  (var (java_a1 java_a2 java_a3) ...)
  (if (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Document"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (or (= java_a3 nil) (java_is java_a3 "HashMap")))
    (do
      (ModDomHelper.createNodeWithValueNodes_j3_1 ...))
    (do
      (ModDomHelper.createNodeWithValueNodes_j3_2 ...))))
ModDomHelper

