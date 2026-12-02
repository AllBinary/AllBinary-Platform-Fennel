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
;; package taghelpers
(var ValidatedViewHelperFactory {})
(tset package.loaded "taghelpers.ValidatedViewHelperFactory" ValidatedViewHelperFactory)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var HelperFactory (java_lazy "admin.taghelpers.HelperFactory"))
(var LicensingException (java_lazy "org.allbinary.logic.system.security.licensing.LicensingException"))
(var TagHelperFactoryInterface (java_lazy "admin.taghelpers.TagHelperFactoryInterface"))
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
(set ValidatedViewHelperFactory.__index ValidatedViewHelperFactory)
(set ValidatedViewHelperFactory.className "ValidatedViewHelperFactory")
(set ValidatedViewHelperFactory.javaClassName "taghelpers.ValidatedViewHelperFactory")
(set ValidatedViewHelperFactory.java_implements " TagHelperFactoryInterface ")
(do
  (set ValidatedViewHelperFactory.java_interfaces (fn []
      [TagHelperFactoryInterface])))
(fn ValidatedViewHelperFactory._jinit [self]
  self)
(fn ValidatedViewHelperFactory.new [...]
  (var self (setmetatable {} ValidatedViewHelperFactory))
  (ValidatedViewHelperFactory._jinit self ...)
  self)
(fn ValidatedViewHelperFactory.getInstance [self hashMap pageContext]
  (HelperFactory.getInstance ValidatedViewHelperFactory.FACTORYNAME ValidatedViewHelperFactory.CLASSNAME hashMap pageContext))
(set ValidatedViewHelperFactory.CLASSNAME "taghelpers.ValidationViewHelper")
(set ValidatedViewHelperFactory.FACTORYNAME "taghelpers.ValidationViewHelperFactory")
ValidatedViewHelperFactory

