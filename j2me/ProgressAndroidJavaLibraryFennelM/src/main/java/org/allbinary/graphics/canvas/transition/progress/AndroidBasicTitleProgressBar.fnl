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
;; package org.allbinary.graphics.canvas.transition.progress
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var AndroidBasicTitleProgressBar {})
(tset package.loaded "org.allbinary.graphics.canvas.transition.progress.AndroidBasicTitleProgressBar" AndroidBasicTitleProgressBar)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var NullImage (java_lazy "javax.microedition.lcdui.NullImage"))
(var Activity (java_lazy "android.app.Activity"))
(var AndroidUtil (java_lazy "org.allbinary.AndroidUtil"))
(var GameFeatureImageCacheFactory (java_lazy "org.allbinary.image.GameFeatureImageCacheFactory"))
(var PreResourceImageUtil (java_lazy "org.allbinary.image.PreResourceImageUtil"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var ExceptionUtil (java_lazy "org.allbinary.logic.java.exception.ExceptionUtil"))
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var NullAnimationFactory (java_lazy "org.allbinary.animation.NullAnimationFactory"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var MainFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.MainFeatureFactory"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var DisplayChangeEvent (java_lazy "org.allbinary.graphics.displayable.event.DisplayChangeEvent"))
(var DisplayChangeEventHandler (java_lazy "org.allbinary.graphics.displayable.event.DisplayChangeEventHandler"))
(var DisplayChangeEventListener (java_lazy "org.allbinary.graphics.displayable.event.DisplayChangeEventListener"))
(var ImageCacheFactory (java_lazy "org.allbinary.image.ImageCacheFactory"))
(var ImageScaleUtil (java_lazy "org.allbinary.media.image.ImageScaleUtil"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var AnimationBehavior (java_lazy "org.allbinary.animation.AnimationBehavior"))
(var ImageAnimation (java_lazy "org.allbinary.animation.image.ImageAnimation"))
(var ResourceUtil (java_lazy "org.allbinary.data.resource.ResourceUtil"))
(var EventStrings (java_lazy "org.allbinary.logic.util.event.EventStrings"))
(var ARunnable (java_lazy "org.allbinary.thread.ARunnable"))
(var NullRunnable (java_lazy "org.allbinary.thread.NullRunnable"))
(var ProgressCanvas (require "org.allbinary.graphics.canvas.transition.progress.ProgressCanvas"))
(var DismissTitleProgressBarRunnable (java_lazy "org.allbinary.graphics.canvas.transition.progress.DismissTitleProgressBarRunnable"))
(var ShowTitleProgressBarRunnable (java_lazy "org.allbinary.graphics.canvas.transition.progress.ShowTitleProgressBarRunnable"))
(var TitleProgressBarPortionSetProgressRunnable (java_lazy "org.allbinary.graphics.canvas.transition.progress.TitleProgressBarPortionSetProgressRunnable"))
(var TitleProgressBarSetProgressRunnable (java_lazy "org.allbinary.graphics.canvas.transition.progress.TitleProgressBarSetProgressRunnable"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_10 false)
  (var jf_val_10 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_10]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_10 true) (set jf_val_10 true))))))
          (if jf_ret_10 jf_val_10
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var class class)
  (while (and (not jf_ret_12) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_12 true) (set jf_val_12 true)))
    (when (not jf_ret_12)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_12 true) (set jf_val_12 true)))
      (when (not jf_ret_12)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_12]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_12 true) (set jf_val_12 true))))))
        (when (not jf_ret_12)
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
  (if jf_ret_12 jf_val_12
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
        (var jf_ret_19 false)
        (var jf_val_19 nil)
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
                (var jf_brk_20 false)
                (while (and (not (or jf_brk_20 jf_ret_19)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_19 true) (set jf_val_19 false)))
                      (when (not jf_ret_19)
                        (set jf_brk_20 true))))
                  (when (not (or jf_brk_20 jf_ret_19))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_19 jf_val_19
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
      (var jf_brk_24 false)
      (while (and (not jf_brk_24) (= (type current) "table"))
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
            (set jf_brk_24 true)))
        (when (not jf_brk_24)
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
(set AndroidBasicTitleProgressBar.__index AndroidBasicTitleProgressBar)
(set AndroidBasicTitleProgressBar.className "AndroidBasicTitleProgressBar")
(set AndroidBasicTitleProgressBar.javaClassName "org.allbinary.graphics.canvas.transition.progress.AndroidBasicTitleProgressBar")
(setmetatable AndroidBasicTitleProgressBar {"__index" ProgressCanvas})
(set AndroidBasicTitleProgressBar.java_implements " DisplayChangeEventListener ")
(do
  (set AndroidBasicTitleProgressBar.java_interfaces (fn []
      [DisplayChangeEventListener])))
(fn AndroidBasicTitleProgressBar._init_fields [self]
  (set self.showTitleProgressBarRunnable_pAndroidBasicTitleProgressBar (NullRunnable.getInstance))
  (set self.dismissTitleProgressBarRunnable_pAndroidBasicTitleProgressBar (NullRunnable.getInstance))
  (set self.titleProgressDialogPortionSetProgressRunnable_pAndroidBasicTitleProgressBar (NullRunnable.getInstance))
  (set self.titleProgressDialogSetProgressRunnable_pAndroidBasicTitleProgressBar (NullRunnable.getInstance))
  (set self.midletActivity_pAndroidBasicTitleProgressBar AndroidUtil.NULL_ACTIVITY)
  (set self.portion_pAndroidBasicTitleProgressBar 0)
  (set self.IMAGE_pAndroidBasicTitleProgressBar (java_new_array nil 4))
  (set self.image_pAndroidBasicTitleProgressBar NullImage.NULL_IMAGE)
  (set self.animation_pAndroidBasicTitleProgressBar (: (NullAnimationFactory.getFactoryInstance) "getInstance" 0)))
(fn AndroidBasicTitleProgressBar._jinit [self title backgroundBasicColor foregroundBasicColor]
  (java_super_init ProgressCanvas self title backgroundBasicColor foregroundBasicColor)
  (AndroidBasicTitleProgressBar._init_fields self)
  (self:init)
  (: (DisplayChangeEventHandler.getInstance) "addListenerInterface" self)
  (var size (or self.IMAGE_pAndroidBasicTitleProgressBar.n (length self.IMAGE_pAndroidBasicTitleProgressBar)))
  (for [index 0 (- size 1)]
    (tset self.IMAGE_pAndroidBasicTitleProgressBar (+ index 1) NullImage.NULL_IMAGE))
  self)
(fn AndroidBasicTitleProgressBar.new [...]
  (var self (setmetatable {} AndroidBasicTitleProgressBar))
  (AndroidBasicTitleProgressBar._jinit self ...)
  self)
(fn AndroidBasicTitleProgressBar.init [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (not (rawequal AndroidBasicTitleProgressBar.background 0))
        (do
          (: (ResourceUtil.getInstance) "addResource" AndroidBasicTitleProgressBar.RESOURCE AndroidBasicTitleProgressBar.background)
          (GameFeatureImageCacheFactory.init)
          (set self.image_pAndroidBasicTitleProgressBar (: (ImageCacheFactory.getInstance) "getWithKey" AndroidBasicTitleProgressBar.RESOURCE)))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.INIT e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload AndroidBasicTitleProgressBar "init" 0 nil "")
(fn AndroidBasicTitleProgressBar.initActivity [self activity]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (not (rawequal self.midletActivity_pAndroidBasicTitleProgressBar activity))
        (do
          (set self.midletActivity_pAndroidBasicTitleProgressBar activity)
          (set self.showTitleProgressBarRunnable_pAndroidBasicTitleProgressBar (ShowTitleProgressBarRunnable.new self.midletActivity_pAndroidBasicTitleProgressBar self))
          (set self.dismissTitleProgressBarRunnable_pAndroidBasicTitleProgressBar (DismissTitleProgressBarRunnable.new self.midletActivity_pAndroidBasicTitleProgressBar self))
          (set self.titleProgressDialogSetProgressRunnable_pAndroidBasicTitleProgressBar (TitleProgressBarSetProgressRunnable.new self.midletActivity_pAndroidBasicTitleProgressBar self))
          (set self.titleProgressDialogPortionSetProgressRunnable_pAndroidBasicTitleProgressBar (TitleProgressBarPortionSetProgressRunnable.new self.midletActivity_pAndroidBasicTitleProgressBar self))
          (self:loadProgressImages)))
      (self:updateCurrent)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.INIT e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload AndroidBasicTitleProgressBar "initActivity" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Activity")))) "ClassOrInterfaceType:Activity"))
(fn AndroidBasicTitleProgressBar.updateCurrent [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (not (pick-values 1 (self:isBackground)))
        (do
          (set self.animation_pAndroidBasicTitleProgressBar (: (NullAnimationFactory.getFactoryInstance) "getInstance" 0))) (not (rawequal AndroidBasicTitleProgressBar.background 0))
        (do
          (var displayInfo (DisplayInfoSingleton.getInstance))
          (var currentImage nil)
          (if (displayInfo:isPortrait)
            (do
              (set currentImage (self:getImage 0)))
            (do
              (set currentImage (self:getImage 2))))
          (if (rawequal currentImage nil)
            (do
              (set self.animation_pAndroidBasicTitleProgressBar (: (NullAnimationFactory.getFactoryInstance) "getInstance" 0)))
            (do
              (set self.animation_pAndroidBasicTitleProgressBar (ImageAnimation.new currentImage (AnimationBehavior.getInstance))))))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.UPDATE e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload AndroidBasicTitleProgressBar "updateCurrent" 0 nil "")
(fn AndroidBasicTitleProgressBar.onEvent [self eventObject]
  (ForcedLogUtil.log (. (EventStrings.getInstance) "PERFORMANCE_MESSAGE") self)
  (values))
(do
  (java_overload AndroidBasicTitleProgressBar "onEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryEventObject")))) "ClassOrInterfaceType:AllBinaryEventObject"))
(fn AndroidBasicTitleProgressBar.onDisplayChangeEvent [self displayChangeEvent]
  (var (try_ok try_error try_value) (pcall (fn []
      (self:loadProgressImages)
      (self:updateCurrent)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.commonStrings.EXCEPTION_LABEL) ((. (require "allbinary_java") "to_string") (: (ExceptionUtil.getInstance) "getStackTrace" e))) self self.canvasStrings.ON_DISPLAY_CHANGE_EVENT)
          (set self.animation_pAndroidBasicTitleProgressBar (: (NullAnimationFactory.getFactoryInstance) "getInstance" 0))))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload AndroidBasicTitleProgressBar "onDisplayChangeEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "DisplayChangeEvent")))) "ClassOrInterfaceType:DisplayChangeEvent"))
(fn AndroidBasicTitleProgressBar.loadProgressImages [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var displayInfo (DisplayInfoSingleton.getInstance))
      (var lastWidth (displayInfo:getLastWidth))
      (var lastHeight (displayInfo:getLastHeight))
      (if (displayInfo:isPortraitWH lastWidth lastHeight)
        (do
          (self:setImages 0 lastWidth lastHeight))
        (do
          (self:setImages 2 lastWidth lastHeight))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "IllegalArgumentException")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:putF (.. "IllegalArgumentException " ((. (require "allbinary_java") "to_string") (: (ExceptionUtil.getInstance) "getStackTrace" e))) self "loadProgressImages")
          (set self.animation_pAndroidBasicTitleProgressBar (: (NullAnimationFactory.getFactoryInstance) "getInstance" 0))) ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.commonStrings.EXCEPTION_LABEL) ((. (require "allbinary_java") "to_string") (: (ExceptionUtil.getInstance) "getStackTrace" e))) self "loadProgressImages")
          (set self.animation_pAndroidBasicTitleProgressBar (: (NullAnimationFactory.getFactoryInstance) "getInstance" 0))))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload AndroidBasicTitleProgressBar "loadProgressImages" 0 nil "")
(fn AndroidBasicTitleProgressBar.isInitialized [self]
  (if (not (rawequal self.midletActivity_pAndroidBasicTitleProgressBar AndroidUtil.NULL_ACTIVITY))
    (do
      true)
    (do
      false)))
(java_overload AndroidBasicTitleProgressBar "isInitialized" 0 nil "")
(fn AndroidBasicTitleProgressBar.start [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self self.commonStrings.START_METHOD_NAME)
      ((java_super ProgressCanvas "start" 0) self)
      (self.midletActivity_pAndroidBasicTitleProgressBar:runOnUiThread self.showTitleProgressBarRunnable_pAndroidBasicTitleProgressBar)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.START_METHOD_NAME e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload AndroidBasicTitleProgressBar "start" 0 nil "")
(fn AndroidBasicTitleProgressBar.end_ [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self self.commonStrings.END_METHOD_NAME)
      (self.midletActivity_pAndroidBasicTitleProgressBar:runOnUiThread self.dismissTitleProgressBarRunnable_pAndroidBasicTitleProgressBar)
      ((java_super ProgressCanvas "end_" 0) self)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.END_METHOD_NAME e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload AndroidBasicTitleProgressBar "end_" 0 nil "")
(fn AndroidBasicTitleProgressBar.addEarlyPortion [self value text index]
  (var (try_ok try_error try_value) (pcall (fn []
      (set self.portion_pAndroidBasicTitleProgressBar value)
      ((java_super ProgressCanvas "addEarlyPortion" 3) self value text index)
      (if (not (rawequal self.midletActivity_pAndroidBasicTitleProgressBar AndroidUtil.NULL_ACTIVITY))
        (do
          (self.midletActivity_pAndroidBasicTitleProgressBar:runOnUiThread self.titleProgressDialogPortionSetProgressRunnable_pAndroidBasicTitleProgressBar))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.ADD_PORTION e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload AndroidBasicTitleProgressBar "addEarlyPortion" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (= (type java_a1) "number")) (or (= java_a2 nil) (= (type java_a2) "string"))) (= (type java_a3) "number"))) "INT:,ClassOrInterfaceType:String,INT:"))
(fn AndroidBasicTitleProgressBar.addPortion [self value text index]
  (var (try_ok try_error try_value) (pcall (fn []
      (set self.portion_pAndroidBasicTitleProgressBar value)
      ((java_super ProgressCanvas "addPortion" 3) self value text index)
      (self.midletActivity_pAndroidBasicTitleProgressBar:runOnUiThread self.titleProgressDialogPortionSetProgressRunnable_pAndroidBasicTitleProgressBar)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.ADD_PORTION e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload AndroidBasicTitleProgressBar "addPortion" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (= (type java_a1) "number")) (or (= java_a2 nil) (= (type java_a2) "string"))) (= (type java_a3) "number"))) "INT:,ClassOrInterfaceType:String,INT:"))
(fn AndroidBasicTitleProgressBar.addNormalPortion [self value text]
  (var (try_ok try_error try_value) (pcall (fn []
      (set self.portion_pAndroidBasicTitleProgressBar value)
      ((java_super ProgressCanvas "addNormalPortion" 2) self value text)
      (self.midletActivity_pAndroidBasicTitleProgressBar:runOnUiThread self.titleProgressDialogPortionSetProgressRunnable_pAndroidBasicTitleProgressBar)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.ADD_PORTION e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload AndroidBasicTitleProgressBar "addNormalPortion" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (or (= java_a2 nil) (= (type java_a2) "string")))) "INT:,ClassOrInterfaceType:String"))
(fn AndroidBasicTitleProgressBar.setValue [self value]
  (var (try_ok try_error try_value) (pcall (fn []
      ((java_super ProgressCanvas "setValue" 1) self value)
      (self.midletActivity_pAndroidBasicTitleProgressBar:runOnUiThread self.titleProgressDialogSetProgressRunnable_pAndroidBasicTitleProgressBar)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self "setValue" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload AndroidBasicTitleProgressBar "setValue" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn AndroidBasicTitleProgressBar.waitUntilDisplayed [self] nil)
(java_overload AndroidBasicTitleProgressBar "waitUntilDisplayed" 0 nil "")
(fn AndroidBasicTitleProgressBar.setImages [self index lastWidth lastHeight]
  (var image self.image_pAndroidBasicTitleProgressBar)
  (if (not (rawequal image NullImage.NULL_IMAGE))
    (do
      (if (: (Features.getInstance) "isFeature" (. (MainFeatureFactory.getInstance) "FULL_SCREEN"))
        (do
          (if (rawequal (. self.IMAGE_pAndroidBasicTitleProgressBar (+ index 1)) NullImage.NULL_IMAGE)
            (do
              (tset self.IMAGE_pAndroidBasicTitleProgressBar (+ index 1) (: (ImageScaleUtil.getInstance) "createImage2" (ImageCacheFactory.getInstance) image (+ lastWidth 0.0) (+ (image:getWidth) 0.0) (- (+ lastHeight 0.0) 20.0) (+ (image:getHeight) 0.0) false)))))
        (do
          (var nextIndex (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (if (rawequal (. self.IMAGE_pAndroidBasicTitleProgressBar (+ nextIndex 1)) NullImage.NULL_IMAGE)
            (do
              (tset self.IMAGE_pAndroidBasicTitleProgressBar (+ nextIndex 1) (: (ImageScaleUtil.getInstance) "createImage2" (ImageCacheFactory.getInstance) image (+ lastWidth 0.0) (+ (image:getWidth) 0.0) (- (+ lastHeight 0.0) 28.0) (+ (image:getHeight) 0.0) false)))))))))
(do
  (java_overload AndroidBasicTitleProgressBar "setImages" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number"))) "INT:,INT:,INT:"))
(fn AndroidBasicTitleProgressBar.initOpenGL [self graphics]
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.INIT)
  (set self.image_pAndroidBasicTitleProgressBar (: (GameFeatureImageCacheFactory.getInstance) "getWithKey" AndroidBasicTitleProgressBar.RESOURCE))
  (var preResourceImageUtil (PreResourceImageUtil.getInstance))
  (var size (or self.IMAGE_pAndroidBasicTitleProgressBar.n (length self.IMAGE_pAndroidBasicTitleProgressBar)))
  (for [index 0 (- size 1)]
    (if (not (rawequal (. self.IMAGE_pAndroidBasicTitleProgressBar (+ index 1)) NullImage.NULL_IMAGE))
      (do
        (tset self.IMAGE_pAndroidBasicTitleProgressBar (+ index 1) (preResourceImageUtil:encapsulate (. self.IMAGE_pAndroidBasicTitleProgressBar (+ index 1)))))))
  (self:updateCurrent)
  (values))
(do
  (java_overload AndroidBasicTitleProgressBar "initOpenGL" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn AndroidBasicTitleProgressBar.update [self graphics]
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.UPDATE)
  (self:initOpenGL graphics)
  (set self.image_pAndroidBasicTitleProgressBar (: (GameFeatureImageCacheFactory.getInstance) "getWithKey" AndroidBasicTitleProgressBar.RESOURCE))
  (var preResourceImageUtil (PreResourceImageUtil.getInstance))
  (var size (or self.IMAGE_pAndroidBasicTitleProgressBar.n (length self.IMAGE_pAndroidBasicTitleProgressBar)))
  (for [index 0 (- size 1)]
    (if (not (rawequal (. self.IMAGE_pAndroidBasicTitleProgressBar (+ index 1)) NullImage.NULL_IMAGE))
      (do
        (preResourceImageUtil:update graphics (. self.IMAGE_pAndroidBasicTitleProgressBar (+ index 1)))))))
(do
  (java_overload AndroidBasicTitleProgressBar "update" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn AndroidBasicTitleProgressBar.getImage [self index]
  (var image NullImage.NULL_IMAGE)
  (if (: (Features.getInstance) "isFeature" (. (MainFeatureFactory.getInstance) "FULL_SCREEN"))
    (do
      (set image (. self.IMAGE_pAndroidBasicTitleProgressBar (+ index 1))))
    (do
      (set image (. self.IMAGE_pAndroidBasicTitleProgressBar (+ (+ index 1) 1)))))
  image)
(do
  (java_overload AndroidBasicTitleProgressBar "getImage" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn AndroidBasicTitleProgressBar.paint2 [self graphics]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.animation_pAndroidBasicTitleProgressBar:paintXY graphics 0 20)
      ((java_super ProgressCanvas "paint2" 1) self graphics)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.canvasStrings.PAINT e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload AndroidBasicTitleProgressBar "paint2" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn AndroidBasicTitleProgressBar.setBackgroundResource [background]
  (set AndroidBasicTitleProgressBar.background background))
(fn AndroidBasicTitleProgressBar.setBackground [self background]
  ((java_super ProgressCanvas "setBackground" 1) self background)
  (self:updateCurrent)
  (values))
(do
  (java_overload AndroidBasicTitleProgressBar "setBackground" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn AndroidBasicTitleProgressBar.setPortion [self portion]
  (set self.portion_pAndroidBasicTitleProgressBar portion))
(do
  (java_overload AndroidBasicTitleProgressBar "setPortion" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn AndroidBasicTitleProgressBar.getPortion [self]
  self.portion_pAndroidBasicTitleProgressBar)
(java_overload AndroidBasicTitleProgressBar "getPortion" 0 nil "")
(set AndroidBasicTitleProgressBar.RESOURCE "ProgressImage")
(set AndroidBasicTitleProgressBar.background 0)
AndroidBasicTitleProgressBar

