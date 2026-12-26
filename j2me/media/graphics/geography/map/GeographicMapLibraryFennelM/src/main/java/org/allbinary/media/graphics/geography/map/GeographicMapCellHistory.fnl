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
(set GeographicMapCellHistory.__index GeographicMapCellHistory)
(set GeographicMapCellHistory.className "GeographicMapCellHistory")
(set GeographicMapCellHistory.javaClassName "org.allbinary.media.graphics.geography.map.GeographicMapCellHistory")
(set GeographicMapCellHistory.java_implements " UpdateMyFontInterface ")
(do
  (set GeographicMapCellHistory.java_interfaces (fn []
      [UpdateMyFontInterface])))
(fn GeographicMapCellHistory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.booleanFactory_pGeographicMapCellHistory (BooleanFactory.getInstance))
  (if (= self.list_pGeographicMapCellHistory nil)
    (do
      (set self.list_pGeographicMapCellHistory nil)))
  (if (= self.visitedList_pGeographicMapCellHistory nil)
    (do
      (set self.visitedList_pGeographicMapCellHistory nil)))
  (set self.MISSED_INFO_pGeographicMapCellHistory "Missed")
  (set self.animation_pGeographicMapCellHistory (TextAnimation.new self.MISSED_INFO_pGeographicMapCellHistory (AnimationBehavior.getInstance)))
  (set self.myFontProcessor_pGeographicMapCellHistory (UpdateMyFontProcessor.new self))
  (if (= self.totalVisited_pGeographicMapCellHistory nil)
    (do
      (set self.totalVisited_pGeographicMapCellHistory 0)))
  (set self.halfWidth_pGeographicMapCellHistory 0)
  (set self.fontHeight_pGeographicMapCellHistory 0)
  (set self.RED_pGeographicMapCellHistory ((. (require "allbinary_java") "number_value") (. (BasicColorFactory.getInstance) "RED") "intValue")))
(fn GeographicMapCellHistory._jinit [self]
  (GeographicMapCellHistory._init_fields self)
  (set self.list_pGeographicMapCellHistory (BasicArrayListD.new))
  (set self.visitedList_pGeographicMapCellHistory (BasicArrayListD.new))
  (self:init)
  self)
(fn GeographicMapCellHistory.new [...]
  (var self (setmetatable {} GeographicMapCellHistory))
  (GeographicMapCellHistory._jinit self ...)
  self)
(fn GeographicMapCellHistory.updateMeasurement [self graphics]
  (var font (graphics:getFont))
  (set self.fontHeight_pGeographicMapCellHistory (font:getHeight))
  (set self.myFontProcessor_pGeographicMapCellHistory (MyFontProcessor.getInstance)))
(fn GeographicMapCellHistory.getTotalVisited [self]
  self.totalVisited_pGeographicMapCellHistory)
(fn GeographicMapCellHistory.getTotalNotVisited [self]
  (- (band (+ (- (self:getSize) self.totalVisited_pGeographicMapCellHistory) 0x80000000) 0xFFFFFFFF) 0x80000000))
(fn GeographicMapCellHistory.getSize [self]
  (self.list_pGeographicMapCellHistory:size))
(fn GeographicMapCellHistory.trackAll [self list_jf]
  (var size (list_jf:size))
  (self.list_pGeographicMapCellHistory:ensureCapacity size)
  (self.visitedList_pGeographicMapCellHistory:ensureCapacity size)
  (var geographicMapCellPosition nil)
  (for [index 0 (- size 1)]
    (set geographicMapCellPosition (list_jf:get index))
    (self:track geographicMapCellPosition)))
(fn GeographicMapCellHistory.track [self geographicMapCellPosition]
  (if (not (pick-values 1 (self.list_pGeographicMapCellHistory:contains geographicMapCellPosition)))
    (do
      (self.list_pGeographicMapCellHistory:add geographicMapCellPosition)
      (self.visitedList_pGeographicMapCellHistory:add self.booleanFactory_pGeographicMapCellHistory.FALSE))))
(fn GeographicMapCellHistory.getTracked [self]
  self.list_pGeographicMapCellHistory)
(fn GeographicMapCellHistory.getVisited [self]
  self.visitedList_pGeographicMapCellHistory)
(fn GeographicMapCellHistory.getAfterIfNotLast [self geographicMapCellPosition]
  (var localList self.list_pGeographicMapCellHistory)
  (var index (localList:indexOf geographicMapCellPosition))
  (if (> (localList:size) (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (localList:get (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
    (do
      geographicMapCellPosition)))
(fn GeographicMapCellHistory.getFirstUnvisited [self]
  (var jf_ret_34 false)
  (var jf_pack_34 nil)
  (var localList self.list_pGeographicMapCellHistory)
  (var localVisitedList self.visitedList_pGeographicMapCellHistory)
  (var size (localVisitedList:size))
  (var value nil)
  (for [index 0 (- size 1) &until jf_ret_34]
    (set value (self.visitedList_pGeographicMapCellHistory:get index))
    (if (rawequal value self.booleanFactory_pGeographicMapCellHistory.FALSE)
      (do
        (set jf_ret_34 true) (set jf_pack_34 (table.pack (localList:get index))))))
  (if jf_ret_34 (if jf_pack_34 (table.unpack jf_pack_34 1 jf_pack_34.n))
    (do
    (localList:get 0))))
(fn GeographicMapCellHistory.getFirstUnvisitedIndex [self]
  (var jf_ret_36 false)
  (var jf_val_36 nil)
  (var localVisitedList self.visitedList_pGeographicMapCellHistory)
  (var size (localVisitedList:size))
  (var value nil)
  (for [index 0 (- size 1) &until jf_ret_36]
    (set value (self.visitedList_pGeographicMapCellHistory:get index))
    (if (rawequal value self.booleanFactory_pGeographicMapCellHistory.FALSE)
      (do
        (set jf_ret_36 true) (set jf_val_36 index))))
  (if jf_ret_36 jf_val_36
    (do
    0)))
(fn GeographicMapCellHistory.getInPathButNotTracked [self pathList]
  (var inPathButNotTrackedList (BasicArrayListD.new))
  (var localList self.list_pGeographicMapCellHistory)
  (var size (pathList:size))
  (var geographicMapCellPosition nil)
  (for [index 0 (- size 1)]
    (set geographicMapCellPosition (pathList:get index))
    (if (not (pick-values 1 (localList:contains geographicMapCellPosition)))
      (do
        (inPathButNotTrackedList:add geographicMapCellPosition))))
  inPathButNotTrackedList)
(fn GeographicMapCellHistory.isVisited [self geographicMapCellPosition]
  (var jf_ret_40 false)
  (var jf_val_40 nil)
  (var index (self.list_pGeographicMapCellHistory:indexOf geographicMapCellPosition))
  (if (not (rawequal index (- 1)))
    (do
      (var value (self.visitedList_pGeographicMapCellHistory:get index))
      (if (rawequal value self.booleanFactory_pGeographicMapCellHistory.TRUE)
        (do
          (set jf_ret_40 true) (set jf_val_40 true)))))
  (if jf_ret_40 jf_val_40
    (do
    false)))
(fn GeographicMapCellHistory.visit [self geographicMapCellPosition]
  (var jf_ret_41 false)
  (var jf_val_41 nil)
  (var index (self.list_pGeographicMapCellHistory:indexOf geographicMapCellPosition))
  (var value nil)
  (if (not (rawequal index (- 1)))
    (do
      (set value (self.visitedList_pGeographicMapCellHistory:get index))
      (var TRUE self.booleanFactory_pGeographicMapCellHistory.TRUE)
      (if (not (rawequal value TRUE))
        (do
          (: self.visitedList_pGeographicMapCellHistory "set" index TRUE)
          (set self.totalVisited_pGeographicMapCellHistory (- (band (+ (+ self.totalVisited_pGeographicMapCellHistory 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (set jf_ret_41 true) (set jf_val_41 true)))))
  (if jf_ret_41 jf_val_41
    (do
    false)))
(fn GeographicMapCellHistory.isAllVisited [self]
  (if (rawequal self.totalVisited_pGeographicMapCellHistory (- (band (+ (- (self:getSize) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      true)
    (do
      false)))
(fn GeographicMapCellHistory.isAllVisited2 [self]
  (if (rawequal self.totalVisited_pGeographicMapCellHistory (self:getSize))
    (do
      true)
    (do
      false)))
(fn GeographicMapCellHistory.isPortionVisited [self basicDecimal]
  (var size (self:getSize))
  (var numberRequired (java_idiv (- (band (+ (lshift size (band (pick-values 1 (basicDecimal:getScaledFactor)) 31)) 0x80000000) 0xffffffff) 0x80000000) (- (band (+ (pick-values 1 (basicDecimal:getUnscaled)) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (var numberNotVisited (- (band (+ (- (- (self:getSize) 1) self.totalVisited_pGeographicMapCellHistory) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (if (> (- (band (+ (- size numberNotVisited) 0x80000000) 0xFFFFFFFF) 0x80000000) numberRequired)
    (do
      true)
    (do
      false)))
(fn GeographicMapCellHistory.reset [self]
  (var localVisitedList self.visitedList_pGeographicMapCellHistory)
  (var localFalseBoolean self.booleanFactory_pGeographicMapCellHistory.FALSE)
  (var size (localVisitedList:size))
  (for [index (- size 1) 0 (- 1)]
    (: localVisitedList "set" index localFalseBoolean))
  (set self.totalVisited_pGeographicMapCellHistory 0))
(fn GeographicMapCellHistory.paintNotVisitedRelativeToPoint [self graphics tiledLayer point]
  (var x (- (band (+ (- (point:getX) (tiledLayer:getXP)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var y (- (band (+ (- (point:getY) (tiledLayer:getYP)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (if (rawequal self.halfWidth_pGeographicMapCellHistory 0)
    (do
      (set self.halfWidth_pGeographicMapCellHistory (// (pick-values 1 (: (graphics:getFont) "stringWidth" self.MISSED_INFO_pGeographicMapCellHistory)) (lshift 1 (band 1 31))))))
  (var height (- (band (+ (* 2 self.fontHeight_pGeographicMapCellHistory) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (self.animation_pGeographicMapCellHistory:paintXY graphics (- (band (+ (+ x self.halfWidth_pGeographicMapCellHistory) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ y height) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (values))
(fn GeographicMapCellHistory.paintNotVisited [self graphics geographicMapInterface]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.myFontProcessor_pGeographicMapCellHistory:process graphics)
      (graphics:setColor self.RED_pGeographicMapCellHistory)
      (var localVisitedList self.visitedList_pGeographicMapCellHistory)
      (var size (localVisitedList:size))
      (var geographicMapCellPosition nil)
      (var isCellVisitedBoolean nil)
      (do
        (var index size)
        (while (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0)
          (set geographicMapCellPosition (self.list_pGeographicMapCellHistory:get index))
          (set isCellVisitedBoolean (localVisitedList:get index))
          (if (not isCellVisitedBoolean)
            (do
              (self:paintNotVisitedRelativeToPoint graphics (geographicMapInterface:getAllBinaryTiledLayer) (geographicMapCellPosition:getPoint)))))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self "paintNotVisited" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn GeographicMapCellHistory.init [self]
  (self.list_pGeographicMapCellHistory:clear)
  (self.visitedList_pGeographicMapCellHistory:clear)
  (set self.totalVisited_pGeographicMapCellHistory 0))
(set GeographicMapCellHistory.NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY (java_new_array nil 0))
GeographicMapCellHistory

