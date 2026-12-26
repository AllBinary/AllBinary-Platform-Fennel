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
(var DomSearchHelper {})
(tset package.loaded "org.allbinary.data.tree.dom.DomSearchHelper" DomSearchHelper)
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
  (var jf_ret_22 false)
  (var jf_val_22 nil)
  (var numberOfNodes (nodeList:getLength))
  (for [index 0 (- numberOfNodes 1) &until jf_ret_22]
    (var node (nodeList:item index))
    (if (rawequal (or (or (and (< (node:getNodeName) nodeName) (- 1)) (and (> (node:getNodeName) nodeName) 1)) 0) 0)
      (do
        (set jf_ret_22 true) (set jf_val_22 node))))
  (if jf_ret_22 jf_val_22
    (do
    nil)))
(fn DomSearchHelper.getNode [nodeName nodeList]
  (var node (DomSearchHelper.getNodeNoThrow nodeName nodeList))
  (if (not (rawequal node nil))
    (do
      node)
    (do
      (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") nodeName) " Node Not Found in search")) 0)
      (values))))
(fn DomSearchHelper.getChildNodeList [nodeName nodeList]
  (var node (DomSearchHelper.getNode nodeName nodeList))
  (node:getChildNodes))
(fn DomSearchHelper.getAllNodes [nodeName nodeList]
  (var vector (DomSearchHelper.getAllNodesNoThrow nodeName nodeList))
  (if (rawequal vector nil)
    (do
      (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") nodeName) " Node Not Found in search")) 0)
      (values))
    (do
      vector)))
(fn DomSearchHelper.getAllNodesNoThrow [nodeName nodeList]
  (var nodeVector (BasicArrayListD.new))
  (var numberOfNodes (nodeList:getLength))
  (for [index 0 (- numberOfNodes 1)]
    (var node (nodeList:item index))
    (if (rawequal (or (or (and (< (node:getNodeName) nodeName) (- 1)) (and (> (node:getNodeName) nodeName) 1)) 0) 0)
      (do
        (nodeVector:add node))))
  nodeVector)
DomSearchHelper

