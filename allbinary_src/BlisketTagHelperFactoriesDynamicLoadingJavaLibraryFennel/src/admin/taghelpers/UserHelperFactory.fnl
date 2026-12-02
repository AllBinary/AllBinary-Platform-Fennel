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
;; package admin.taghelpers
(var UserHelperFactory {})
(tset package.loaded "admin.taghelpers.UserHelperFactory" UserHelperFactory)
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
(var LicensingException (java_lazy "org.allbinary.logic.system.security.licensing.LicensingException"))
(var TagHelperFactoryInterface (require "admin.taghelpers.TagHelperFactoryInterface"))
(var HelperFactory (java_lazy "admin.taghelpers.HelperFactory"))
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
(set UserHelperFactory.__index UserHelperFactory)
(set UserHelperFactory.className "UserHelperFactory")
(set UserHelperFactory.javaClassName "admin.taghelpers.UserHelperFactory")
(set UserHelperFactory.java_implements " TagHelperFactoryInterface ")
(do
  (set UserHelperFactory.java_interfaces (fn []
      [TagHelperFactoryInterface])))
(fn UserHelperFactory._jinit [self]
  self)
(fn UserHelperFactory.new [...]
  (var self (setmetatable {} UserHelperFactory))
  (UserHelperFactory._jinit self ...)
  self)
(fn UserHelperFactory.getInstance [self hashMap pageContext]
  (HelperFactory.getInstance UserHelperFactory.FACTORYNAME UserHelperFactory.CLASSNAME hashMap pageContext))
(set UserHelperFactory.CLASSNAME "admin.taghelpers.UserHelper")
(set UserHelperFactory.FACTORYNAME "UserHelperFactory")
UserHelperFactory

