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
;; package org.allbinary.media.graphics.geography.map
(var GeographicMapCellHistory {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.GeographicMapCellHistory" GeographicMapCellHistory)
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
(var Font (java_lazy "javax.microedition.lcdui.Font"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var AnimationBehavior (java_lazy "org.allbinary.animation.AnimationBehavior"))
(var TextAnimation (java_lazy "org.allbinary.animation.text.TextAnimation"))
(var AllBinaryTiledLayer (java_lazy "org.allbinary.game.layer.AllBinaryTiledLayer"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var MyFontProcessor (java_lazy "org.allbinary.graphics.font.MyFontProcessor"))
(var UpdateMyFontInterface (java_lazy "org.allbinary.graphics.font.UpdateMyFontInterface"))
(var UpdateMyFontProcessor (java_lazy "org.allbinary.graphics.font.UpdateMyFontProcessor"))
(var BasicDecimal (java_lazy "org.allbinary.logic.math.BasicDecimal"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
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
(set GeographicMapCellHistory.__index GeographicMapCellHistory)
(set GeographicMapCellHistory.className "GeographicMapCellHistory")
(set GeographicMapCellHistory.javaClassName "org.allbinary.media.graphics.geography.map.GeographicMapCellHistory")
(set GeographicMapCellHistory.java_implements " UpdateMyFontInterface ")
(do
  (set GeographicMapCellHistory.java_interfaces (fn []
      [UpdateMyFontInterface])))
(fn GeographicMapCellHistory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.booleanFactory (BooleanFactory.getInstance))
  (if (= (. self "list") nil)
    (do
      (tset self "list" nil)))
  (if (= self.visitedList nil)
    (do
      (set self.visitedList nil)))
  (set self.MISSED_INFO "Missed")
  (set self.animation (TextAnimation.new self.MISSED_INFO (AnimationBehavior.getInstance)))
  (set self.myFontProcessor (UpdateMyFontProcessor.new self))
  (if (= self.totalVisited nil)
    (do
      (set self.totalVisited 0)))
  (set self.halfWidth 0)
  (set self.fontHeight 0)
  (set self.RED ((. (require "allbinary_java") "number_value") (. (BasicColorFactory.getInstance) "RED") "intValue")))
(fn GeographicMapCellHistory._jinit [self]
  (GeographicMapCellHistory._init_fields self)
  (tset self "list" (BasicArrayListD.new))
  (set self.visitedList (BasicArrayListD.new))
  (self:init)
  self)
(fn GeographicMapCellHistory.new [...]
  (var self (setmetatable {} GeographicMapCellHistory))
  (GeographicMapCellHistory._jinit self ...)
  self)
(fn GeographicMapCellHistory.updateMeasurement [self graphics]
  (var font (graphics:getFont))
  (set self.fontHeight (font:getHeight))
  (set self.myFontProcessor (MyFontProcessor.getInstance)))
(fn GeographicMapCellHistory.getTotalVisited [self]
  self.totalVisited)
(fn GeographicMapCellHistory.getTotalNotVisited [self]
  (- (self:getSize) self.totalVisited))
(fn GeographicMapCellHistory.getSize [self]
  (: (. self "list") "size"))
(fn GeographicMapCellHistory.trackAll [self list_jf]
  (var size (list_jf:size))
  (: (. self "list") "ensureCapacity" size)
  (self.visitedList:ensureCapacity size)
  (var geographicMapCellPosition nil)
  (for [index 0 (- size 1)]
    (set geographicMapCellPosition (list_jf:get index))
    (self:track geographicMapCellPosition)))
(fn GeographicMapCellHistory.track [self geographicMapCellPosition]
  (if (not (pick-values 1 (: (. self "list") "contains" geographicMapCellPosition)))
    (do
      (: (. self "list") "add" geographicMapCellPosition)
      (self.visitedList:add self.booleanFactory.FALSE))))
(fn GeographicMapCellHistory.getTracked [self]
  (. self "list"))
(fn GeographicMapCellHistory.getVisited [self]
  self.visitedList)
(fn GeographicMapCellHistory.getAfterIfNotLast [self geographicMapCellPosition]
  (var localList (. self "list"))
  (var index (localList:indexOf geographicMapCellPosition))
  (if (> (localList:size) (+ index 1))
    (do
      (localList:get (+ index 1)))
    (do
      geographicMapCellPosition)))
(fn GeographicMapCellHistory.getFirstUnvisited [self]
  (var jf_ret_26 false)
  (var jf_pack_26 nil)
  (var localList (. self "list"))
  (var localVisitedList self.visitedList)
  (var size (localVisitedList:size))
  (var value nil)
  (for [index 0 (- size 1) &until jf_ret_26]
    (set value (self.visitedList:get index))
    (if (rawequal value self.booleanFactory.FALSE)
      (do
        (set jf_ret_26 true) (set jf_pack_26 (table.pack (localList:get index))))))
  (if jf_ret_26 (if jf_pack_26 (table.unpack jf_pack_26 1 jf_pack_26.n))
    (do
    (localList:get 0))))
(fn GeographicMapCellHistory.getFirstUnvisitedIndex [self]
  (var jf_ret_28 false)
  (var jf_val_28 nil)
  (var localVisitedList self.visitedList)
  (var size (localVisitedList:size))
  (var value nil)
  (for [index 0 (- size 1) &until jf_ret_28]
    (set value (self.visitedList:get index))
    (if (rawequal value self.booleanFactory.FALSE)
      (do
        (set jf_ret_28 true) (set jf_val_28 index))))
  (if jf_ret_28 jf_val_28
    (do
    0)))
(fn GeographicMapCellHistory.getInPathButNotTracked [self pathList]
  (var inPathButNotTrackedList (BasicArrayListD.new))
  (var localList (. self "list"))
  (var size (pathList:size))
  (var geographicMapCellPosition nil)
  (for [index 0 (- size 1)]
    (set geographicMapCellPosition (pathList:get index))
    (if (not (pick-values 1 (localList:contains geographicMapCellPosition)))
      (do
        (inPathButNotTrackedList:add geographicMapCellPosition))))
  inPathButNotTrackedList)
(fn GeographicMapCellHistory.isVisited [self geographicMapCellPosition]
  (var jf_ret_32 false)
  (var jf_val_32 nil)
  (var index (: (. self "list") "indexOf" geographicMapCellPosition))
  (if (not (rawequal index (- 1)))
    (do
      (var value (self.visitedList:get index))
      (if (rawequal value self.booleanFactory.TRUE)
        (do
          (set jf_ret_32 true) (set jf_val_32 true)))))
  (if jf_ret_32 jf_val_32
    (do
    false)))
(fn GeographicMapCellHistory.visit [self geographicMapCellPosition]
  (var jf_ret_33 false)
  (var jf_val_33 nil)
  (var index (: (. self "list") "indexOf" geographicMapCellPosition))
  (var value nil)
  (if (not (rawequal index (- 1)))
    (do
      (set value (self.visitedList:get index))
      (var TRUE self.booleanFactory.TRUE)
      (if (not (rawequal value TRUE))
        (do
          (: self.visitedList "set" index TRUE)
          (set self.totalVisited (+ self.totalVisited 1))
          (set jf_ret_33 true) (set jf_val_33 true)))))
  (if jf_ret_33 jf_val_33
    (do
    false)))
(fn GeographicMapCellHistory.isAllVisited [self]
  (if (rawequal self.totalVisited (- (self:getSize) 1))
    (do
      true)
    (do
      false)))
(fn GeographicMapCellHistory.isAllVisited2 [self]
  (if (rawequal self.totalVisited (self:getSize))
    (do
      true)
    (do
      false)))
(fn GeographicMapCellHistory.isPortionVisited [self basicDecimal]
  (var size (self:getSize))
  (var numberRequired (java_idiv (- (band (+ (lshift size (band (pick-values 1 (basicDecimal:getScaledFactor)) 31)) 0x80000000) 0xffffffff) 0x80000000) (java_int (basicDecimal:getUnscaled))))
  (var numberNotVisited (- (- (self:getSize) 1) self.totalVisited))
  (if (> (- size numberNotVisited) numberRequired)
    (do
      true)
    (do
      false)))
(fn GeographicMapCellHistory.reset [self]
  (var localVisitedList self.visitedList)
  (var localFalseBoolean self.booleanFactory.FALSE)
  (var size (localVisitedList:size))
  (for [index (- size 1) 0 (- 1)]
    (: localVisitedList "set" index localFalseBoolean))
  (set self.totalVisited 0))
(fn GeographicMapCellHistory.paintNotVisitedRelativeToPoint [self graphics tiledLayer point]
  (var x (- (point:getX) (tiledLayer:getXP)))
  (var y (- (point:getY) (tiledLayer:getYP)))
  (if (rawequal self.halfWidth 0)
    (do
      (set self.halfWidth (// (pick-values 1 (: (graphics:getFont) "stringWidth" self.MISSED_INFO)) (lshift 1 1)))))
  (var height (* 2 self.fontHeight))
  (self.animation:paintXY graphics (+ x self.halfWidth) (+ y height))
  (values))
(fn GeographicMapCellHistory.paintNotVisited [self graphics geographicMapInterface]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.myFontProcessor:process graphics)
      (graphics:setColor self.RED)
      (var localVisitedList self.visitedList)
      (var size (localVisitedList:size))
      (var geographicMapCellPosition nil)
      (var isCellVisitedBoolean nil)
      (do
        (var index size)
        (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
          (set geographicMapCellPosition (: (. self "list") "get" index))
          (set isCellVisitedBoolean (localVisitedList:get index))
          (if (not isCellVisitedBoolean)
            (do
              (self:paintNotVisitedRelativeToPoint graphics (geographicMapInterface:getAllBinaryTiledLayer) (geographicMapCellPosition:getPoint)))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self "paintNotVisited" e))))
(fn GeographicMapCellHistory.init [self]
  (: (. self "list") "clear")
  (self.visitedList:clear)
  (set self.totalVisited 0))
(set GeographicMapCellHistory.NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY (java_new_array nil 0))
GeographicMapCellHistory

