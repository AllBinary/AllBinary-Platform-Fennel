;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
;; package org.allbinary.media.image
(var SpriteSplitterUtil {})
(tset package.loaded "org.allbinary.media.image.SpriteSplitterUtil" SpriteSplitterUtil)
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
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ImageProcessedVisitor (java_lazy "org.allbinary.media.image.ImageProcessedVisitor"))
(var ImageProcessorInput (java_lazy "org.allbinary.media.image.ImageProcessorInput"))
(var ImageUnifierCell (java_lazy "org.allbinary.media.image.ImageUnifierCell"))
(var ImageUnifierProperties (java_lazy "org.allbinary.media.image.ImageUnifierProperties"))
(var ImageUnifierUtil (java_lazy "org.allbinary.media.image.ImageUnifierUtil"))
(var ImageUtil (java_lazy "org.allbinary.media.image.ImageUtil"))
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
(set SpriteSplitterUtil.__index SpriteSplitterUtil)
(set SpriteSplitterUtil.className "SpriteSplitterUtil")
(set SpriteSplitterUtil.javaClassName "org.allbinary.media.image.SpriteSplitterUtil")
(fn SpriteSplitterUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonSeps_pSpriteSplitterUtil (CommonSeps.getInstance))
  (set self.commonStrings_pSpriteSplitterUtil (CommonStrings.getInstance))
  (set self.ANIMATIONS_LABELS ["Row Total:" "Column Total:" "Column Total:" "Row Total:" "Column Total:" "Row Total:"])
  (set self.DIRECTIONAL_ANIMATIONS "Directional DLRU")
  (set self.HORIZONTAL_ANIMATIONS "Horizontal Animations")
  (set self.HORIZONTAL_SPRITE "Horizontal A=R=Y F=C=X")
  (set self.ROW_NAME_pSpriteSplitterUtil ["idle" "walk" "attack" "defeat"])
  (set self._ROW_pSpriteSplitterUtil "_row"))
(fn SpriteSplitterUtil._jinit [self]
  (SpriteSplitterUtil._init_fields self)
  self)
(fn SpriteSplitterUtil.new []
  (SpriteSplitterUtil._jinit (setmetatable {} SpriteSplitterUtil)))
(fn SpriteSplitterUtil.getInstance []
  SpriteSplitterUtil.instance_f)
(fn SpriteSplitterUtil.process [self imageProcessorInput totalFrames totalAnimations widthReduction heightReduction increaseWidth increaseHeight spriteType visitor]
  (var bufferedImage nil)
  (var generatedBufferedImageArray nil)
  (var bufferedImageArray (imageProcessorInput:getBufferedImageArray))
  (for [index 0 (- (or bufferedImageArray.n (length bufferedImageArray)) 1)]
    (set bufferedImage (. bufferedImageArray (+ index 1)))
    (self.logUtil:putF spriteType self self.commonStrings_pSpriteSplitterUtil.RUN)
    (if (rawequal spriteType self.HORIZONTAL_SPRITE)
      (do
        (var cellHeight (java_ldiv (bufferedImage:getHeight) totalAnimations))
        (var cellWidth (java_ldiv (bufferedImage:getWidth) totalFrames))
        (var columns totalFrames)
        (var rows totalAnimations)
        (set generatedBufferedImageArray (java_new_array nil rows columns))
        (self.logUtil:putF (.. "Processing Individual Cells columns: " (.. ((. (require "allbinary_java") "to_string") columns) (.. " rows: " ((. (require "allbinary_java") "to_string") rows)))) self self.commonStrings_pSpriteSplitterUtil.RUN)
        (self.logUtil:putF (.. "Processing Individual Cells cellHeight: " (.. ((. (require "allbinary_java") "to_string") cellHeight) (.. " cellWidth: " ((. (require "allbinary_java") "to_string") cellWidth)))) self self.commonStrings_pSpriteSplitterUtil.RUN)
        (var imageUtil (ImageUtil.getInstance))
        (var nameEnding nil)
        (var x 0)
        (var y 0)
        (for [index2 0 (- rows 1)]
          (set y (- (band (+ (* cellHeight index2) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (for [index3 0 (- columns 1)]
            (set x (- (band (+ (* cellWidth index3) 0x80000000) 0xFFFFFFFF) 0x80000000))
            (tset (. generatedBufferedImageArray (+ index2 1)) (+ index3 1) (bufferedImage:getSubimage (- (band (+ (+ x widthReduction) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ y heightReduction) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- cellWidth (* widthReduction 2)) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- cellHeight (* heightReduction 2)) 0x80000000) 0xFFFFFFFF) 0x80000000)))
            (if (or (not (rawequal increaseWidth 0)) (not (rawequal increaseHeight 0)))
              (do
                (tset (. generatedBufferedImageArray (+ index2 1)) (+ index3 1) (imageUtil:createBufferedImageAllowTranslate (. (. generatedBufferedImageArray (+ index2 1)) (+ index3 1)) (- (band (+ (+ cellWidth increaseWidth) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ cellHeight increaseHeight) 0x80000000) 0xFFFFFFFF) 0x80000000) false true))))
            (set nameEnding ((. (require "allbinary_java") "to_string") (: (: (: (StringMaker.new) "appendint" index2) "append" self.commonSeps_pSpriteSplitterUtil.UNDERSCORE) "appendint" index3)))
            (visitor:visit (. (. generatedBufferedImageArray (+ index2 1)) (+ index3 1)) nameEnding index)))
        (self.logUtil:putF "Processing Rows from Cells" self self.commonStrings_pSpriteSplitterUtil.RUN)
        (var imageUnifierProperties (ImageUnifierProperties.new))
        (imageUnifierProperties:setRows ((. (require "java.lang.Integer") "valueOf") 1))
        (imageUnifierProperties:setColumns ((. (require "java.lang.Integer") "valueOf") columns))
        (var imageUnifierCell (ImageUnifierCell.new ((. (require "java.lang.Integer") "valueOf") (- (band (+ (- cellWidth (* 2 widthReduction)) 0x80000000) 0xFFFFFFFF) 0x80000000)) ((. (require "java.lang.Integer") "valueOf") (- (band (+ (- cellHeight (* 2 heightReduction)) 0x80000000) 0xFFFFFFFF) 0x80000000))))
        (imageUnifierProperties:setImageUnifierCell imageUnifierCell)
        (for [index2 0 (- rows 1)]
          (set y (- (band (+ (* cellHeight index2) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (var tempBufferedImageArray (java_new_array nil columns))
          (for [index3 0 (- columns 1)]
            (tset tempBufferedImageArray (+ index3 1) (. (. generatedBufferedImageArray (+ index2 1)) (+ index3 1)))
            (set nameEnding ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "appendint" index2) "append" self.commonSeps_pSpriteSplitterUtil.UNDERSCORE) "appendint" 1) "append" self._ROW_pSpriteSplitterUtil))))
          (var generatedBufferedImage (: (ImageUnifierUtil.getInstance) "getImage" tempBufferedImageArray imageUnifierProperties))
          (visitor:visit generatedBufferedImage nameEnding index))) (rawequal spriteType self.HORIZONTAL_ANIMATIONS)
      nil (rawequal spriteType self.DIRECTIONAL_ANIMATIONS)
      (do
        (var totalFrames2 4)
        (var cellHeight (java_ldiv (bufferedImage:getHeight) totalFrames2))
        (var cellWidth (java_ldiv (bufferedImage:getWidth) totalAnimations))
        (var columns totalAnimations)
        (var rows totalFrames2)
        (set generatedBufferedImageArray (java_new_array nil rows columns))
        (self.logUtil:putF "Processing Individual Cells for each Direction" self self.commonStrings_pSpriteSplitterUtil.RUN)
        (var nameEnding nil)
        (var x 0)
        (var y 0)
        (for [index2 0 (- rows 1)]
          (set y (- (band (+ (* cellHeight index2) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (for [index3 0 (- columns 1)]
            (set x (- (band (+ (* cellWidth index3) 0x80000000) 0xFFFFFFFF) 0x80000000))
            (tset (. generatedBufferedImageArray (+ index2 1)) (+ index3 1) (bufferedImage:getSubimage (- (band (+ (+ x widthReduction) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ y heightReduction) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- cellWidth (* widthReduction 2)) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- cellHeight (* heightReduction 2)) 0x80000000) 0xFFFFFFFF) 0x80000000)))
            (if (or (not (rawequal increaseWidth 0)) (not (rawequal increaseHeight 0)))
              (do
                (tset (. generatedBufferedImageArray (+ index2 1)) (+ index3 1) (: (ImageUtil.getInstance) "createBufferedImageAllowTranslate" (. (. generatedBufferedImageArray (+ index2 1)) (+ index3 1)) (- (band (+ (+ cellWidth increaseWidth) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ cellHeight increaseHeight) 0x80000000) 0xFFFFFFFF) 0x80000000) false true))))
            (set nameEnding ((. (require "allbinary_java") "to_string") (: (: (: (StringMaker.new) "append" (. self.commonStrings_pSpriteSplitterUtil.DIRECTION_NAME (+ index2 1))) "append" self.commonSeps_pSpriteSplitterUtil.UNDERSCORE) "appendint" index3)))
            (visitor:visit (. (. generatedBufferedImageArray (+ index2 1)) (+ index3 1)) nameEnding index)))
        (var imageUnifierProperties (ImageUnifierProperties.new))
        (imageUnifierProperties:setRows ((. (require "java.lang.Integer") "valueOf") 1))
        (imageUnifierProperties:setColumns ((. (require "java.lang.Integer") "valueOf") columns))
        (var imageUnifierCell (ImageUnifierCell.new (+ ((. (require "java.lang.Integer") "valueOf") (- (band (+ (- cellWidth (* 2 widthReduction)) 0x80000000) 0xFFFFFFFF) 0x80000000)) increaseWidth) ((. (require "java.lang.Integer") "valueOf") (- (band (+ (+ (- cellHeight (* 2 heightReduction)) increaseHeight) 0x80000000) 0xFFFFFFFF) 0x80000000))))
        (imageUnifierProperties:setImageUnifierCell imageUnifierCell)
        (self.logUtil:putF "Processing Rows from Cells for each Direction" self self.commonStrings_pSpriteSplitterUtil.RUN)
        (for [index2 0 (- rows 1)]
          (set y (- (band (+ (* cellHeight index2) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (var tempBufferedImageArray (java_new_array nil columns))
          (for [index3 0 (- columns 1)]
            (tset tempBufferedImageArray (+ index3 1) (. (. generatedBufferedImageArray (+ index2 1)) (+ index3 1)))
            (set nameEnding ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" (. self.commonStrings_pSpriteSplitterUtil.DIRECTION_NAME (+ index2 1))) "append" self.commonSeps_pSpriteSplitterUtil.UNDERSCORE) "appendint" 1) "append" self._ROW_pSpriteSplitterUtil))))
          (var generatedBufferedImage (: (ImageUnifierUtil.getInstance) "getImage" tempBufferedImageArray imageUnifierProperties))
          (visitor:visit generatedBufferedImage nameEnding index))))))
(set SpriteSplitterUtil.instance_f (SpriteSplitterUtil.new))
SpriteSplitterUtil

