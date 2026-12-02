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
(var OrderHistoryRequestHelperFactory {})
(tset package.loaded "admin.taghelpers.OrderHistoryRequestHelperFactory" OrderHistoryRequestHelperFactory)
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
(set OrderHistoryRequestHelperFactory.__index OrderHistoryRequestHelperFactory)
(set OrderHistoryRequestHelperFactory.className "OrderHistoryRequestHelperFactory")
(set OrderHistoryRequestHelperFactory.javaClassName "admin.taghelpers.OrderHistoryRequestHelperFactory")
(set OrderHistoryRequestHelperFactory.java_implements " TagHelperFactoryInterface ")
(do
  (set OrderHistoryRequestHelperFactory.java_interfaces (fn []
      [TagHelperFactoryInterface])))
(fn OrderHistoryRequestHelperFactory._jinit [self]
  self)
(fn OrderHistoryRequestHelperFactory.new [...]
  (var self (setmetatable {} OrderHistoryRequestHelperFactory))
  (OrderHistoryRequestHelperFactory._jinit self ...)
  self)
(fn OrderHistoryRequestHelperFactory.getInstance [self hashMap pageContext]
  (HelperFactory.getInstance OrderHistoryRequestHelperFactory.FACTORYNAME OrderHistoryRequestHelperFactory.CLASSNAME hashMap pageContext))
(set OrderHistoryRequestHelperFactory.CLASSNAME "admin.taghelpers.OrderHistoryRequestHelper")
(set OrderHistoryRequestHelperFactory.FACTORYNAME "OrderHistoryRequestHelperFactory")
OrderHistoryRequestHelperFactory

