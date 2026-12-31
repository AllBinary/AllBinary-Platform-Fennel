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
(var DateRangeOrderHistoryView {})
(tset package.loaded "views.admin.orderhistory.DateRangeOrderHistoryView" DateRangeOrderHistoryView)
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
(var Calendar (java_lazy "java.util.Calendar"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var OrderData (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderData"))
(var OrderHistory (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderHistory"))
(var OrderHistoryData (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderHistoryData"))
(var OrderHistoryEntityFactory (java_lazy "org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory"))
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var GLOBALS2 (java_lazy "org.allbinary.globals.GLOBALS2"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var ValidationComponentInterface (java_lazy "org.allbinary.logic.control.validate.ValidationComponentInterface"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var TimeUtil (java_lazy "org.allbinary.time.TimeUtil"))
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
(var java_super_found (setmetatable {} {"__mode" "k"}))
(fn java_super [class name count]
  (var byName (. java_super_found class))
  (var byCount (and byName (. byName name)))
  (var found (and byCount (. byCount count)))
  (if (not= found nil)
    (do
      found)
    (do
      (var mangled (.. name (.. "_j" count)))
      (var current class)
      (var jf_brk_20 false)
      (while (and (not jf_brk_20) (= (type current) "table"))
        (var method (rawget current mangled))
        (if (= method nil)
          (do
            (set method (rawget current name))
            (if (and (not= method nil) (= method (rawget current (.. name "__jdispatcher"))))
              (do
                (set method nil)))))
        (if (not= method nil)
          (do
            (set found method)
            (set jf_brk_20 true)))
        (when (not jf_brk_20)
          (var parent (getmetatable current))
          (var index (and parent parent.__index))
          (if (= index current)
            (do
              (set index nil)))
          (set current index)))
      (if (= found nil)
        (do
          (. class name))
        (do
          (if (= byName nil)
            (do
              (set byName {})
              (tset java_super_found class byName)))
          (if (= byCount nil)
            (do
              (set byCount {})
              (tset byName name byCount)))
          (tset byCount count found)
          found)))))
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
(set DateRangeOrderHistoryView.__index DateRangeOrderHistoryView)
(set DateRangeOrderHistoryView.className "DateRangeOrderHistoryView")
(set DateRangeOrderHistoryView.javaClassName "views.admin.orderhistory.DateRangeOrderHistoryView")
(setmetatable DateRangeOrderHistoryView {"__index" HttpStoreComponentView})
(set DateRangeOrderHistoryView.java_implements " ValidationComponentInterface DomNodeInterface ")
(do
  (set DateRangeOrderHistoryView.java_interfaces (fn []
      [ValidationComponentInterface DomNodeInterface])))
(fn DateRangeOrderHistoryView._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.VIEWALLORDERS "View All")
  (set self.VIEWORDERSINLASTHOUR "Last Hour")
  (set self.VIEWORDERSINLASTDAY "Last Day")
  (set self.VIEWORDERSINLASTWEEK "Last Week")
  (set self.VIEWORDERSINLAST30DAYS "30 Days")
  (if (= self.request nil)
    (do
      (set self.request nil)))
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
  (if (= self.dateType nil)
    (do
      (set self.dateType nil)))
  (if (= self.toDate nil)
    (do
      (set self.toDate nil)))
  (if (= self.fromDate nil)
    (do
      (set self.fromDate nil)))
  (if (= self.fromYear nil)
    (do
      (set self.fromYear nil)))
  (if (= self.fromMonth nil)
    (do
      (set self.fromMonth nil)))
  (if (= self.fromDay nil)
    (do
      (set self.fromDay nil)))
  (if (= self.fromHour nil)
    (do
      (set self.fromHour nil)))
  (if (= self.toYear nil)
    (do
      (set self.toYear nil)))
  (if (= self.toMonth nil)
    (do
      (set self.toMonth nil)))
  (if (= self.toDay nil)
    (do
      (set self.toDay nil)))
  (if (= self.toHour nil)
    (do
      (set self.toHour nil)))
  (if (= self.command nil)
    (do
      (set self.command nil)))
  (set self.ON "on")
  (set self.MAXLEN 15))
(fn DateRangeOrderHistoryView._jinit [self transformInfoInterface]
  (java_super_init HttpStoreComponentView self transformInfoInterface)
  (DateRangeOrderHistoryView._init_fields self)
  (set self.request (: (self:getPageContext) "getRequest"))
  (self:getFormData)
  self)
(fn DateRangeOrderHistoryView.new [...]
  (var self (setmetatable {} DateRangeOrderHistoryView))
  (DateRangeOrderHistoryView._jinit self ...)
  self)
(fn DateRangeOrderHistoryView.getFormData [self]
  (set self.dateType (self.request:getParameter OrderHistoryData.DATETYPE))
  (set self.preprocessing (self.request:getParameter OrderHistoryData.PREPROCESSINGNAME))
  (set self.shipped (self.request:getParameter OrderHistoryData.SHIPPEDNAME))
  (set self.partiallyShipped (self.request:getParameter OrderHistoryData.PARTIALLYSHIPPEDNAME))
  (set self.processing (self.request:getParameter OrderHistoryData.PROCESSINGNAME))
  (set self.cancelled (self.request:getParameter OrderHistoryData.CANCELLEDNAME))
  (set self.fromYear (self.request:getParameter OrderHistoryData.FROMYEAR))
  (set self.fromMonth (self.request:getParameter OrderHistoryData.FROMMONTH))
  (set self.fromDay (self.request:getParameter OrderHistoryData.FROMDAY))
  (set self.fromHour (self.request:getParameter OrderHistoryData.FROMHOUR))
  (set self.toYear (self.request:getParameter OrderHistoryData.TOYEAR))
  (set self.toMonth (self.request:getParameter OrderHistoryData.TOMONTH))
  (set self.toDay (self.request:getParameter OrderHistoryData.TODAY))
  (set self.toHour (self.request:getParameter OrderHistoryData.TOHOUR))
  (set self.command (self.request:getParameter GLOBALS2.ADMINCOMMAND)))
(java_overload DateRangeOrderHistoryView "getFormData" 0 nil "")
(fn DateRangeOrderHistoryView.addDomNodeInterfaces [self]
  (self:addDomNodeInterface self)
  (values))
(java_overload DateRangeOrderHistoryView "addDomNodeInterfaces" 0 nil "")
(fn DateRangeOrderHistoryView.view [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self:addDomNodeInterfaces)
      (do
        (values "__jreturn" ((java_super HttpStoreComponentView "view" 0) self))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "view()" e)))
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(java_overload DateRangeOrderHistoryView "view" 0 nil "")
(fn DateRangeOrderHistoryView.toXmlNode [self document]
  (var jf_ret_39 false)
  (var jf_val_39 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "Attempt to View orders in (fromDate=")
          (stringBuffer:append self.fromDate)
          (stringBuffer:append ",toDate=")
          (stringBuffer:append self.toDate)
          (stringBuffer:append ") and status")
          (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "view")))
      (var node (document:createElement OrderData.ORDERS))
      (if (and (not (rawequal self.preprocessing nil)) (rawequal (or (or (and (< self.preprocessing self.ON) (- 1)) (and (> self.preprocessing self.ON) 1)) 0) 0))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
            (do
              (self.logUtil:putF "Adding Preprocessing Orders" self "toXmlNode")))
          (var orderHistoryVector (: (OrderHistoryEntityFactory.getInstance) "getOrders" OrderHistoryData.PREPROCESSING self.fromDate self.toDate))
          (var size (orderHistoryVector:size))
          (for [index 0 (- size 1)]
            (var orderHistory (orderHistoryVector:get index))
            (node:appendChild (orderHistory:toXmlNode document)))))
      (if (and (not (rawequal self.shipped nil)) (rawequal (or (or (and (< self.shipped self.ON) (- 1)) (and (> self.shipped self.ON) 1)) 0) 0))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
            (do
              (self.logUtil:putF "Adding Shipped Orders" self "toXmlNode")))
          (var orderHistoryVector (: (OrderHistoryEntityFactory.getInstance) "getOrders" OrderHistoryData.SHIPPED self.fromDate self.toDate))
          (var size (orderHistoryVector:size))
          (for [index 0 (- size 1)]
            (var orderHistory (orderHistoryVector:get index))
            (node:appendChild (orderHistory:toXmlNode document)))))
      (if (and (not (rawequal self.partiallyShipped nil)) (rawequal (or (or (and (< self.partiallyShipped self.ON) (- 1)) (and (> self.partiallyShipped self.ON) 1)) 0) 0))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
            (do
              (self.logUtil:putF "Adding Partially Shipped Orders" self "toDomNode")))
          (var orderHistoryVector (: (OrderHistoryEntityFactory.getInstance) "getOrders" OrderHistoryData.PARTIALLYSHIPPED self.fromDate self.toDate))
          (var size (orderHistoryVector:size))
          (for [index 0 (- size 1)]
            (var orderHistory (orderHistoryVector:get index))
            (node:appendChild (orderHistory:toXmlNode document)))))
      (if (and (not (rawequal self.processing nil)) (rawequal (or (or (and (< self.processing self.ON) (- 1)) (and (> self.processing self.ON) 1)) 0) 0))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
            (do
              (self.logUtil:putF "Adding Processing Orders" self "toXmlNode")))
          (var orderHistoryVector (: (OrderHistoryEntityFactory.getInstance) "getOrders" OrderHistoryData.PROCESSING self.fromDate self.toDate))
          (var size (orderHistoryVector:size))
          (for [index 0 (- size 1)]
            (var orderHistory (orderHistoryVector:get index))
            (node:appendChild (orderHistory:toXmlNode document)))))
      (if (and (not (rawequal self.cancelled nil)) (rawequal (or (or (and (< self.cancelled self.ON) (- 1)) (and (> self.cancelled self.ON) 1)) 0) 0))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
            (do
              (self.logUtil:putF "Adding Cancelled Orders" self "view")))
          (var orderHistoryVector (: (OrderHistoryEntityFactory.getInstance) "getOrders" OrderHistoryData.CANCELLED self.fromDate self.toDate))
          (var size (orderHistoryVector:size))
          (for [index 0 (- size 1)]
            (var orderHistory (orderHistoryVector:get index))
            (node:appendChild (orderHistory:toXmlNode document)))))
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
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "XSLLOGGINGERROR"))
            (do
              (self.logUtil:put self.commonStrings.FAILURE self "toXmlNode" e)))
          (set jf_ret_39 true) (set jf_val_39 nil)))))
  (if jf_ret_39 jf_val_39
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(do
  (java_overload DateRangeOrderHistoryView "toXmlNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document")))) "ClassOrInterfaceType:Document"))
(fn DateRangeOrderHistoryView.isValid [self]
  (var jf_ret_48 false)
  (var jf_val_48 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var isValid true)
      (if (or (rawequal self.dateType nil) (and (not (rawequal (or (or (and (< self.dateType OrderHistoryData.TYPELONG) (- 1)) (and (> self.dateType OrderHistoryData.TYPELONG) 1)) 0) 0)) (not (rawequal (or (or (and (< self.dateType OrderHistoryData.TYPECAESAR) (- 1)) (and (> self.dateType OrderHistoryData.TYPECAESAR) 1)) 0) 0))))
        (do
          (set isValid false)))
      (if (not (rawequal self.dateType nil))
        (do
          (if (rawequal (or (or (and (< self.dateType OrderHistoryData.TYPELONG) (- 1)) (and (> self.dateType OrderHistoryData.TYPELONG) 1)) 0) 0)
            (do
              (var calendar (Calendar.getInstance))
              (var currentTime (calendar:getTimeInMillis))
              (var rangeDate (. (StringUtil.getInstance) "EMPTY_STRING"))
              (if (rawequal (or (or (and (< self.command self.VIEWORDERSINLASTHOUR) (- 1)) (and (> self.command self.VIEWORDERSINLASTHOUR) 1)) 0) 0)
                (do
                  (var oneHour (* (* 60 60) 1000))
                  (set rangeDate ((. (require "allbinary_java") "to_string") oneHour))) (rawequal (or (or (and (< self.command self.VIEWORDERSINLASTDAY) (- 1)) (and (> self.command self.VIEWORDERSINLASTDAY) 1)) 0) 0)
                (do
                  (var oneDay (* (* (* 24 60) 60) 1000))
                  (set rangeDate ((. (require "allbinary_java") "to_string") oneDay))) (rawequal (or (or (and (< self.command self.VIEWORDERSINLASTWEEK) (- 1)) (and (> self.command self.VIEWORDERSINLASTWEEK) 1)) 0) 0)
                (do
                  (var oneWeek (* (* (* (* 7 24) 60) 60) 1000))
                  (set rangeDate ((. (require "allbinary_java") "to_string") oneWeek))) (rawequal (or (or (and (< self.command self.VIEWORDERSINLAST30DAYS) (- 1)) (and (> self.command self.VIEWORDERSINLAST30DAYS) 1)) 0) 0)
                (do
                  (var thirtyDays (* (* (* (* 30 24) 60) 60) 1000))
                  (set rangeDate ((. (require "allbinary_java") "to_string") thirtyDays))) (rawequal (or (or (and (< self.command self.VIEWALLORDERS) (- 1)) (and (> self.command self.VIEWALLORDERS) 1)) 0) 0)
                (do
                  (set rangeDate ((. (require "allbinary_java") "to_string") currentTime))))
              (var rangeDateLong ((. (require "allbinary_java") "number_value") rangeDate "longValue"))
              (set self.fromDate ((. (require "allbinary_java") "to_string") (- currentTime rangeDateLong)))
              (var time ((. (require "allbinary_java") "new_string") ((. (require "allbinary_java") "to_string") currentTime)))
              (set self.toDate time)) (rawequal (or (or (and (< self.dateType OrderHistoryData.TYPECAESAR) (- 1)) (and (> self.dateType OrderHistoryData.TYPECAESAR) 1)) 0) 0)
            (do
              (var calendar (Calendar.getInstance))
              (: (TimeUtil.getInstance) "setCalendar" calendar self.fromYear self.fromMonth self.fromDay self.fromHour)
              (set self.fromDate ((. (require "allbinary_java") "to_string") (calendar:getTimeInMillis)))
              (: (TimeUtil.getInstance) "setCalendar" calendar self.toYear self.toMonth self.toDay self.toHour)
              (set self.toDate ((. (require "allbinary_java") "to_string") (calendar:getTimeInMillis)))))
          (if (or (: (StringValidationUtil.getInstance) "isEmpty" self.toDate) (> (length self.toDate) self.MAXLEN))
            (do
              (set isValid false)))
          (if (or (: (StringValidationUtil.getInstance) "isEmpty" self.fromDate) (> (length self.fromDate) self.MAXLEN))
            (do
              (set isValid false)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "Attempt to View orders in (fromDate=")
          (stringBuffer:append self.fromDate)
          (stringBuffer:append ",toDate=")
          (stringBuffer:append self.toDate)
          (stringBuffer:append ")")
          (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self self.commonStrings.IS_VALID)))
      (do
        (values "__jreturn" isValid)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
            (do
              (self.logUtil:put "Exception in validation" self self.commonStrings.IS_VALID e)))
          (set jf_ret_48 true) (set jf_val_48 false)))))
  (if jf_ret_48 jf_val_48
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload DateRangeOrderHistoryView "isValid" 0 nil "")
(fn DateRangeOrderHistoryView.toValidationInfoDoc [self]
  nil)
(java_overload DateRangeOrderHistoryView "toValidationInfoDoc" 0 nil "")
(fn DateRangeOrderHistoryView.toValidationInfoNode [self document]
  nil)
(do
  (java_overload DateRangeOrderHistoryView "toValidationInfoNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document")))) "ClassOrInterfaceType:Document"))
(fn DateRangeOrderHistoryView.validationInfo [self]
  (var jf_ret_54 false)
  (var jf_val_54 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var result (StringMaker.new))
      (if (or (rawequal self.dateType nil) (and (not (rawequal (or (or (and (< self.dateType OrderHistoryData.TYPELONG) (- 1)) (and (> self.dateType OrderHistoryData.TYPELONG) 1)) 0) 0)) (not (rawequal (or (or (and (< self.dateType OrderHistoryData.TYPECAESAR) (- 1)) (and (> self.dateType OrderHistoryData.TYPECAESAR) 1)) 0) 0))))
        (do
          (result:append "DATETYPE not recognized")))
      (if (or (: (StringValidationUtil.getInstance) "isEmpty" self.toDate) (> (length self.toDate) self.MAXLEN))
        (do
          (result:append "Invalid To Date")))
      (if (or (: (StringValidationUtil.getInstance) "isEmpty" self.fromDate) (> (length self.fromDate) self.MAXLEN))
        (do
          (result:append "Invalid From Date")))
      (do
        (values "__jreturn" ((. (require "allbinary_java") "to_string") result))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
            (do
              (self.logUtil:put "Failed to generate validation error info" self "validationInfo()" e)))
          (set jf_ret_54 true) (set jf_val_54 "Error Getting Validation Info")))))
  (if jf_ret_54 jf_val_54
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload DateRangeOrderHistoryView "validationInfo" 0 nil "")
(fn DateRangeOrderHistoryView.getTransformInfoInterface [self]
  ((java_super HttpStoreComponentView "getTransformInfoInterface" 0) self))
(java_overload DateRangeOrderHistoryView "getTransformInfoInterface" 0 nil "")
DateRangeOrderHistoryView

