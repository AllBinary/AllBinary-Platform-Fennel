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
(var BasketTag {})
(tset package.loaded "admin.tags.BasketTag" BasketTag)
(require "java.lang.String")
(fn java_lazy [name]
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_15 false)
        (var jf_val_15 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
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
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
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
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn BasketTag.setStoreName [self value]
  (set self.storeName value))
(do
  (java_overload BasketTag "setStoreName" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn BasketTag.isBasketEmpty [self]
  (var jf_ret_37 false)
  (var jf_val_37 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (: (BasketHelperFactory.new) "getInstance" self.propertiesHashMap self.pageContext))
      (var method (: ((. (require "allbinary_java") "get_class") anyType) "getMethod" "isBasketEmpty" nil))
      (var emptyBoolean (method:invoke anyType nil))
      (do
        (values "__jreturn" emptyBoolean)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "LicensingException")
        (do
          (set try_ok true)
          (var e try_error)
          (error e 0)) ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "isBasketEmpty()" e)))
          (set jf_ret_37 true) (set jf_val_37 true)))))
  (if jf_ret_37 jf_val_37
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload BasketTag "isBasketEmpty" 0 nil "")
(fn BasketTag.addItemToBasket [self]
  (var jf_ret_39 false)
  (var jf_val_39 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (: (BasketRequestHelperFactory.new) "getInstance" self.propertiesHashMap self.pageContext))
      (var method (: ((. (require "allbinary_java") "get_class") anyType) "getMethod" "addItemToBasket" nil))
      (var emptyBoolean (method:invoke anyType nil))
      (do
        (values "__jreturn" emptyBoolean)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "LicensingException")
        (do
          (set try_ok true)
          (var e try_error)
          (error e 0)) ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var error "Failed to add item from Basket")
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "addItemToBasket()" e)))
          (set jf_ret_39 true) (set jf_val_39 false)))))
  (if jf_ret_39 jf_val_39
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload BasketTag "addItemToBasket" 0 nil "")
(fn BasketTag.removeItemFromBasket [self]
  (var jf_ret_41 false)
  (var jf_val_41 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (: (BasketRequestHelperFactory.new) "getInstance" self.propertiesHashMap self.pageContext))
      (var method (: ((. (require "allbinary_java") "get_class") anyType) "getMethod" "removeItemFromBasket" nil))
      (var emptyBoolean (method:invoke anyType nil))
      (do
        (values "__jreturn" emptyBoolean)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "LicensingException")
        (do
          (set try_ok true)
          (var e try_error)
          (error e 0)) ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var error "Failed to remove item from Basket")
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "removeItemFromBasket()" e)))
          (set jf_ret_41 true) (set jf_val_41 false)))))
  (if jf_ret_41 jf_val_41
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload BasketTag "removeItemFromBasket" 0 nil "")
(fn BasketTag.adjustBasket [self]
  (var jf_ret_43 false)
  (var jf_val_43 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (: (BasketRequestHelperFactory.new) "getInstance" self.propertiesHashMap self.pageContext))
      (var method (: ((. (require "allbinary_java") "get_class") anyType) "getMethod" "adjustBasket" nil))
      (var emptyBoolean (method:invoke anyType nil))
      (do
        (values "__jreturn" emptyBoolean)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "LicensingException")
        (do
          (set try_ok true)
          (var e try_error)
          (error e 0)) ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var error "Failed to Adjust Basket")
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "adjustBasket()" e)))
          (set jf_ret_43 true) (set jf_val_43 false)))))
  (if jf_ret_43 jf_val_43
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload BasketTag "adjustBasket" 0 nil "")
(fn BasketTag.doStartTag [self]
  (var jf_ret_45 false)
  (var jf_val_45 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_46 false)
      (var jf_pack_46 nil)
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
                    (set jf_ret_46 true) (set jf_pack_46 (table.pack "__jreturn" self.EVAL_BODY_INCLUDE))))
                (do
                  (do
                    (set jf_ret_46 true) (set jf_pack_46 (table.pack "__jreturn" self.SKIP_BODY)))))))))
      (if jf_ret_46 (if jf_pack_46 (table.unpack jf_pack_46 1 jf_pack_46.n))
        (do
        (do
          (values "__jreturn" self.SKIP_BODY)))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "LicensingException")
        (do
          (set try_ok true)
          (var e try_error)
          (AbResponseHandler.sendJspTagLicensingRedirect self.pageContext e)
          (set jf_ret_45 true) (set jf_val_45 self.SKIP_BODY)) ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (AbResponseHandler.sendJspTagRedirect self.pageContext e)
          (set jf_ret_45 true) (set jf_val_45 self.SKIP_BODY)))))
  (if jf_ret_45 jf_val_45
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload BasketTag "doStartTag" 0 nil "")
BasketTag

