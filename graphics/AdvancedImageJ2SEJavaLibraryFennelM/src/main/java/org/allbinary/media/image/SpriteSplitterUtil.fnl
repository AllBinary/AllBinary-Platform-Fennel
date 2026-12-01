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
(set SpriteSplitterUtil.__index SpriteSplitterUtil)
(set SpriteSplitterUtil.className "SpriteSplitterUtil")
(set SpriteSplitterUtil.javaClassName "org.allbinary.media.image.SpriteSplitterUtil")
(fn SpriteSplitterUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonSeps (CommonSeps.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.ANIMATIONS_LABELS ["Row Total:" "Column Total:" "Column Total:" "Row Total:" "Column Total:" "Row Total:"])
  (set self.DIRECTIONAL_ANIMATIONS "Directional DLRU")
  (set self.HORIZONTAL_ANIMATIONS "Horizontal Animations")
  (set self.HORIZONTAL_SPRITE "Horizontal A=R=Y F=C=X")
  (set self.ROW_NAME ["idle" "walk" "attack" "defeat"])
  (set self._ROW "_row"))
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
    (self.logUtil:putF spriteType self self.commonStrings.RUN)
    (if (rawequal spriteType self.HORIZONTAL_SPRITE)
      (do
        (var cellHeight (/ (bufferedImage:getHeight) totalAnimations))
        (var cellWidth (/ (bufferedImage:getWidth) totalFrames))
        (var columns totalFrames)
        (var rows totalAnimations)
        (set generatedBufferedImageArray (java_new_array nil rows columns))
        (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Processing Individual Cells columns: ") ((. (require "allbinary_java") "to_string") columns))) ((. (require "allbinary_java") "to_string") " rows: "))) ((. (require "allbinary_java") "to_string") rows)) self self.commonStrings.RUN)
        (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Processing Individual Cells cellHeight: ") ((. (require "allbinary_java") "to_string") cellHeight))) ((. (require "allbinary_java") "to_string") " cellWidth: "))) ((. (require "allbinary_java") "to_string") cellWidth)) self self.commonStrings.RUN)
        (var imageUtil (ImageUtil.getInstance))
        (var nameEnding nil)
        (var x 0)
        (var y 0)
        (for [index2 0 (- rows 1)]
          (set y (* cellHeight index2))
          (for [index3 0 (- columns 1)]
            (set x (* cellWidth index3))
            (tset (. generatedBufferedImageArray (+ index2 1)) (+ index3 1) (bufferedImage:getSubimage (+ x widthReduction) (+ y heightReduction) (- cellWidth (* widthReduction 2)) (- cellHeight (* heightReduction 2))))
            (if (or (not (rawequal increaseWidth 0)) (not (rawequal increaseHeight 0)))
              (do
                (tset (. generatedBufferedImageArray (+ index2 1)) (+ index3 1) (imageUtil:createBufferedImageAllowTranslate (. (. generatedBufferedImageArray (+ index2 1)) (+ index3 1)) (+ cellWidth increaseWidth) (+ cellHeight increaseHeight) false true))))
            (set nameEnding (tostring (: (: (: (StringMaker.new) "appendint" index2) "append" self.commonSeps.UNDERSCORE) "appendint" index3)))
            (visitor:visit (. (. generatedBufferedImageArray (+ index2 1)) (+ index3 1)) nameEnding index)))
        (self.logUtil:putF "Processing Rows from Cells" self self.commonStrings.RUN)
        (var imageUnifierProperties (ImageUnifierProperties.new))
        (imageUnifierProperties:setRows (tostring 1))
        (imageUnifierProperties:setColumns (tostring columns))
        (var imageUnifierCell (ImageUnifierCell.new (tostring (- cellWidth (* 2 widthReduction))) (tostring (- cellHeight (* 2 heightReduction)))))
        (imageUnifierProperties:setImageUnifierCell imageUnifierCell)
        (for [index2 0 (- rows 1)]
          (set y (* cellHeight index2))
          (var tempBufferedImageArray (java_new_array nil columns))
          (for [index3 0 (- columns 1)]
            (tset tempBufferedImageArray (+ index3 1) (. (. generatedBufferedImageArray (+ index2 1)) (+ index3 1)))
            (set nameEnding (tostring (: (: (: (: (StringMaker.new) "appendint" index2) "append" self.commonSeps.UNDERSCORE) "appendint" 1) "append" self._ROW))))
          (var generatedBufferedImage (: (ImageUnifierUtil.getInstance) "getImage" tempBufferedImageArray imageUnifierProperties))
          (visitor:visit generatedBufferedImage nameEnding index))) (rawequal spriteType self.HORIZONTAL_ANIMATIONS)
      nil (rawequal spriteType self.DIRECTIONAL_ANIMATIONS)
      (do
        (var totalFrames2 4)
        (var cellHeight (/ (bufferedImage:getHeight) totalFrames2))
        (var cellWidth (/ (bufferedImage:getWidth) totalAnimations))
        (var columns totalAnimations)
        (var rows totalFrames2)
        (set generatedBufferedImageArray (java_new_array nil rows columns))
        (self.logUtil:putF "Processing Individual Cells for each Direction" self self.commonStrings.RUN)
        (var nameEnding nil)
        (var x 0)
        (var y 0)
        (for [index2 0 (- rows 1)]
          (set y (* cellHeight index2))
          (for [index3 0 (- columns 1)]
            (set x (* cellWidth index3))
            (tset (. generatedBufferedImageArray (+ index2 1)) (+ index3 1) (bufferedImage:getSubimage (+ x widthReduction) (+ y heightReduction) (- cellWidth (* widthReduction 2)) (- cellHeight (* heightReduction 2))))
            (if (or (not (rawequal increaseWidth 0)) (not (rawequal increaseHeight 0)))
              (do
                (tset (. generatedBufferedImageArray (+ index2 1)) (+ index3 1) (: (ImageUtil.getInstance) "createBufferedImageAllowTranslate" (. (. generatedBufferedImageArray (+ index2 1)) (+ index3 1)) (+ cellWidth increaseWidth) (+ cellHeight increaseHeight) false true))))
            (set nameEnding (tostring (: (: (: (StringMaker.new) "append" (. self.commonStrings.DIRECTION_NAME (+ index2 1))) "append" self.commonSeps.UNDERSCORE) "appendint" index3)))
            (visitor:visit (. (. generatedBufferedImageArray (+ index2 1)) (+ index3 1)) nameEnding index)))
        (var imageUnifierProperties (ImageUnifierProperties.new))
        (imageUnifierProperties:setRows (tostring 1))
        (imageUnifierProperties:setColumns (tostring columns))
        (var imageUnifierCell (ImageUnifierCell.new (+ (tostring (- cellWidth (* 2 widthReduction))) increaseWidth) (tostring (+ (- cellHeight (* 2 heightReduction)) increaseHeight))))
        (imageUnifierProperties:setImageUnifierCell imageUnifierCell)
        (self.logUtil:putF "Processing Rows from Cells for each Direction" self self.commonStrings.RUN)
        (for [index2 0 (- rows 1)]
          (set y (* cellHeight index2))
          (var tempBufferedImageArray (java_new_array nil columns))
          (for [index3 0 (- columns 1)]
            (tset tempBufferedImageArray (+ index3 1) (. (. generatedBufferedImageArray (+ index2 1)) (+ index3 1)))
            (set nameEnding (tostring (: (: (: (: (StringMaker.new) "append" (. self.commonStrings.DIRECTION_NAME (+ index2 1))) "append" self.commonSeps.UNDERSCORE) "appendint" 1) "append" self._ROW))))
          (var generatedBufferedImage (: (ImageUnifierUtil.getInstance) "getImage" tempBufferedImageArray imageUnifierProperties))
          (visitor:visit generatedBufferedImage nameEnding index))))))
(set SpriteSplitterUtil.instance_f (SpriteSplitterUtil.new))
SpriteSplitterUtil

