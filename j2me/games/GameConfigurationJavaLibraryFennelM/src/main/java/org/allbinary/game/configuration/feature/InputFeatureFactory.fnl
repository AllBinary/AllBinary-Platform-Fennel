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
;; package org.allbinary.game.configuration.feature
(var InputFeatureFactory {})
(tset package.loaded "org.allbinary.game.configuration.feature.InputFeatureFactory" InputFeatureFactory)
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
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var InputFeature (java_lazy "org.allbinary.game.configuration.feature.InputFeature"))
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
(set InputFeatureFactory.__index InputFeatureFactory)
(set InputFeatureFactory.className "InputFeatureFactory")
(set InputFeatureFactory.javaClassName "org.allbinary.game.configuration.feature.InputFeatureFactory")
(fn InputFeatureFactory._init_fields [self]
  (set self.REMOVE_DUPLICATE_KEY_PRESSES (InputFeature.new "Remove Duplicate Key Presses"))
  (set self.INPUT_MAPPING (InputFeature.new "Input Mapping"))
  (set self.MULTI_KEY_PRESS (InputFeature.new "Multi Key Press"))
  (set self.SINGLE_KEY_REPEAT_PRESS (InputFeature.new "Single Key Repeat Press"))
  (set self.SINGLE_KEY_PRESS (InputFeature.new "Single Key Press")))
(fn InputFeatureFactory.getInstance []
  InputFeatureFactory.instance_f)
(fn InputFeatureFactory._jinit [self]
  (InputFeatureFactory._init_fields self)
  self)
(fn InputFeatureFactory.new [...]
  (var self (setmetatable {} InputFeatureFactory))
  (InputFeatureFactory._jinit self ...)
  self)
(fn InputFeatureFactory.isSingleKeyProcessing [self]
  (var features (Features.getInstance))
  (if (or (features:isFeature self.SINGLE_KEY_REPEAT_PRESS) (features:isFeature self.SINGLE_KEY_PRESS))
    (do
      true)
    (do
      false)))
(set InputFeatureFactory.instance_f (InputFeatureFactory.new))
InputFeatureFactory

