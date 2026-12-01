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
;; package org.allbinary.osgi.service
(var OSGIServiceUtil {})
(tset package.loaded "org.allbinary.osgi.service.OSGIServiceUtil" OSGIServiceUtil)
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
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var BundleContext (java_lazy "org.osgi.framework.BundleContext"))
(var ServiceReference (java_lazy "org.osgi.framework.ServiceReference"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var OSGIServiceInterface (java_lazy "org.allbinary.osgi.OSGIServiceInterface"))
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
(set OSGIServiceUtil.__index OSGIServiceUtil)
(set OSGIServiceUtil.className "OSGIServiceUtil")
(set OSGIServiceUtil.javaClassName "org.allbinary.osgi.service.OSGIServiceUtil")
(fn OSGIServiceUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn OSGIServiceUtil.getInstance []
  OSGIServiceUtil.instance_f)
(fn OSGIServiceUtil._jinit [self]
  (OSGIServiceUtil._init_fields self)
  self)
(fn OSGIServiceUtil.new [...]
  (var self (setmetatable {} OSGIServiceUtil))
  (OSGIServiceUtil._jinit self ...)
  self)
(fn OSGIServiceUtil.getServicesObjectVector [self bundleContext serviceReferences]
  (var vector (BasicArrayListD.new))
  (if (not (rawequal serviceReferences nil))
    (do
      (var size (or serviceReferences.n (length serviceReferences)))
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Service References: ") ((. (require "allbinary_java") "to_string") size)) self "getServicesObjectVector")
      (for [index 0 (- size 1)]
        (var serviceReference (. serviceReferences (+ index 1)))
        (if (not (rawequal serviceReference nil))
          (do
            (var osgiServiceInterface (bundleContext:getService serviceReference))
            (if (rawequal osgiServiceInterface nil)
              (do
                (error ((. (require "java.lang.Exception") "new") "No Service For Reference") 0)))
            (vector:add osgiServiceInterface))))))
  vector)
(set OSGIServiceUtil.instance_f (OSGIServiceUtil.new))
OSGIServiceUtil

