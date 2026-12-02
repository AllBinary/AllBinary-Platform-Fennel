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
(set StoreFrontUsersStatistics.__index StoreFrontUsersStatistics)
(set StoreFrontUsersStatistics.className "StoreFrontUsersStatistics")
(set StoreFrontUsersStatistics.javaClassName "org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatistics")
(set StoreFrontUsersStatistics.java_implements " StoreFrontUsersStatisticsInterface ")
(do
  (set StoreFrontUsersStatistics.java_interfaces (fn []
      [StoreFrontUsersStatisticsInterface])))
(fn StoreFrontUsersStatistics._init_fields [self]
  (if (= self.totalNumberOfUsers nil)
    (do
      (set self.totalNumberOfUsers nil)))
  (if (= self.totalUsersByRoleHashMap nil)
    (do
      (set self.totalUsersByRoleHashMap nil))))
(fn StoreFrontUsersStatistics._jinit [self storeFrontInterface]
  (StoreFrontUsersStatistics._init_fields self)
  (set self.totalUsersByRoleHashMap (: (StdUtil.getInstance) "createHashMap"))
  (var userEntityInterface (UserEntityFactory.getInstance))
  (var userVector (userEntityInterface:getCustomers))
  (set self.totalNumberOfUsers (userVector:size))
  (var size (userVector:size))
  (for [index 0 (- size 1)]
    (var userInterface (userVector:get index))
    (var nextUserRole (userInterface:getRole))
    (var currentNumberOfUsersForRole (self:getNewTotal nextUserRole))
    (self.totalUsersByRoleHashMap:put nextUserRole currentNumberOfUsersForRole))
  self)
(fn StoreFrontUsersStatistics.new [...]
  (var self (setmetatable {} StoreFrontUsersStatistics))
  (StoreFrontUsersStatistics._jinit self ...)
  self)
(fn StoreFrontUsersStatistics.getNewTotal [self userRole]
  (var numberOfUsersForRoleLong (self.totalUsersByRoleHashMap:get userRole))
  (if (rawequal numberOfUsersForRoleLong nil)
    (do
      (set numberOfUsersForRoleLong 0)))
  (+ ((. (require "allbinary_java") "number_value") numberOfUsersForRoleLong "longValue") 1))
(fn StoreFrontUsersStatistics.getNumberOfUsers [self]
  self.totalNumberOfUsers)
(fn StoreFrontUsersStatistics.getNumberOfUsersByRole [self role]
  (var totalForRole (self.totalUsersByRoleHashMap:get role))
  totalForRole)
(fn StoreFrontUsersStatistics.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put (. (StoreFrontUsersStatisticsData.getInstance) "NUMBEROFUSERS") (tostring (self:getNumberOfUsers)))
  (var setOfUserRoles (self.totalUsersByRoleHashMap:keySet))
  (var nextUserRole nil)
  (var userRoleArray (setOfUserRoles:toArray))
  (var size (or userRoleArray.n (length userRoleArray)))
  (for [index 0 (- size 1)]
    (set nextUserRole (. userRoleArray (+ index 1)))
    (var totalForRole (self.totalUsersByRoleHashMap:get nextUserRole))
    (hashMap:put (tostring nextUserRole) (tostring totalForRole)))
  hashMap)
(fn StoreFrontUsersStatistics.toVector [self]
  nil)
(fn StoreFrontUsersStatistics.getKey [self]
  nil)
StoreFrontUsersStatistics

