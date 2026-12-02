;; Generated Code Do Not Modify
;; package org.osgi.framework
(var ServiceReference {})
(tset package.loaded "org.osgi.framework.ServiceReference" ServiceReference)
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
(var Comparable {})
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
(set ServiceReference.__index ServiceReference)
(set ServiceReference.className "ServiceReference")
(set ServiceReference.javaClassName "org.osgi.framework.ServiceReference")
(setmetatable ServiceReference {"__index" Comparable})
(do
  (set ServiceReference.java_interfaces (fn []
      [Comparable])))
(fn ServiceReference.getProperty [self key]
  (error "abstract method getProperty")
  (values))
(fn ServiceReference.getPropertyKeys [self]
  (error "abstract method getPropertyKeys")
  (values))
ServiceReference

