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
(set FeaturedResourceFactory.__index FeaturedResourceFactory)
(set FeaturedResourceFactory.className "FeaturedResourceFactory")
(set FeaturedResourceFactory.javaClassName "org.allbinary.game.resource.FeaturedResourceFactory")
(fn FeaturedResourceFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (tset self "list" (BasicArrayListD.new))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.ANIMATION_FEATURES "Animation Features: Vector: ")
  (set self.IMAGE_LABEL " Image: ")
  (set self.IMAGE_GRAPHICS_ARRAY "Image Array: ")
  (set self.IMAGE_GRAPHICS_ROTATION "Image Rotate: ")
  (set self.SPRITE_QUARTER " Sprite Quarter: ")
  (set self.SPRITE_FULL " Sprite Full: ")
  (set self.IS_LOADING_LEVEL_LABEL " isLoadingLevel ")
  (set self.IS_FEATURE " isFeature: ")
  (set self.GAME_FEATURE_CONTROLLED "GameFeatureControlledInterface: "))
(fn FeaturedResourceFactory._jinit [self]
  (FeaturedResourceFactory._init_fields self)
  self)
(fn FeaturedResourceFactory.new [...]
  (var self (setmetatable {} FeaturedResourceFactory))
  (FeaturedResourceFactory._jinit self ...)
  self)
(fn FeaturedResourceFactory.init [self level]
  (var size (: (. self "list") "size"))
  (for [index 0 (- size 1)]
    (var featureInterface (. (. (. self "list") "objectArray") (+ index 1)))
    (var isLoadingLevel (featureInterface:isLoadingLevel level))
    (var isFeature (featureInterface:isFeature))
    (self.logUtil:putF (tostring (: (: (: (: (: (: (: (: (StringMaker.new) "append" self.GAME_FEATURE_CONTROLLED) "append" (tostring featureInterface)) "append" self.IS_LOADING_LEVEL_LABEL) "append" (: (ResourceLoadingLevelFactory.getInstance) "getLevelString" level)) "append" (. (CommonSeps.getInstance) "COLON_SEP")) "appendboolean" isLoadingLevel) "append" self.IS_FEATURE) "appendboolean" isFeature)) self self.commonStrings.INIT)
    (if (and isLoadingLevel isFeature)
      (do
        (featureInterface:init level))))
  (var features (Features.getInstance))
  (var graphicsFeatureFactory (GraphicsFeatureFactory.getInstance))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.ANIMATION_FEATURES)
  (stringBuffer:appendboolean (features:isFeature graphicsFeatureFactory.VECTOR_GRAPHICS))
  (stringBuffer:append self.IMAGE_LABEL)
  (stringBuffer:appendboolean (features:isFeature graphicsFeatureFactory.IMAGE_GRAPHICS))
  (self.logUtil:putF (tostring stringBuffer) self self.commonStrings.INIT)
  (if (features:isFeature graphicsFeatureFactory.IMAGE_GRAPHICS)
    (do
      (stringBuffer:delete 0 (: stringBuffer "length"))
      (stringBuffer:append self.IMAGE_GRAPHICS_ARRAY)
      (stringBuffer:appendboolean (features:isFeature graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS))
      (stringBuffer:append self.IMAGE_GRAPHICS_ROTATION)
      (stringBuffer:appendboolean (features:isFeature graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS))
      (stringBuffer:append self.SPRITE_QUARTER)
      (stringBuffer:appendboolean (features:isFeature graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS))
      (stringBuffer:append self.SPRITE_FULL)
      (stringBuffer:appendboolean (features:isFeature graphicsFeatureFactory.SPRITE_FULL_GRAPHICS))
      (self.logUtil:putF (tostring stringBuffer) self self.commonStrings.INIT))))
(fn FeaturedResourceFactory.clear [self]
  (: (. self "list") "clear")
  (values))
(fn FeaturedResourceFactory.add [self featureInterface]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (. (CommonLabels.getInstance) "START_LABEL")) "append" (: (StringUtil.getInstance) "toString" featureInterface))) self self.commonStrings.ADD)
  (: (. self "list") "add" featureInterface)
  (values))
(fn FeaturedResourceFactory.getList [self]
  (. self "list"))
FeaturedResourceFactory

