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
(var BasicUserRoleFactory {})
(tset package.loaded "org.allbinary.business.user.role.BasicUserRoleFactory" BasicUserRoleFactory)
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
(var BasicUserRole (java_lazy "org.allbinary.business.user.role.BasicUserRole"))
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
(set BasicUserRoleFactory.__index BasicUserRoleFactory)
(set BasicUserRoleFactory.className "BasicUserRoleFactory")
(set BasicUserRoleFactory.javaClassName "org.allbinary.business.user.role.BasicUserRoleFactory")
(fn BasicUserRoleFactory._init_fields [self]
  (set self.INACTIVITYTIMEOUT 360000000)
  (set self.CUSTOMERTIMEOUT 360000000)
  (set self.CUSTOMERMAXSESSIONTIME 360000000)
  (set self.MAXSESSIONTIME 360000000)
  (set self.INSTALLER (BasicUserRole.new "Installer" 16 self.MAXSESSIONTIME self.INACTIVITYTIMEOUT))
  (set self.ADMINISTRATOR (BasicUserRole.new "Administrator" 0 self.MAXSESSIONTIME self.INACTIVITYTIMEOUT))
  (set self.CUSTOMER (BasicUserRole.new "CustomerUser" "Customer User" 1 self.CUSTOMERTIMEOUT self.CUSTOMERMAXSESSIONTIME))
  (set self.SUBSCRIBERCUSTOMER (BasicUserRole.new "SubscriberUser" "Subscriber User" 2 self.CUSTOMERTIMEOUT self.CUSTOMERMAXSESSIONTIME))
  (set self.WHOLESALECUSTOMER (BasicUserRole.new "WholesaleUser" "Wholesale User" 3 self.CUSTOMERTIMEOUT self.CUSTOMERMAXSESSIONTIME))
  (set self.STOREMANAGER (BasicUserRole.new "StoreManager" "Store Manager" 4 self.MAXSESSIONTIME self.INACTIVITYTIMEOUT))
  (set self.PRODUCTMANAGER (BasicUserRole.new "ProductManager" "Product Manager" 5 self.MAXSESSIONTIME self.INACTIVITYTIMEOUT))
  (set self.CUSTOMERMANAGER (BasicUserRole.new "UserManager" "User Manager" 6 self.MAXSESSIONTIME self.INACTIVITYTIMEOUT))
  (set self.PAYMENTMANAGER (BasicUserRole.new "PaymentManager" "Payment Manager" 7 self.MAXSESSIONTIME self.INACTIVITYTIMEOUT))
  (set self.ORDERMANAGER (BasicUserRole.new "OrderManager" "Order Manager" 8 self.MAXSESSIONTIME self.INACTIVITYTIMEOUT))
  (set self.WEBMANAGER (BasicUserRole.new "WebManager" "Web Manager" 9 self.MAXSESSIONTIME self.INACTIVITYTIMEOUT))
  (set self.REVIEWER (BasicUserRole.new "Reviewer" 10 self.MAXSESSIONTIME self.INACTIVITYTIMEOUT))
  (set self.SHIPPING (BasicUserRole.new "Shipping" 11 self.MAXSESSIONTIME self.INACTIVITYTIMEOUT))
  (set self.ADJUSTER (BasicUserRole.new "Adjuster" 12 self.MAXSESSIONTIME self.INACTIVITYTIMEOUT))
  (set self.WORKFLOWEDITOR (BasicUserRole.new "WorkFlowEditor" "WorkFlow Editor" 13 self.MAXSESSIONTIME self.INACTIVITYTIMEOUT))
  (set self.WIZARD (BasicUserRole.new "WizardUser" "Wizard User" 14 self.MAXSESSIONTIME self.INACTIVITYTIMEOUT))
  (set self.VIEWEDITOR (BasicUserRole.new "ViewEditor" "View Editor" 15 self.MAXSESSIONTIME self.INACTIVITYTIMEOUT)))
(fn BasicUserRoleFactory._jinit [self]
  (BasicUserRoleFactory._init_fields self)
  self)
(fn BasicUserRoleFactory.new []
  (BasicUserRoleFactory._jinit (setmetatable {} BasicUserRoleFactory)))
(fn BasicUserRoleFactory.getInstance []
  BasicUserRoleFactory.instance_f)
(set BasicUserRoleFactory.instance_f (BasicUserRoleFactory.new))
BasicUserRoleFactory

