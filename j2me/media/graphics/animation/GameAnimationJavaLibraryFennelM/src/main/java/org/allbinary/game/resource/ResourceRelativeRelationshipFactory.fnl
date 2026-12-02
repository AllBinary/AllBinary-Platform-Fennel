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
;; package org.allbinary.game.resource
(var ResourceRelativeRelationshipFactory {})
(tset package.loaded "org.allbinary.game.resource.ResourceRelativeRelationshipFactory" ResourceRelativeRelationshipFactory)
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
(var RelativeRelationship (java_lazy "org.allbinary.graphics.RelativeRelationship"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
(var ResourceRelativeRelationshipFactoryInterface (require "org.allbinary.game.resource.ResourceRelativeRelationshipFactoryInterface"))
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
(set ResourceRelativeRelationshipFactory.__index ResourceRelativeRelationshipFactory)
(set ResourceRelativeRelationshipFactory.className "ResourceRelativeRelationshipFactory")
(set ResourceRelativeRelationshipFactory.javaClassName "org.allbinary.game.resource.ResourceRelativeRelationshipFactory")
(set ResourceRelativeRelationshipFactory.java_implements " ResourceRelativeRelationshipFactoryInterface ")
(do
  (set ResourceRelativeRelationshipFactory.java_interfaces (fn []
      [ResourceRelativeRelationshipFactoryInterface])))
(fn ResourceRelativeRelationshipFactory._init_fields [self]
  (set self.basicArrayListUtil (BasicArrayListUtil.getInstance))
  (set self.hashtable (: (StdUtil.getInstance) "createHashtable"))
  (if (= self.initialized nil)
    (do
      (set self.initialized false))))
(fn ResourceRelativeRelationshipFactory._jinit [self]
  (ResourceRelativeRelationshipFactory._init_fields self)
  self)
(fn ResourceRelativeRelationshipFactory.new []
  (ResourceRelativeRelationshipFactory._jinit (setmetatable {} ResourceRelativeRelationshipFactory)))
(fn ResourceRelativeRelationshipFactory.init [self level]
  (self:setInitialized true)
  (values))
(fn ResourceRelativeRelationshipFactory.getResourceRelativeRelationshipList [self resource]
  (var listCanBeNull (self.hashtable:get resource))
  (if (rawequal listCanBeNull nil)
    (do
      (self.basicArrayListUtil:getImmutableInstance))
    (do
      listCanBeNull)))
(fn ResourceRelativeRelationshipFactory.addResourceRelativeRelationship [self resource hardPoint]
  (var list_jf (self:getResourceRelativeRelationshipList resource))
  (if (rawequal list_jf (self.basicArrayListUtil:getImmutableInstance))
    (do
      (set list_jf (BasicArrayListD.new))))
  (list_jf:add hardPoint)
  (self.hashtable:put resource list_jf)
  (values))
(fn ResourceRelativeRelationshipFactory.isLoadingLevel [self level]
  false)
(fn ResourceRelativeRelationshipFactory.isFeature [self]
  false)
(fn ResourceRelativeRelationshipFactory.setInitialized [self initialized]
  (set self.initialized initialized))
(fn ResourceRelativeRelationshipFactory.isInitialized [self]
  self.initialized)
ResourceRelativeRelationshipFactory

