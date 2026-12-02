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
;; package org.allbinary.logic.java.proxy
(var InterfaceCastProxy {})
(tset package.loaded "org.allbinary.logic.java.proxy.InterfaceCastProxy" InterfaceCastProxy)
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
(var Proxy (java_lazy "java.lang.reflect.Proxy"))
(var InvocationHandler (java_lazy "java.lang.reflect.InvocationHandler"))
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
(set InterfaceCastProxy.__index InterfaceCastProxy)
(set InterfaceCastProxy.className "InterfaceCastProxy")
(set InterfaceCastProxy.javaClassName "org.allbinary.logic.java.proxy.InterfaceCastProxy")
(set InterfaceCastProxy.java_implements " InvocationHandler ")
(do
  (set InterfaceCastProxy.java_interfaces (fn []
      [InvocationHandler])))
(fn InterfaceCastProxy._init_fields [self]
  (if (= self.anyType nil)
    (do
      (set self.anyType nil))))
(fn InterfaceCastProxy._jinit [self anyType]
  (InterfaceCastProxy._init_fields self)
  (set self.anyType anyType)
  self)
(fn InterfaceCastProxy.new [...]
  (var self (setmetatable {} InterfaceCastProxy))
  (InterfaceCastProxy._jinit self ...)
  self)
(fn InterfaceCastProxy.newInstance [anyType]
  (Proxy.newProxyInstance ((. (require "java.lang.ClassLoader") "getSystemClassLoader")) (: (getmetatable anyType) "getInterfaces") (InterfaceCastProxy.new anyType)))
(fn InterfaceCastProxy.invoke [self proxyObject proxyMethod proxyArgs]
  (var methodName (proxyMethod:getName))
  (var realMethod (: (getmetatable self.anyType) "getMethod" methodName (proxyMethod:getParameterTypes)))
  (if (not (pick-values 1 (realMethod:isAccessible)))
    (do
      (realMethod:setAccessible true)))
  (proxyMethod:invoke self.anyType proxyArgs))
InterfaceCastProxy

