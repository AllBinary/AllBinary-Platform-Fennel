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
(var AdminRoleFactory {})
(tset package.loaded "org.allbinary.business.user.role.AdminRoleFactory" AdminRoleFactory)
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
(var BasicUserRoleFactory (java_lazy "org.allbinary.business.user.role.BasicUserRoleFactory"))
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
(set AdminRoleFactory.__index AdminRoleFactory)
(set AdminRoleFactory.className "AdminRoleFactory")
(set AdminRoleFactory.javaClassName "org.allbinary.business.user.role.AdminRoleFactory")
(fn AdminRoleFactory._init_fields [self]
  (set self.adminRoles (BasicArrayListD.new))
  (set self.storeAdminRoles (BasicArrayListD.new))
  (set self.storeManagementRoles (BasicArrayListD.new))
  (set self.productManagementRoles (BasicArrayListD.new))
  (set self.reviewManagementRoles (BasicArrayListD.new))
  (set self.customerManagementRoles (BasicArrayListD.new))
  (set self.workflowManagementRoles (BasicArrayListD.new))
  (set self.orderManagementRoles (BasicArrayListD.new))
  (set self.adjusterManagementRoles (BasicArrayListD.new))
  (set self.shippingManagementRoles (BasicArrayListD.new))
  (set self.webManagementRoles (BasicArrayListD.new)))
(fn AdminRoleFactory.getInstance []
  AdminRoleFactory.instance_f)
(fn AdminRoleFactory._jinit [self]
  (AdminRoleFactory._init_fields self)
  (var basicUserRoleFactory (BasicUserRoleFactory.getInstance))
  (self.adminRoles:add basicUserRoleFactory.ADMINISTRATOR)
  (self.storeAdminRoles:add basicUserRoleFactory.ADMINISTRATOR)
  (self.storeAdminRoles:add basicUserRoleFactory.STOREMANAGER)
  (self.storeManagementRoles:add basicUserRoleFactory.ADMINISTRATOR)
  (self.storeManagementRoles:add basicUserRoleFactory.STOREMANAGER)
  (self.storeManagementRoles:add basicUserRoleFactory.CUSTOMERMANAGER)
  (self.storeManagementRoles:add basicUserRoleFactory.ADJUSTER)
  (self.storeManagementRoles:add basicUserRoleFactory.PRODUCTMANAGER)
  (self.storeManagementRoles:add basicUserRoleFactory.REVIEWER)
  (self.storeManagementRoles:add basicUserRoleFactory.SHIPPING)
  (self.productManagementRoles:add basicUserRoleFactory.ADMINISTRATOR)
  (self.productManagementRoles:add basicUserRoleFactory.STOREMANAGER)
  (self.productManagementRoles:add basicUserRoleFactory.PRODUCTMANAGER)
  (self.reviewManagementRoles:add basicUserRoleFactory.ADMINISTRATOR)
  (self.reviewManagementRoles:add basicUserRoleFactory.STOREMANAGER)
  (self.reviewManagementRoles:add basicUserRoleFactory.REVIEWER)
  (self.customerManagementRoles:add basicUserRoleFactory.ADMINISTRATOR)
  (self.customerManagementRoles:add basicUserRoleFactory.STOREMANAGER)
  (self.customerManagementRoles:add basicUserRoleFactory.CUSTOMERMANAGER)
  (self.workflowManagementRoles:add basicUserRoleFactory.ADMINISTRATOR)
  (self.workflowManagementRoles:add basicUserRoleFactory.STOREMANAGER)
  (self.workflowManagementRoles:add basicUserRoleFactory.WORKFLOWEDITOR)
  (self.orderManagementRoles:add basicUserRoleFactory.ADMINISTRATOR)
  (self.orderManagementRoles:add basicUserRoleFactory.STOREMANAGER)
  (self.adjusterManagementRoles:add basicUserRoleFactory.ADMINISTRATOR)
  (self.adjusterManagementRoles:add basicUserRoleFactory.STOREMANAGER)
  (self.adjusterManagementRoles:add basicUserRoleFactory.ADJUSTER)
  (self.shippingManagementRoles:add basicUserRoleFactory.ADMINISTRATOR)
  (self.shippingManagementRoles:add basicUserRoleFactory.STOREMANAGER)
  (self.shippingManagementRoles:add basicUserRoleFactory.SHIPPING)
  (self.webManagementRoles:add basicUserRoleFactory.ADMINISTRATOR)
  (self.webManagementRoles:add basicUserRoleFactory.STOREMANAGER)
  (self.webManagementRoles:add basicUserRoleFactory.WEBMANAGER)
  (self.webManagementRoles:add basicUserRoleFactory.WORKFLOWEDITOR)
  (self.webManagementRoles:add basicUserRoleFactory.VIEWEDITOR)
  self)
(fn AdminRoleFactory.new [...]
  (var self (setmetatable {} AdminRoleFactory))
  (AdminRoleFactory._jinit self ...)
  self)
(fn AdminRoleFactory.getProductManagementRoles [self]
  self.productManagementRoles)
(fn AdminRoleFactory.getAdminRoles [self]
  self.adminRoles)
(fn AdminRoleFactory.getStoreAdminRoles [self]
  self.storeAdminRoles)
(fn AdminRoleFactory.getStoreManagementRoles [self]
  self.storeManagementRoles)
(fn AdminRoleFactory.getReviewManagementRoles [self]
  self.reviewManagementRoles)
(fn AdminRoleFactory.getCustomerManagementRoles [self]
  self.customerManagementRoles)
(fn AdminRoleFactory.getWorkflowManagementRoles [self]
  self.workflowManagementRoles)
(fn AdminRoleFactory.getWebManagementRoles [self]
  self.webManagementRoles)
(fn AdminRoleFactory.getShippingManagementRoles [self]
  self.shippingManagementRoles)
(fn AdminRoleFactory.getAdjusterManagementRoles [self]
  self.adjusterManagementRoles)
(fn AdminRoleFactory.getOrderManagementRoles [self]
  self.orderManagementRoles)
(set AdminRoleFactory.instance_f (AdminRoleFactory.new))
AdminRoleFactory

