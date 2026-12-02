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
;; package org.allbinary.media.image.comparison.motion
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var AllMotionRectangles {})
(tset package.loaded "org.allbinary.media.image.comparison.motion.AllMotionRectangles" AllMotionRectangles)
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
(var Rectangle (java_lazy "java.awt.Rectangle"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var ImageComparisonResult (java_lazy "org.allbinary.media.image.comparison.ImageComparisonResult"))
(var PixelDelta (java_lazy "org.allbinary.media.image.comparison.pixel.PixelDelta"))
(var MotionRectangles (require "org.allbinary.media.image.comparison.motion.MotionRectangles"))
(var MotionRectangle (java_lazy "org.allbinary.media.image.comparison.motion.MotionRectangle"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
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
  (if jf_ret_13 jf_val_13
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
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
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
(set AllMotionRectangles.__index AllMotionRectangles)
(set AllMotionRectangles.className "AllMotionRectangles")
(set AllMotionRectangles.javaClassName "org.allbinary.media.image.comparison.motion.AllMotionRectangles")
(setmetatable AllMotionRectangles {"__index" MotionRectangles})
(fn AllMotionRectangles._jinit [self imageComparisonResult]
  (java_super_init MotionRectangles self AllMotionRectangles.NAME imageComparisonResult)
  (self:createMotionRectangles imageComparisonResult)
  self)
(fn AllMotionRectangles.new [...]
  (var self (setmetatable {} AllMotionRectangles))
  (AllMotionRectangles._jinit self ...)
  self)
(fn AllMotionRectangles.createMotionRectangles [self imageComparisonInfo]
  (var vector (imageComparisonInfo:getNonMatchingPixelVector))
  (var size (vector:size))
  (for [index 0 (- size 1)]
    (var pixelDelta (vector:get index))
    (self:addPixelDeltaToAMotionRectangle pixelDelta)))
(do
  (java_overload AllMotionRectangles "createMotionRectangles" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ImageComparisonResult"))))))
(fn AllMotionRectangles.addPixelDeltaToExistingMotionRectangle [self pixelDelta]
  (var jf_ret_30 false)
  (var jf_val_30 nil)
  (var vector (self:getVector))
  (var size (vector:size))
  (for [index 0 (- size 1) &until jf_ret_30]
    (var motionRectangle (vector:get index))
    (if (self:shouldPixelDeltaPartOfMotionRectangle motionRectangle pixelDelta)
      (do
        (var newWidth (- (: (pixelDelta:getPoint) "getX") (. (motionRectangle:getRectangle) "x")))
        (var newHeight (- (: (pixelDelta:getPoint) "getY") (. (motionRectangle:getRectangle) "y")))
        (if (< newWidth (. (motionRectangle:getRectangle) "width"))
          (do
            (set newWidth (. (motionRectangle:getRectangle) "width"))))
        (if (< newHeight (. (motionRectangle:getRectangle) "height"))
          (do
            (set newHeight (. (motionRectangle:getRectangle) "height"))))
        (: (motionRectangle:getRectangle) "setSize" newWidth newHeight)
        (set jf_ret_30 true) (set jf_val_30 true))))
  (if jf_ret_30 jf_val_30
    (do
    false)))
(do
  (java_overload AllMotionRectangles "addPixelDeltaToExistingMotionRectangle" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PixelDelta"))))))
(fn AllMotionRectangles.addPixelDeltaToAMotionRectangle [self pixelDelta]
  (if (not (pick-values 1 (self:addPixelDeltaToExistingMotionRectangle pixelDelta)))
    (do
      (var newRectangle (Rectangle.new (: (pixelDelta:getPoint) "getX") (: (pixelDelta:getPoint) "getY") 1 1))
      (var motionRectangle (MotionRectangle.new newRectangle))
      (: (motionRectangle:getPixelDeltaVector) "add" pixelDelta)
      (: (self:getVector) "add" motionRectangle))))
(do
  (java_overload AllMotionRectangles "addPixelDeltaToAMotionRectangle" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PixelDelta"))))))
(fn AllMotionRectangles.shouldPixelDeltaPartOfMotionRectangle [self motionRectangle pixelDelta]
  (var isPixelLeftOfTheRectangle false)
  (if (> (. (motionRectangle:getRectangle) "y") (: (pixelDelta:getPoint) "getY"))
    (do
      (error ((. (require "java.lang.Exception") "new") "PixelAboveTheRectangle") 0)))
  (if (> (. (motionRectangle:getRectangle) "x") (: (pixelDelta:getPoint) "getX"))
    (do
      (set isPixelLeftOfTheRectangle true)))
  (if (not isPixelLeftOfTheRectangle)
    (do
      (self:isPixelDeltaLikelyPartOfMotionRectangle motionRectangle pixelDelta))
    (do
      false)))
(do
  (java_overload AllMotionRectangles "shouldPixelDeltaPartOfMotionRectangle" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "MotionRectangle"))) (or (= java_a2 nil) (java_is java_a2 "PixelDelta"))))))
(fn AllMotionRectangles.isPixelDeltaLikelyPartOfMotionRectangle [self motionRectangle pixelDelta]
  (var maxX (+ (. (motionRectangle:getRectangle) "x") (. (motionRectangle:getRectangle) "width")))
  (var maxY (+ (. (motionRectangle:getRectangle) "y") (. (motionRectangle:getRectangle) "height")))
  (var horizontalDistance (- (: (pixelDelta:getPoint) "getX") maxX))
  (var verticalDistance (- (: (pixelDelta:getPoint) "getY") maxY))
  (if (and (< horizontalDistance self.MAX_PIXEL_DISTANCE_THRESHOLD) (< verticalDistance self.MAX_PIXEL_DISTANCE_THRESHOLD))
    (do
      true)
    (do
      false)))
(do
  (java_overload AllMotionRectangles "isPixelDeltaLikelyPartOfMotionRectangle" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "MotionRectangle"))) (or (= java_a2 nil) (java_is java_a2 "PixelDelta"))))))
(set AllMotionRectangles.NAME "allMotionRectangles_")
AllMotionRectangles

