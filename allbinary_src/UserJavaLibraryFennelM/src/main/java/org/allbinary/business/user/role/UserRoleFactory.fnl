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
;; package org.allbinary.business.user.role
(var UserRoleFactory {})
(tset package.loaded "org.allbinary.business.user.role.UserRoleFactory" UserRoleFactory)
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
(var UserFactory (java_lazy "org.allbinary.business.user.modules.UserFactory"))
(var AdminUserFactory (java_lazy "org.allbinary.business.user.modules.admin.AdminUserFactory"))
(var StoreAdminUserFactory (java_lazy "org.allbinary.business.user.modules.admin.store.StoreAdminUserFactory"))
(var CustomerStoreAdminUserFactory (java_lazy "org.allbinary.business.user.modules.admin.store.customer.CustomerStoreAdminUserFactory"))
(var OrderStoreAdminUserFactory (java_lazy "org.allbinary.business.user.modules.admin.store.order.OrderStoreAdminUserFactory"))
(var AdjustOrderStoreAdminUserFactory (java_lazy "org.allbinary.business.user.modules.admin.store.order.adjust.AdjustOrderStoreAdminUserFactory"))
(var ReviewOrderStoreAdminUserFactory (java_lazy "org.allbinary.business.user.modules.admin.store.order.review.ReviewOrderStoreAdminUserFactory"))
(var ShipOrderStoreAdminUserFactory (java_lazy "org.allbinary.business.user.modules.admin.store.order.ship.ShipOrderStoreAdminUserFactory"))
(var PaymentStoreAdminUserFactory (java_lazy "org.allbinary.business.user.modules.admin.store.payment.PaymentStoreAdminUserFactory"))
(var ProductStoreAdminUserFactory (java_lazy "org.allbinary.business.user.modules.admin.store.product.ProductStoreAdminUserFactory"))
(var WebStoreAdminUserFactory (java_lazy "org.allbinary.business.user.modules.admin.store.web.WebStoreAdminUserFactory"))
(var ViewEditorWebStoreAdminUserFactory (java_lazy "org.allbinary.business.user.modules.admin.store.web.view.editor.ViewEditorWebStoreAdminUserFactory"))
(var WizardWebStoreAdminUserFactory (java_lazy "org.allbinary.business.user.modules.admin.store.web.wizard.WizardWebStoreAdminUserFactory"))
(var WorkflowEditorWebStoreAdminUserFactory (java_lazy "org.allbinary.business.user.modules.admin.store.web.workflow.editor.WorkflowEditorWebStoreAdminUserFactory"))
(var SubscriberUserFactory (java_lazy "org.allbinary.business.user.modules.customer.subscriber.SubscriberUserFactory"))
(var WholesaleUserFactory (java_lazy "org.allbinary.business.user.modules.customer.wholesale.WholesaleUserFactory"))
(var BasicUserRoleFactory (java_lazy "org.allbinary.business.user.role.BasicUserRoleFactory"))
(var UserRole (java_lazy "org.allbinary.business.user.role.UserRole"))
(var UserRoleB (java_lazy "org.allbinary.business.user.role.UserRoleB"))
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
(set UserRoleFactory.__index UserRoleFactory)
(set UserRoleFactory.className "UserRoleFactory")
(set UserRoleFactory.javaClassName "org.allbinary.business.user.role.UserRoleFactory")
(fn UserRoleFactory._init_fields [self]
  (set self.basicUserRoleFactory_pUserRoleFactory (BasicUserRoleFactory.getInstance))
  (set self.INSTALLER (UserRoleB.new self.basicUserRoleFactory_pUserRoleFactory.INSTALLER nil))
  (set self.ADMINISTRATOR (UserRoleB.new self.basicUserRoleFactory_pUserRoleFactory.ADMINISTRATOR (AdminUserFactory.new)))
  (set self.CUSTOMER (UserRoleB.new self.basicUserRoleFactory_pUserRoleFactory.CUSTOMER (UserFactory.new)))
  (set self.SUBSCRIBERCUSTOMER (UserRoleB.new self.basicUserRoleFactory_pUserRoleFactory.SUBSCRIBERCUSTOMER (SubscriberUserFactory.new)))
  (set self.WHOLESALECUSTOMER (UserRoleB.new self.basicUserRoleFactory_pUserRoleFactory.WHOLESALECUSTOMER (WholesaleUserFactory.new)))
  (set self.STOREMANAGER (UserRoleB.new self.basicUserRoleFactory_pUserRoleFactory.STOREMANAGER (StoreAdminUserFactory.new)))
  (set self.PRODUCTMANAGER (UserRoleB.new self.basicUserRoleFactory_pUserRoleFactory.PRODUCTMANAGER (ProductStoreAdminUserFactory.new)))
  (set self.CUSTOMERMANAGER (UserRoleB.new self.basicUserRoleFactory_pUserRoleFactory.CUSTOMERMANAGER (CustomerStoreAdminUserFactory.new)))
  (set self.PAYMENTMANAGER (UserRoleB.new self.basicUserRoleFactory_pUserRoleFactory.PAYMENTMANAGER (PaymentStoreAdminUserFactory.new)))
  (set self.ORDERMANAGER (UserRoleB.new self.basicUserRoleFactory_pUserRoleFactory.ORDERMANAGER (OrderStoreAdminUserFactory.new)))
  (set self.WEBMANAGER (UserRoleB.new self.basicUserRoleFactory_pUserRoleFactory.WEBMANAGER (WebStoreAdminUserFactory.new)))
  (set self.REVIEWER (UserRoleB.new self.basicUserRoleFactory_pUserRoleFactory.REVIEWER (ReviewOrderStoreAdminUserFactory.new)))
  (set self.SHIPPING (UserRoleB.new self.basicUserRoleFactory_pUserRoleFactory.SHIPPING (ShipOrderStoreAdminUserFactory.new)))
  (set self.ADJUSTER (UserRoleB.new self.basicUserRoleFactory_pUserRoleFactory.ADJUSTER (AdjustOrderStoreAdminUserFactory.new)))
  (set self.WORKFLOWEDITOR (UserRoleB.new self.basicUserRoleFactory_pUserRoleFactory.WORKFLOWEDITOR (WorkflowEditorWebStoreAdminUserFactory.new)))
  (set self.WIZARD (UserRoleB.new self.basicUserRoleFactory_pUserRoleFactory.WIZARD (WizardWebStoreAdminUserFactory.new)))
  (set self.VIEWEDITOR (UserRoleB.new self.basicUserRoleFactory_pUserRoleFactory.VIEWEDITOR (ViewEditorWebStoreAdminUserFactory.new))))
(fn UserRoleFactory._jinit [self]
  (UserRoleFactory._init_fields self)
  self)
(fn UserRoleFactory.new []
  (UserRoleFactory._jinit (setmetatable {} UserRoleFactory)))
(fn UserRoleFactory.getInstance []
  UserRoleFactory.instance_f)
(set UserRoleFactory.instance_f (UserRoleFactory.new))
UserRoleFactory

