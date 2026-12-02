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
;; package views.admin.orderhistory
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var UserNameOrderHistoryView {})
(tset package.loaded "views.admin.orderhistory.UserNameOrderHistoryView" UserNameOrderHistoryView)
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
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var UserData (java_lazy "org.allbinary.business.user.UserData"))
(var OrderData (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderData"))
(var OrderHistory (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderHistory"))
(var OrderHistoryData (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderHistoryData"))
(var UserName (java_lazy "org.allbinary.business.user.username.UserName"))
(var OrderHistoryEntity (java_lazy "org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntity"))
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var GLOBALS2 (java_lazy "org.allbinary.globals.GLOBALS2"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var ValidationComponentInterface (java_lazy "org.allbinary.logic.control.validate.ValidationComponentInterface"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var HttpStoreComponentView (require "views.business.context.modules.storefront.HttpStoreComponentView"))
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
(set UserNameOrderHistoryView.__index UserNameOrderHistoryView)
(set UserNameOrderHistoryView.className "UserNameOrderHistoryView")
(set UserNameOrderHistoryView.javaClassName "views.admin.orderhistory.UserNameOrderHistoryView")
(setmetatable UserNameOrderHistoryView {"__index" HttpStoreComponentView})
(set UserNameOrderHistoryView.java_implements " ValidationComponentInterface DomNodeInterface ")
(do
  (set UserNameOrderHistoryView.java_interfaces (fn []
      [ValidationComponentInterface DomNodeInterface])))
(fn UserNameOrderHistoryView._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.request nil)
    (do
      (set self.request nil)))
  (if (= self.userName nil)
    (do
      (set self.userName nil)))
  (if (= self.shipped nil)
    (do
      (set self.shipped nil)))
  (if (= self.partiallyShipped nil)
    (do
      (set self.partiallyShipped nil)))
  (if (= self.processing nil)
    (do
      (set self.processing nil)))
  (if (= self.preprocessing nil)
    (do
      (set self.preprocessing nil)))
  (if (= self.cancelled nil)
    (do
      (set self.cancelled nil)))
  (set self.ON "on"))
(fn UserNameOrderHistoryView._jinit [self transformInfoInterface]
  (java_super_init HttpStoreComponentView self transformInfoInterface)
  (UserNameOrderHistoryView._init_fields self)
  (set self.request (: (self:getPageContext) "getRequest"))
  (set self.userName (self.request:getParameter UserData.USERNAME))
  (set self.preprocessing (self.request:getParameter OrderHistoryData.PREPROCESSINGNAME))
  (set self.shipped (self.request:getParameter OrderHistoryData.SHIPPEDNAME))
  (set self.partiallyShipped (self.request:getParameter OrderHistoryData.PARTIALLYSHIPPEDNAME))
  (set self.processing (self.request:getParameter OrderHistoryData.PROCESSINGNAME))
  (set self.cancelled (self.request:getParameter OrderHistoryData.CANCELLEDNAME))
  self)
(fn UserNameOrderHistoryView.new [...]
  (var self (setmetatable {} UserNameOrderHistoryView))
  (UserNameOrderHistoryView._jinit self ...)
  self)
(fn UserNameOrderHistoryView.addDomNodeInterfaces [self]
  (self:addDomNodeInterface self)
  (values))
(java_overload UserNameOrderHistoryView "addDomNodeInterfaces" 0)
(fn UserNameOrderHistoryView.view [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self:addDomNodeInterfaces)
      (do
        (values "__jreturn" ((java_super HttpStoreComponentView "view" 0) self))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "view()" e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(java_overload UserNameOrderHistoryView "view" 0)
(fn UserNameOrderHistoryView.toXmlNode [self document]
  (var (try_ok try_error try_value) (pcall (fn []
      (var node (document:createElement OrderData.ORDERS))
      (var orderHistoryEntity (OrderHistoryEntity.new))
      (var orderReviewVector (orderHistoryEntity:getOrders self.userName))
      (var size (orderReviewVector:size))
      (for [index 0 (- size 1)]
        (var orderHistory (orderReviewVector:get index))
        (var orderHistoryNode (orderHistory:toXmlNode document))
        (var orderNode (document:createElement (orderHistory:getPaymentMethod)))
        (node:appendChild (orderHistory:toXmlNode document)))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF "Attempt to View a users order history" self "view")))
      (node:appendChild (ModDomHelper.createNameValueNodes document OrderHistoryData.PREPROCESSINGNAME OrderHistoryData.PREPROCESSING))
      (node:appendChild (ModDomHelper.createNameValueNodes document OrderHistoryData.PROCESSINGNAME OrderHistoryData.PROCESSING))
      (node:appendChild (ModDomHelper.createNameValueNodes document OrderHistoryData.CANCELLEDNAME OrderHistoryData.CANCELLED))
      (node:appendChild (ModDomHelper.createNameValueNodes document OrderHistoryData.PARTIALLYSHIPPEDNAME OrderHistoryData.PARTIALLYSHIPPED))
      (node:appendChild (ModDomHelper.createNameValueNodes document OrderHistoryData.SHIPPEDNAME OrderHistoryData.SHIPPED))
      (node:appendChild (ModDomHelper.createNameValueNodes document GLOBALS2.VIEWNAME GLOBALS2.VIEW))
      (do
        (values "__jreturn" node)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "XSLLOGGINGERROR"))
        (do
          (self.logUtil:put self.commonStrings.FAILURE self "toXmlNode" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(do
  (java_overload UserNameOrderHistoryView "toXmlNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document"))))))
(fn UserNameOrderHistoryView.isValid [self]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF "Started" self self.commonStrings.IS_VALID)))
  (if (rawequal (: (UserName.getInstance) "isValid" self.userName) true)
    (do
      true)
    (do
      false)))
(java_overload UserNameOrderHistoryView "isValid" 0)
(fn UserNameOrderHistoryView.toValidationInfoDoc [self]
  nil)
(java_overload UserNameOrderHistoryView "toValidationInfoDoc" 0)
(fn UserNameOrderHistoryView.toValidationInfoNode [self document]
  nil)
(do
  (java_overload UserNameOrderHistoryView "toValidationInfoNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document"))))))
(fn UserNameOrderHistoryView.validationInfo [self]
  (if (rawequal self.userName nil)
    (do
      "No User Name Specified<br />")
    (do
      (if (rawequal (: (UserName.getInstance) "isValid" self.userName) false)
        (do
          "Invalid User Name<br />")
        (do
          "Unknown Error<br />")))))
(java_overload UserNameOrderHistoryView "validationInfo" 0)
(fn UserNameOrderHistoryView.getTransformInfoInterface [self]
  ((java_super HttpStoreComponentView "getTransformInfoInterface" 0) self))
(java_overload UserNameOrderHistoryView "getTransformInfoInterface" 0)
UserNameOrderHistoryView

