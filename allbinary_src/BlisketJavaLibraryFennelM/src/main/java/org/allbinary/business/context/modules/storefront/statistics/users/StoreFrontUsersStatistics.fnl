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
;; package org.allbinary.business.context.modules.storefront.statistics.users
(var StoreFrontUsersStatistics {})
(tset package.loaded "org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatistics" StoreFrontUsersStatistics)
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
(var Set (java_lazy "java.util.Set"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var UserInterface (java_lazy "org.allbinary.business.user.UserInterface"))
(var UserRole (java_lazy "org.allbinary.business.user.role.UserRole"))
(var UserEntityFactory (java_lazy "org.allbinary.data.tables.user.UserEntityFactory"))
(var UserEntityInterface (java_lazy "org.allbinary.data.tables.user.UserEntityInterface"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var StoreFrontUsersStatisticsInterface (require "org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsInterface"))
(var StoreFrontUsersStatisticsData (java_lazy "org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsData"))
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
(set StoreFrontUsersStatistics.__index StoreFrontUsersStatistics)
(set StoreFrontUsersStatistics.className "StoreFrontUsersStatistics")
(set StoreFrontUsersStatistics.javaClassName "org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatistics")
(set StoreFrontUsersStatistics.java_implements " StoreFrontUsersStatisticsInterface ")
(do
  (set StoreFrontUsersStatistics.java_interfaces (fn []
      [StoreFrontUsersStatisticsInterface])))
(fn StoreFrontUsersStatistics._init_fields [self]
  (if (= self.totalNumberOfUsers_pStoreFrontUsersStatistics nil)
    (do
      (set self.totalNumberOfUsers_pStoreFrontUsersStatistics nil)))
  (if (= self.totalUsersByRoleHashMap_pStoreFrontUsersStatistics nil)
    (do
      (set self.totalUsersByRoleHashMap_pStoreFrontUsersStatistics nil))))
(fn StoreFrontUsersStatistics._jinit [self storeFrontInterface]
  (StoreFrontUsersStatistics._init_fields self)
  (set self.totalUsersByRoleHashMap_pStoreFrontUsersStatistics (: (StdUtil.getInstance) "createHashMap"))
  (var userEntityInterface (UserEntityFactory.getInstance))
  (var userVector (userEntityInterface:getCustomers))
  (set self.totalNumberOfUsers_pStoreFrontUsersStatistics (userVector:size))
  (var size (userVector:size))
  (for [index 0 (- size 1)]
    (var userInterface (userVector:get index))
    (var nextUserRole (userInterface:getRole))
    (var currentNumberOfUsersForRole (self:getNewTotal nextUserRole))
    (self.totalUsersByRoleHashMap_pStoreFrontUsersStatistics:put nextUserRole currentNumberOfUsersForRole))
  self)
(fn StoreFrontUsersStatistics.new [...]
  (var self (setmetatable {} StoreFrontUsersStatistics))
  (StoreFrontUsersStatistics._jinit self ...)
  self)
(fn StoreFrontUsersStatistics.getNewTotal [self userRole]
  (var numberOfUsersForRoleLong (self.totalUsersByRoleHashMap_pStoreFrontUsersStatistics:get userRole))
  (if (rawequal numberOfUsersForRoleLong nil)
    (do
      (set numberOfUsersForRoleLong 0)))
  (+ ((. (require "allbinary_java") "number_value") numberOfUsersForRoleLong "longValue") 1))
(fn StoreFrontUsersStatistics.getNumberOfUsers [self]
  self.totalNumberOfUsers_pStoreFrontUsersStatistics)
(fn StoreFrontUsersStatistics.getNumberOfUsersByRole [self role]
  (var totalForRole (self.totalUsersByRoleHashMap_pStoreFrontUsersStatistics:get role))
  totalForRole)
(fn StoreFrontUsersStatistics.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put (. (StoreFrontUsersStatisticsData.getInstance) "NUMBEROFUSERS") ((. (require "allbinary_java") "to_string") (self:getNumberOfUsers)))
  (var setOfUserRoles (self.totalUsersByRoleHashMap_pStoreFrontUsersStatistics:keySet))
  (var nextUserRole nil)
  (var userRoleArray (setOfUserRoles:toArray))
  (var size (or userRoleArray.n (length userRoleArray)))
  (for [index 0 (- size 1)]
    (set nextUserRole (. userRoleArray (+ index 1)))
    (var totalForRole (self.totalUsersByRoleHashMap_pStoreFrontUsersStatistics:get nextUserRole))
    (hashMap:put ((. (require "allbinary_java") "to_string") nextUserRole) ((. (require "allbinary_java") "to_string") totalForRole)))
  hashMap)
(fn StoreFrontUsersStatistics.toVector [self]
  nil)
(fn StoreFrontUsersStatistics.getKey [self]
  nil)
StoreFrontUsersStatistics

