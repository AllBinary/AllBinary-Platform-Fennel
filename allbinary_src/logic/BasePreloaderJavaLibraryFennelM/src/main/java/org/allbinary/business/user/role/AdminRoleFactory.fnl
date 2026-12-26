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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var BasicUserRoleFactory (java_lazy "org.allbinary.business.user.role.BasicUserRoleFactory"))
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
(set AdminRoleFactory.__index AdminRoleFactory)
(set AdminRoleFactory.className "AdminRoleFactory")
(set AdminRoleFactory.javaClassName "org.allbinary.business.user.role.AdminRoleFactory")
(fn AdminRoleFactory._init_fields [self]
  (set self.adminRoles_pAdminRoleFactory (BasicArrayListD.new))
  (set self.storeAdminRoles_pAdminRoleFactory (BasicArrayListD.new))
  (set self.storeManagementRoles_pAdminRoleFactory (BasicArrayListD.new))
  (set self.productManagementRoles_pAdminRoleFactory (BasicArrayListD.new))
  (set self.reviewManagementRoles_pAdminRoleFactory (BasicArrayListD.new))
  (set self.customerManagementRoles_pAdminRoleFactory (BasicArrayListD.new))
  (set self.workflowManagementRoles_pAdminRoleFactory (BasicArrayListD.new))
  (set self.orderManagementRoles_pAdminRoleFactory (BasicArrayListD.new))
  (set self.adjusterManagementRoles_pAdminRoleFactory (BasicArrayListD.new))
  (set self.shippingManagementRoles_pAdminRoleFactory (BasicArrayListD.new))
  (set self.webManagementRoles_pAdminRoleFactory (BasicArrayListD.new)))
(fn AdminRoleFactory.getInstance []
  AdminRoleFactory.instance_f)
(fn AdminRoleFactory._jinit [self]
  (AdminRoleFactory._init_fields self)
  (var basicUserRoleFactory (BasicUserRoleFactory.getInstance))
  (self.adminRoles_pAdminRoleFactory:add basicUserRoleFactory.ADMINISTRATOR)
  (self.storeAdminRoles_pAdminRoleFactory:add basicUserRoleFactory.ADMINISTRATOR)
  (self.storeAdminRoles_pAdminRoleFactory:add basicUserRoleFactory.STOREMANAGER)
  (self.storeManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.ADMINISTRATOR)
  (self.storeManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.STOREMANAGER)
  (self.storeManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.CUSTOMERMANAGER)
  (self.storeManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.ADJUSTER)
  (self.storeManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.PRODUCTMANAGER)
  (self.storeManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.REVIEWER)
  (self.storeManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.SHIPPING)
  (self.productManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.ADMINISTRATOR)
  (self.productManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.STOREMANAGER)
  (self.productManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.PRODUCTMANAGER)
  (self.reviewManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.ADMINISTRATOR)
  (self.reviewManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.STOREMANAGER)
  (self.reviewManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.REVIEWER)
  (self.customerManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.ADMINISTRATOR)
  (self.customerManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.STOREMANAGER)
  (self.customerManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.CUSTOMERMANAGER)
  (self.workflowManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.ADMINISTRATOR)
  (self.workflowManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.STOREMANAGER)
  (self.workflowManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.WORKFLOWEDITOR)
  (self.orderManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.ADMINISTRATOR)
  (self.orderManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.STOREMANAGER)
  (self.adjusterManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.ADMINISTRATOR)
  (self.adjusterManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.STOREMANAGER)
  (self.adjusterManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.ADJUSTER)
  (self.shippingManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.ADMINISTRATOR)
  (self.shippingManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.STOREMANAGER)
  (self.shippingManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.SHIPPING)
  (self.webManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.ADMINISTRATOR)
  (self.webManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.STOREMANAGER)
  (self.webManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.WEBMANAGER)
  (self.webManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.WORKFLOWEDITOR)
  (self.webManagementRoles_pAdminRoleFactory:add basicUserRoleFactory.VIEWEDITOR)
  self)
(fn AdminRoleFactory.new [...]
  (var self (setmetatable {} AdminRoleFactory))
  (AdminRoleFactory._jinit self ...)
  self)
(fn AdminRoleFactory.getProductManagementRoles [self]
  self.productManagementRoles_pAdminRoleFactory)
(fn AdminRoleFactory.getAdminRoles [self]
  self.adminRoles_pAdminRoleFactory)
(fn AdminRoleFactory.getStoreAdminRoles [self]
  self.storeAdminRoles_pAdminRoleFactory)
(fn AdminRoleFactory.getStoreManagementRoles [self]
  self.storeManagementRoles_pAdminRoleFactory)
(fn AdminRoleFactory.getReviewManagementRoles [self]
  self.reviewManagementRoles_pAdminRoleFactory)
(fn AdminRoleFactory.getCustomerManagementRoles [self]
  self.customerManagementRoles_pAdminRoleFactory)
(fn AdminRoleFactory.getWorkflowManagementRoles [self]
  self.workflowManagementRoles_pAdminRoleFactory)
(fn AdminRoleFactory.getWebManagementRoles [self]
  self.webManagementRoles_pAdminRoleFactory)
(fn AdminRoleFactory.getShippingManagementRoles [self]
  self.shippingManagementRoles_pAdminRoleFactory)
(fn AdminRoleFactory.getAdjusterManagementRoles [self]
  self.adjusterManagementRoles_pAdminRoleFactory)
(fn AdminRoleFactory.getOrderManagementRoles [self]
  self.orderManagementRoles_pAdminRoleFactory)
(set AdminRoleFactory.instance_f (AdminRoleFactory.new))
AdminRoleFactory

