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
;; package admin.tags
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var StoreFrontsTag {})
(tset package.loaded "admin.tags.StoreFrontsTag" StoreFrontsTag)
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
(var JspTagException (java_lazy "javax.servlet.jsp.JspTagException"))
(var TagSupport (java_lazy "javax.servlet.jsp.tagext.TagSupport"))
(var StoreFrontsHelperFactory (java_lazy "admin.taghelpers.StoreFrontsHelperFactory"))
(var StoreFrontsRequestHelperFactory (java_lazy "admin.taghelpers.StoreFrontsRequestHelperFactory"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var AbResponseHandler (java_lazy "org.allbinary.logic.communication.http.request.AbResponseHandler"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var LicensingException (java_lazy "org.allbinary.logic.system.security.licensing.LicensingException"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var TableTag (require "admin.tags.TableTag"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
(fn java_super [class name count]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
    (do
    (. class name))))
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
(set StoreFrontsTag.__index StoreFrontsTag)
(set StoreFrontsTag.className "StoreFrontsTag")
(set StoreFrontsTag.javaClassName "admin.tags.StoreFrontsTag")
(setmetatable StoreFrontsTag {"__index" TableTag})
(fn StoreFrontsTag._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn StoreFrontsTag._jinit [self]
  (java_super_init TableTag self)
  (StoreFrontsTag._init_fields self)
  (self:setTagHelperFactory (StoreFrontsHelperFactory.new))
  (self:setTagRequestHelperFactory (StoreFrontsRequestHelperFactory.new))
  self)
(fn StoreFrontsTag.new [...]
  (var self (setmetatable {} StoreFrontsTag))
  (StoreFrontsTag._jinit self ...)
  self)
(fn StoreFrontsTag.generateSelect [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (: (self:getTagHelperFactoryInterface) "getInstance" (self:getPropertiesHashMap) self.pageContext))
      (var method (: (getmetatable anyType) "getMethod" "generateSelect" nil))
      (var result (method:invoke anyType nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(java_overload StoreFrontsTag "generateSelect" 0)
(fn StoreFrontsTag.install [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (: (self:getTagRequestHelperFactoryInterface) "getInstance" (self:getPropertiesHashMap) self.pageContext))
      (var method (: (getmetatable anyType) "getMethod" "install" nil))
      (var result (method:invoke anyType nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(java_overload StoreFrontsTag "install" 0)
(fn StoreFrontsTag.sendStoreCreatedEmails [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (: (self:getTagRequestHelperFactoryInterface) "getInstance" (self:getPropertiesHashMap) self.pageContext))
      (var method (: (getmetatable anyType) "getMethod" "sendStoreCreatedEmails" nil))
      (var result (method:invoke anyType nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(java_overload StoreFrontsTag "sendStoreCreatedEmails" 0)
(fn StoreFrontsTag.doStartTag [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_31 false)
      (var jf_pack_31 nil)
      (if (self:isEnabled)
        (do
          (if (not (rawequal (self:getCommand) nil))
            (do
              (var storeFrontData (StoreFrontData.getInstance))
              (if (rawequal (: (self:getCommand) "compareTo" storeFrontData.SELECT) 0)
                (do
                  (: (self.pageContext:getOut) "print" (self:generateSelect))) (rawequal (: (self:getCommand) "compareTo" storeFrontData.INSTALL) 0)
                (do
                  (: (self:getPropertiesHashMap) "put" "current" (self:getCurrent))
                  (: (self:getPropertiesHashMap) "put" "total" (self:getTotal))
                  (if (rawequal ((. (require "allbinary_java") "number_value") (self:getCurrent) "intValue") ((. (require "allbinary_java") "number_value") (self:getTotal) "intValue"))
                    (do
                      (do
                        (set jf_ret_31 true) (set jf_pack_31 (table.pack "__jreturn" TagSupport.EVAL_BODY_INCLUDE)))))
                  (when (not jf_ret_31)
                    (self:install))) (rawequal (: (self:getCommand) "compareTo" storeFrontData.INSTALL_COMPLETE) 0)
                (do
                  (self:sendStoreCreatedEmails))
                (do
                  (do
                    (set jf_ret_31 true) (set jf_pack_31 (table.pack "__jreturn" ((java_super TableTag "doStartTag" 0) self))))))))))
      (if jf_ret_31 (if jf_pack_31 (table.unpack jf_pack_31 1 jf_pack_31.n))
        (do
        (do
          (values "__jreturn" self.SKIP_BODY)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (AbResponseHandler.sendJspTagLicensingRedirect self.pageContext e)
      self.SKIP_BODY)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload StoreFrontsTag "doStartTag" 0)
StoreFrontsTag

