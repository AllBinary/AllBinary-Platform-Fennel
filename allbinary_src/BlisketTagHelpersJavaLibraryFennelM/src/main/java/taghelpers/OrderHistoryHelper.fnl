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
(var OrderHistoryHelper {})
(tset package.loaded "taghelpers.OrderHistoryHelper" OrderHistoryHelper)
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
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var TagHelper (require "admin.taghelpers.TagHelper"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var StoreFrontFactory (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontFactory"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var StreetAddress (java_lazy "org.allbinary.business.user.address.StreetAddress"))
(var OrderData (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderData"))
(var OrderHistoryData (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderHistoryData"))
(var OrderHistoryFactory (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderHistoryFactory"))
(var OrderHistoryInterface (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderHistoryInterface"))
(var ShippingMethodData (java_lazy "org.allbinary.business.user.commerce.shipping.ShippingMethodData"))
(var OrderHistoryEntityFactory (java_lazy "org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory"))
(var OrderHistoryEntityInterface (java_lazy "org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityInterface"))
(var WeblisketSession (java_lazy "org.allbinary.logic.communication.http.request.session.WeblisketSession"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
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
(set OrderHistoryHelper.__index OrderHistoryHelper)
(set OrderHistoryHelper.className "OrderHistoryHelper")
(set OrderHistoryHelper.javaClassName "taghelpers.OrderHistoryHelper")
(setmetatable OrderHistoryHelper {"__index" TagHelper})
(fn OrderHistoryHelper._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.weblisketSession nil)
    (do
      (set self.weblisketSession nil)))
  (if (= self.storeFrontInterface nil)
    (do
      (set self.storeFrontInterface nil)))
  (if (= self.propertiesHashMap nil)
    (do
      (set self.propertiesHashMap nil)))
  (if (= self.pageContext nil)
    (do
      (set self.pageContext nil)))
  (if (= self.request nil)
    (do
      (set self.request nil)))
  (if (= self.streetAddress nil)
    (do
      (set self.streetAddress nil)))
  (if (= self.id nil)
    (do
      (set self.id nil)))
  (if (= self.groupId nil)
    (do
      (set self.groupId nil)))
  (if (= self.status nil)
    (do
      (set self.status nil)))
  (if (= self.newStatus nil)
    (do
      (set self.newStatus nil))))
(fn OrderHistoryHelper._jinit [self propertiesHashMap pageContext]
  (java_super_init TagHelper self)
  (OrderHistoryHelper._init_fields self)
  (set self.propertiesHashMap propertiesHashMap)
  (set self.pageContext pageContext)
  (set self.request (pageContext:getRequest))
  (var storeName (propertiesHashMap:get (. (StoreFrontData.getInstance) "NAME")))
  (set self.newStatus (propertiesHashMap:get OrderHistoryData.STATUS))
  (if (not (rawequal storeName nil))
    (do
      (set self.storeFrontInterface (StoreFrontFactory.getInstance storeName))))
  (self:getFormData)
  self)
(fn OrderHistoryHelper.new [...]
  (var self (setmetatable {} OrderHistoryHelper))
  (OrderHistoryHelper._jinit self ...)
  self)
(fn OrderHistoryHelper.getFormData [self]
  (set self.id (self.request:getParameter OrderData.ID))
  (set self.groupId (self.request:getParameter ShippingMethodData.GROUP))
  (if (rawequal self.newStatus nil)
    (do
      (set self.newStatus (self.request:getParameter OrderHistoryData.STATUS)))))
(java_overload OrderHistoryHelper "getFormData" 0)
(fn OrderHistoryHelper.setOrderStatus [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var success (.. ((. (require "allbinary_java") "to_string") "Status successfully set to: ") ((. (require "allbinary_java") "to_string") self.status)))
      (var orderReviewInterface (OrderHistoryFactory.getInstance self.id))
      (var status (orderReviewInterface:getStatus))
      (if (rawequal (or (or (and (< status OrderHistoryData.CANCELLED) (- 1)) (and (> status OrderHistoryData.CANCELLED) 1)) 0) 0)
        (do
          (do
            (values "__jreturn" (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Order ") ((. (require "allbinary_java") "to_string") self.id))) ((. (require "allbinary_java") "to_string") " Already Cancelled<br/>"))))) (rawequal (or (or (and (< status OrderHistoryData.SHIPPED) (- 1)) (and (> status OrderHistoryData.SHIPPED) 1)) 0) 0)
        (do
          (do
            (values "__jreturn" (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Order ") ((. (require "allbinary_java") "to_string") self.id))) ((. (require "allbinary_java") "to_string") " Already Shipped. You can't cancel a shipped order.<br/>"))))) (rawequal (or (or (and (< status OrderHistoryData.PREPROCESSING) (- 1)) (and (> status OrderHistoryData.PREPROCESSING) 1)) 0) 0)
        (do
          (do
            (values "__jreturn" (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Order ") ((. (require "allbinary_java") "to_string") self.id))) ((. (require "allbinary_java") "to_string") " has been cancelled.<br/>"))))) (rawequal (or (or (and (< status OrderHistoryData.PARTIALLYSHIPPED) (- 1)) (and (> status OrderHistoryData.PARTIALLYSHIPPED) 1)) 0) 0)
        (do
          (do
            (values "__jreturn" (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Order ") ((. (require "allbinary_java") "to_string") self.id))) ((. (require "allbinary_java") "to_string") " Partially Shipped. You can cancel unshipped items, but not the whole order.<br/>"))))) (rawequal (or (or (and (< status OrderHistoryData.PROCESSING) (- 1)) (and (> status OrderHistoryData.PROCESSING) 1)) 0) 0)
        (do
          (var orderHistoryEntityInterface (OrderHistoryEntityFactory.getInstance))
          (orderHistoryEntityInterface:setStatus self.id self.newStatus)
          (do
            (values "__jreturn" (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Order ") ((. (require "allbinary_java") "to_string") self.id))) ((. (require "allbinary_java") "to_string") " has been cancelled.<br/>")))))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
            (do
              (self.logUtil:putF success self "setOrderStatus()")))
          (do
            (values "__jreturn" "Error Setting Order Status")))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to set order status")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "setOrderStatus()" e)))
      (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") error) ((. (require "allbinary_java") "to_string") "<br/>"))) ((. (require "allbinary_java") "to_string") "Exception: "))) ((. (require "allbinary_java") "to_string") e))) ((. (require "allbinary_java") "to_string") "<br/>")))
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload OrderHistoryHelper "setOrderStatus" 0)
OrderHistoryHelper

