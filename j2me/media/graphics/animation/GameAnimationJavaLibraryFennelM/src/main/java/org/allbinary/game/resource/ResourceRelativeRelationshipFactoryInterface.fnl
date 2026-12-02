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
(var ResourceRelativeRelationshipFactoryInterface {})
(tset package.loaded "org.allbinary.game.resource.ResourceRelativeRelationshipFactoryInterface" ResourceRelativeRelationshipFactoryInterface)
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
(var GameFeatureControlledInterface (require "org.allbinary.game.configuration.feature.GameFeatureControlledInterface"))
(var RelativeRelationship (java_lazy "org.allbinary.graphics.RelativeRelationship"))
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
(set ResourceRelativeRelationshipFactoryInterface.__index ResourceRelativeRelationshipFactoryInterface)
(set ResourceRelativeRelationshipFactoryInterface.className "ResourceRelativeRelationshipFactoryInterface")
(set ResourceRelativeRelationshipFactoryInterface.javaClassName "org.allbinary.game.resource.ResourceRelativeRelationshipFactoryInterface")
(setmetatable ResourceRelativeRelationshipFactoryInterface {"__index" GameFeatureControlledInterface})
(do
  (set ResourceRelativeRelationshipFactoryInterface.java_interfaces (fn []
      [GameFeatureControlledInterface])))
(fn ResourceRelativeRelationshipFactoryInterface.getResourceRelativeRelationshipList [self resource]
  (error "abstract method getResourceRelativeRelationshipList")
  (values))
(fn ResourceRelativeRelationshipFactoryInterface.addResourceRelativeRelationship [self resource relativeRelationship]
  (error "abstract method addResourceRelativeRelationship")
  (values))
ResourceRelativeRelationshipFactoryInterface

