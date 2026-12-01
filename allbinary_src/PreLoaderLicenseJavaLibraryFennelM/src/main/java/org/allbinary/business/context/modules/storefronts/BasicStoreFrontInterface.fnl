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
;; package org.allbinary.business.context.modules.storefronts
(var BasicStoreFrontInterface {})
(tset package.loaded "org.allbinary.business.context.modules.storefronts.BasicStoreFrontInterface" BasicStoreFrontInterface)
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
(set BasicStoreFrontInterface.__index BasicStoreFrontInterface)
(set BasicStoreFrontInterface.className "BasicStoreFrontInterface")
(set BasicStoreFrontInterface.javaClassName "org.allbinary.business.context.modules.storefronts.BasicStoreFrontInterface")
(fn BasicStoreFrontInterface.getTestHtmlPath [self]
  (error "abstract method getTestHtmlPath")
  (values))
(fn BasicStoreFrontInterface.getCurrentHostName [self]
  (error "abstract method getCurrentHostName")
  (values))
(fn BasicStoreFrontInterface.getCurrentHostNamePath [self]
  (error "abstract method getCurrentHostNamePath")
  (values))
(fn BasicStoreFrontInterface.getCurrentHomeHostName [self]
  (error "abstract method getCurrentHomeHostName")
  (values))
(fn BasicStoreFrontInterface.getCurrentHomeHostNamePath [self]
  (error "abstract method getCurrentHomeHostNamePath")
  (values))
(fn BasicStoreFrontInterface.getName [self]
  (error "abstract method getName")
  (values))
(fn BasicStoreFrontInterface.getUserName [self]
  (error "abstract method getUserName")
  (values))
(fn BasicStoreFrontInterface.getBasketName [self]
  (error "abstract method getBasketName")
  (values))
(fn BasicStoreFrontInterface.getHomeHostName [self]
  (error "abstract method getHomeHostName")
  (values))
(fn BasicStoreFrontInterface.getHomeHostNamePath [self]
  (error "abstract method getHomeHostNamePath")
  (values))
(fn BasicStoreFrontInterface.getHostName [self]
  (error "abstract method getHostName")
  (values))
(fn BasicStoreFrontInterface.getHostNamePath [self]
  (error "abstract method getHostNamePath")
  (values))
(fn BasicStoreFrontInterface.getTestHomeHostName [self]
  (error "abstract method getTestHomeHostName")
  (values))
(fn BasicStoreFrontInterface.getTestHomeHostNamePath [self]
  (error "abstract method getTestHomeHostNamePath")
  (values))
(fn BasicStoreFrontInterface.getTestHostName [self]
  (error "abstract method getTestHostName")
  (values))
(fn BasicStoreFrontInterface.getTestHostNamePath [self]
  (error "abstract method getTestHostNamePath")
  (values))
(fn BasicStoreFrontInterface.getStaticPath [self]
  (error "abstract method getStaticPath")
  (values))
(fn BasicStoreFrontInterface.getCategoryPath [self]
  (error "abstract method getCategoryPath")
  (values))
(fn BasicStoreFrontInterface.getSubStores [self]
  (error "abstract method getSubStores")
  (values))
(fn BasicStoreFrontInterface.getTagLocation [self]
  (error "abstract method getTagLocation")
  (values))
(fn BasicStoreFrontInterface.getPackageLocation [self]
  (error "abstract method getPackageLocation")
  (values))
(fn BasicStoreFrontInterface.getInventoryControl [self]
  (error "abstract method getInventoryControl")
  (values))
(fn BasicStoreFrontInterface.getFtp [self]
  (error "abstract method getFtp")
  (values))
(fn BasicStoreFrontInterface.getFtpPath [self]
  (error "abstract method getFtpPath")
  (values))
(fn BasicStoreFrontInterface.getFtpUserName [self]
  (error "abstract method getFtpUserName")
  (values))
(fn BasicStoreFrontInterface.getFtpPassword [self]
  (error "abstract method getFtpPassword")
  (values))
(fn BasicStoreFrontInterface.getTestFtp [self]
  (error "abstract method getTestFtp")
  (values))
(fn BasicStoreFrontInterface.getTestFtpPath [self]
  (error "abstract method getTestFtpPath")
  (values))
(fn BasicStoreFrontInterface.getTestFtpUserName [self]
  (error "abstract method getTestFtpUserName")
  (values))
(fn BasicStoreFrontInterface.getTestFtpPassword [self]
  (error "abstract method getTestFtpPassword")
  (values))
(fn BasicStoreFrontInterface.getTimeCreated [self]
  (error "abstract method getTimeCreated")
  (values))
(fn BasicStoreFrontInterface.getLastModified [self]
  (error "abstract method getLastModified")
  (values))
BasicStoreFrontInterface

