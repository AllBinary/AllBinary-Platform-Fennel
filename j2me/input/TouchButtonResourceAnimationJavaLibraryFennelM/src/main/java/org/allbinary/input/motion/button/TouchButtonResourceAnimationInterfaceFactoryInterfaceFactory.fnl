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
;; package org.allbinary.input.motion.button
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory {})
(tset package.loaded "org.allbinary.input.motion.button.TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory" TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory)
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
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var AnimationBehaviorFactory (java_lazy "org.allbinary.animation.AnimationBehaviorFactory"))
(var NullAnimationFactory (java_lazy "org.allbinary.animation.NullAnimationFactory"))
(var OneRowSpriteIndexedAnimationFactory (java_lazy "org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory"))
(var BaseResourceAnimationInterfaceFactoryInterfaceFactory (require "org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var ResourceLoadingLevelFactory (java_lazy "org.allbinary.game.resource.ResourceLoadingLevelFactory"))
(var ProgressCanvas (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvas"))
(var ProgressCanvasFactory (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory"))
(var OpenGLFeatureFactory (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureFactory"))
(var ImageCache (java_lazy "org.allbinary.image.ImageCache"))
(var ImageCacheFactory (java_lazy "org.allbinary.image.ImageCacheFactory"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var OperatingSystemFactory (java_lazy "org.allbinary.logic.system.os.OperatingSystemFactory"))
(var ImageCompleteUtil (java_lazy "org.allbinary.media.image.ImageCompleteUtil"))
(var TouchButtonBlankResource (java_lazy "org.allbinary.input.motion.button.TouchButtonBlankResource"))
(var TouchButtonDownResource (java_lazy "org.allbinary.input.motion.button.TouchButtonDownResource"))
(var TouchButtonGenericActionResource (java_lazy "org.allbinary.input.motion.button.TouchButtonGenericActionResource"))
(var TouchButtonResource (java_lazy "org.allbinary.input.motion.button.TouchButtonResource"))
(var TouchButtonStartResource (java_lazy "org.allbinary.input.motion.button.TouchButtonStartResource"))
(var TouchButtonStrafeLeftResource (java_lazy "org.allbinary.input.motion.button.TouchButtonStrafeLeftResource"))
(var TouchButtonStrafeRightResource (java_lazy "org.allbinary.input.motion.button.TouchButtonStrafeRightResource"))
(var TouchButtonTurnLeftResource (java_lazy "org.allbinary.input.motion.button.TouchButtonTurnLeftResource"))
(var TouchButtonTurnRightResource (java_lazy "org.allbinary.input.motion.button.TouchButtonTurnRightResource"))
(var TouchButtonUpResource (java_lazy "org.allbinary.input.motion.button.TouchButtonUpResource"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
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
  (if jf_ret_8 jf_val_8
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
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_15 false)
        (var jf_val_15 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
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
(var java_super_found (setmetatable {} {"__mode" "k"}))
(fn java_super [class name count]
  (var byName (. java_super_found class))
  (var byCount (and byName (. byName name)))
  (var found (and byCount (. byCount count)))
  (if (not= found nil)
    (do
      found)
    (do
      (var mangled (.. name (.. "_j" count)))
      (var current class)
      (var jf_brk_20 false)
      (while (and (not jf_brk_20) (= (type current) "table"))
        (var method (rawget current mangled))
        (if (= method nil)
          (do
            (set method (rawget current name))
            (if (and (not= method nil) (= method (rawget current (.. name "__jdispatcher"))))
              (do
                (set method nil)))))
        (if (not= method nil)
          (do
            (set found method)
            (set jf_brk_20 true)))
        (when (not jf_brk_20)
          (var parent (getmetatable current))
          (var index (and parent parent.__index))
          (if (= index current)
            (do
              (set index nil)))
          (set current index)))
      (if (= found nil)
        (do
          (. class name))
        (do
          (if (= byName nil)
            (do
              (set byName {})
              (tset java_super_found class byName)))
          (if (= byCount nil)
            (do
              (set byCount {})
              (tset byName name byCount)))
          (tset byCount count found)
          found)))))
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
(set TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.__index TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory)
(set TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.className "TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory")
(set TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.javaClassName "org.allbinary.input.motion.button.TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory")
(setmetatable TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory {"__index" BaseResourceAnimationInterfaceFactoryInterfaceFactory})
(fn TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.createFactory []
  (TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.new "TouchButton Animations"))
(fn TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory._jinit [self name]
  (java_super_init BaseResourceAnimationInterfaceFactoryInterfaceFactory self name (: (StdUtil.getInstance) "createHashtable") (: (StdUtil.getInstance) "createHashtable") (: (StdUtil.getInstance) "createHashtable"))
  self)
(fn TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.new [...]
  (var self (setmetatable {} TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory))
  (TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory._jinit self ...)
  self)
(fn TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.init [self level]
  (self:initImageCache (ImageCacheFactory.getInstance) level)
  (values))
(do
  (java_overload TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory "init" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.initImageCache [self imageCache level]
  (if (self:isInitialized)
    (do
      (values))
    (do
      (var portion 140)
      (var loadingString ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" ((. (require "allbinary_java") "to_string") self)) "append" " Loading: ")))
      (var index 0)
      (var progressCanvas (ProgressCanvasFactory.getInstance))
      (progressCanvas:addPortion portion loadingString ((fn []
      (var java_v index)
      (set index (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v)))
      (var touchButtonBlankResource (TouchButtonBlankResource.getInstance))
      (var touchButtonGenericActionResource (TouchButtonGenericActionResource.getInstance))
      (var touchButtonStartResource (TouchButtonStartResource.getInstance))
      (var touchButtonUpResource (TouchButtonUpResource.getInstance))
      (var touchButtonDownResource (TouchButtonDownResource.getInstance))
      (var touchButtonTurnLeftResource (TouchButtonTurnLeftResource.getInstance))
      (var touchButtonTurnRightResource (TouchButtonTurnRightResource.getInstance))
      (var touchButtonStrafeLeftResource (TouchButtonStrafeLeftResource.getInstance))
      (var touchButtonStrafeRightResource (TouchButtonStrafeRightResource.getInstance))
      (var touchButtonBlankResourceImage (imageCache:getWithKey touchButtonBlankResource.RESOURCE))
      (var touchButtonGenericActionResourceImage (imageCache:getWithKey touchButtonGenericActionResource.RESOURCE))
      (var touchButtonStartResourceImage (imageCache:getWithKey touchButtonStartResource.RESOURCE))
      (var touchButtonUpResourceImage (imageCache:getWithKey touchButtonUpResource.RESOURCE))
      (var touchButtonDownResourceImage (imageCache:getWithKey touchButtonDownResource.RESOURCE))
      (var touchButtonTurnLeftResourceImage (imageCache:getWithKey touchButtonTurnLeftResource.RESOURCE))
      (var touchButtonTurnRightResourceImage (imageCache:getWithKey touchButtonTurnRightResource.RESOURCE))
      (var touchButtonStrafeLeftResourceImage (imageCache:getWithKey touchButtonStrafeLeftResource.RESOURCE))
      (var touchButtonStrafeRightResourceImage (imageCache:getWithKey touchButtonStrafeRightResource.RESOURCE))
      (var nullAnimationFactory (NullAnimationFactory.getFactoryInstance))
      (if (: (: (OperatingSystemFactory.getInstance) "getOperatingSystemInstance") "isOverScan")
        (do
          (imageCache:getWithKey (. (TouchButtonStartResource.getInstance) "HINT"))))
      (progressCanvas:addPortion portion loadingString ((fn []
      (var java_v index)
      (set index (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v)))
      (var imageCompleteUtil (ImageCompleteUtil.getInstance))
      (progressCanvas:addPortion portion loadingString ((fn []
      (var java_v index)
      (set index (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v)))
      (imageCompleteUtil:waitForImage touchButtonBlankResourceImage touchButtonBlankResource.RESOURCE)
      (self:add touchButtonBlankResource.RESOURCE (OneRowSpriteIndexedAnimationFactory.createFactory touchButtonBlankResourceImage (AnimationBehaviorFactory.getInstance)))
      (self:add touchButtonBlankResource.HINT nullAnimationFactory)
      (progressCanvas:addPortion portion loadingString ((fn []
      (var java_v index)
      (set index (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v)))
      (imageCompleteUtil:waitForImage touchButtonGenericActionResourceImage touchButtonGenericActionResource.RESOURCE)
      (self:add touchButtonGenericActionResource.RESOURCE (OneRowSpriteIndexedAnimationFactory.createFactory touchButtonGenericActionResourceImage (AnimationBehaviorFactory.getInstance)))
      (self:add touchButtonGenericActionResource.HINT nullAnimationFactory)
      (progressCanvas:addPortion portion loadingString ((fn []
      (var java_v index)
      (set index (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v)))
      (imageCompleteUtil:waitForImage touchButtonStartResourceImage touchButtonStartResource.RESOURCE)
      (self:add touchButtonStartResource.RESOURCE (OneRowSpriteIndexedAnimationFactory.createFactory touchButtonStartResourceImage (AnimationBehaviorFactory.getInstance)))
      (progressCanvas:addPortion portion loadingString ((fn []
      (var java_v index)
      (set index (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v)))
      (imageCompleteUtil:waitForImage touchButtonUpResourceImage touchButtonUpResource.RESOURCE)
      (self:add touchButtonUpResource.RESOURCE (OneRowSpriteIndexedAnimationFactory.createFactory touchButtonUpResourceImage (AnimationBehaviorFactory.getInstance)))
      (self:add touchButtonUpResource.HINT nullAnimationFactory)
      (progressCanvas:addPortion portion loadingString ((fn []
      (var java_v index)
      (set index (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v)))
      (imageCompleteUtil:waitForImage touchButtonDownResourceImage touchButtonDownResource.RESOURCE)
      (self:add touchButtonDownResource.RESOURCE (OneRowSpriteIndexedAnimationFactory.createFactory touchButtonDownResourceImage (AnimationBehaviorFactory.getInstance)))
      (self:add touchButtonDownResource.HINT nullAnimationFactory)
      (progressCanvas:addPortion portion loadingString ((fn []
      (var java_v index)
      (set index (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v)))
      (imageCompleteUtil:waitForImage touchButtonTurnLeftResourceImage touchButtonTurnLeftResource.RESOURCE)
      (self:add touchButtonTurnLeftResource.RESOURCE (OneRowSpriteIndexedAnimationFactory.createFactory touchButtonTurnLeftResourceImage (AnimationBehaviorFactory.getInstance)))
      (self:add touchButtonTurnLeftResource.HINT nullAnimationFactory)
      (progressCanvas:addPortion portion loadingString ((fn []
      (var java_v index)
      (set index (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v)))
      (imageCompleteUtil:waitForImage touchButtonTurnRightResourceImage touchButtonTurnRightResource.RESOURCE)
      (self:add touchButtonTurnRightResource.RESOURCE (OneRowSpriteIndexedAnimationFactory.createFactory touchButtonTurnRightResourceImage (AnimationBehaviorFactory.getInstance)))
      (self:add touchButtonTurnRightResource.HINT nullAnimationFactory)
      (progressCanvas:addPortion portion loadingString ((fn []
      (var java_v index)
      (set index (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v)))
      (imageCompleteUtil:waitForImage touchButtonStrafeLeftResourceImage touchButtonStrafeLeftResource.RESOURCE)
      (self:add touchButtonStrafeLeftResource.RESOURCE (OneRowSpriteIndexedAnimationFactory.createFactory touchButtonStrafeLeftResourceImage (AnimationBehaviorFactory.getInstance)))
      (self:add touchButtonStrafeLeftResource.HINT nullAnimationFactory)
      (progressCanvas:addPortion portion loadingString ((fn []
      (var java_v index)
      (set index (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v)))
      (imageCompleteUtil:waitForImage touchButtonStrafeRightResourceImage touchButtonStrafeRightResource.RESOURCE)
      (self:add touchButtonStrafeRightResource.RESOURCE (OneRowSpriteIndexedAnimationFactory.createFactory touchButtonStrafeRightResourceImage (AnimationBehaviorFactory.getInstance)))
      (self:add touchButtonStrafeRightResource.HINT nullAnimationFactory)
      (if (: (: (OperatingSystemFactory.getInstance) "getOperatingSystemInstance") "isOverScan")
        (do
          (var touchButtonStartHintResource (imageCache:getWithKey (. (TouchButtonStartResource.getInstance) "HINT")))
          (self:add touchButtonStartResource.HINT (OneRowSpriteIndexedAnimationFactory.createFactory touchButtonStartHintResource (AnimationBehaviorFactory.getInstance))))
        (do
          (self:add touchButtonStartResource.HINT nullAnimationFactory)))
      ((java_super BaseResourceAnimationInterfaceFactoryInterfaceFactory "init" 1) self level)
      (values))))
(do
  (java_overload TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory "initImageCache" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "ImageCache"))) (= (type java_a2) "number"))) "ClassOrInterfaceType:ImageCache,INT:"))
(fn TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.isLoadingLevel [self level]
  (var resourceLoadingLevelFactory (ResourceLoadingLevelFactory.getInstance))
  (if (rawequal level (resourceLoadingLevelFactory.LOAD_TOUCH:getLevel))
    (do
      true)
    (do
      ((java_super BaseResourceAnimationInterfaceFactoryInterfaceFactory "isLoadingLevel" 1) self level))))
(do
  (java_overload TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory "isLoadingLevel" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.isFeature [self]
  (if (not (pick-values 1 (: (Features.getInstance) "isDefault" (. (OpenGLFeatureFactory.getInstance) "OPENGL"))))
    (do
      true)
    (do
      false)))
(java_overload TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory "isFeature" 0 nil "")
TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory

