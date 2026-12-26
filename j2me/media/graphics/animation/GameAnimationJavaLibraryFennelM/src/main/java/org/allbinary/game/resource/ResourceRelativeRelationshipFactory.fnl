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
(var RelativeRelationship (java_lazy "org.allbinary.graphics.RelativeRelationship"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
(var ResourceRelativeRelationshipFactoryInterface (require "org.allbinary.game.resource.ResourceRelativeRelationshipFactoryInterface"))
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
(set ResourceRelativeRelationshipFactory.__index ResourceRelativeRelationshipFactory)
(set ResourceRelativeRelationshipFactory.className "ResourceRelativeRelationshipFactory")
(set ResourceRelativeRelationshipFactory.javaClassName "org.allbinary.game.resource.ResourceRelativeRelationshipFactory")
(set ResourceRelativeRelationshipFactory.java_implements " ResourceRelativeRelationshipFactoryInterface ")
(do
  (set ResourceRelativeRelationshipFactory.java_interfaces (fn []
      [ResourceRelativeRelationshipFactoryInterface])))
(fn ResourceRelativeRelationshipFactory._init_fields [self]
  (set self.basicArrayListUtil_pResourceRelativeRelationshipFactory (BasicArrayListUtil.getInstance))
  (set self.hashtable_pResourceRelativeRelationshipFactory (: (StdUtil.getInstance) "createHashtable"))
  (if (= self.initialized_pResourceRelativeRelationshipFactory nil)
    (do
      (set self.initialized_pResourceRelativeRelationshipFactory false))))
(fn ResourceRelativeRelationshipFactory._jinit [self]
  (ResourceRelativeRelationshipFactory._init_fields self)
  self)
(fn ResourceRelativeRelationshipFactory.new []
  (ResourceRelativeRelationshipFactory._jinit (setmetatable {} ResourceRelativeRelationshipFactory)))
(fn ResourceRelativeRelationshipFactory.init [self level]
  (self:setInitialized true)
  (values))
(fn ResourceRelativeRelationshipFactory.getResourceRelativeRelationshipList [self resource]
  (var listCanBeNull (self.hashtable_pResourceRelativeRelationshipFactory:get resource))
  (if (rawequal listCanBeNull nil)
    (do
      (self.basicArrayListUtil_pResourceRelativeRelationshipFactory:getImmutableInstance))
    (do
      listCanBeNull)))
(fn ResourceRelativeRelationshipFactory.addResourceRelativeRelationship [self resource hardPoint]
  (var list_jf (self:getResourceRelativeRelationshipList resource))
  (if (rawequal list_jf (self.basicArrayListUtil_pResourceRelativeRelationshipFactory:getImmutableInstance))
    (do
      (set list_jf (BasicArrayListD.new))))
  (list_jf:add hardPoint)
  (self.hashtable_pResourceRelativeRelationshipFactory:put resource list_jf)
  (values))
(fn ResourceRelativeRelationshipFactory.isLoadingLevel [self level]
  false)
(fn ResourceRelativeRelationshipFactory.isFeature [self]
  false)
(fn ResourceRelativeRelationshipFactory.setInitialized [self initialized]
  (set self.initialized_pResourceRelativeRelationshipFactory initialized))
(fn ResourceRelativeRelationshipFactory.isInitialized [self]
  self.initialized_pResourceRelativeRelationshipFactory)
ResourceRelativeRelationshipFactory

