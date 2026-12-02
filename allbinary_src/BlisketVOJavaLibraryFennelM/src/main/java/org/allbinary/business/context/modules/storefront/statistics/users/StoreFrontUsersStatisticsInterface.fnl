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
(var StoreFrontUsersStatisticsInterface {})
(tset package.loaded "org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsInterface" StoreFrontUsersStatisticsInterface)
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
(var TableMappingInterface (require "org.allbinary.data.tables.TableMappingInterface"))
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
(set StoreFrontUsersStatisticsInterface.__index StoreFrontUsersStatisticsInterface)
(set StoreFrontUsersStatisticsInterface.className "StoreFrontUsersStatisticsInterface")
(set StoreFrontUsersStatisticsInterface.javaClassName "org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsInterface")
(setmetatable StoreFrontUsersStatisticsInterface {"__index" TableMappingInterface})
(do
  (set StoreFrontUsersStatisticsInterface.java_interfaces (fn []
      [TableMappingInterface])))
(fn StoreFrontUsersStatisticsInterface.getNumberOfUsers [self]
  (error "abstract method getNumberOfUsers")
  (values))
(fn StoreFrontUsersStatisticsInterface.getNumberOfUsersByRole [self role]
  (error "abstract method getNumberOfUsersByRole")
  (values))
StoreFrontUsersStatisticsInterface

