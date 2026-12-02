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
;; package org.allbinary.business.user.commerce.inventory.item
(var ItemInterface {})
(tset package.loaded "org.allbinary.business.user.commerce.inventory.item.ItemInterface" ItemInterface)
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
(var Money (java_lazy "org.allbinary.business.user.commerce.money.Money"))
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
(set ItemInterface.__index ItemInterface)
(set ItemInterface.className "ItemInterface")
(set ItemInterface.javaClassName "org.allbinary.business.user.commerce.inventory.item.ItemInterface")
(setmetatable ItemInterface {"__index" TableMappingInterface})
(do
  (set ItemInterface.java_interfaces (fn []
      [TableMappingInterface])))
(fn ItemInterface.setId [self itemId]
  (error "abstract method setId")
  (values))
(fn ItemInterface.setNumber [self number]
  (error "abstract method setNumber")
  (values))
(fn ItemInterface.setInBaskets [self value]
  (error "abstract method setInBaskets")
  (values))
(fn ItemInterface.setWeight [self value]
  (error "abstract method setWeight")
  (values))
(fn ItemInterface.setEnabled [self value]
  (error "abstract method setEnabled")
  (values))
(fn ItemInterface.setNewOrUsed [self value]
  (error "abstract method setNewOrUsed")
  (values))
(fn ItemInterface.setSummary [self value]
  (error "abstract method setSummary")
  (values))
(fn ItemInterface.setDistributor [self value]
  (error "abstract method setDistributor")
  (values))
(fn ItemInterface.setIdUsedByDistributor [self value]
  (error "abstract method setIdUsedByDistributor")
  (values))
(fn ItemInterface.setProducedBy [self value]
  (error "abstract method setProducedBy")
  (values))
(fn ItemInterface.setProductionDate [self value]
  (error "abstract method setProductionDate")
  (values))
(fn ItemInterface.setStartProductionDate [self value]
  (error "abstract method setStartProductionDate")
  (values))
(fn ItemInterface.setDescription [self value]
  (error "abstract method setDescription")
  (values))
(fn ItemInterface.setKeywords [self value]
  (error "abstract method setKeywords")
  (values))
(fn ItemInterface.setCategory [self value]
  (error "abstract method setCategory")
  (values))
(fn ItemInterface.setType [self value]
  (error "abstract method setType")
  (values))
(fn ItemInterface.setSmallImage [self value]
  (error "abstract method setSmallImage")
  (values))
(fn ItemInterface.setMediumImage [self value]
  (error "abstract method setMediumImage")
  (values))
(fn ItemInterface.setLargeImage [self value]
  (error "abstract method setLargeImage")
  (values))
(fn ItemInterface.setTimeEntered [self value]
  (error "abstract method setTimeEntered")
  (values))
(fn ItemInterface.setLastModified [self value]
  (error "abstract method setLastModified")
  (values))
(fn ItemInterface.setPrice [self value]
  (error "abstract method setPrice")
  (values))
(fn ItemInterface.setComment [self value]
  (error "abstract method setComment")
  (values))
(fn ItemInterface.setCustoms [self value]
  (error "abstract method setCustoms")
  (values))
(fn ItemInterface.setDownloads [self value]
  (error "abstract method setDownloads")
  (values))
(fn ItemInterface.setGroups [self value]
  (error "abstract method setGroups")
  (values))
(fn ItemInterface.setOptions [self value]
  (error "abstract method setOptions")
  (values))
(fn ItemInterface.setPermissions [self value]
  (error "abstract method setPermissions")
  (values))
(fn ItemInterface.setSpecials [self value]
  (error "abstract method setSpecials")
  (values))
(fn ItemInterface.getId [self]
  (error "abstract method getId")
  (values))
(fn ItemInterface.getNumber [self]
  (error "abstract method getNumber")
  (values))
(fn ItemInterface.getInBaskets [self]
  (error "abstract method getInBaskets")
  (values))
(fn ItemInterface.getWeight [self]
  (error "abstract method getWeight")
  (values))
(fn ItemInterface.getEnabled [self]
  (error "abstract method getEnabled")
  (values))
(fn ItemInterface.getNewOrUsed [self]
  (error "abstract method getNewOrUsed")
  (values))
(fn ItemInterface.getSummary [self]
  (error "abstract method getSummary")
  (values))
(fn ItemInterface.getDistributor [self]
  (error "abstract method getDistributor")
  (values))
(fn ItemInterface.getIdUsedByDistributor [self]
  (error "abstract method getIdUsedByDistributor")
  (values))
(fn ItemInterface.getProducedBy [self]
  (error "abstract method getProducedBy")
  (values))
(fn ItemInterface.getProductionDate [self]
  (error "abstract method getProductionDate")
  (values))
(fn ItemInterface.getStartProductionDate [self]
  (error "abstract method getStartProductionDate")
  (values))
(fn ItemInterface.getDescription [self]
  (error "abstract method getDescription")
  (values))
(fn ItemInterface.getKeywords [self]
  (error "abstract method getKeywords")
  (values))
(fn ItemInterface.getCategory [self]
  (error "abstract method getCategory")
  (values))
(fn ItemInterface.getType [self]
  (error "abstract method getType")
  (values))
(fn ItemInterface.getSmallImage [self]
  (error "abstract method getSmallImage")
  (values))
(fn ItemInterface.getMediumImage [self]
  (error "abstract method getMediumImage")
  (values))
(fn ItemInterface.getLargeImage [self]
  (error "abstract method getLargeImage")
  (values))
(fn ItemInterface.getTimeEntered [self]
  (error "abstract method getTimeEntered")
  (values))
(fn ItemInterface.getLastModified [self]
  (error "abstract method getLastModified")
  (values))
(fn ItemInterface.getPrice [self]
  (error "abstract method getPrice")
  (values))
(fn ItemInterface.getComment [self]
  (error "abstract method getComment")
  (values))
(fn ItemInterface.getCustoms [self]
  (error "abstract method getCustoms")
  (values))
(fn ItemInterface.getDownloads [self]
  (error "abstract method getDownloads")
  (values))
(fn ItemInterface.getGroups [self]
  (error "abstract method getGroups")
  (values))
(fn ItemInterface.getOptions [self]
  (error "abstract method getOptions")
  (values))
(fn ItemInterface.getPermissions [self]
  (error "abstract method getPermissions")
  (values))
(fn ItemInterface.getSpecials [self]
  (error "abstract method getSpecials")
  (values))
(fn ItemInterface.getTotal [self]
  (error "abstract method getTotal")
  (values))
ItemInterface

