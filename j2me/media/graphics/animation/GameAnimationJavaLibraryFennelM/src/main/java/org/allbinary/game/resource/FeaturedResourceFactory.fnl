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
(var FeaturedResourceFactory {})
(tset package.loaded "org.allbinary.game.resource.FeaturedResourceFactory" FeaturedResourceFactory)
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
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var GameFeatureControlledInterface (java_lazy "org.allbinary.game.configuration.feature.GameFeatureControlledInterface"))
(var GraphicsFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.GraphicsFeatureFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var ResourceLoadingLevelFactory (java_lazy "org.allbinary.game.resource.ResourceLoadingLevelFactory"))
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
(set FeaturedResourceFactory.__index FeaturedResourceFactory)
(set FeaturedResourceFactory.className "FeaturedResourceFactory")
(set FeaturedResourceFactory.javaClassName "org.allbinary.game.resource.FeaturedResourceFactory")
(fn FeaturedResourceFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.list_pFeaturedResourceFactory (BasicArrayListD.new))
  (set self.commonStrings_pFeaturedResourceFactory (CommonStrings.getInstance))
  (set self.ANIMATION_FEATURES_pFeaturedResourceFactory "Animation Features: Vector: ")
  (set self.IMAGE_LABEL_pFeaturedResourceFactory " Image: ")
  (set self.IMAGE_GRAPHICS_ARRAY_pFeaturedResourceFactory "Image Array: ")
  (set self.IMAGE_GRAPHICS_ROTATION_pFeaturedResourceFactory "Image Rotate: ")
  (set self.SPRITE_QUARTER_pFeaturedResourceFactory " Sprite Quarter: ")
  (set self.SPRITE_FULL_pFeaturedResourceFactory " Sprite Full: ")
  (set self.IS_LOADING_LEVEL_LABEL_pFeaturedResourceFactory " isLoadingLevel ")
  (set self.IS_FEATURE_pFeaturedResourceFactory " isFeature: ")
  (set self.GAME_FEATURE_CONTROLLED_pFeaturedResourceFactory "GameFeatureControlledInterface: "))
(fn FeaturedResourceFactory._jinit [self]
  (FeaturedResourceFactory._init_fields self)
  self)
(fn FeaturedResourceFactory.new [...]
  (var self (setmetatable {} FeaturedResourceFactory))
  (FeaturedResourceFactory._jinit self ...)
  self)
(fn FeaturedResourceFactory.init [self level]
  (var size (self.list_pFeaturedResourceFactory:size))
  (for [index 0 (- size 1)]
    (var featureInterface (. self.list_pFeaturedResourceFactory.objectArray (+ index 1)))
    (var isLoadingLevel (featureInterface:isLoadingLevel level))
    (var isFeature (featureInterface:isFeature))
    (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (: (: (: (: (: (: (StringMaker.new) "append" self.GAME_FEATURE_CONTROLLED_pFeaturedResourceFactory) "append" ((. (require "allbinary_java") "to_string") featureInterface)) "append" self.IS_LOADING_LEVEL_LABEL_pFeaturedResourceFactory) "append" (: (ResourceLoadingLevelFactory.getInstance) "getLevelString" level)) "append" (. (CommonSeps.getInstance) "COLON_SEP")) "appendboolean" isLoadingLevel) "append" self.IS_FEATURE_pFeaturedResourceFactory) "appendboolean" isFeature)) self self.commonStrings_pFeaturedResourceFactory.INIT)
    (if (and isLoadingLevel isFeature)
      (do
        (featureInterface:init level))))
  (var features (Features.getInstance))
  (var graphicsFeatureFactory (GraphicsFeatureFactory.getInstance))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.ANIMATION_FEATURES_pFeaturedResourceFactory)
  (stringBuffer:appendboolean (features:isFeature graphicsFeatureFactory.VECTOR_GRAPHICS))
  (stringBuffer:append self.IMAGE_LABEL_pFeaturedResourceFactory)
  (stringBuffer:appendboolean (features:isFeature graphicsFeatureFactory.IMAGE_GRAPHICS))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self self.commonStrings_pFeaturedResourceFactory.INIT)
  (if (features:isFeature graphicsFeatureFactory.IMAGE_GRAPHICS)
    (do
      (stringBuffer:delete 0 (: stringBuffer "length"))
      (stringBuffer:append self.IMAGE_GRAPHICS_ARRAY_pFeaturedResourceFactory)
      (stringBuffer:appendboolean (features:isFeature graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS))
      (stringBuffer:append self.IMAGE_GRAPHICS_ROTATION_pFeaturedResourceFactory)
      (stringBuffer:appendboolean (features:isFeature graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS))
      (stringBuffer:append self.SPRITE_QUARTER_pFeaturedResourceFactory)
      (stringBuffer:appendboolean (features:isFeature graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS))
      (stringBuffer:append self.SPRITE_FULL_pFeaturedResourceFactory)
      (stringBuffer:appendboolean (features:isFeature graphicsFeatureFactory.SPRITE_FULL_GRAPHICS))
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self self.commonStrings_pFeaturedResourceFactory.INIT))))
(fn FeaturedResourceFactory.clear [self]
  (self.list_pFeaturedResourceFactory:clear)
  (values))
(fn FeaturedResourceFactory.add [self featureInterface]
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" (. (CommonLabels.getInstance) "START_LABEL")) "append" (: (StringUtil.getInstance) "toString" featureInterface))) self self.commonStrings_pFeaturedResourceFactory.ADD)
  (self.list_pFeaturedResourceFactory:add featureInterface)
  (values))
(fn FeaturedResourceFactory.getList [self]
  self.list_pFeaturedResourceFactory)
FeaturedResourceFactory

