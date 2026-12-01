;; Generated Code Do Not Modify
;; package org.osgi.framework
(var BundleContext {})
(tset package.loaded "org.osgi.framework.BundleContext" BundleContext)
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
(var Dictionary (java_lazy "java.util.Dictionary"))
(var Bundle (java_lazy "org.osgi.framework.Bundle"))
(var BundleException (java_lazy "org.osgi.framework.BundleException"))
(var InvalidSyntaxException (java_lazy "org.osgi.framework.InvalidSyntaxException"))
(var ServiceReference (java_lazy "org.osgi.framework.ServiceReference"))
(var ServiceRegistration (java_lazy "org.osgi.framework.ServiceRegistration"))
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
(set BundleContext.__index BundleContext)
(set BundleContext.className "BundleContext")
(set BundleContext.javaClassName "org.osgi.framework.BundleContext")
(fn BundleContext.getBundles [self]
  (error "abstract method getBundles")
  (values))
(fn BundleContext.installBundle [self location]
  (error "abstract method installBundle")
  (values))
(fn BundleContext.registerService [self clazz service properties]
  (error "abstract method registerService")
  (values))
(fn BundleContext.getService [self reference]
  (error "abstract method getService")
  (values))
(fn BundleContext.getServiceReferences [self clazz filter]
  (error "abstract method getServiceReferences")
  (values))
(fn BundleContext.getServiceReference [self clazz]
  (error "abstract method getServiceReference")
  (values))
BundleContext

