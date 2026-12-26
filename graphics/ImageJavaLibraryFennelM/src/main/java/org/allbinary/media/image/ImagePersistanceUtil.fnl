;; 
;; To change this license header, choose License Headers in Project Properties.
;; To change this template file, choose Tools | Templates
;; and open the template in the editor.
;; Generated Code Do Not Modify
;; package org.allbinary.media.image
(var ImagePersistanceUtil {})
(tset package.loaded "org.allbinary.media.image.ImagePersistanceUtil" ImagePersistanceUtil)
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
(var File (java_lazy "java.io.File"))
(var IOException (java_lazy "java.io.IOException"))
(var Iterator (java_lazy "java.util.Iterator"))
(var IIOImage (java_lazy "javax.imageio.IIOImage"))
(var ImageIO (java_lazy "javax.imageio.ImageIO"))
(var ImageWriteParam (java_lazy "javax.imageio.ImageWriteParam"))
(var ImageWriter (java_lazy "javax.imageio.ImageWriter"))
(var ImageOutputStream (java_lazy "javax.imageio.stream.ImageOutputStream"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbFileOutputStream (java_lazy "org.allbinary.logic.io.AbFileOutputStream"))
(var StreamUtil (java_lazy "org.allbinary.logic.io.StreamUtil"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var PNGImageWriter (java_lazy "org.apache.batik.ext.awt.image.codec.png.PNGImageWriter"))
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
(set ImagePersistanceUtil.__index ImagePersistanceUtil)
(set ImagePersistanceUtil.className "ImagePersistanceUtil")
(set ImagePersistanceUtil.javaClassName "org.allbinary.media.image.ImagePersistanceUtil")
(fn ImagePersistanceUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pImagePersistanceUtil (CommonStrings.getInstance)))
(fn ImagePersistanceUtil._jinit [self]
  (ImagePersistanceUtil._init_fields self)
  self)
(fn ImagePersistanceUtil.new []
  (ImagePersistanceUtil._jinit (setmetatable {} ImagePersistanceUtil)))
(fn ImagePersistanceUtil.getInstance []
  ImagePersistanceUtil.instance_f)
(fn ImagePersistanceUtil.saveWithBatik [self file bufferedImage]
  (var batikPNGImageWriter (PNGImageWriter.new))
  (var fileOutputStream (AbFileOutputStream.createFromAbFile file))
  (var (try_ok try_error try_value) (pcall (fn []
      (batikPNGImageWriter:writeImage bufferedImage fileOutputStream)
      (values))))
  (do
    (fileOutputStream:flush)
    (: (StreamUtil.getInstance) "close" fileOutputStream))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (self.logUtil:putF (.. "Wrote Image: " ((. (require "allbinary_java") "to_string") (file:getAbsolutePath))) self self.commonStrings_pImagePersistanceUtil.SAVE)
  (values))
(fn ImagePersistanceUtil.saveWithImageIO_j2_1 [self filePath bufferedImage]
  (self:saveWithImageIO (File.new filePath) bufferedImage)
  (values))
(fn ImagePersistanceUtil.saveWithImageIO_j2_2 [self file bufferedImage]
  (var writer nil)
  (var ios nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var iter (ImageIO.getImageWritersByFormatName "jpeg"))
      (if (not (pick-values 1 (iter:hasNext)))
        (do
          (self.logUtil:putF "Unable to save image to jpeg file type." self self.commonStrings_pImagePersistanceUtil.SAVE)
          (do
            "__jreturn"))
        (do
          (set writer (iter:next))
          (set ios (ImageIO.createImageOutputStream file))
          (writer:setOutput ios)
          (var iwp (writer:getDefaultWriteParam))
          (iwp:setCompressionMode ImageWriteParam.MODE_EXPLICIT)
          (iwp:setCompressionQuality 0.95)
          (writer:write nil (IIOImage.new bufferedImage nil nil) iwp)
          (self.logUtil:putF (.. "Wrote Image: " ((. (require "allbinary_java") "to_string") (file:getAbsolutePath))) self self.commonStrings_pImagePersistanceUtil.SAVE)
          (values))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (let [(jf_a30_0 jf_a30_1 jf_a30_2) (values (pcall (fn [e]
      (self.logUtil:put self.commonStrings_pImagePersistanceUtil.EXCEPTION self self.commonStrings_pImagePersistanceUtil.SAVE e)
      (values)) try_error))] (set try_ok jf_a30_0) (set try_error jf_a30_1) (set try_value jf_a30_2))))))
  (do
    (var (try_ok try_error try_value) (pcall (fn []
      (if (not (rawequal ios nil))
        (do
          (ios:flush)
          (var (try_ok try_error try_value) (pcall (fn []
      (if (not (rawequal ios nil))
        (do
          (self.logUtil:putF ((. (require "allbinary_java") "to_string") ios) ios self.commonStrings_pImagePersistanceUtil.CLOSE)
          (ios:close))))))
          (if (not try_ok)
            (do
              (set try_error ((. (require "allbinary_java") "throwable") try_error))
              (if ((. (require "allbinary_java") "catches") try_error "Exception")
                (do
                  (set try_ok true)
                  (var e try_error)
                  (self.logUtil:put self.commonStrings_pImagePersistanceUtil.EXCEPTION ios self.commonStrings_pImagePersistanceUtil.CLOSE e)))))
          (if (not try_ok)
            (do
              (error try_error 0)))))
      (if (not (rawequal writer nil))
        (do
          (writer:dispose))))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "IOException")
          (do
            (set try_ok true)
            (var e2 try_error)
            (self.logUtil:put self.commonStrings_pImagePersistanceUtil.EXCEPTION self self.commonStrings_pImagePersistanceUtil.SAVE e2)))))
    (if (not try_ok)
      (do
        (error try_error 0))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn ImagePersistanceUtil.saveWithImageIO [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:saveWithImageIO_j2 ...))
    (do
      (error (.. "No method saveWithImageIO takes " (.. count " arguments")))
      (values))))
(set ImagePersistanceUtil.saveWithImageIO__jdispatcher ImagePersistanceUtil.saveWithImageIO)
(fn ImagePersistanceUtil.saveWithImageIO_j2 [self ...]
  (var (java_a1 java_a2) ...)
  (if (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (java_is java_a2 "BufferedImage")))
    (do
      (ImagePersistanceUtil.saveWithImageIO_j2_1 self ...))
    (do
      (ImagePersistanceUtil.saveWithImageIO_j2_2 self ...))))
(set ImagePersistanceUtil.instance_f (ImagePersistanceUtil.new))
ImagePersistanceUtil

