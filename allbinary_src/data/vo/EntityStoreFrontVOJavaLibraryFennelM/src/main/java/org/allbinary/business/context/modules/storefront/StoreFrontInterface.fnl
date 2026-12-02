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
;; package org.allbinary.business.context.modules.storefront
(var StoreFrontInterface {})
(tset package.loaded "org.allbinary.business.context.modules.storefront.StoreFrontInterface" StoreFrontInterface)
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
(var ContextConfigurationInterface (java_lazy "org.allbinary.business.context.configuration.ContextConfigurationInterface"))
(var TableMappingInterface (require "org.allbinary.data.tables.TableMappingInterface"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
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
(set StoreFrontInterface.__index StoreFrontInterface)
(set StoreFrontInterface.className "StoreFrontInterface")
(set StoreFrontInterface.javaClassName "org.allbinary.business.context.modules.storefront.StoreFrontInterface")
(setmetatable StoreFrontInterface {"__index" TableMappingInterface})
(do
  (set StoreFrontInterface.java_interfaces (fn []
      [TableMappingInterface])))
(fn StoreFrontInterface.isNameValid [self]
  (error "abstract method isNameValid")
  (values))
(fn StoreFrontInterface.isValid [self]
  (error "abstract method isValid")
  (values))
(fn StoreFrontInterface.nameValidationInfo [self]
  (error "abstract method nameValidationInfo")
  (values))
(fn StoreFrontInterface.validationInfo [self]
  (error "abstract method validationInfo")
  (values))
(fn StoreFrontInterface.getTestHtmlPath [self]
  (error "abstract method getTestHtmlPath")
  (values))
(fn StoreFrontInterface.getCurrentHostName [self]
  (error "abstract method getCurrentHostName")
  (values))
(fn StoreFrontInterface.getCurrentHostNamePath [self]
  (error "abstract method getCurrentHostNamePath")
  (values))
(fn StoreFrontInterface.getCurrentHomeHostName [self]
  (error "abstract method getCurrentHomeHostName")
  (values))
(fn StoreFrontInterface.getCurrentHomeHostNamePath [self]
  (error "abstract method getCurrentHomeHostNamePath")
  (values))
(fn StoreFrontInterface.getName [self]
  (error "abstract method getName")
  (values))
(fn StoreFrontInterface.getBasketName [self]
  (error "abstract method getBasketName")
  (values))
(fn StoreFrontInterface.getHomeHostName [self]
  (error "abstract method getHomeHostName")
  (values))
(fn StoreFrontInterface.getHomeHostNamePath [self]
  (error "abstract method getHomeHostNamePath")
  (values))
(fn StoreFrontInterface.getHostName [self]
  (error "abstract method getHostName")
  (values))
(fn StoreFrontInterface.getHostNamePath [self]
  (error "abstract method getHostNamePath")
  (values))
(fn StoreFrontInterface.getTestHomeHostName [self]
  (error "abstract method getTestHomeHostName")
  (values))
(fn StoreFrontInterface.getTestHomeHostNamePath [self]
  (error "abstract method getTestHomeHostNamePath")
  (values))
(fn StoreFrontInterface.getTestHostName [self]
  (error "abstract method getTestHostName")
  (values))
(fn StoreFrontInterface.getTestHostNamePath [self]
  (error "abstract method getTestHostNamePath")
  (values))
(fn StoreFrontInterface.getStaticPath [self]
  (error "abstract method getStaticPath")
  (values))
(fn StoreFrontInterface.getCategoryPath [self]
  (error "abstract method getCategoryPath")
  (values))
(fn StoreFrontInterface.getSubStores [self]
  (error "abstract method getSubStores")
  (values))
(fn StoreFrontInterface.getTagLocation [self]
  (error "abstract method getTagLocation")
  (values))
(fn StoreFrontInterface.getPackageLocation [self]
  (error "abstract method getPackageLocation")
  (values))
(fn StoreFrontInterface.getInventoryControl [self]
  (error "abstract method getInventoryControl")
  (values))
(fn StoreFrontInterface.getContextConfigurationInterface [self]
  (error "abstract method getContextConfigurationInterface")
  (values))
(fn StoreFrontInterface.setContextConfigurationInterface [self contextConfigurationInterface]
  (error "abstract method setContextConfigurationInterface")
  (values))
(fn StoreFrontInterface.getFtp [self]
  (error "abstract method getFtp")
  (values))
(fn StoreFrontInterface.getFtpPath [self]
  (error "abstract method getFtpPath")
  (values))
(fn StoreFrontInterface.getFtpUserName [self]
  (error "abstract method getFtpUserName")
  (values))
(fn StoreFrontInterface.getFtpPassword [self]
  (error "abstract method getFtpPassword")
  (values))
(fn StoreFrontInterface.getTestFtp [self]
  (error "abstract method getTestFtp")
  (values))
(fn StoreFrontInterface.getTestFtpPath [self]
  (error "abstract method getTestFtpPath")
  (values))
(fn StoreFrontInterface.getTestFtpUserName [self]
  (error "abstract method getTestFtpUserName")
  (values))
(fn StoreFrontInterface.getTestFtpPassword [self]
  (error "abstract method getTestFtpPassword")
  (values))
(fn StoreFrontInterface.getTimeCreated [self]
  (error "abstract method getTimeCreated")
  (values))
(fn StoreFrontInterface.getLastModified [self]
  (error "abstract method getLastModified")
  (values))
(fn StoreFrontInterface.setName [self value]
  (error "abstract method setName")
  (values))
(fn StoreFrontInterface.setBasketName [self value]
  (error "abstract method setBasketName")
  (values))
(fn StoreFrontInterface.setHomeHostName [self value]
  (error "abstract method setHomeHostName")
  (values))
(fn StoreFrontInterface.setHomeHostNamePath [self value]
  (error "abstract method setHomeHostNamePath")
  (values))
(fn StoreFrontInterface.setHostName [self value]
  (error "abstract method setHostName")
  (values))
(fn StoreFrontInterface.setHostNamePath [self value]
  (error "abstract method setHostNamePath")
  (values))
(fn StoreFrontInterface.setTestHomeHostName [self value]
  (error "abstract method setTestHomeHostName")
  (values))
(fn StoreFrontInterface.setTestHomeHostNamePath [self value]
  (error "abstract method setTestHomeHostNamePath")
  (values))
(fn StoreFrontInterface.setTestHostName [self value]
  (error "abstract method setTestHostName")
  (values))
(fn StoreFrontInterface.setTestHostNamePath [self value]
  (error "abstract method setTestHostNamePath")
  (values))
(fn StoreFrontInterface.setImagePath [self value]
  (error "abstract method setImagePath")
  (values))
(fn StoreFrontInterface.setStaticPath [self value]
  (error "abstract method setStaticPath")
  (values))
(fn StoreFrontInterface.setCategoryPath [self value]
  (error "abstract method setCategoryPath")
  (values))
(fn StoreFrontInterface.setPackageLocation [self value]
  (error "abstract method setPackageLocation")
  (values))
(fn StoreFrontInterface.setInventoryControl [self value]
  (error "abstract method setInventoryControl")
  (values))
(fn StoreFrontInterface.setFtp [self value]
  (error "abstract method setFtp")
  (values))
(fn StoreFrontInterface.setFtpPath [self value]
  (error "abstract method setFtpPath")
  (values))
(fn StoreFrontInterface.setFtpUserName [self value]
  (error "abstract method setFtpUserName")
  (values))
(fn StoreFrontInterface.setFtpPassword [self value]
  (error "abstract method setFtpPassword")
  (values))
(fn StoreFrontInterface.setTestFtp [self value]
  (error "abstract method setTestFtp")
  (values))
(fn StoreFrontInterface.setTestFtpPath [self value]
  (error "abstract method setTestFtpPath")
  (values))
(fn StoreFrontInterface.setTestFtpUserName [self value]
  (error "abstract method setTestFtpUserName")
  (values))
(fn StoreFrontInterface.setTestFtpPassword [self value]
  (error "abstract method setTestFtpPassword")
  (values))
(fn StoreFrontInterface.setTimeCreated [self value]
  (error "abstract method setTimeCreated")
  (values))
(fn StoreFrontInterface.setLastModified [self value]
  (error "abstract method setLastModified")
  (values))
(fn StoreFrontInterface.install [self current total]
  (error "abstract method install")
  (values))
StoreFrontInterface

