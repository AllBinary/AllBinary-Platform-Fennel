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
(var StoreTagWorkFlowHelperFactory {})
(tset package.loaded "taghelpers.StoreTagWorkFlowHelperFactory" StoreTagWorkFlowHelperFactory)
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
(set StoreTagWorkFlowHelperFactory.__index StoreTagWorkFlowHelperFactory)
(set StoreTagWorkFlowHelperFactory.className "StoreTagWorkFlowHelperFactory")
(set StoreTagWorkFlowHelperFactory.javaClassName "taghelpers.StoreTagWorkFlowHelperFactory")
(set StoreTagWorkFlowHelperFactory.java_implements " TagHelperFactoryInterface ")
(do
  (set StoreTagWorkFlowHelperFactory.java_interfaces (fn []
      [TagHelperFactoryInterface])))
(fn StoreTagWorkFlowHelperFactory._jinit [self]
  self)
(fn StoreTagWorkFlowHelperFactory.new [...]
  (var self (setmetatable {} StoreTagWorkFlowHelperFactory))
  (StoreTagWorkFlowHelperFactory._jinit self ...)
  self)
(fn StoreTagWorkFlowHelperFactory.getInstance [self propertiesHashMap pageContext]
  (HelperFactory.getInstance StoreTagWorkFlowHelperFactory.FACTORYNAME StoreTagWorkFlowHelperFactory.CLASSNAME propertiesHashMap pageContext))
(set StoreTagWorkFlowHelperFactory.CLASSNAME "taghelpers.StoreTagWorkFlowHelper")
(set StoreTagWorkFlowHelperFactory.FACTORYNAME "taghelpers.StoreTagWorkFlowHelperFactory")
StoreTagWorkFlowHelperFactory

