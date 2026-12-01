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
(var DomSearchHelper {})
(tset package.loaded "org.allbinary.data.tree.dom.DomSearchHelper" DomSearchHelper)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set DomSearchHelper.__index DomSearchHelper)
(set DomSearchHelper.className "DomSearchHelper")
(set DomSearchHelper.javaClassName "org.allbinary.data.tree.dom.DomSearchHelper")
(fn DomSearchHelper._jinit [self]
  self)
(fn DomSearchHelper.new [...]
  (var self (setmetatable {} DomSearchHelper))
  (DomSearchHelper._jinit self ...)
  self)
(fn DomSearchHelper.getNodeNoThrow [nodeName nodeList]
  (var jf_ret_15 false)
  (var jf_val_15 nil)
  (var numberOfNodes (nodeList:getLength))
  (for [index 0 (- numberOfNodes 1) &until jf_ret_15]
    (var node (nodeList:item index))
    (if (rawequal (: (node:getNodeName) "compareTo" nodeName) 0)
      (do
        (set jf_ret_15 true) (set jf_val_15 node))))
  (if jf_ret_15 jf_val_15
    (do
    nil)))
(fn DomSearchHelper.getNode [nodeName nodeList]
  (var node (DomSearchHelper.getNodeNoThrow nodeName nodeList))
  (if (not (rawequal node nil))
    (do
      node)
    (do
      (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") nodeName) ((. (require "allbinary_java") "to_string") " Node Not Found in search"))) 0)
      (values))))
(fn DomSearchHelper.getChildNodeList [nodeName nodeList]
  (var node (DomSearchHelper.getNode nodeName nodeList))
  (node:getChildNodes))
(fn DomSearchHelper.getAllNodes [nodeName nodeList]
  (var vector (DomSearchHelper.getAllNodesNoThrow nodeName nodeList))
  (if (rawequal vector nil)
    (do
      (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") nodeName) ((. (require "allbinary_java") "to_string") " Node Not Found in search"))) 0)
      (values))
    (do
      vector)))
(fn DomSearchHelper.getAllNodesNoThrow [nodeName nodeList]
  (var nodeVector (BasicArrayListD.new))
  (var numberOfNodes (nodeList:getLength))
  (for [index 0 (- numberOfNodes 1)]
    (var node (nodeList:item index))
    (if (rawequal (: (node:getNodeName) "compareTo" nodeName) 0)
      (do
        (nodeVector:add node))))
  nodeVector)
DomSearchHelper

