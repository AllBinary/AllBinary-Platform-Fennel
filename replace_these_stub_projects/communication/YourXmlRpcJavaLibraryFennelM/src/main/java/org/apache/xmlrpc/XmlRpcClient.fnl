;; Generated Code Do Not Modify
;; package org.apache.xmlrpc
(var XmlRpcClient {})
(tset package.loaded "org.apache.xmlrpc.XmlRpcClient" XmlRpcClient)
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
(var IOException (java_lazy "java.io.IOException"))
(var MalformedURLException (java_lazy "java.net.MalformedURLException"))
(var URL (java_lazy "java.net.URL"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var CryptInterface (java_lazy "org.allbinary.init.crypt.jcehelper.CryptInterface"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var XmlRpcHandler (require "org.apache.xmlrpc.XmlRpcHandler"))
(var XmlRpcException (java_lazy "org.apache.xmlrpc.XmlRpcException"))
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
(set XmlRpcClient.__index XmlRpcClient)
(set XmlRpcClient.className "XmlRpcClient")
(set XmlRpcClient.javaClassName "org.apache.xmlrpc.XmlRpcClient")
(set XmlRpcClient.java_implements " XmlRpcHandler ")
(do
  (set XmlRpcClient.java_interfaces (fn []
      [XmlRpcHandler])))
(fn XmlRpcClient._init_fields [self]
  (if (= self.url nil)
    (do
      (set self.url nil))))
(fn XmlRpcClient._jinit [self url]
  (XmlRpcClient._init_fields self)
  (set self.url (URL.new url))
  self)
(fn XmlRpcClient.new [...]
  (var self (setmetatable {} XmlRpcClient))
  (XmlRpcClient._jinit self ...)
  self)
(fn XmlRpcClient.getURL [self]
  self.url)
(fn XmlRpcClient.setBasicAuthentication [self user password] nil)
(fn XmlRpcClient.execute [self method params]
  (. (NullUtil.getInstance) "NULL_OBJECT"))
(fn XmlRpcClient.executeWithCrypt [self method params cryptInterface]
  (. (NullUtil.getInstance) "NULL_OBJECT"))
XmlRpcClient

