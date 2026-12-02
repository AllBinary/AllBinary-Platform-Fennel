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
;; package org.allbinary.emulator.device
(var TrueTypeFontUtil {})
(tset package.loaded "org.allbinary.emulator.device.TrueTypeFontUtil" TrueTypeFontUtil)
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
(var File (java_lazy "java.io.File"))
(var FileOutputStream (java_lazy "java.io.FileOutputStream"))
(var GL10 (java_lazy "javax.microedition.khronos.opengles.GL10"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var Bitmap (java_lazy "android.graphics.Bitmap"))
(var Canvas (java_lazy "android.graphics.Canvas"))
(var Paint (java_lazy "android.graphics.Paint"))
(var Rect (java_lazy "android.graphics.Rect"))
(var Typeface (java_lazy "android.graphics.Typeface"))
(var ResourceUtil (java_lazy "org.allbinary.data.resource.ResourceUtil"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var CanvasStrings (java_lazy "org.allbinary.graphics.displayable.CanvasStrings"))
(var PreResourceImageUtil (java_lazy "org.allbinary.image.PreResourceImageUtil"))
(var OpenGLESImage (java_lazy "org.allbinary.image.opengles.OpenGLESImage"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var AndroidImageInterface (java_lazy "org.microemu.android.device.AndroidImageInterface"))
(var AndroidImmutableImage (java_lazy "org.microemu.android.device.AndroidImmutableImage"))
(var TrueTypeFontUtilBase (require "org.allbinary.emulator.device.TrueTypeFontUtilBase"))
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
(set TrueTypeFontUtil.__index TrueTypeFontUtil)
(set TrueTypeFontUtil.className "TrueTypeFontUtil")
(set TrueTypeFontUtil.javaClassName "org.allbinary.emulator.device.TrueTypeFontUtil")
(setmetatable TrueTypeFontUtil {"__index" TrueTypeFontUtilBase})
(fn TrueTypeFontUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.preResourceImageUtil (PreResourceImageUtil.getInstance))
  (set self.realFontSize 18)
  (set self.fontImage OpenGLESImage.NULL_OPENGL_IMAGE))
(fn TrueTypeFontUtil.getInstance []
  TrueTypeFontUtil.instance_f)
(fn TrueTypeFontUtil._jinit [self]
  (java_super_init TrueTypeFontUtilBase self 1)
  (TrueTypeFontUtil._init_fields self)
  self)
(fn TrueTypeFontUtil.new [...]
  (var self (setmetatable {} TrueTypeFontUtil))
  (TrueTypeFontUtil._jinit self ...)
  self)
(fn TrueTypeFontUtil.saveFontAtlasAsFile [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var commonStrings (CommonStrings.getInstance))
      (var file (: (: (ResourceUtil.getInstance) "getContext") "getFilesDir"))
      (var path (+ (file:getAbsolutePath) (. (CanvasStrings.getInstance) "FONT_ATLAS")))
      (self.logUtil:putF path self commonStrings.CONSTRUCTOR)
      (var fos (FileOutputStream.new path))
      (var bitmap (: (pick-values 1 (self.fontImage.openGLBitmap:getImage)) "getBitmap"))
      (bitmap:compress Bitmap.CompressFormat.PNG 100 fos)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (PreLogUtil.putOE commonStrings.EXCEPTION self commonStrings.EXCEPTION e))))
(java_overload TrueTypeFontUtil "saveFontAtlasAsFile" 0)
(fn TrueTypeFontUtil.getFontBitmapGL [self gl filename cellSize basicColor]
  (if (rawequal self.fontImage OpenGLESImage.NULL_OPENGL_IMAGE)
    (do
      (var cellsPerRow2 (* self.CELLS_PER_ROW 2))
      (var cellsPerRow3 (* self.CELLS_PER_ROW 3))
      (var cellsPerRow4 (* self.CELLS_PER_ROW 4))
      (var cellsPerRow5 (* self.CELLS_PER_ROW 5))
      (var cellsPerRow6 (* self.CELLS_PER_ROW 6))
      (var cellsPerRow7 (* self.CELLS_PER_ROW 7))
      (var typeface Typeface.DEFAULT)
      (var textureSize (self:getAsTextureSize (* self.CELLS_PER_ROW cellSize)))
      (var bitmap (Bitmap.createBitmap textureSize textureSize Bitmap.Config.ARGB_8888))
      (var canvas (Canvas.new bitmap))
      (var paint (Paint.new))
      (paint:setTypeface typeface)
      (paint:setTextSize (+ self.realFontSize 0.0))
      (paint:setAlpha (java_int basicColor.alpha))
      (paint:setColor ((. (require "allbinary_java") "number_value") basicColor "intValue"))
      (var biggestHeight 0)
      (var bounds (Rect.new))
      (var x 0)
      (var y 0)
      (for [index 0 (- self.size_f 1)]
        (tset self.characterArray 1 (self.pattern:charAt index))
        (paint:getTextBounds self.characterArray 0 1 bounds)
        (tset self._characterWidth (+ index 1) bounds.right)
        (if (> (- bounds.bottom bounds.top) biggestHeight)
          (do
            (set biggestHeight (- bounds.bottom bounds.top))))
        (set x (* (% index self.CELLS_PER_ROW) cellSize))
        (set x (+ x (// cellSize (lshift 1 1))))
        (set x (- x (// (. self._characterWidth (+ index 1)) (lshift 1 1))))
        (set y 0)
        (if (>= index self.CELLS_PER_ROW)
          (do
            (set y (+ y cellSize))))
        (if (>= index cellsPerRow2)
          (do
            (set y (+ y cellSize))))
        (if (>= index cellsPerRow3)
          (do
            (set y (+ y cellSize))))
        (if (>= index cellsPerRow4)
          (do
            (set y (+ y cellSize))))
        (if (>= index cellsPerRow5)
          (do
            (set y (+ y cellSize))))
        (if (>= index cellsPerRow6)
          (do
            (set y (+ y cellSize))))
        (if (>= index cellsPerRow7)
          (do
            (set y (+ y cellSize))))
        (set y (+ y cellSize))
        (set y (- y (// cellSize (lshift 1 2))))
        (canvas:drawText self.characterArray 0 1 (- (+ x 0.0) 3.0) (- (+ y 0.0) 6.0) paint))
      (canvas:save)
      (var image (AndroidImmutableImage.create bitmap))
      (set self.fontImage (self.preResourceImageUtil:encapsulate image))
      self.fontImage)
    (do
      self.fontImage)))
(do
  (java_overload TrueTypeFontUtil "getFontBitmapGL" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "GL10"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (= (type java_a3) "number")) (or (= java_a4 nil) (java_is java_a4 "BasicColor"))))))
(fn TrueTypeFontUtil.getFontWidths [self filename fontSize]
  (var typeface Typeface.DEFAULT)
  (var paint (Paint.new))
  (paint:setTypeface typeface)
  (paint:setTextSize (+ fontSize 0.0))
  (paint:setARGB 255 255 255 255)
  (var bounds (Rect.new))
  (for [index 0 (- self.size_f 1)]
    (tset self.characterArray 1 (self.pattern:charAt index))
    (paint:getTextBounds self.characterArray 0 1 bounds)
    (if (< index self.lastCapIndex)
      (do
        (if (rawequal (. self.characterArray 1) "1")
          (do
            (tset self._characterWidth (+ index 1) (+ bounds.right 3))) (or (or (or (or (or (or (rawequal (. self.characterArray 1) "J") (rawequal (. self.characterArray 1) "V")) (rawequal (. self.characterArray 1) "2")) (rawequal (. self.characterArray 1) "9")) (rawequal (. self.characterArray 1) "I")) (rawequal (. self.characterArray 1) "N")) (rawequal (. self.characterArray 1) "U"))
          (do
            (tset self._characterWidth (+ index 1) (+ bounds.right 1))) (or (or (or (rawequal (. self.characterArray 1) "4") (rawequal (. self.characterArray 1) "C")) (rawequal (. self.characterArray 1) "E")) (rawequal (. self.characterArray 1) "O"))
          (do
            (tset self._characterWidth (+ index 1) (- bounds.right 2))) (or (or (or (or (or (rawequal (. self.characterArray 1) "B") (rawequal (. self.characterArray 1) "D")) (rawequal (. self.characterArray 1) "G")) (rawequal (. self.characterArray 1) "H")) (rawequal (. self.characterArray 1) "T")) (rawequal (. self.characterArray 1) "W"))
          (do
            (tset self._characterWidth (+ index 1) (- bounds.right 3))) (or (or (rawequal (. self.characterArray 1) "A") (rawequal (. self.characterArray 1) "Q")) (rawequal (. self.characterArray 1) "R"))
          (do
            (tset self._characterWidth (+ index 1) (- bounds.right 5))) (rawequal (. self.characterArray 1) "M")
          (do
            (tset self._characterWidth (+ index 1) (- bounds.right 6))) (rawequal (. self.characterArray 1) "m")
          (do
            (tset self._characterWidth (+ index 1) (- bounds.right 8)))
          (do
            (tset self._characterWidth (+ index 1) bounds.right))))
      (do
        (if (rawequal (. self.characterArray 1) " ")
          (do
            (tset self._characterWidth (+ index 1) (+ bounds.right 10))) (or (or (or (or (or (rawequal (. self.characterArray 1) "l") (rawequal (. self.characterArray 1) "i")) (rawequal (. self.characterArray 1) "j")) (rawequal (. self.characterArray 1) ".")) (rawequal (. self.characterArray 1) "!")) (rawequal (. self.characterArray 1) "|"))
          (do
            (tset self._characterWidth (+ index 1) (+ bounds.right 6))) (or (or (or (rawequal (. self.characterArray 1) "f") (rawequal (. self.characterArray 1) "t")) (rawequal (. self.characterArray 1) "u")) (rawequal (. self.characterArray 1) "v"))
          (do
            (tset self._characterWidth (+ index 1) (+ bounds.right 1))) (rawequal (. self.characterArray 1) "r")
          (do
            (tset self._characterWidth (+ index 1) (+ bounds.right 2))) (or (or (or (rawequal (. self.characterArray 1) "a") (rawequal (. self.characterArray 1) "b")) (rawequal (. self.characterArray 1) "g")) (rawequal (. self.characterArray 1) "u"))
          (do
            (tset self._characterWidth (+ index 1) (- bounds.right 1))) (or (rawequal (. self.characterArray 1) "o") (rawequal (. self.characterArray 1) "e"))
          (do
            (tset self._characterWidth (+ index 1) (- bounds.right 2))) (rawequal (. self.characterArray 1) "m")
          (do
            (tset self._characterWidth (+ index 1) (- bounds.right 7)))
          (do
            (tset self._characterWidth (+ index 1) bounds.right))))))
  (tset self._characterWidth 1 (- (// fontSize (lshift 1 1)) 2))
  self._characterWidth)
(do
  (java_overload TrueTypeFontUtil "getFontWidths" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (= (type java_a2) "number")))))
(set TrueTypeFontUtil.instance_f (TrueTypeFontUtil.new))
TrueTypeFontUtil

