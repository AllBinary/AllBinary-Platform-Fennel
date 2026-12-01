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
(set UserRoleFactory.__index UserRoleFactory)
(set UserRoleFactory.className "UserRoleFactory")
(set UserRoleFactory.javaClassName "org.allbinary.business.user.role.UserRoleFactory")
(fn UserRoleFactory._init_fields [self]
  (set self.basicUserRoleFactory (BasicUserRoleFactory.getInstance))
  (set self.INSTALLER (UserRoleB.new self.basicUserRoleFactory.INSTALLER nil))
  (set self.ADMINISTRATOR (UserRoleB.new self.basicUserRoleFactory.ADMINISTRATOR (AdminUserFactory.new)))
  (set self.CUSTOMER (UserRoleB.new self.basicUserRoleFactory.CUSTOMER (UserFactory.new)))
  (set self.SUBSCRIBERCUSTOMER (UserRoleB.new self.basicUserRoleFactory.SUBSCRIBERCUSTOMER (SubscriberUserFactory.new)))
  (set self.WHOLESALECUSTOMER (UserRoleB.new self.basicUserRoleFactory.WHOLESALECUSTOMER (WholesaleUserFactory.new)))
  (set self.STOREMANAGER (UserRoleB.new self.basicUserRoleFactory.STOREMANAGER (StoreAdminUserFactory.new)))
  (set self.PRODUCTMANAGER (UserRoleB.new self.basicUserRoleFactory.PRODUCTMANAGER (ProductStoreAdminUserFactory.new)))
  (set self.CUSTOMERMANAGER (UserRoleB.new self.basicUserRoleFactory.CUSTOMERMANAGER (CustomerStoreAdminUserFactory.new)))
  (set self.PAYMENTMANAGER (UserRoleB.new self.basicUserRoleFactory.PAYMENTMANAGER (PaymentStoreAdminUserFactory.new)))
  (set self.ORDERMANAGER (UserRoleB.new self.basicUserRoleFactory.ORDERMANAGER (OrderStoreAdminUserFactory.new)))
  (set self.WEBMANAGER (UserRoleB.new self.basicUserRoleFactory.WEBMANAGER (WebStoreAdminUserFactory.new)))
  (set self.REVIEWER (UserRoleB.new self.basicUserRoleFactory.REVIEWER (ReviewOrderStoreAdminUserFactory.new)))
  (set self.SHIPPING (UserRoleB.new self.basicUserRoleFactory.SHIPPING (ShipOrderStoreAdminUserFactory.new)))
  (set self.ADJUSTER (UserRoleB.new self.basicUserRoleFactory.ADJUSTER (AdjustOrderStoreAdminUserFactory.new)))
  (set self.WORKFLOWEDITOR (UserRoleB.new self.basicUserRoleFactory.WORKFLOWEDITOR (WorkflowEditorWebStoreAdminUserFactory.new)))
  (set self.WIZARD (UserRoleB.new self.basicUserRoleFactory.WIZARD (WizardWebStoreAdminUserFactory.new)))
  (set self.VIEWEDITOR (UserRoleB.new self.basicUserRoleFactory.VIEWEDITOR (ViewEditorWebStoreAdminUserFactory.new))))
(fn UserRoleFactory._jinit [self]
  (UserRoleFactory._init_fields self)
  self)
(fn UserRoleFactory.new []
  (UserRoleFactory._jinit (setmetatable {} UserRoleFactory)))
(fn UserRoleFactory.getInstance []
  UserRoleFactory.instance_f)
(set UserRoleFactory.instance_f (UserRoleFactory.new))
UserRoleFactory

