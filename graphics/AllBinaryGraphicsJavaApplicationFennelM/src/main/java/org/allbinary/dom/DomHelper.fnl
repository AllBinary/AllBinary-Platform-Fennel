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
;; package org.allbinary.dom
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var DomHelper {})
(tset package.loaded "org.allbinary.dom.DomHelper" DomHelper)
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
(var ByteArrayOutputStream (java_lazy "java.io.ByteArrayOutputStream"))
(var File (java_lazy "java.io.File"))
(var DocumentBuilder (java_lazy "javax.xml.parsers.DocumentBuilder"))
(var DocumentBuilderFactory (java_lazy "javax.xml.parsers.DocumentBuilderFactory"))
(var Transformer (java_lazy "javax.xml.transform.Transformer"))
(var TransformerFactory (java_lazy "javax.xml.transform.TransformerFactory"))
(var DOMSource (java_lazy "javax.xml.transform.dom.DOMSource"))
(var StreamResult (java_lazy "javax.xml.transform.stream.StreamResult"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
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
  (if jf_ret_13 jf_val_13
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
(set DomHelper.__index DomHelper)
(set DomHelper.className "DomHelper")
(set DomHelper.javaClassName "org.allbinary.dom.DomHelper")
(fn DomHelper._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn DomHelper.getInstance []
  DomHelper.instance_f)
(fn DomHelper._jinit [self]
  (DomHelper._init_fields self)
  self)
(fn DomHelper.new [...]
  (var self (setmetatable {} DomHelper))
  (DomHelper._jinit self ...)
  self)
(fn DomHelper.createDocument_j0 [self]
  (var jf_ret_30 false)
  (var jf_val_30 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var factory (DocumentBuilderFactory.newInstance))
      (var builder (factory:newDocumentBuilder))
      (var document (builder:newDocument))
      (do
        (values "__jreturn" document)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (set jf_ret_30 true) (set jf_val_30 nil)))))
  (if jf_ret_30 jf_val_30
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn DomHelper.createDocument_j1 [self xmlFile]
  (var (try_ok try_error try_value) (pcall (fn []
      (var factory (DocumentBuilderFactory.newInstance))
      (var builder (factory:newDocumentBuilder))
      (var document (builder:parse xmlFile))
      (do
        (values "__jreturn" document)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn DomHelper.createDocument [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (self:createDocument_j0 ...))
    (do
      (if (= count 1)
        (do
          (self:createDocument_j1 ...))
        (do
          (error (.. "No method createDocument takes " (.. count " arguments")))
          (values))))))
(set DomHelper.createDocument__jdispatcher DomHelper.createDocument)
(fn DomHelper.toString [self document]
  (var (try_ok try_error try_value) (pcall (fn []
      (var domSource (DOMSource.new document))
      (var byteArrayOutputStream ((. (require "java.io.ByteArrayOutputStream") "new")))
      (var streamResult (StreamResult.new byteArrayOutputStream))
      (var copyTransformerFactory (TransformerFactory.newInstance))
      (var copyTransformer (copyTransformerFactory:newTransformer))
      (copyTransformer:transform domSource streamResult)
      (do
        (values "__jreturn" ((. (require "allbinary_java") "to_string") byteArrayOutputStream))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn DomHelper.save [self file document]
  (var (try_ok try_error try_value) (pcall (fn []
      (var copyTransformerFactory (TransformerFactory.newInstance))
      (var copyTransformer (copyTransformerFactory:newTransformer))
      (var domSource (DOMSource.new document))
      (file:createNewFile)
      (var streamResult (StreamResult.new file))
      (copyTransformer:transform domSource streamResult)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn DomHelper.getChildNodeList [self nodeName nodeList]
  (var jf_ret_39 false)
  (var jf_pack_39 nil)
  (var numberOfNodes (nodeList:getLength))
  (for [index 0 (- numberOfNodes 1) &until jf_ret_39]
    (var node (nodeList:item index))
    (if (rawequal (or (or (and (< (node:getNodeName) nodeName) (- 1)) (and (> (node:getNodeName) nodeName) 1)) 0) 0)
      (do
        (set jf_ret_39 true) (set jf_pack_39 (table.pack (node:getChildNodes))))))
  (if jf_ret_39 (if jf_pack_39 (table.unpack jf_pack_39 1 jf_pack_39.n))
    (do
    (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") nodeName) " Node Not Found")) 0)
    (values))))
(fn DomHelper.getChildrenWithoutTextNodes [self nodeName nodeList]
  (var list_jf (BasicArrayListD.new))
  (var childNodeList (self:getChildNodeList nodeName nodeList))
  (var numberOfChildren (childNodeList:getLength))
  (for [index 0 (- numberOfChildren 1)]
    (var node (childNodeList:item index))
    (if (not (rawequal (node:getNodeType) Node.TEXT_NODE))
      (do
        (list_jf:add node))))
  list_jf)
(fn DomHelper.getWithoutTextNodes [self nodeList]
  (var list_jf (BasicArrayListD.new))
  (var numberOfChildren (nodeList:getLength))
  (for [index 0 (- numberOfChildren 1)]
    (var node (nodeList:item index))
    (if (not (rawequal (node:getNodeType) Node.TEXT_NODE))
      (do
        (list_jf:add node))))
  list_jf)
(fn DomHelper.searchNodeList_j2_1 [self nodeName nodeList]
  (var jf_ret_45 false)
  (var jf_val_45 nil)
  (var numberOfNodes (nodeList:getLength))
  (for [index 0 (- numberOfNodes 1) &until jf_ret_45]
    (var node (nodeList:item index))
    (self.logUtil:putF (.. "NodeName: " ((. (require "allbinary_java") "to_string") (node:getNodeName))) self "searchNodeList")
    (if (rawequal (or (or (and (< (node:getNodeName) nodeName) (- 1)) (and (> (node:getNodeName) nodeName) 1)) 0) 0)
      (do
        (set jf_ret_45 true) (set jf_val_45 node))))
  (if jf_ret_45 jf_val_45
    (do
    (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") nodeName) " Node Not Found in search")) 0)
    (values))))
(fn DomHelper.searchNodeList_j2_2 [self nodeName nodeList]
  (var jf_ret_47 false)
  (var jf_val_47 nil)
  (var numberOfNodes (nodeList:size))
  (for [index 0 (- numberOfNodes 1) &until jf_ret_47]
    (var node (nodeList:get index))
    (self.logUtil:putF (.. "NodeName: " ((. (require "allbinary_java") "to_string") (node:getNodeName))) self "searchNodeList")
    (if (rawequal (or (or (and (< (node:getNodeName) nodeName) (- 1)) (and (> (node:getNodeName) nodeName) 1)) 0) 0)
      (do
        (set jf_ret_47 true) (set jf_val_47 node))))
  (if jf_ret_47 jf_val_47
    (do
    (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") nodeName) " Node Not Found in search")) 0)
    (values))))
(fn DomHelper.searchNodeList [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:searchNodeList_j2 ...))
    (do
      (error (.. "No method searchNodeList takes " (.. count " arguments")))
      (values))))
(set DomHelper.searchNodeList__jdispatcher DomHelper.searchNodeList)
(fn DomHelper.searchNodeList_j2 [self ...]
  (var (java_a1 java_a2) ...)
  (if (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (java_is java_a2 "NodeList")))
    (do
      (DomHelper.searchNodeList_j2_1 self ...))
    (do
      (DomHelper.searchNodeList_j2_2 self ...))))
(set DomHelper.instance_f (DomHelper.new))
DomHelper

