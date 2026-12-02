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
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set DisplayInfoSingleton.__index DisplayInfoSingleton)
(set DisplayInfoSingleton.className "DisplayInfoSingleton")
(set DisplayInfoSingleton.javaClassName "org.allbinary.graphics.displayable.DisplayInfoSingleton")
(fn DisplayInfoSingleton._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonLabels (CommonLabels.getInstance))
  (set self.commonSeps (CommonSeps.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.ORIENTATION "ORIENTATION")
  (set self.ADJUSTING_FOR_SCALING_IN_PORTRAIT "Adjusting for Scaling in portrait display ratio: ")
  (set self.ADJUSTING_FOR_SCALING_IN_LANDSCAPE "Adjusting for Scaling in landscape display ratio: ")
  (set self.last (java_typed_array "I" (java_new_array 0 4)))
  (set self.lastHalf (java_typed_array "I" (java_new_array 0 4)))
  (set self.full (java_typed_array "I" (java_new_array 0 4)))
  (if (= self.top nil)
    (do
      (set self.top 0)))
  (if (= self.left nil)
    (do
      (set self.left 0)))
  (if (= self.xOffset nil)
    (do
      (set self.xOffset 0)))
  (if (= self.yOffset nil)
    (do
      (set self.yOffset 0)))
  (if (= self.scaleLargestTo nil)
    (do
      (set self.scaleLargestTo 0.0)))
  (set self.WIDTH 0)
  (set self.HEIGHT 1)
  (set self.CUSTOM_WIDTH 2)
  (set self.CUSTOM_HEIGHT 3)
  (set self.scalableListener (BaseScalable.new))
  (if (= self.displayRatio nil)
    (do
      (set self.displayRatio 0.0)))
  (set self.ratio 1.0)
  (set self.SET_LAST_SIZE_METHOD_NAME "setLastSize")
  (set self.FULL_WIDTH " FullWidth: ")
  (set self.FULL_HEIGHT " FullHeight: ")
  (set self.LAST_WIDTH "LastWidth: ")
  (set self.LAST_HEIGHT " LastHeight: ")
  (set self.PORTRAIT "Portrait")
  (set self.LANDSCAPE "Landscape")
  (set self.displayChangeEvent (DisplayChangeEvent.new self))
  (set self.FIRE_METHOD_NAME "fire")
  (set self.REASON "reason: ")
  (set self.UPDATE_FROM_ORIENTATION_CHANGE "Updating from Orientation Change ")
  (tset self "list" (BasicArrayListD.new))
  (set self.DISPLAY_INFO "Display Info: ")
  (set self.FULL "full")
  (set self.LAST "last")
  (set self.LAST_HALF "lastHalf"))
(fn DisplayInfoSingleton.getInstance []
  DisplayInfoSingleton.SINGLETON)
(fn DisplayInfoSingleton._jinit [self]
  (DisplayInfoSingleton._init_fields self)
  (var size (or self.last.n (length self.last)))
  (for [index 0 (- size 1)]
    (tset self.last (+ index 1) 0)
    (tset self.lastHalf (+ index 1) 0)
    (tset self.full (+ index 1) 0))
  (if (AndroidUtil.isAndroid)
    (do
      (set self.scaleLargestTo 640.0))
    (do
      (set self.scaleLargestTo 1080.0)))
  self)
(fn DisplayInfoSingleton.new [...]
  (var self (setmetatable {} DisplayInfoSingleton))
  (DisplayInfoSingleton._jinit self ...)
  self)
(fn DisplayInfoSingleton.getLastHalf [self]
  self.lastHalf)
(fn DisplayInfoSingleton.getLast [self]
  self.last)
(fn DisplayInfoSingleton.getFull [self]
  self.full)
(fn DisplayInfoSingleton.getScaleLargestTo [self]
  self.scaleLargestTo)
(fn DisplayInfoSingleton.setScaleLargestTo [self scaleLargestTo]
  (set self.scaleLargestTo (+ scaleLargestTo 0.0)))
(fn DisplayInfoSingleton.setLastSize [self aLastWidth aLastHeight reason]
  (if (or (not (rawequal (. self.full (+ self.WIDTH 1)) aLastWidth)) (not (rawequal (. self.full (+ self.HEIGHT 1)) aLastHeight)))
    (do
      (self:setLastSizeForce aLastWidth aLastHeight reason))))
(fn DisplayInfoSingleton.setLastSizeForce [self aLastWidth aLastHeight reason]
  (var aLastWidth aLastWidth)
  (var aLastHeight aLastHeight)
  (var stringMaker (StringMaker.new))
  (self.logUtil:putF (tostring (: (stringMaker:append (. (CommonLabels.getInstance) "START_LABEL")) "append" reason)) self self.SET_LAST_SIZE_METHOD_NAME)
  (var aFullWidth aLastWidth)
  (var aFullHeight aLastHeight)
  (stringMaker:delete 0 (: stringMaker "length"))
  (self.logUtil:putF (tostring (: (: (: (: (stringMaker:append self.FULL_WIDTH) "appendint" aFullWidth) "append" self.FULL_HEIGHT) "appendint" aFullHeight) "append" (tostring self))) self self.SET_LAST_SIZE_METHOD_NAME)
  (var operatingSystemInterface (: (OperatingSystemFactory.getInstance) "getOperatingSystemInstance"))
  (if (operatingSystemInterface:isOverScan)
    (do
      (set aLastWidth (/ (* aLastWidth (operatingSystemInterface:getOverScanXPercent)) 100))
      (set aLastHeight (/ (* aLastHeight (operatingSystemInterface:getOverScanYPercent)) 100))))
  (if (operatingSystemInterface:isScalable)
    (do
      (if (self:isPortraitWH aLastWidth aLastHeight)
        (do
          (if (> (+ aLastHeight 0.0) self.scaleLargestTo)
            (do
              (set self.displayRatio (/ self.scaleLargestTo (+ aLastHeight 0.0)))
              (set self.ratio (/ (+ aLastHeight 0.0) self.scaleLargestTo))
              (stringMaker:delete 0 (: stringMaker "length"))
              (self.logUtil:putF (tostring (: (stringMaker:append self.ADJUSTING_FOR_SCALING_IN_PORTRAIT) "appendfloat" self.displayRatio)) self self.SET_LAST_SIZE_METHOD_NAME)
              (set aLastWidth (java_int (* (+ aLastWidth 0.0) self.displayRatio)))
              (set aLastHeight (java_int (* (+ aLastHeight 0.0) self.displayRatio)))
              (self.scalableListener:scale self.ratio))
            (do
              (set self.ratio 1.0)
              (self.scalableListener:scale self.ratio))))
        (do
          (if (> (+ aLastWidth 0.0) self.scaleLargestTo)
            (do
              (set self.displayRatio (/ self.scaleLargestTo (+ aLastWidth 0.0)))
              (set self.ratio (/ (+ aLastWidth 0.0) self.scaleLargestTo))
              (stringMaker:delete 0 (: stringMaker "length"))
              (self.logUtil:putF (tostring (: (stringMaker:append self.ADJUSTING_FOR_SCALING_IN_LANDSCAPE) "appendfloat" self.displayRatio)) self self.SET_LAST_SIZE_METHOD_NAME)
              (set aLastWidth (java_int (* (+ aLastWidth 0.0) self.displayRatio)))
              (set aLastHeight (java_int (* (+ aLastHeight 0.0) self.displayRatio)))
              (self.scalableListener:scale self.ratio))
            (do
              (set self.ratio 1.0)
              (self.scalableListener:scale self.ratio)))))))
  (stringMaker:delete 0 (: stringMaker "length"))
  (self.logUtil:putF (tostring (: (: (: (stringMaker:append self.LAST_WIDTH) "appendint" aLastWidth) "append" self.LAST_HEIGHT) "appendint" aLastHeight)) self self.SET_LAST_SIZE_METHOD_NAME)
  (set self.xOffset (- aFullWidth aLastWidth))
  (set self.yOffset (- aFullHeight aLastHeight))
  (set self.left (self.scalableListener:getLeft self.xOffset))
  (set self.top (self.scalableListener:getTop self.yOffset))
  (tset self.full (+ self.WIDTH 1) aFullWidth)
  (tset self.full (+ self.HEIGHT 1) aFullHeight)
  (tset self.last (+ self.WIDTH 1) aLastWidth)
  (tset self.lastHalf (+ self.WIDTH 1) (// (. self.last (+ self.WIDTH 1)) (lshift 1 1)))
  (tset self.last (+ self.HEIGHT 1) aLastHeight)
  (tset self.lastHalf (+ self.HEIGHT 1) (// (. self.last (+ self.HEIGHT 1)) (lshift 1 1)))
  (: (SWTJOGLProcessor.getInstance) "setCustom" aLastWidth aLastHeight self.ratio)
  (self:add self.SET_LAST_SIZE_METHOD_NAME)
  (values))
(fn DisplayInfoSingleton.isPortraitWH [self lastWidth lastHeight]
  (if (> lastHeight lastWidth)
    (do
      true)
    (do
      false)))
(fn DisplayInfoSingleton.isPortrait [self]
  (self:isPortraitWH (. self.last (+ self.WIDTH 1)) (. self.last (+ self.HEIGHT 1))))
(fn DisplayInfoSingleton.add [self reason]
  (var stringMaker (StringMaker.new))
  (self.logUtil:putF (tostring (: (stringMaker:append self.REASON) "append" reason)) self self.FIRE_METHOD_NAME)
  (stringMaker:delete 0 (: stringMaker "length"))
  (self.logUtil:putF (self:toStringAppend stringMaker) self self.FIRE_METHOD_NAME)
  (: (. self "list") "add" reason)
  (values))
(fn DisplayInfoSingleton.process [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (> (: (. self "list") "size") 0)
        (do
          (self:processForced)))
      (: (. self "list") "clear")
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (PreLogUtil.putOE self.commonStrings.EXCEPTION self self.FIRE_METHOD_NAME e))))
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
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (PreLogUtil.putOE self.commonStrings.EXCEPTION self self.FIRE_METHOD_NAME e))))
(fn DisplayInfoSingleton.update [self displayable reason]
  (var aLastWidth (displayable:getWidth))
  (var aLastHeight (displayable:getHeight))
  (var aFullWidth aLastWidth)
  (var aFullHeight aLastHeight)
  (var stringMaker (StringMaker.new))
  (self.logUtil:putF (tostring (: (: (: (: (: (: (: (stringMaker:append (. (CommonLabels.getInstance) "START_LABEL")) "append" reason) "append" self.LAST_WIDTH) "appendint" aLastWidth) "append" self.LAST_HEIGHT) "appendint" aLastHeight) "append" self.commonSeps.SPACE) "append" (tostring self))) self self.commonStrings.UPDATE)
  (if (and (> aLastWidth 0) (> aLastHeight 0))
    (do
      (var features (Features.getInstance))
      (var openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
      (if (or (or (not (pick-values 1 (features:isDefault openGLFeatureFactory.OPENGL))) (not (rawequal (. self.last (+ self.WIDTH 1)) aLastWidth))) (not (rawequal (. self.last (+ self.HEIGHT 1)) aLastHeight)))
        (do
          (stringMaker:delete 0 (: stringMaker "length"))
          (self.logUtil:putF (tostring (stringMaker:append self.UPDATE_FROM_ORIENTATION_CHANGE)) self self.commonStrings.UPDATE)
          (var operatingSystemInterface (: (OperatingSystemFactory.getInstance) "getOperatingSystemInstance"))
          (if (operatingSystemInterface:isOverScan)
            (do
              (set aLastWidth (/ (* aLastWidth (operatingSystemInterface:getOverScanXPercent)) 100))
              (set aLastHeight (/ (* aLastHeight (operatingSystemInterface:getOverScanYPercent)) 100))))
          (if (operatingSystemInterface:isScalable)
            (do
              (if (self:isPortraitWH aLastWidth aLastHeight)
                (do
                  (if (> (+ aLastHeight 0.0) self.scaleLargestTo)
                    (do
                      (set self.displayRatio (/ self.scaleLargestTo (+ aLastHeight 0.0)))
                      (set self.ratio (/ (+ aLastHeight 0.0) self.scaleLargestTo))
                      (stringMaker:delete 0 (: stringMaker "length"))
                      (self.logUtil:putF (tostring (: (stringMaker:append self.ADJUSTING_FOR_SCALING_IN_PORTRAIT) "appendfloat" self.displayRatio)) self self.commonStrings.UPDATE)
                      (set aLastWidth (java_int (* (+ aLastWidth 0.0) self.displayRatio)))
                      (set aLastHeight (java_int (* (+ aLastHeight 0.0) self.displayRatio)))
                      (self.scalableListener:scale self.ratio))
                    (do
                      (set self.ratio 1.0)
                      (self.scalableListener:scale self.ratio))))
                (do
                  (if (> (+ aLastWidth 0.0) self.scaleLargestTo)
                    (do
                      (set self.displayRatio (/ self.scaleLargestTo (+ aLastWidth 0.0)))
                      (set self.ratio (/ (+ aLastWidth 0.0) self.scaleLargestTo))
                      (stringMaker:delete 0 (: stringMaker "length"))
                      (self.logUtil:putF (tostring (: (stringMaker:append self.ADJUSTING_FOR_SCALING_IN_LANDSCAPE) "appendfloat" self.displayRatio)) self self.commonStrings.UPDATE)
                      (set aLastWidth (java_int (* (+ aLastWidth 0.0) self.displayRatio)))
                      (set aLastHeight (java_int (* (+ aLastHeight 0.0) self.displayRatio)))
                      (self.scalableListener:scale self.ratio))
                    (do
                      (set self.ratio 1.0)
                      (self.scalableListener:scale self.ratio)))))))
          (stringMaker:delete 0 (: stringMaker "length"))
          (self.logUtil:putF (tostring (: (: (: (: (stringMaker:append self.UPDATE_FROM_ORIENTATION_CHANGE) "append" self.LAST_WIDTH) "appendint" aLastWidth) "append" self.LAST_HEIGHT) "appendint" aLastHeight)) self self.commonStrings.UPDATE)
          (set self.xOffset (- aFullWidth aLastWidth))
          (set self.yOffset (- aFullHeight aLastHeight))
          (set self.left (self.scalableListener:getLeft self.xOffset))
          (set self.top (self.scalableListener:getTop self.yOffset))
          (tset self.full (+ self.WIDTH 1) aFullWidth)
          (tset self.full (+ self.HEIGHT 1) aFullHeight)
          (tset self.last (+ self.WIDTH 1) aLastWidth)
          (tset self.lastHalf (+ self.WIDTH 1) (// (. self.last (+ self.WIDTH 1)) (lshift 1 1)))
          (tset self.last (+ self.HEIGHT 1) aLastHeight)
          (tset self.lastHalf (+ self.HEIGHT 1) (// (. self.last (+ self.HEIGHT 1)) (lshift 1 1)))
          (: (SWTJOGLProcessor.getInstance) "setCustom" aLastWidth aLastHeight self.ratio)
          (self:add self.commonStrings.UPDATE))))))
(fn DisplayInfoSingleton.toString [self]
  (var stringBuffer (StringMaker.new))
  (self:toStringAppend stringBuffer))
(do
  (set DisplayInfoSingleton.__tostring (fn [self]
      (self:toString))))
(fn DisplayInfoSingleton.toStringAppend [self stringBuffer]
  (stringBuffer:append self.DISPLAY_INFO)
  (stringBuffer:append self.FULL)
  (stringBuffer:append self.commonLabels.WIDTH_LABEL)
  (stringBuffer:appendint (. self.full (+ self.WIDTH 1)))
  (stringBuffer:append self.commonSeps.SPACE)
  (stringBuffer:append self.FULL)
  (stringBuffer:append self.commonLabels.HEIGHT_LABEL)
  (stringBuffer:appendint (. self.full (+ self.HEIGHT 1)))
  (stringBuffer:append self.commonSeps.SPACE)
  (stringBuffer:append self.LAST)
  (stringBuffer:append self.commonLabels.WIDTH_LABEL)
  (stringBuffer:appendint (. self.last (+ self.WIDTH 1)))
  (stringBuffer:append self.commonSeps.SPACE)
  (stringBuffer:append self.LAST)
  (stringBuffer:append self.commonLabels.HEIGHT_LABEL)
  (stringBuffer:appendint (. self.last (+ self.HEIGHT 1)))
  (stringBuffer:append self.commonSeps.SPACE)
  (stringBuffer:append self.LAST_HALF)
  (stringBuffer:append self.commonLabels.WIDTH_LABEL)
  (stringBuffer:appendint (. self.lastHalf (+ self.WIDTH 1)))
  (stringBuffer:append self.commonSeps.SPACE)
  (stringBuffer:append self.LAST_HALF)
  (stringBuffer:append self.commonLabels.HEIGHT_LABEL)
  (stringBuffer:appendint (. self.lastHalf (+ self.HEIGHT 1)))
  (stringBuffer:append self.commonSeps.SPACE)
  (stringBuffer:append ((fn []
      (if (self:isPortrait)
        (do
          self.PORTRAIT)
        (do
          self.LANDSCAPE)))))
  (tostring stringBuffer))
(fn DisplayInfoSingleton.getTop [self]
  self.top)
(fn DisplayInfoSingleton.getLeft [self]
  self.left)
(fn DisplayInfoSingleton.getLastWidth [self]
  (. self.last (+ self.WIDTH 1)))
(fn DisplayInfoSingleton.getLastHeight [self]
  (. self.last (+ self.HEIGHT 1)))
(fn DisplayInfoSingleton.getLastHalfWidth [self]
  (. self.lastHalf (+ self.WIDTH 1)))
(fn DisplayInfoSingleton.getLastHalfHeight [self]
  (. self.lastHalf (+ self.HEIGHT 1)))
(fn DisplayInfoSingleton.getCustomLastWidth [self]
  (. self.last (+ self.CUSTOM_WIDTH 1)))
(fn DisplayInfoSingleton.getCustomLastHeight [self]
  (. self.last (+ self.CUSTOM_HEIGHT 1)))
(fn DisplayInfoSingleton.getRawLastWidth [self]
  (. self.last (+ self.WIDTH 1)))
(fn DisplayInfoSingleton.getRawLastHeight [self]
  (. self.last (+ self.HEIGHT 1)))
(fn DisplayInfoSingleton.setCustom [self width height]
  (tset self.last (+ self.CUSTOM_WIDTH 1) width)
  (tset self.lastHalf (+ self.CUSTOM_WIDTH 1) (// (. self.last (+ self.CUSTOM_WIDTH 1)) (lshift 1 1)))
  (tset self.last (+ self.CUSTOM_HEIGHT 1) height)
  (tset self.lastHalf (+ self.CUSTOM_HEIGHT 1) (// (. self.last (+ self.CUSTOM_HEIGHT 1)) (lshift 1 1))))
(fn DisplayInfoSingleton.setScalableListener [self scalableListener]
  (set self.scalableListener scalableListener))
(fn DisplayInfoSingleton.getScalableListener [self]
  self.scalableListener)
(fn DisplayInfoSingleton.getRatio [self]
  self.ratio)
(fn DisplayInfoSingleton.getDisplayRatio [self]
  self.displayRatio)
(fn DisplayInfoSingleton.setOffset [self left top]
  (set self.left left))
(fn DisplayInfoSingleton.getxOffset [self]
  self.xOffset)
(fn DisplayInfoSingleton.getyOffset [self]
  self.yOffset)
(set DisplayInfoSingleton.SINGLETON (DisplayInfoSingleton.new))
DisplayInfoSingleton

