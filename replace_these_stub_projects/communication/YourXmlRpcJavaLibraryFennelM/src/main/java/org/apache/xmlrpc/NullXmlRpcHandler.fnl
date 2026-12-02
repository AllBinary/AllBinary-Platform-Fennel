;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
;; package org.apache.xmlrpc
(var NullXmlRpcHandler {})
(tset package.loaded "org.apache.xmlrpc.NullXmlRpcHandler" NullXmlRpcHandler)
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
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var XmlRpcHandler (require "org.apache.xmlrpc.XmlRpcHandler"))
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
(set NullXmlRpcHandler.__index NullXmlRpcHandler)
(set NullXmlRpcHandler.className "NullXmlRpcHandler")
(set NullXmlRpcHandler.javaClassName "org.apache.xmlrpc.NullXmlRpcHandler")
(set NullXmlRpcHandler.java_implements " XmlRpcHandler ")
(do
  (set NullXmlRpcHandler.java_interfaces (fn []
      [XmlRpcHandler])))
(fn NullXmlRpcHandler._jinit [self]
  self)
(fn NullXmlRpcHandler.new []
  (NullXmlRpcHandler._jinit (setmetatable {} NullXmlRpcHandler)))
(fn NullXmlRpcHandler.execute [self method params]
  (. (NullUtil.getInstance) "NULL_OBJECT"))
(set NullXmlRpcHandler.NULL_XML_RPC_HANDLER (NullXmlRpcHandler.new))
NullXmlRpcHandler

