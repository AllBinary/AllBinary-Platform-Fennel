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
(var BasketTag {})
(tset package.loaded "admin.tags.BasketTag" BasketTag)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var JspTagException (java_lazy "javax.servlet.jsp.JspTagException"))
(var BasketHelperFactory (java_lazy "admin.taghelpers.BasketHelperFactory"))
(var BasketRequestHelperFactory (java_lazy "admin.taghelpers.BasketRequestHelperFactory"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var BasketData (java_lazy "org.allbinary.business.user.commerce.inventory.basket.BasketData"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var AbResponseHandler (java_lazy "org.allbinary.logic.communication.http.request.AbResponseHandler"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var LicensingException (java_lazy "org.allbinary.logic.system.security.licensing.LicensingException"))
(var CustomTagSupport (require "tags.CustomTagSupport"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set BasketTag.__index BasketTag)
(set BasketTag.className "BasketTag")
(set BasketTag.javaClassName "admin.tags.BasketTag")
(setmetatable BasketTag {"__index" CustomTagSupport})
(fn BasketTag._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.command nil)
    (do
      (set self.command nil)))
  (if (= self.storeName nil)
    (do
      (set self.storeName nil)))
  (if (= self.propertiesHashMap nil)
    (do
      (set self.propertiesHashMap nil))))
(fn BasketTag._jinit [self]
  (java_super_init CustomTagSupport self)
  (BasketTag._init_fields self)
  self)
(fn BasketTag.new [...]
  (var self (setmetatable {} BasketTag))
  (BasketTag._jinit self ...)
  self)
(fn BasketTag.setCommand [self command]
  (set self.command command))
(do
  (java_overload BasketTag "setCommand" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn BasketTag.setStoreName [self value]
  (set self.storeName value))
(do
  (java_overload BasketTag "setStoreName" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn BasketTag.isBasketEmpty [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (: (BasketHelperFactory.new) "getInstance" self.propertiesHashMap self.pageContext))
      (var method (: (getmetatable anyType) "getMethod" "isBasketEmpty" nil))
      (var emptyBoolean (method:invoke anyType nil))
      (do
        (values "__jreturn" emptyBoolean)))))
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
(java_overload BasketTag "isBasketEmpty" 0)
(fn BasketTag.addItemToBasket [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (: (BasketRequestHelperFactory.new) "getInstance" self.propertiesHashMap self.pageContext))
      (var method (: (getmetatable anyType) "getMethod" "addItemToBasket" nil))
      (var emptyBoolean (method:invoke anyType nil))
      (do
        (values "__jreturn" emptyBoolean)))))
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
(java_overload BasketTag "addItemToBasket" 0)
(fn BasketTag.removeItemFromBasket [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (: (BasketRequestHelperFactory.new) "getInstance" self.propertiesHashMap self.pageContext))
      (var method (: (getmetatable anyType) "getMethod" "removeItemFromBasket" nil))
      (var emptyBoolean (method:invoke anyType nil))
      (do
        (values "__jreturn" emptyBoolean)))))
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
(java_overload BasketTag "removeItemFromBasket" 0)
(fn BasketTag.adjustBasket [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (: (BasketRequestHelperFactory.new) "getInstance" self.propertiesHashMap self.pageContext))
      (var method (: (getmetatable anyType) "getMethod" "adjustBasket" nil))
      (var emptyBoolean (method:invoke anyType nil))
      (do
        (values "__jreturn" emptyBoolean)))))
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
(java_overload BasketTag "adjustBasket" 0)
(fn BasketTag.doStartTag [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_37 false)
      (var jf_pack_37 nil)
      (if (not (rawequal self.command nil))
        (do
          (set self.propertiesHashMap (: (StdUtil.getInstance) "createHashMap"))
          (self.propertiesHashMap:put (. (StoreFrontData.getInstance) "NAME") self.storeName)
          (if (rawequal (or (or (and (< self.command BasketData.INSERT) (- 1)) (and (> self.command BasketData.INSERT) 1)) 0) 0)
            (do
              (if (not (pick-values 1 (self:addItemToBasket)))
                (do
                  (: (self.pageContext:getOut) "println" "Item is not currently being sold.<p/>")))) (rawequal (or (or (and (< self.command BasketData.DELETE) (- 1)) (and (> self.command BasketData.DELETE) 1)) 0) 0)
            (do
              (self:removeItemFromBasket)) (rawequal (or (or (and (< self.command BasketData.ADJUST) (- 1)) (and (> self.command BasketData.ADJUST) 1)) 0) 0)
            (do
              (self:adjustBasket)) (rawequal (or (or (and (< self.command BasketData.ISEMPTY) (- 1)) (and (> self.command BasketData.ISEMPTY) 1)) 0) 0)
            (do
              (if (self:isBasketEmpty)
                (do
                  (do
                    (set jf_ret_37 true) (set jf_pack_37 (table.pack "__jreturn" self.EVAL_BODY_INCLUDE))))
                (do
                  (do
                    (set jf_ret_37 true) (set jf_pack_37 (table.pack "__jreturn" self.SKIP_BODY)))))))))
      (if jf_ret_37 (if jf_pack_37 (table.unpack jf_pack_37 1 jf_pack_37.n))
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
(java_overload BasketTag "doStartTag" 0)
BasketTag

