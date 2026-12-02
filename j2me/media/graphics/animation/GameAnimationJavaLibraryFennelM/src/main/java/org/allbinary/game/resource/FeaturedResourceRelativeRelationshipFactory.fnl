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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var FeaturedResourceRelativeRelationshipFactory {})
(tset package.loaded "org.allbinary.game.resource.FeaturedResourceRelativeRelationshipFactory" FeaturedResourceRelativeRelationshipFactory)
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
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
(var RelativeRelationship (java_lazy "org.allbinary.graphics.RelativeRelationship"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var RelativeLayerRelationship (java_lazy "org.allbinary.layer.relationship.RelativeLayerRelationship"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
(var FeaturedResourceFactory (require "org.allbinary.game.resource.FeaturedResourceFactory"))
(var ResourceRelativeRelationshipFactoryInterface (java_lazy "org.allbinary.game.resource.ResourceRelativeRelationshipFactoryInterface"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_13 jf_val_13
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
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
(set FeaturedResourceRelativeRelationshipFactory.__index FeaturedResourceRelativeRelationshipFactory)
(set FeaturedResourceRelativeRelationshipFactory.className "FeaturedResourceRelativeRelationshipFactory")
(set FeaturedResourceRelativeRelationshipFactory.javaClassName "org.allbinary.game.resource.FeaturedResourceRelativeRelationshipFactory")
(setmetatable FeaturedResourceRelativeRelationshipFactory {"__index" FeaturedResourceFactory})
(fn FeaturedResourceRelativeRelationshipFactory._init_fields [self]
  (set self.basicArrayListUtil (BasicArrayListUtil.getInstance)))
(fn FeaturedResourceRelativeRelationshipFactory._jinit [self]
  (java_super_init FeaturedResourceFactory self)
  (FeaturedResourceRelativeRelationshipFactory._init_fields self)
  self)
(fn FeaturedResourceRelativeRelationshipFactory.new [...]
  (var self (setmetatable {} FeaturedResourceRelativeRelationshipFactory))
  (FeaturedResourceRelativeRelationshipFactory._jinit self ...)
  self)
(fn FeaturedResourceRelativeRelationshipFactory.getInstance []
  FeaturedResourceRelativeRelationshipFactory.INSTANCE)
(fn FeaturedResourceRelativeRelationshipFactory.getRelativeRelationshipList [self resource layer]
  (var jf_ret_28 false)
  (var jf_pack_28 nil)
  (var featureReleaseList (self:getList))
  (var size (: (self:getList) "size"))
  (for [index 0 (- size 1) &until jf_ret_28]
    (var featureInterface (. featureReleaseList.objectArray (+ index 1)))
    (if (featureInterface:isFeature)
      (do
        (var list_jf (featureInterface:getResourceRelativeRelationshipList resource))
        (if (not (rawequal list_jf (self.basicArrayListUtil:getImmutableInstance)))
          (do
            (set jf_ret_28 true) (set jf_pack_28 (table.pack (self:duplicate list_jf layer))))))))
  (if jf_ret_28 (if jf_pack_28 (table.unpack jf_pack_28 1 jf_pack_28.n))
    (do
    (error ((. (require "java.lang.Exception") "new") (tostring (: (: (StringMaker.new) "append" "Not available for current feature selection or Resource: ") "append" resource))) 0)
    (values))))
(do
  (java_overload FeaturedResourceRelativeRelationshipFactory "getRelativeRelationshipList" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (java_is java_a2 "AllBinaryLayer"))))))
(fn FeaturedResourceRelativeRelationshipFactory.duplicate [self list_jf layer]
  (var pointFactory (PointFactory.getInstance))
  (var newList (BasicArrayListD.new))
  (var size (list_jf:size))
  (for [index 0 (- size 1)]
    (var relativeRelationship (. list_jf.objectArray (+ index 1)))
    (newList:add (RelativeLayerRelationship.new layer (pointFactory:createXY (relativeRelationship:getX) (relativeRelationship:getY)) (: (BasicArrayListUtil.getInstance) "getImmutableInstance"))))
  newList)
(do
  (java_overload FeaturedResourceRelativeRelationshipFactory "duplicate" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))) (or (= java_a2 nil) (java_is java_a2 "AllBinaryLayer"))))))
(set FeaturedResourceRelativeRelationshipFactory.INSTANCE (FeaturedResourceRelativeRelationshipFactory.new))
FeaturedResourceRelativeRelationshipFactory

