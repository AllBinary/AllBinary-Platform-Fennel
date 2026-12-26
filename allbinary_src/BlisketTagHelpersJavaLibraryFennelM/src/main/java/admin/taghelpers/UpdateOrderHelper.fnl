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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var UpdateOrderHelper {})
(tset package.loaded "admin.taghelpers.UpdateOrderHelper" UpdateOrderHelper)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var UserData (java_lazy "org.allbinary.business.user.UserData"))
(var BillingAddressData (java_lazy "org.allbinary.business.user.address.BillingAddressData"))
(var ShippingAddressData (java_lazy "org.allbinary.business.user.address.ShippingAddressData"))
(var OrderData (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderData"))
(var OrderHistoryData (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderHistoryData"))
(var PaymentData (java_lazy "org.allbinary.business.user.commerce.money.payment.PaymentData"))
(var ShippingMethodData (java_lazy "org.allbinary.business.user.commerce.shipping.ShippingMethodData"))
(var OrderHistoryEntityFactory (java_lazy "org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var TagHelper (require "admin.taghelpers.TagHelper"))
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
(set UpdateOrderHelper.__index UpdateOrderHelper)
(set UpdateOrderHelper.className "UpdateOrderHelper")
(set UpdateOrderHelper.javaClassName "admin.taghelpers.UpdateOrderHelper")
(setmetatable UpdateOrderHelper {"__index" TagHelper})
(fn UpdateOrderHelper._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.request nil)
    (do
      (set self.request nil)))
  (if (= self.entryId nil)
    (do
      (set self.entryId nil)))
  (if (= self.orderId nil)
    (do
      (set self.orderId nil)))
  (if (= self.userName nil)
    (do
      (set self.userName nil)))
  (if (= self.storeName nil)
    (do
      (set self.storeName nil)))
  (if (= self.shipDate nil)
    (do
      (set self.shipDate nil)))
  (if (= self.orderDate nil)
    (do
      (set self.orderDate nil)))
  (if (= self.transDate nil)
    (do
      (set self.transDate nil)))
  (if (= self.cancelDate nil)
    (do
      (set self.cancelDate nil)))
  (if (= self.status nil)
    (do
      (set self.status nil)))
  (if (= self.paymentMethod nil)
    (do
      (set self.paymentMethod nil)))
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.type nil)
    (do
      (set self.type nil)))
  (if (= self.expiration nil)
    (do
      (set self.expiration nil)))
  (if (= self.number nil)
    (do
      (set self.number nil)))
  (if (= self.encryption nil)
    (do
      (set self.encryption nil)))
  (if (= self.billingName nil)
    (do
      (set self.billingName nil)))
  (if (= self.billingStreet nil)
    (do
      (set self.billingStreet nil)))
  (if (= self.billingCity nil)
    (do
      (set self.billingCity nil)))
  (if (= self.billingState nil)
    (do
      (set self.billingState nil)))
  (if (= self.billingCode nil)
    (do
      (set self.billingCode nil)))
  (if (= self.billingCountry nil)
    (do
      (set self.billingCountry nil)))
  (if (= self.shippingName nil)
    (do
      (set self.shippingName nil)))
  (if (= self.shippingStreet nil)
    (do
      (set self.shippingStreet nil)))
  (if (= self.shippingCity nil)
    (do
      (set self.shippingCity nil)))
  (if (= self.shippingState nil)
    (do
      (set self.shippingState nil)))
  (if (= self.shippingCode nil)
    (do
      (set self.shippingCode nil)))
  (if (= self.shippingCountry nil)
    (do
      (set self.shippingCountry nil)))
  (if (= self.shippingMethodName nil)
    (do
      (set self.shippingMethodName nil)))
  (if (= self.subTotal nil)
    (do
      (set self.subTotal nil)))
  (if (= self.shippingCost nil)
    (do
      (set self.shippingCost nil)))
  (if (= self.tax nil)
    (do
      (set self.tax nil)))
  (if (= self.total nil)
    (do
      (set self.total nil)))
  (if (= self.special nil)
    (do
      (set self.special nil)))
  (if (= self.userComment nil)
    (do
      (set self.userComment nil)))
  (if (= self.userCancelComment nil)
    (do
      (set self.userCancelComment nil)))
  (if (= self.storeComment nil)
    (do
      (set self.storeComment nil)))
  (if (= self.storeCancelComment nil)
    (do
      (set self.storeCancelComment nil))))
(fn UpdateOrderHelper._jinit [self hashMap pageContext]
  (java_super_init TagHelper self)
  (UpdateOrderHelper._init_fields self)
  (set self.request (pageContext:getRequest))
  (self:getFormData)
  self)
(fn UpdateOrderHelper.new [...]
  (var self (setmetatable {} UpdateOrderHelper))
  (UpdateOrderHelper._jinit self ...)
  self)
(fn UpdateOrderHelper.getFormData [self]
  (set self.entryId (self.request:getParameter (. (EntryData.getInstance) "ID")))
  (set self.orderId (self.request:getParameter OrderData.ID))
  (set self.userName (self.request:getParameter UserData.USERNAME))
  (set self.storeName (self.request:getParameter (. (StoreFrontData.getInstance) "NAME")))
  (set self.shipDate (self.request:getParameter OrderHistoryData.SHIPPEDDATE))
  (set self.orderDate (self.request:getParameter OrderHistoryData.ORDERDATE))
  (set self.transDate (self.request:getParameter OrderHistoryData.TRANSDATE))
  (set self.cancelDate (self.request:getParameter OrderHistoryData.CANCELDATE))
  (set self.status (self.request:getParameter OrderHistoryData.STATUS))
  (set self.paymentMethod (self.request:getParameter PaymentData.METHOD))
  (set self.name_f (self.request:getParameter PaymentData.NAME))
  (set self.type (self.request:getParameter PaymentData.TYPE))
  (set self.expiration (self.request:getParameter PaymentData.EXPIRATION))
  (set self.number (self.request:getParameter PaymentData.NUMBER))
  (set self.encryption (self.request:getParameter (. (EntryData.getInstance) "ENCRYPTION")))
  (set self.billingName (self.request:getParameter BillingAddressData.NAME))
  (set self.billingStreet (self.request:getParameter BillingAddressData.STREET))
  (set self.billingCity (self.request:getParameter BillingAddressData.CITY))
  (set self.billingState (self.request:getParameter BillingAddressData.STATE))
  (set self.billingCode (self.request:getParameter BillingAddressData.CODE))
  (set self.billingCountry (self.request:getParameter BillingAddressData.COUNTRY))
  (set self.shippingName (self.request:getParameter ShippingAddressData.NAME))
  (set self.shippingStreet (self.request:getParameter ShippingAddressData.STREET))
  (set self.shippingCity (self.request:getParameter ShippingAddressData.CITY))
  (set self.shippingState (self.request:getParameter ShippingAddressData.STATE))
  (set self.shippingCode (self.request:getParameter ShippingAddressData.CODE))
  (set self.shippingCountry (self.request:getParameter ShippingAddressData.COUNTRY))
  (set self.shippingMethodName (self.request:getParameter ShippingMethodData.NAME))
  (set self.subTotal (self.request:getParameter OrderHistoryData.SUBTOTAL))
  (set self.shippingCost (self.request:getParameter OrderHistoryData.SHIPPINGCOST))
  (set self.tax (self.request:getParameter OrderHistoryData.TAX))
  (set self.total (self.request:getParameter OrderHistoryData.TOTAL))
  (set self.special (self.request:getParameter (. (EntryData.getInstance) "SPECIAL")))
  (set self.userComment (self.request:getParameter OrderData.CUSTOMERCOMMENT))
  (set self.userCancelComment (self.request:getParameter OrderData.CUSTOMERCANCELCOMMENT))
  (set self.storeComment (self.request:getParameter OrderData.STORECOMMENT))
  (set self.storeCancelComment (self.request:getParameter OrderData.STORECANCELCOMMENT)))
(java_overload UpdateOrderHelper "getFormData" 0 nil "")
(fn UpdateOrderHelper.update [self]
  (var jf_ret_32 false)
  (var jf_val_32 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var success "Successful update")
      (var orderHashMap (: (StdUtil.getInstance) "createHashMap"))
      (var whereHashMap (: (StdUtil.getInstance) "createHashMap"))
      (orderHashMap:put (. (EntryData.getInstance) "ID") self.entryId)
      (orderHashMap:put OrderData.ID self.orderId)
      (orderHashMap:put UserData.USERNAME self.userName)
      (orderHashMap:put (. (StoreFrontData.getInstance) "NAME") self.storeName)
      (orderHashMap:put OrderHistoryData.SHIPPEDDATE self.shipDate)
      (orderHashMap:put OrderHistoryData.ORDERDATE self.orderDate)
      (orderHashMap:put OrderHistoryData.TRANSDATE self.transDate)
      (orderHashMap:put OrderHistoryData.CANCELDATE self.cancelDate)
      (orderHashMap:put OrderHistoryData.STATUS self.status)
      (orderHashMap:put PaymentData.METHOD self.paymentMethod)
      (orderHashMap:put PaymentData.NAME self.name_f)
      (orderHashMap:put PaymentData.TYPE self.type)
      (orderHashMap:put PaymentData.EXPIRATION self.expiration)
      (orderHashMap:put BillingAddressData.NAME self.billingName)
      (orderHashMap:put BillingAddressData.STREET self.billingStreet)
      (orderHashMap:put BillingAddressData.CITY self.billingCity)
      (orderHashMap:put BillingAddressData.STATE self.billingState)
      (orderHashMap:put BillingAddressData.CODE self.billingCode)
      (orderHashMap:put BillingAddressData.COUNTRY self.billingCountry)
      (orderHashMap:put ShippingAddressData.NAME self.shippingName)
      (orderHashMap:put ShippingAddressData.STREET self.shippingStreet)
      (orderHashMap:put ShippingAddressData.CITY self.shippingCity)
      (orderHashMap:put ShippingAddressData.STATE self.shippingState)
      (orderHashMap:put ShippingAddressData.CODE self.shippingCode)
      (orderHashMap:put ShippingAddressData.COUNTRY self.shippingCountry)
      (orderHashMap:put ShippingMethodData.NAME self.shippingMethodName)
      (orderHashMap:put OrderHistoryData.SUBTOTAL self.subTotal)
      (orderHashMap:put OrderHistoryData.SHIPPINGCOST self.shippingCost)
      (orderHashMap:put OrderHistoryData.TAX self.tax)
      (orderHashMap:put OrderHistoryData.TOTAL self.total)
      (orderHashMap:put (. (EntryData.getInstance) "SPECIAL") self.special)
      (orderHashMap:put OrderData.CUSTOMERCOMMENT self.userComment)
      (orderHashMap:put OrderData.CUSTOMERCANCELCOMMENT self.userCancelComment)
      (orderHashMap:put OrderData.STORECOMMENT self.storeComment)
      (orderHashMap:put OrderData.STORECANCELCOMMENT self.storeCancelComment)
      (whereHashMap:put OrderData.ID self.orderId)
      (: (OrderHistoryEntityFactory.getInstance) "update" whereHashMap orderHashMap)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGS"))
        (do
          (self.logUtil:putF success self "update()")))
      (do
        (values "__jreturn" success)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var error "Failed to update order table")
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "update()" e)))
          (set jf_ret_32 true) (set jf_val_32 error)))))
  (if jf_ret_32 jf_val_32
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload UpdateOrderHelper "update" 0 nil "")
UpdateOrderHelper

