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
;; package org.allbinary.input.automation.module
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ImageComparatorConstraints {})
(tset package.loaded "org.allbinary.input.automation.module.ImageComparatorConstraints" ImageComparatorConstraints)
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
(var Color (java_lazy "java.awt.Color"))
(var Rectangle (java_lazy "java.awt.Rectangle"))
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var RectangleCollisionUtil (java_lazy "org.allbinary.collision.RectangleCollisionUtil"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var ImageComparatorConstraintsInterface (java_lazy "org.allbinary.media.image.comparison.ImageComparatorConstraintsInterface"))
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
(set ImageComparatorConstraints.__index ImageComparatorConstraints)
(set ImageComparatorConstraints.className "ImageComparatorConstraints")
(set ImageComparatorConstraints.javaClassName "org.allbinary.input.automation.module.ImageComparatorConstraints")
(set ImageComparatorConstraints.java_implements " ImageComparatorConstraintsInterface ")
(do
  (set ImageComparatorConstraints.java_interfaces (fn []
      [ImageComparatorConstraintsInterface])))
(fn ImageComparatorConstraints._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.avoidVector_pImageComparatorConstraints nil)
    (do
      (set self.avoidVector_pImageComparatorConstraints nil)))
  (if (= self.maxNonMatchingPixelDeltas_pImageComparatorConstraints nil)
    (do
      (set self.maxNonMatchingPixelDeltas_pImageComparatorConstraints 0)))
  (if (= self.doImageComparisonEveryNthFrame_pImageComparatorConstraints nil)
    (do
      (set self.doImageComparisonEveryNthFrame_pImageComparatorConstraints 0))))
(fn ImageComparatorConstraints._jinit [self doImageComparisonEveryNthFrame]
  (ImageComparatorConstraints._init_fields self)
  (set self.doImageComparisonEveryNthFrame_pImageComparatorConstraints doImageComparisonEveryNthFrame)
  (self:setAvoidVector (BasicArrayListD.new))
  self)
(fn ImageComparatorConstraints.new [...]
  (var self (setmetatable {} ImageComparatorConstraints))
  (ImageComparatorConstraints._jinit self ...)
  self)
(fn ImageComparatorConstraints.getAvoidVector [self]
  self.avoidVector_pImageComparatorConstraints)
(fn ImageComparatorConstraints.isColorAllowed [self frame point color]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn ImageComparatorConstraints.isCollisionWithAvoidRectangles_j1_1 [self rectangle]
  (var isCollsionWithAvoidRectangles false)
  (var avoidVector (self:getAvoidVector))
  (var size (avoidVector:size))
  (for [index 0 (- size 1)]
    (var avoidRectangle (avoidVector:get index))
    (if (RectangleCollisionUtil.isCollision avoidRectangle rectangle)
      (do
        (set isCollsionWithAvoidRectangles true))))
  isCollsionWithAvoidRectangles)
(fn ImageComparatorConstraints.isCollisionWithAvoidRectangles_j1_2 [self point]
  (var isCollsionWithAvoidRectangles false)
  (var avoidVector (self:getAvoidVector))
  (var size (avoidVector:size))
  (var jf_brk_36 false)
  (for [index 0 (- size 1) &until jf_brk_36]
    (var avoidRectangle (avoidVector:get index))
    (if (RectangleCollisionUtil.isCollision avoidRectangle point)
      (do
        (set isCollsionWithAvoidRectangles true)
        (set jf_brk_36 true))))
  isCollsionWithAvoidRectangles)
(fn ImageComparatorConstraints.isCollisionWithAvoidRectangles [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:isCollisionWithAvoidRectangles_j1 ...))
    (do
      (error (.. "No method isCollisionWithAvoidRectangles takes " (.. count " arguments")))
      (values))))
(set ImageComparatorConstraints.isCollisionWithAvoidRectangles__jdispatcher ImageComparatorConstraints.isCollisionWithAvoidRectangles)
(fn ImageComparatorConstraints.isCollisionWithAvoidRectangles_j1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "Rectangle")))
    (do
      (ImageComparatorConstraints.isCollisionWithAvoidRectangles_j1_1 self ...))
    (do
      (ImageComparatorConstraints.isCollisionWithAvoidRectangles_j1_2 self ...))))
(fn ImageComparatorConstraints.setAvoidVector [self avoidVector]
  (set self.avoidVector_pImageComparatorConstraints avoidVector))
(fn ImageComparatorConstraints.getMaxNonMatchingPixelDeltas [self]
  self.maxNonMatchingPixelDeltas_pImageComparatorConstraints)
(fn ImageComparatorConstraints.setMaxNonMatchingPixelDeltas [self maxNonMatchingPixelDeltas]
  (set self.maxNonMatchingPixelDeltas_pImageComparatorConstraints maxNonMatchingPixelDeltas))
(fn ImageComparatorConstraints.isFrameAllowed [self frame]
  (var remainder (pick-values 1 (java_irem (- (band (+ (+ frame 1) 0x80000000) 0xFFFFFFFF) 0x80000000) self.doImageComparisonEveryNthFrame_pImageComparatorConstraints)))
  (self.logUtil:putF (.. " Frame: " (.. ((. (require "allbinary_java") "to_string") frame) (.. " remainder: " (.. ((. (require "allbinary_java") "to_string") remainder) (.. " this.doImageComparisonEveryNthFrame: " ((. (require "allbinary_java") "to_string") self.doImageComparisonEveryNthFrame_pImageComparatorConstraints)))))) self "isCollisionWithAvoidRectangles")
  (if (rawequal remainder 0)
    (do
      true)
    (do
      false)))
(fn ImageComparatorConstraints.isImageValid [self bufferedImage]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn ImageComparatorConstraints.log [self]
  (var avoidVector (self:getAvoidVector))
  (var size (avoidVector:size))
  (for [index 0 (- size 1)]
    (var avoidRectangle (avoidVector:get index))
    (self.logUtil:putF (.. "Avoid Rectangle: " ((. (require "allbinary_java") "to_string") avoidRectangle)) self "log")))
ImageComparatorConstraints

