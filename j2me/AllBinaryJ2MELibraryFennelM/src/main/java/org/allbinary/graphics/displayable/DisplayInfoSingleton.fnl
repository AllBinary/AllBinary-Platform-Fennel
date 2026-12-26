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
;; package org.allbinary.graphics.displayable
(var DisplayInfoSingleton {})
(tset package.loaded "org.allbinary.graphics.displayable.DisplayInfoSingleton" DisplayInfoSingleton)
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
(var Displayable (java_lazy "javax.microedition.lcdui.Displayable"))
(var AndroidUtil (java_lazy "org.allbinary.AndroidUtil"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var DisplayChangeEvent (java_lazy "org.allbinary.graphics.displayable.event.DisplayChangeEvent"))
(var DisplayChangeEventHandler (java_lazy "org.allbinary.graphics.displayable.event.DisplayChangeEventHandler"))
(var LastDisplayChangeEventHandler (java_lazy "org.allbinary.graphics.displayable.event.LastDisplayChangeEventHandler"))
(var OpenGLFeatureFactory (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureFactory"))
(var SWTJOGLProcessor (java_lazy "org.allbinary.graphics.threed.SWTJOGLProcessor"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var GenericOperatingSystem (java_lazy "org.allbinary.logic.system.os.GenericOperatingSystem"))
(var OperatingSystemFactory (java_lazy "org.allbinary.logic.system.os.OperatingSystemFactory"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var BaseScalable (java_lazy "org.allbinary.graphics.displayable.BaseScalable"))
(var ScalableListener (java_lazy "org.allbinary.graphics.displayable.ScalableListener"))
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
(set DisplayInfoSingleton.__index DisplayInfoSingleton)
(set DisplayInfoSingleton.className "DisplayInfoSingleton")
(set DisplayInfoSingleton.javaClassName "org.allbinary.graphics.displayable.DisplayInfoSingleton")
(fn DisplayInfoSingleton._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonLabels_pDisplayInfoSingleton (CommonLabels.getInstance))
  (set self.commonSeps_pDisplayInfoSingleton (CommonSeps.getInstance))
  (set self.commonStrings_pDisplayInfoSingleton (CommonStrings.getInstance))
  (set self.ORIENTATION "ORIENTATION")
  (set self.ADJUSTING_FOR_SCALING_IN_PORTRAIT "Adjusting for Scaling in portrait display ratio: ")
  (set self.ADJUSTING_FOR_SCALING_IN_LANDSCAPE "Adjusting for Scaling in landscape display ratio: ")
  (set self.last_pDisplayInfoSingleton (java_typed_array "I" (java_new_array 0 4)))
  (set self.lastHalf_pDisplayInfoSingleton (java_typed_array "I" (java_new_array 0 4)))
  (set self.full_pDisplayInfoSingleton (java_typed_array "I" (java_new_array 0 4)))
  (if (= self.top_pDisplayInfoSingleton nil)
    (do
      (set self.top_pDisplayInfoSingleton 0)))
  (if (= self.left_pDisplayInfoSingleton nil)
    (do
      (set self.left_pDisplayInfoSingleton 0)))
  (if (= self.xOffset_pDisplayInfoSingleton nil)
    (do
      (set self.xOffset_pDisplayInfoSingleton 0)))
  (if (= self.yOffset_pDisplayInfoSingleton nil)
    (do
      (set self.yOffset_pDisplayInfoSingleton 0)))
  (if (= self.scaleLargestTo_pDisplayInfoSingleton nil)
    (do
      (set self.scaleLargestTo_pDisplayInfoSingleton 0.0)))
  (set self.WIDTH 0)
  (set self.HEIGHT 1)
  (set self.CUSTOM_WIDTH 2)
  (set self.CUSTOM_HEIGHT 3)
  (set self.scalableListener_pDisplayInfoSingleton (BaseScalable.new))
  (if (= self.displayRatio_pDisplayInfoSingleton nil)
    (do
      (set self.displayRatio_pDisplayInfoSingleton 0.0)))
  (set self.ratio_pDisplayInfoSingleton 1.0)
  (set self.SET_LAST_SIZE_METHOD_NAME_pDisplayInfoSingleton "setLastSize")
  (set self.FULL_WIDTH_pDisplayInfoSingleton " FullWidth: ")
  (set self.FULL_HEIGHT_pDisplayInfoSingleton " FullHeight: ")
  (set self.LAST_WIDTH_pDisplayInfoSingleton "LastWidth: ")
  (set self.LAST_HEIGHT_pDisplayInfoSingleton " LastHeight: ")
  (set self.PORTRAIT_pDisplayInfoSingleton "Portrait")
  (set self.LANDSCAPE_pDisplayInfoSingleton "Landscape")
  (set self.displayChangeEvent (DisplayChangeEvent.new self))
  (set self.FIRE_METHOD_NAME_pDisplayInfoSingleton "fire")
  (set self.REASON_pDisplayInfoSingleton "reason: ")
  (set self.UPDATE_FROM_ORIENTATION_CHANGE_pDisplayInfoSingleton "Updating from Orientation Change ")
  (set self.list_pDisplayInfoSingleton (BasicArrayListD.new))
  (set self.DISPLAY_INFO_pDisplayInfoSingleton "Display Info: ")
  (set self.FULL_pDisplayInfoSingleton "full")
  (set self.LAST_pDisplayInfoSingleton "last")
  (set self.LAST_HALF_pDisplayInfoSingleton "lastHalf"))
(fn DisplayInfoSingleton.getInstance []
  DisplayInfoSingleton.SINGLETON)
(fn DisplayInfoSingleton._jinit [self]
  (DisplayInfoSingleton._init_fields self)
  (var size (or self.last_pDisplayInfoSingleton.n (length self.last_pDisplayInfoSingleton)))
  (for [index 0 (- size 1)]
    (tset self.last_pDisplayInfoSingleton (+ index 1) 0)
    (tset self.lastHalf_pDisplayInfoSingleton (+ index 1) 0)
    (tset self.full_pDisplayInfoSingleton (+ index 1) 0))
  (if (AndroidUtil.isAndroid)
    (do
      (set self.scaleLargestTo_pDisplayInfoSingleton 640.0))
    (do
      (set self.scaleLargestTo_pDisplayInfoSingleton 1080.0)))
  self)
(fn DisplayInfoSingleton.new [...]
  (var self (setmetatable {} DisplayInfoSingleton))
  (DisplayInfoSingleton._jinit self ...)
  self)
(fn DisplayInfoSingleton.getLastHalf [self]
  self.lastHalf_pDisplayInfoSingleton)
(fn DisplayInfoSingleton.getLast [self]
  self.last_pDisplayInfoSingleton)
(fn DisplayInfoSingleton.getFull [self]
  self.full_pDisplayInfoSingleton)
(fn DisplayInfoSingleton.getScaleLargestTo [self]
  self.scaleLargestTo_pDisplayInfoSingleton)
(fn DisplayInfoSingleton.setScaleLargestTo [self scaleLargestTo]
  (set self.scaleLargestTo_pDisplayInfoSingleton (+ scaleLargestTo 0.0)))
(fn DisplayInfoSingleton.setLastSize [self aLastWidth aLastHeight reason]
  (if (or (not (rawequal (. self.full_pDisplayInfoSingleton (+ self.WIDTH 1)) aLastWidth)) (not (rawequal (. self.full_pDisplayInfoSingleton (+ self.HEIGHT 1)) aLastHeight)))
    (do
      (self:setLastSizeForce aLastWidth aLastHeight reason))))
(fn DisplayInfoSingleton.setLastSizeForce [self aLastWidth aLastHeight reason]
  (var aLastWidth aLastWidth)
  (var aLastHeight aLastHeight)
  (var stringMaker (StringMaker.new))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (stringMaker:append (. (CommonLabels.getInstance) "START_LABEL")) "append" reason)) self self.SET_LAST_SIZE_METHOD_NAME_pDisplayInfoSingleton)
  (var aFullWidth aLastWidth)
  (var aFullHeight aLastHeight)
  (stringMaker:delete 0 (: stringMaker "length"))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (: (: (stringMaker:append self.FULL_WIDTH_pDisplayInfoSingleton) "appendint" aFullWidth) "append" self.FULL_HEIGHT_pDisplayInfoSingleton) "appendint" aFullHeight) "append" ((. (require "allbinary_java") "to_string") self))) self self.SET_LAST_SIZE_METHOD_NAME_pDisplayInfoSingleton)
  (var operatingSystemInterface (: (OperatingSystemFactory.getInstance) "getOperatingSystemInstance"))
  (if (operatingSystemInterface:isOverScan)
    (do
      (set aLastWidth (java_idiv (- (band (+ (* aLastWidth (operatingSystemInterface:getOverScanXPercent)) 0x80000000) 0xFFFFFFFF) 0x80000000) 100))
      (set aLastHeight (java_idiv (- (band (+ (* aLastHeight (operatingSystemInterface:getOverScanYPercent)) 0x80000000) 0xFFFFFFFF) 0x80000000) 100))))
  (if (operatingSystemInterface:isScalable)
    (do
      (if (self:isPortraitWH aLastWidth aLastHeight)
        (do
          (if (> (+ aLastHeight 0.0) self.scaleLargestTo_pDisplayInfoSingleton)
            (do
              (set self.displayRatio_pDisplayInfoSingleton (/ self.scaleLargestTo_pDisplayInfoSingleton (+ aLastHeight 0.0)))
              (set self.ratio_pDisplayInfoSingleton (/ (+ aLastHeight 0.0) self.scaleLargestTo_pDisplayInfoSingleton))
              (stringMaker:delete 0 (: stringMaker "length"))
              (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (stringMaker:append self.ADJUSTING_FOR_SCALING_IN_PORTRAIT) "appendfloat" self.displayRatio_pDisplayInfoSingleton)) self self.SET_LAST_SIZE_METHOD_NAME_pDisplayInfoSingleton)
              (set aLastWidth (java_int (* (+ aLastWidth 0.0) self.displayRatio_pDisplayInfoSingleton)))
              (set aLastHeight (java_int (* (+ aLastHeight 0.0) self.displayRatio_pDisplayInfoSingleton)))
              (self.scalableListener_pDisplayInfoSingleton:scale self.ratio_pDisplayInfoSingleton))
            (do
              (set self.ratio_pDisplayInfoSingleton 1.0)
              (self.scalableListener_pDisplayInfoSingleton:scale self.ratio_pDisplayInfoSingleton))))
        (do
          (if (> (+ aLastWidth 0.0) self.scaleLargestTo_pDisplayInfoSingleton)
            (do
              (set self.displayRatio_pDisplayInfoSingleton (/ self.scaleLargestTo_pDisplayInfoSingleton (+ aLastWidth 0.0)))
              (set self.ratio_pDisplayInfoSingleton (/ (+ aLastWidth 0.0) self.scaleLargestTo_pDisplayInfoSingleton))
              (stringMaker:delete 0 (: stringMaker "length"))
              (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (stringMaker:append self.ADJUSTING_FOR_SCALING_IN_LANDSCAPE) "appendfloat" self.displayRatio_pDisplayInfoSingleton)) self self.SET_LAST_SIZE_METHOD_NAME_pDisplayInfoSingleton)
              (set aLastWidth (java_int (* (+ aLastWidth 0.0) self.displayRatio_pDisplayInfoSingleton)))
              (set aLastHeight (java_int (* (+ aLastHeight 0.0) self.displayRatio_pDisplayInfoSingleton)))
              (self.scalableListener_pDisplayInfoSingleton:scale self.ratio_pDisplayInfoSingleton))
            (do
              (set self.ratio_pDisplayInfoSingleton 1.0)
              (self.scalableListener_pDisplayInfoSingleton:scale self.ratio_pDisplayInfoSingleton)))))))
  (stringMaker:delete 0 (: stringMaker "length"))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (: (stringMaker:append self.LAST_WIDTH_pDisplayInfoSingleton) "appendint" aLastWidth) "append" self.LAST_HEIGHT_pDisplayInfoSingleton) "appendint" aLastHeight)) self self.SET_LAST_SIZE_METHOD_NAME_pDisplayInfoSingleton)
  (set self.xOffset_pDisplayInfoSingleton (- (band (+ (- aFullWidth aLastWidth) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (set self.yOffset_pDisplayInfoSingleton (- (band (+ (- aFullHeight aLastHeight) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (set self.left_pDisplayInfoSingleton (self.scalableListener_pDisplayInfoSingleton:getLeft self.xOffset_pDisplayInfoSingleton))
  (set self.top_pDisplayInfoSingleton (self.scalableListener_pDisplayInfoSingleton:getTop self.yOffset_pDisplayInfoSingleton))
  (tset self.full_pDisplayInfoSingleton (+ self.WIDTH 1) aFullWidth)
  (tset self.full_pDisplayInfoSingleton (+ self.HEIGHT 1) aFullHeight)
  (tset self.last_pDisplayInfoSingleton (+ self.WIDTH 1) aLastWidth)
  (tset self.lastHalf_pDisplayInfoSingleton (+ self.WIDTH 1) (// (. self.last_pDisplayInfoSingleton (+ self.WIDTH 1)) (lshift 1 (band 1 31))))
  (tset self.last_pDisplayInfoSingleton (+ self.HEIGHT 1) aLastHeight)
  (tset self.lastHalf_pDisplayInfoSingleton (+ self.HEIGHT 1) (// (. self.last_pDisplayInfoSingleton (+ self.HEIGHT 1)) (lshift 1 (band 1 31))))
  (: (SWTJOGLProcessor.getInstance) "setCustom" aLastWidth aLastHeight self.ratio_pDisplayInfoSingleton)
  (self:add self.SET_LAST_SIZE_METHOD_NAME_pDisplayInfoSingleton)
  (values))
(fn DisplayInfoSingleton.isPortraitWH [self lastWidth lastHeight]
  (if (> lastHeight lastWidth)
    (do
      true)
    (do
      false)))
(fn DisplayInfoSingleton.isPortrait [self]
  (self:isPortraitWH (. self.last_pDisplayInfoSingleton (+ self.WIDTH 1)) (. self.last_pDisplayInfoSingleton (+ self.HEIGHT 1))))
(fn DisplayInfoSingleton.add [self reason]
  (var stringMaker (StringMaker.new))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (stringMaker:append self.REASON_pDisplayInfoSingleton) "append" reason)) self self.FIRE_METHOD_NAME_pDisplayInfoSingleton)
  (stringMaker:delete 0 (: stringMaker "length"))
  (self.logUtil:putF (self:toStringAppend stringMaker) self self.FIRE_METHOD_NAME_pDisplayInfoSingleton)
  (self.list_pDisplayInfoSingleton:add reason)
  (values))
(fn DisplayInfoSingleton.process [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (> (self.list_pDisplayInfoSingleton:size) 0)
        (do
          (self:processForced)))
      (self.list_pDisplayInfoSingleton:clear)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (PreLogUtil.putOE self.commonStrings_pDisplayInfoSingleton.EXCEPTION self self.FIRE_METHOD_NAME_pDisplayInfoSingleton e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn DisplayInfoSingleton.processForced [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var swtJOGLProcessor (SWTJOGLProcessor.getInstance))
      (swtJOGLProcessor:clear)
      (: (DisplayChangeEventHandler.getInstance) "fireEvent" self.displayChangeEvent)
      (: (LastDisplayChangeEventHandler.getInstance) "fireEvent" self.displayChangeEvent)
      (swtJOGLProcessor:onSurfaceChanged)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (PreLogUtil.putOE self.commonStrings_pDisplayInfoSingleton.EXCEPTION self self.FIRE_METHOD_NAME_pDisplayInfoSingleton e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn DisplayInfoSingleton.update [self displayable reason]
  (var aLastWidth (displayable:getWidth))
  (var aLastHeight (displayable:getHeight))
  (var aFullWidth aLastWidth)
  (var aFullHeight aLastHeight)
  (var stringMaker (StringMaker.new))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (: (: (: (: (: (stringMaker:append (. (CommonLabels.getInstance) "START_LABEL")) "append" reason) "append" self.LAST_WIDTH_pDisplayInfoSingleton) "appendint" aLastWidth) "append" self.LAST_HEIGHT_pDisplayInfoSingleton) "appendint" aLastHeight) "append" self.commonSeps_pDisplayInfoSingleton.SPACE) "append" ((. (require "allbinary_java") "to_string") self))) self self.commonStrings_pDisplayInfoSingleton.UPDATE)
  (if (and (> aLastWidth 0) (> aLastHeight 0))
    (do
      (var features (Features.getInstance))
      (var openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
      (if (or (or (not (pick-values 1 (features:isDefault openGLFeatureFactory.OPENGL))) (not (rawequal (. self.last_pDisplayInfoSingleton (+ self.WIDTH 1)) aLastWidth))) (not (rawequal (. self.last_pDisplayInfoSingleton (+ self.HEIGHT 1)) aLastHeight)))
        (do
          (stringMaker:delete 0 (: stringMaker "length"))
          (self.logUtil:putF ((. (require "allbinary_java") "to_string") (stringMaker:append self.UPDATE_FROM_ORIENTATION_CHANGE_pDisplayInfoSingleton)) self self.commonStrings_pDisplayInfoSingleton.UPDATE)
          (var operatingSystemInterface (: (OperatingSystemFactory.getInstance) "getOperatingSystemInstance"))
          (if (operatingSystemInterface:isOverScan)
            (do
              (set aLastWidth (java_idiv (- (band (+ (* aLastWidth (operatingSystemInterface:getOverScanXPercent)) 0x80000000) 0xFFFFFFFF) 0x80000000) 100))
              (set aLastHeight (java_idiv (- (band (+ (* aLastHeight (operatingSystemInterface:getOverScanYPercent)) 0x80000000) 0xFFFFFFFF) 0x80000000) 100))))
          (if (operatingSystemInterface:isScalable)
            (do
              (if (self:isPortraitWH aLastWidth aLastHeight)
                (do
                  (if (> (+ aLastHeight 0.0) self.scaleLargestTo_pDisplayInfoSingleton)
                    (do
                      (set self.displayRatio_pDisplayInfoSingleton (/ self.scaleLargestTo_pDisplayInfoSingleton (+ aLastHeight 0.0)))
                      (set self.ratio_pDisplayInfoSingleton (/ (+ aLastHeight 0.0) self.scaleLargestTo_pDisplayInfoSingleton))
                      (stringMaker:delete 0 (: stringMaker "length"))
                      (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (stringMaker:append self.ADJUSTING_FOR_SCALING_IN_PORTRAIT) "appendfloat" self.displayRatio_pDisplayInfoSingleton)) self self.commonStrings_pDisplayInfoSingleton.UPDATE)
                      (set aLastWidth (java_int (* (+ aLastWidth 0.0) self.displayRatio_pDisplayInfoSingleton)))
                      (set aLastHeight (java_int (* (+ aLastHeight 0.0) self.displayRatio_pDisplayInfoSingleton)))
                      (self.scalableListener_pDisplayInfoSingleton:scale self.ratio_pDisplayInfoSingleton))
                    (do
                      (set self.ratio_pDisplayInfoSingleton 1.0)
                      (self.scalableListener_pDisplayInfoSingleton:scale self.ratio_pDisplayInfoSingleton))))
                (do
                  (if (> (+ aLastWidth 0.0) self.scaleLargestTo_pDisplayInfoSingleton)
                    (do
                      (set self.displayRatio_pDisplayInfoSingleton (/ self.scaleLargestTo_pDisplayInfoSingleton (+ aLastWidth 0.0)))
                      (set self.ratio_pDisplayInfoSingleton (/ (+ aLastWidth 0.0) self.scaleLargestTo_pDisplayInfoSingleton))
                      (stringMaker:delete 0 (: stringMaker "length"))
                      (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (stringMaker:append self.ADJUSTING_FOR_SCALING_IN_LANDSCAPE) "appendfloat" self.displayRatio_pDisplayInfoSingleton)) self self.commonStrings_pDisplayInfoSingleton.UPDATE)
                      (set aLastWidth (java_int (* (+ aLastWidth 0.0) self.displayRatio_pDisplayInfoSingleton)))
                      (set aLastHeight (java_int (* (+ aLastHeight 0.0) self.displayRatio_pDisplayInfoSingleton)))
                      (self.scalableListener_pDisplayInfoSingleton:scale self.ratio_pDisplayInfoSingleton))
                    (do
                      (set self.ratio_pDisplayInfoSingleton 1.0)
                      (self.scalableListener_pDisplayInfoSingleton:scale self.ratio_pDisplayInfoSingleton)))))))
          (stringMaker:delete 0 (: stringMaker "length"))
          (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (: (: (stringMaker:append self.UPDATE_FROM_ORIENTATION_CHANGE_pDisplayInfoSingleton) "append" self.LAST_WIDTH_pDisplayInfoSingleton) "appendint" aLastWidth) "append" self.LAST_HEIGHT_pDisplayInfoSingleton) "appendint" aLastHeight)) self self.commonStrings_pDisplayInfoSingleton.UPDATE)
          (set self.xOffset_pDisplayInfoSingleton (- (band (+ (- aFullWidth aLastWidth) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (set self.yOffset_pDisplayInfoSingleton (- (band (+ (- aFullHeight aLastHeight) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (set self.left_pDisplayInfoSingleton (self.scalableListener_pDisplayInfoSingleton:getLeft self.xOffset_pDisplayInfoSingleton))
          (set self.top_pDisplayInfoSingleton (self.scalableListener_pDisplayInfoSingleton:getTop self.yOffset_pDisplayInfoSingleton))
          (tset self.full_pDisplayInfoSingleton (+ self.WIDTH 1) aFullWidth)
          (tset self.full_pDisplayInfoSingleton (+ self.HEIGHT 1) aFullHeight)
          (tset self.last_pDisplayInfoSingleton (+ self.WIDTH 1) aLastWidth)
          (tset self.lastHalf_pDisplayInfoSingleton (+ self.WIDTH 1) (// (. self.last_pDisplayInfoSingleton (+ self.WIDTH 1)) (lshift 1 (band 1 31))))
          (tset self.last_pDisplayInfoSingleton (+ self.HEIGHT 1) aLastHeight)
          (tset self.lastHalf_pDisplayInfoSingleton (+ self.HEIGHT 1) (// (. self.last_pDisplayInfoSingleton (+ self.HEIGHT 1)) (lshift 1 (band 1 31))))
          (: (SWTJOGLProcessor.getInstance) "setCustom" aLastWidth aLastHeight self.ratio_pDisplayInfoSingleton)
          (self:add self.commonStrings_pDisplayInfoSingleton.UPDATE))))))
(fn DisplayInfoSingleton.toString [self]
  (var stringBuffer (StringMaker.new))
  (self:toStringAppend stringBuffer))
(do
  (set DisplayInfoSingleton.__tostring (fn [self]
      (self:toString))))
(fn DisplayInfoSingleton.toStringAppend [self stringBuffer]
  (stringBuffer:append self.DISPLAY_INFO_pDisplayInfoSingleton)
  (stringBuffer:append self.FULL_pDisplayInfoSingleton)
  (stringBuffer:append self.commonLabels_pDisplayInfoSingleton.WIDTH_LABEL)
  (stringBuffer:appendint (. self.full_pDisplayInfoSingleton (+ self.WIDTH 1)))
  (stringBuffer:append self.commonSeps_pDisplayInfoSingleton.SPACE)
  (stringBuffer:append self.FULL_pDisplayInfoSingleton)
  (stringBuffer:append self.commonLabels_pDisplayInfoSingleton.HEIGHT_LABEL)
  (stringBuffer:appendint (. self.full_pDisplayInfoSingleton (+ self.HEIGHT 1)))
  (stringBuffer:append self.commonSeps_pDisplayInfoSingleton.SPACE)
  (stringBuffer:append self.LAST_pDisplayInfoSingleton)
  (stringBuffer:append self.commonLabels_pDisplayInfoSingleton.WIDTH_LABEL)
  (stringBuffer:appendint (. self.last_pDisplayInfoSingleton (+ self.WIDTH 1)))
  (stringBuffer:append self.commonSeps_pDisplayInfoSingleton.SPACE)
  (stringBuffer:append self.LAST_pDisplayInfoSingleton)
  (stringBuffer:append self.commonLabels_pDisplayInfoSingleton.HEIGHT_LABEL)
  (stringBuffer:appendint (. self.last_pDisplayInfoSingleton (+ self.HEIGHT 1)))
  (stringBuffer:append self.commonSeps_pDisplayInfoSingleton.SPACE)
  (stringBuffer:append self.LAST_HALF_pDisplayInfoSingleton)
  (stringBuffer:append self.commonLabels_pDisplayInfoSingleton.WIDTH_LABEL)
  (stringBuffer:appendint (. self.lastHalf_pDisplayInfoSingleton (+ self.WIDTH 1)))
  (stringBuffer:append self.commonSeps_pDisplayInfoSingleton.SPACE)
  (stringBuffer:append self.LAST_HALF_pDisplayInfoSingleton)
  (stringBuffer:append self.commonLabels_pDisplayInfoSingleton.HEIGHT_LABEL)
  (stringBuffer:appendint (. self.lastHalf_pDisplayInfoSingleton (+ self.HEIGHT 1)))
  (stringBuffer:append self.commonSeps_pDisplayInfoSingleton.SPACE)
  (stringBuffer:append ((fn []
      (if (self:isPortrait)
        (do
          self.PORTRAIT_pDisplayInfoSingleton)
        (do
          self.LANDSCAPE_pDisplayInfoSingleton)))))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(fn DisplayInfoSingleton.getTop [self]
  self.top_pDisplayInfoSingleton)
(fn DisplayInfoSingleton.getLeft [self]
  self.left_pDisplayInfoSingleton)
(fn DisplayInfoSingleton.getLastWidth [self]
  (. self.last_pDisplayInfoSingleton (+ self.WIDTH 1)))
(fn DisplayInfoSingleton.getLastHeight [self]
  (. self.last_pDisplayInfoSingleton (+ self.HEIGHT 1)))
(fn DisplayInfoSingleton.getLastHalfWidth [self]
  (. self.lastHalf_pDisplayInfoSingleton (+ self.WIDTH 1)))
(fn DisplayInfoSingleton.getLastHalfHeight [self]
  (. self.lastHalf_pDisplayInfoSingleton (+ self.HEIGHT 1)))
(fn DisplayInfoSingleton.getCustomLastWidth [self]
  (. self.last_pDisplayInfoSingleton (+ self.CUSTOM_WIDTH 1)))
(fn DisplayInfoSingleton.getCustomLastHeight [self]
  (. self.last_pDisplayInfoSingleton (+ self.CUSTOM_HEIGHT 1)))
(fn DisplayInfoSingleton.getRawLastWidth [self]
  (. self.last_pDisplayInfoSingleton (+ self.WIDTH 1)))
(fn DisplayInfoSingleton.getRawLastHeight [self]
  (. self.last_pDisplayInfoSingleton (+ self.HEIGHT 1)))
(fn DisplayInfoSingleton.setCustom [self width height]
  (tset self.last_pDisplayInfoSingleton (+ self.CUSTOM_WIDTH 1) width)
  (tset self.lastHalf_pDisplayInfoSingleton (+ self.CUSTOM_WIDTH 1) (// (. self.last_pDisplayInfoSingleton (+ self.CUSTOM_WIDTH 1)) (lshift 1 (band 1 31))))
  (tset self.last_pDisplayInfoSingleton (+ self.CUSTOM_HEIGHT 1) height)
  (tset self.lastHalf_pDisplayInfoSingleton (+ self.CUSTOM_HEIGHT 1) (// (. self.last_pDisplayInfoSingleton (+ self.CUSTOM_HEIGHT 1)) (lshift 1 (band 1 31)))))
(fn DisplayInfoSingleton.setScalableListener [self scalableListener]
  (set self.scalableListener_pDisplayInfoSingleton scalableListener))
(fn DisplayInfoSingleton.getScalableListener [self]
  self.scalableListener_pDisplayInfoSingleton)
(fn DisplayInfoSingleton.getRatio [self]
  self.ratio_pDisplayInfoSingleton)
(fn DisplayInfoSingleton.getDisplayRatio [self]
  self.displayRatio_pDisplayInfoSingleton)
(fn DisplayInfoSingleton.setOffset [self left top]
  (set self.left_pDisplayInfoSingleton left))
(fn DisplayInfoSingleton.getxOffset [self]
  self.xOffset_pDisplayInfoSingleton)
(fn DisplayInfoSingleton.getyOffset [self]
  self.yOffset_pDisplayInfoSingleton)
(set DisplayInfoSingleton.SINGLETON (DisplayInfoSingleton.new))
DisplayInfoSingleton

