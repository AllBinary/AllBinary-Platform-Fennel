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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var TrueTypeFontUtil {})
(tset package.loaded "org.allbinary.emulator.device.TrueTypeFontUtil" TrueTypeFontUtil)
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
(var GL10 (java_lazy "javax.microedition.khronos.opengles.GL10"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var SWT (java_lazy "org.eclipse.swt.SWT"))
(var ImageData (java_lazy "org.eclipse.swt.graphics.ImageData"))
(var ImageLoader (java_lazy "org.eclipse.swt.graphics.ImageLoader"))
(var PaletteData (java_lazy "org.eclipse.swt.graphics.PaletteData"))
(var AvianUtil (java_lazy "org.allbinary.AvianUtil"))
(var ResourceUtil (java_lazy "org.allbinary.data.resource.ResourceUtil"))
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var CanvasStrings (java_lazy "org.allbinary.graphics.displayable.CanvasStrings"))
(var OpenGLCapabilities (java_lazy "org.allbinary.graphics.opengles.OpenGLCapabilities"))
(var PreResourceImageUtil (java_lazy "org.allbinary.image.PreResourceImageUtil"))
(var OpenGLESImage (java_lazy "org.allbinary.image.opengles.OpenGLESImage"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var TrueTypeFontUtilBase (require "org.allbinary.emulator.device.TrueTypeFontUtilBase"))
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
  (var jf_ret_15 false)
  (var jf_val_15 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_15]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_15 true) (set jf_val_15 true))))))
          (if jf_ret_15 jf_val_15
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var class class)
  (while (and (not jf_ret_17) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_17 true) (set jf_val_17 true)))
    (when (not jf_ret_17)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_17 true) (set jf_val_17 true)))
      (when (not jf_ret_17)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_17]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_17 true) (set jf_val_17 true))))))
        (when (not jf_ret_17)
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
  (if jf_ret_17 jf_val_17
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
        (var jf_ret_24 false)
        (var jf_val_24 nil)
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
                (var jf_brk_25 false)
                (while (and (not (or jf_brk_25 jf_ret_24)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_24 true) (set jf_val_24 false)))
                      (when (not jf_ret_24)
                        (set jf_brk_25 true))))
                  (when (not (or jf_brk_25 jf_ret_24))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_24 jf_val_24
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
(set TrueTypeFontUtil.__index TrueTypeFontUtil)
(set TrueTypeFontUtil.className "TrueTypeFontUtil")
(set TrueTypeFontUtil.javaClassName "org.allbinary.emulator.device.TrueTypeFontUtil")
(setmetatable TrueTypeFontUtil {"__index" TrueTypeFontUtilBase})
(fn TrueTypeFontUtil._init_fields [self]
  (set self.preResourceImageUtil_pTrueTypeFontUtil (PreResourceImageUtil.getInstance))
  (if (= self.widthFloatArray_pTrueTypeFontUtil nil)
    (do
      (set self.widthFloatArray_pTrueTypeFontUtil nil)))
  (set self.fontImage OpenGLESImage.NULL_OPENGL_IMAGE)
  (if (= self.widthScale_pTrueTypeFontUtil nil)
    (do
      (set self.widthScale_pTrueTypeFontUtil 0.0))))
(fn TrueTypeFontUtil.getInstance []
  TrueTypeFontUtil.instance_f)
(fn TrueTypeFontUtil._jinit [self]
  (java_super_init TrueTypeFontUtilBase self 2)
  (TrueTypeFontUtil._init_fields self)
  (if (AvianUtil.isAvian)
    (do
      (set self.widthFloatArray_pTrueTypeFontUtil {"jt" "F" 1 1504.0 2 967.0 3 527.0 4 961.0 5 957.0 6 1087.0 7 920.0 8 954.0 9 973.0 10 961.0 11 955.0 12 1296.0 13 1013.0 14 1106.0 15 1167.0 16 815.0 17 815.0 18 1216.0 19 1110.0 20 170.0 21 520.0 22 1056.0 23 815.0 24 1448.0 25 1142.0 26 1345.0 27 927.0 28 1345.0 29 1030.0 30 920.0 31 1096.0 32 1119.0 33 1219.0 34 1841.0 35 1166.0 36 1147.0 37 1005.0 38 879.0 39 965.0 40 792.0 41 964.0 42 927.0 43 753.0 44 1034.0 45 916.0 46 196.0 47 469.0 48 877.0 49 166.0 50 1563.0 51 916.0 52 1007.0 53 965.0 54 964.0 55 631.0 56 777.0 57 649.0 58 917.0 59 1026.0 60 1548.0 61 993.0 62 1028.0 63 795.0 64 241.0 65 798.0 66 241.0 67 905.0 68 1477.0 69 393.0 70 961.0 71 961.0 72 961.0 73 961.0 74 555.0 75 1029.0 76 1010.0 77 1378.0 78 952.0 79 952.0 80 952.0 81 952.0 82 463.0 83 463.0 84 926.0 85 961.0 86 491.0 87 930.0 88 457.0 89 457.0 90 644.0 91 643.0 92 326.0 93 186.0 94 1219.0 95 241.0 96 1599.0 97 961.0 98 302.0 99 711.0 100 961.0 101 961.0 102 710.0 103 141.0 104 1504.0 105 1504.0 106 1504.0 107 1504.0 108 1504.0 109 1504.0 110 1504.0 111 1504.0}))
    (do
      (set self.widthFloatArray_pTrueTypeFontUtil {"jt" "F" 1 1504.0 2 967.0 3 527.0 4 961.0 5 957.0 6 1087.0 7 920.0 8 954.0 9 973.0 10 961.0 11 955.0 12 1296.0 13 1013.0 14 1106.0 15 1167.0 16 815.0 17 815.0 18 1216.0 19 1110.0 20 170.0 21 520.0 22 1056.0 23 815.0 24 1448.0 25 1142.0 26 1345.0 27 927.0 28 1345.0 29 1030.0 30 920.0 31 1096.0 32 1119.0 33 1219.0 34 1841.0 35 1166.0 36 1147.0 37 1005.0 38 879.0 39 965.0 40 792.0 41 964.0 42 927.0 43 753.0 44 1034.0 45 916.0 46 196.0 47 469.0 48 877.0 49 166.0 50 1563.0 51 916.0 52 1007.0 53 965.0 54 964.0 55 631.0 56 777.0 57 649.0 58 917.0 59 1026.0 60 1548.0 61 993.0 62 1028.0 63 795.0 64 241.0 65 798.0 66 241.0 67 905.0 68 1477.0 69 393.0 70 961.0 71 555.0 72 1029.0 73 1010.0 74 1378.0 75 952.0 76 463.0 77 463.0 78 926.0 79 961.0 80 491.0 81 930.0 82 457.0 83 457.0 84 644.0 85 643.0 86 326.0 87 186.0 88 1219.0 89 241.0 90 1599.0 91 961.0 92 302.0 93 711.0 94 961.0 95 961.0 96 710.0 97 141.0 98 1504.0 99 1504.0})))
  (set self.widthScale_pTrueTypeFontUtil ((fn []
      (if (pick-values 1 (rawequal self.scale 2))
        (do
          1.2)
        (do
          1.0)))))
  self)
(fn TrueTypeFontUtil.new [...]
  (var self (setmetatable {} TrueTypeFontUtil))
  (TrueTypeFontUtil._jinit self ...)
  self)
(fn TrueTypeFontUtil.getFontBitmapGL [self gl filename cellSize basicColor]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (rawequal self.fontImage OpenGLESImage.NULL_OPENGL_IMAGE)
        (do
          (var canvasStrings (CanvasStrings.getInstance))
          (var openGLCapabilities (OpenGLCapabilities.getInstance))
          (if (and (openGLCapabilities:isTextureSizeValid 1024) (rawequal self.scale 2))
            (do
              (var FONT_ATLAS_1024 "/font_1024.png")
              (var image (Image.createImageFromInputStream (: (ResourceUtil.getInstance) "getResourceAsStream" FONT_ATLAS_1024)))
              (image:setName canvasStrings.FONT_ATLAS)
              (set self.fontImage (self.preResourceImageUtil_pTrueTypeFontUtil:encapsulate image))) (openGLCapabilities:isTextureSizeValid 512)
            (do
              (var FONT_ATLAS_512 "/font_512.png")
              (var image (Image.createImageFromInputStream (: (ResourceUtil.getInstance) "getResourceAsStream" FONT_ATLAS_512)))
              (image:setName canvasStrings.FONT_ATLAS)
              (set self.fontImage (self.preResourceImageUtil_pTrueTypeFontUtil:encapsulate image)))
            (do
              (var FONT_ATLAS_512 "/font_512.png")
              (var image (Image.createImageFromInputStream (: (ResourceUtil.getInstance) "getResourceAsStream" FONT_ATLAS_512)))
              (image:setName canvasStrings.FONT_ATLAS)
              (set self.fontImage (self.preResourceImageUtil_pTrueTypeFontUtil:encapsulate image))))
          (do
            (values "__jreturn" self.fontImage)))
        (do
          (do
            (values "__jreturn" self.fontImage)))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (PreLogUtil.putOE commonStrings.EXCEPTION self commonStrings.EXCEPTION e)
          (error ((. (require "java.lang.RuntimeException") "new")) 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(do
  (java_overload TrueTypeFontUtil "getFontBitmapGL" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "GL10"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (= (type java_a3) "number")) (or (= java_a4 nil) (java_is java_a4 "BasicColor")))) "ClassOrInterfaceType:GL10,ClassOrInterfaceType:String,INT:,ClassOrInterfaceType:BasicColor"))
(fn TrueTypeFontUtil.saveFontAtlasAsFile [self]
  (var image (self:getFontBitmap nil self.cellSize (. (BasicColorFactory.getInstance) "WHITE")))
  (var imageLoader (ImageLoader.new))
  (var width (image:getWidth))
  (var height (image:getHeight))
  (var pixels (java_typed_array "I" (java_new_array 0 (- (band (+ (* width height) 0x80000000) 0xFFFFFFFF) 0x80000000))))
  (image:getRGB pixels 0 width 0 0 width height)
  (var imageData (ImageData.new width height 32 (PaletteData.new 0xFF0000 0xFF00 0xFF)))
  (for [index 0 (- (or pixels.n (length pixels)) 1)]
    (tset pixels (+ index 1) (band (. pixels (+ index 1)) 0xFFFFFF)))
  (for [row 0 (- height 1)]
    (imageData:setPixels 0 row width pixels (- (band (+ (* row width) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (set imageData.transparentPixel (imageData:getPixel 0 0))
  (set imageLoader.data [imageData])
  (imageLoader:save (.. ((. (require "allbinary_java") "to_string") (. (CommonSeps.getInstance) "PERIOD")) ((. (require "allbinary_java") "to_string") (. (CanvasStrings.getInstance) "FONT_ATLAS"))) SWT.IMAGE_PNG)
  (values))
(java_overload TrueTypeFontUtil "saveFontAtlasAsFile" 0 nil "")
(fn TrueTypeFontUtil.getFontBitmap [self filename cellSize basicColor]
  (var cellsPerRow2 (- (band (+ (* self.CELLS_PER_ROW 2) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var cellsPerRow3 (- (band (+ (* self.CELLS_PER_ROW 3) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var cellsPerRow4 (- (band (+ (* self.CELLS_PER_ROW 4) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var cellsPerRow5 (- (band (+ (* self.CELLS_PER_ROW 5) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var cellsPerRow6 (- (band (+ (* self.CELLS_PER_ROW 6) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var cellsPerRow7 (- (band (+ (* self.CELLS_PER_ROW 7) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var image (Image.createImageWH self.textureSize self.textureSize))
  (var graphics (image:getGraphics))
  (graphics:setColor ((. (require "allbinary_java") "number_value") basicColor "intValue"))
  (var biggestHeight 0)
  (var bounds (Rectangle.new (: (PointFactory.getInstance) "createXY" 0 0) cellSize cellSize))
  (var x 0)
  (var y 0)
  (for [index 0 (- self.size_f 1)]
    (tset self.characterArray 1 (self.pattern:charAt index))
    (tset self._characterWidth (+ index 1) (bounds:getMaxX))
    (if (> (- (band (+ (- (bounds:getMaxY) (: (bounds:getPoint) "getX")) 0x80000000) 0xFFFFFFFF) 0x80000000) biggestHeight)
      (do
        (set biggestHeight (- (band (+ (- (bounds:getMaxY) (: (bounds:getPoint) "getX")) 0x80000000) 0xFFFFFFFF) 0x80000000))))
    (set x (- (band (+ (* (pick-values 1 (java_irem index self.CELLS_PER_ROW)) cellSize) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (set x (- (band (+ (+ x (// cellSize (lshift 1 (band 1 31)))) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (set x (- (band (+ (- x (// (. self._characterWidth (+ index 1)) (lshift 1 (band 1 31)))) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (set y (- (// cellSize (lshift 1 (band 1 31)))))
    (if (>= index self.CELLS_PER_ROW)
      (do
        (set y (- (band (+ (+ y cellSize) 0x80000000) 0xFFFFFFFF) 0x80000000))))
    (if (>= index cellsPerRow2)
      (do
        (set y (- (band (+ (+ y cellSize) 0x80000000) 0xFFFFFFFF) 0x80000000))))
    (if (>= index cellsPerRow3)
      (do
        (set y (- (band (+ (+ y cellSize) 0x80000000) 0xFFFFFFFF) 0x80000000))))
    (if (>= index cellsPerRow4)
      (do
        (set y (- (band (+ (+ y cellSize) 0x80000000) 0xFFFFFFFF) 0x80000000))))
    (if (>= index cellsPerRow5)
      (do
        (set y (- (band (+ (+ y cellSize) 0x80000000) 0xFFFFFFFF) 0x80000000))))
    (if (>= index cellsPerRow6)
      (do
        (set y (- (band (+ (+ y cellSize) 0x80000000) 0xFFFFFFFF) 0x80000000))))
    (if (>= index cellsPerRow7)
      (do
        (set y (- (band (+ (+ y cellSize) 0x80000000) 0xFFFFFFFF) 0x80000000))))
    (set y (- (band (+ (+ y cellSize) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (set y (- (band (+ (- y (// cellSize (lshift 1 (band 2 31)))) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (graphics:drawChar (. self.characterArray 1) x y 0))
  image)
(do
  (java_overload TrueTypeFontUtil "getFontBitmap" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (= (type java_a2) "number")) (or (= java_a3 nil) (java_is java_a3 "BasicColor")))) "ClassOrInterfaceType:String,INT:,ClassOrInterfaceType:BasicColor"))
(fn TrueTypeFontUtil.getFontWidths [self filename fontSize]
  (var commonStrings (CommonStrings.getInstance))
  (for [index 0 (- self.size_f 1)]
    (tset self.characterArray 1 (self.pattern:charAt index))
    (if (rawequal (. self.characterArray 1) " ")
      (do
        (tset self._characterWidth (+ index 1) (pick-values 1 (java_idiv fontSize 4))))
      (do
        (var shortPatternIndex (self.shortPattern:indexOf (. self.characterArray 1)))
        (var w (+ (java_int (/ (. self.widthFloatArray_pTrueTypeFontUtil (+ shortPatternIndex 1)) 75.0)) 19))
        (tset self._characterWidth (+ index 1) w)
        (if (or (rawequal (. self.characterArray 1) ".") (rawequal (. self.characterArray 1) "1"))
          (do
            (tset self._characterWidth (+ index 1) (- (band (+ (+ (. self._characterWidth (+ index 1)) 4) 0x80000000) 0xFFFFFFFF) 0x80000000))))
        (if (and (>= (. self.characterArray 1) "a") (< (. self.characterArray 1) "k"))
          (do
            (tset self._characterWidth (+ index 1) (- (band (+ (- (. self._characterWidth (+ index 1)) 2) 0x80000000) 0xFFFFFFFF) 0x80000000))))
        (if (and (>= (. self.characterArray 1) "k") (< (. self.characterArray 1) "v"))
          (do
            (tset self._characterWidth (+ index 1) (- (band (+ (- (. self._characterWidth (+ index 1)) 4) 0x80000000) 0xFFFFFFFF) 0x80000000))))
        (if (and (>= (. self.characterArray 1) "v") (< (. self.characterArray 1) "z"))
          (do
            (tset self._characterWidth (+ index 1) (- (band (+ (- (. self._characterWidth (+ index 1)) 8) 0x80000000) 0xFFFFFFFF) 0x80000000))))
        (if (rawequal (. self.characterArray 1) "D")
          (do
            (tset self._characterWidth (+ index 1) (- (band (+ (- (. self._characterWidth (+ index 1)) 4) 0x80000000) 0xFFFFFFFF) 0x80000000))))
        (if (and (>= (. self.characterArray 1) "A") (<= (. self.characterArray 1) "Z"))
          (do
            (tset self._characterWidth (+ index 1) (- (band (+ (- (. self._characterWidth (+ index 1)) 2) 0x80000000) 0xFFFFFFFF) 0x80000000))))))
    (tset self._characterWidth (+ index 1) (java_int (* (+ (. self._characterWidth (+ index 1)) 0.0) self.widthScale_pTrueTypeFontUtil))))
  self._characterWidth)
(do
  (java_overload TrueTypeFontUtil "getFontWidths" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (= (type java_a2) "number"))) "ClassOrInterfaceType:String,INT:"))
(set TrueTypeFontUtil.instance_f (TrueTypeFontUtil.new))
TrueTypeFontUtil

