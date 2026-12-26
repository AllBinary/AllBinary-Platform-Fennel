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
;; package org.allbinary.image.gui
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ResizeImageJPanel {})
(tset package.loaded "org.allbinary.image.gui.ResizeImageJPanel" ResizeImageJPanel)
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
(var Raster (java_lazy "java.awt.image.Raster"))
(var File (java_lazy "java.io.File"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var FileWrapperUtil (java_lazy "org.allbinary.logic.io.file.FileWrapperUtil"))
(var ImagePersistanceUtil (java_lazy "org.allbinary.media.image.ImagePersistanceUtil"))
(var ImageProcessorInput (java_lazy "org.allbinary.media.image.ImageProcessorInput"))
(var ImageProcessorInputCompositeInterface (java_lazy "org.allbinary.media.image.ImageProcessorInputCompositeInterface"))
(var ImageUtil (java_lazy "org.allbinary.media.image.ImageUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Dimension (java_lazy "java.awt.Dimension"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var DefaultComboBoxModel (java_lazy "javax.swing.DefaultComboBoxModel"))
(var GroupLayout (java_lazy "javax.swing.GroupLayout"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JComboBox (java_lazy "javax.swing.JComboBox"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var JTextField (java_lazy "javax.swing.JTextField"))
(var LayoutStyle (java_lazy "javax.swing.LayoutStyle"))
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
  (var jf_ret_10 false)
  (var jf_val_10 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_10]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_10 true) (set jf_val_10 true))))))
          (if jf_ret_10 jf_val_10
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var class class)
  (while (and (not jf_ret_12) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_12 true) (set jf_val_12 true)))
    (when (not jf_ret_12)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_12 true) (set jf_val_12 true)))
      (when (not jf_ret_12)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_12]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_12 true) (set jf_val_12 true))))))
        (when (not jf_ret_12)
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
  (if jf_ret_12 jf_val_12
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
        (var jf_ret_19 false)
        (var jf_val_19 nil)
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
                (var jf_brk_20 false)
                (while (and (not (or jf_brk_20 jf_ret_19)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_19 true) (set jf_val_19 false)))
                      (when (not jf_ret_19)
                        (set jf_brk_20 true))))
                  (when (not (or jf_brk_20 jf_ret_19))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_19 jf_val_19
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
(set ResizeImageJPanel.__index ResizeImageJPanel)
(set ResizeImageJPanel.className "ResizeImageJPanel")
(set ResizeImageJPanel.javaClassName "org.allbinary.image.gui.ResizeImageJPanel")
(setmetatable ResizeImageJPanel {"__index" JPanel})
(set ResizeImageJPanel.java_implements " ImageProcessorInputCompositeInterface ")
(do
  (set ResizeImageJPanel.java_interfaces (fn []
      [ImageProcessorInputCompositeInterface])))
(fn ResizeImageJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pResizeImageJPanel (CommonStrings.getInstance))
  (if (= self.imageProcessorInput_pResizeImageJPanel nil)
    (do
      (set self.imageProcessorInput_pResizeImageJPanel nil)))
  (if (= self.aboveJButton_pResizeImageJPanel nil)
    (do
      (set self.aboveJButton_pResizeImageJPanel nil)))
  (if (= self.adjustFor16AboveJButton_pResizeImageJPanel nil)
    (do
      (set self.adjustFor16AboveJButton_pResizeImageJPanel nil)))
  (if (= self.adjustFor16BelowJButton_pResizeImageJPanel nil)
    (do
      (set self.adjustFor16BelowJButton_pResizeImageJPanel nil)))
  (if (= self.floatPercentJTextField_pResizeImageJPanel nil)
    (do
      (set self.floatPercentJTextField_pResizeImageJPanel nil)))
  (if (= self.jComboBox1_pResizeImageJPanel nil)
    (do
      (set self.jComboBox1_pResizeImageJPanel nil)))
  (if (= self.jLabel1_pResizeImageJPanel nil)
    (do
      (set self.jLabel1_pResizeImageJPanel nil)))
  (if (= self.jLabel2_pResizeImageJPanel nil)
    (do
      (set self.jLabel2_pResizeImageJPanel nil)))
  (if (= self.jLabel3_pResizeImageJPanel nil)
    (do
      (set self.jLabel3_pResizeImageJPanel nil)))
  (if (= self.jTextField1_pResizeImageJPanel nil)
    (do
      (set self.jTextField1_pResizeImageJPanel nil)))
  (if (= self.jTextField2_pResizeImageJPanel nil)
    (do
      (set self.jTextField2_pResizeImageJPanel nil)))
  (if (= self.updateJButton_pResizeImageJPanel nil)
    (do
      (set self.updateJButton_pResizeImageJPanel nil))))
(fn ResizeImageJPanel._jinit [self imageProcessorInput]
  (java_super_init JPanel self)
  (ResizeImageJPanel._init_fields self)
  (self:initComponents)
  (set self.imageProcessorInput_pResizeImageJPanel imageProcessorInput)
  (var numberStringArray (java_new_array nil 101))
  (tset numberStringArray 1 ((. (require "java.lang.Integer") "toString") (- 1)))
  (for [index 1 (- 100 1)]
    (tset numberStringArray (+ index 1) ((. (require "java.lang.Integer") "toString") index)))
  (self.jComboBox1_pResizeImageJPanel:setModel (DefaultComboBoxModel.new numberStringArray))
  (var araster (: (. (self.imageProcessorInput_pResizeImageJPanel:getBufferedImageArray) 1) "getAlphaRaster"))
  (if (rawequal araster nil)
    (do
      (print "there is no Alpha channel!!!!!!!!!"))
    (do
      (print "Alpha channel found !")))
  self)
(fn ResizeImageJPanel.new [...]
  (var self (setmetatable {} ResizeImageJPanel))
  (ResizeImageJPanel._jinit self ...)
  self)
(fn ResizeImageJPanel.process [self]
  (: ((fn []
      (var java_outer_self self)
      (var o (or (and (. (require "java.lang.Thread") "new") ((. (require "java.lang.Thread") "new"))) (setmetatable {} {"__index" (require "java.lang.Thread")})))
      (fn o.run [self]
        (var logUtil (LogUtil.getInstance))
        (var (try_ok try_error try_value) (pcall (fn []
      (var imageUtil (ImageUtil.getInstance))
      (var percent ((. (require "java.lang.Integer") "valueOf") (java_outer_self.jComboBox1_pResizeImageJPanel:getSelectedItem)))
      (var percentAsFloat ((. (require "java.lang.Float") "parseFloat") (java_outer_self.floatPercentJTextField_pResizeImageJPanel:getText)))
      (var imageProcessorInput (java_outer_self:getImageProcessorInput))
      (var files (imageProcessorInput:getFiles))
      (var generatedBufferedImageArray nil)
      (if (not (rawequal ((. (require "allbinary_java") "number_value") percentAsFloat "intValue") (- 1)))
        (do
          (set generatedBufferedImageArray (imageUtil:createBufferedImage2 (imageProcessorInput:getBufferedImageArray) percentAsFloat true))) (not (rawequal ((. (require "allbinary_java") "number_value") percent "intValue") (- 1)))
        (do
          (set generatedBufferedImageArray (imageUtil:createBufferedImageForResize (imageProcessorInput:getBufferedImageArray) percent true)))
        (do
          (var width ((. (require "java.lang.Integer") "valueOf") (java_outer_self.jTextField1_pResizeImageJPanel:getText)))
          (var height ((. (require "java.lang.Integer") "valueOf") (java_outer_self.jTextField2_pResizeImageJPanel:getText)))
          (set generatedBufferedImageArray (imageUtil:createBufferedImage3 (imageProcessorInput:getBufferedImageArray) width height true))))
      (var araster (: (. generatedBufferedImageArray 1) "getAlphaRaster"))
      (if (rawequal araster nil)
        (do
          (print "No Alpha Channel In Result"))
        (do
          (print "Found Alpha Channel In Result")))
      (var imagePersistanceUtil (ImagePersistanceUtil.getInstance))
      (for [index 0 (- (or generatedBufferedImageArray.n (length generatedBufferedImageArray)) 1)]
        (imagePersistanceUtil:saveWithBatik (FileWrapperUtil.wrapFile (. files (+ index 1))) (. generatedBufferedImageArray (+ index 1))))
      (: (java_outer_self:getParent) "repaint")
      (values))))
        (if (not try_ok)
          (do
            (set try_error ((. (require "allbinary_java") "throwable") try_error))
            (if ((. (require "allbinary_java") "catches") try_error "Exception")
              (do
                (set try_ok true)
                (var e try_error)
                (logUtil:put java_outer_self.commonStrings_pResizeImageJPanel.EXCEPTION self java_outer_self.commonStrings_pResizeImageJPanel.RUN e)))))
        (if (not try_ok)
          (do
            (error try_error 0))))
      (java_overload o "run" 0 nil "")
      o)) "start")
  (values))
(java_overload ResizeImageJPanel "process" 0 nil "")
(fn ResizeImageJPanel.update [self]
  (: ((fn []
      (var java_outer_self self)
      (var o (or (and (. (require "java.lang.Thread") "new") ((. (require "java.lang.Thread") "new"))) (setmetatable {} {"__index" (require "java.lang.Thread")})))
      (fn o.run [self]
        (var logUtil (LogUtil.getInstance))
        (var (try_ok try_error try_value) (pcall (fn []
      (var imageProcessorInput (java_outer_self:getImageProcessorInput))
      (var size (or (. (imageProcessorInput:getBufferedImageArray) "n") (length (imageProcessorInput:getBufferedImageArray))))
      (var bufferedImageArray (imageProcessorInput:getBufferedImageArray))
      (var bufferedImage nil)
      (for [index 0 (- size 1)]
        (set bufferedImage (. bufferedImageArray 1))
        (java_outer_self.jTextField1_pResizeImageJPanel:setText ((. (require "java.lang.Integer") "toString") (bufferedImage:getWidth)))
        (java_outer_self.jTextField2_pResizeImageJPanel:setText ((. (require "java.lang.Integer") "toString") (bufferedImage:getHeight))))
      (: (java_outer_self:getParent) "repaint")
      (values))))
        (if (not try_ok)
          (do
            (set try_error ((. (require "allbinary_java") "throwable") try_error))
            (if ((. (require "allbinary_java") "catches") try_error "Exception")
              (do
                (set try_ok true)
                (var e try_error)
                (logUtil:put java_outer_self.commonStrings_pResizeImageJPanel.EXCEPTION self java_outer_self.commonStrings_pResizeImageJPanel.RUN e)))))
        (if (not try_ok)
          (do
            (error try_error 0))))
      (java_overload o "run" 0 nil "")
      o)) "start")
  (values))
(java_overload ResizeImageJPanel "update" 0 nil "")
(fn ResizeImageJPanel.updateFor16Above [self]
  (: ((fn []
      (var java_outer_self self)
      (var o (or (and (. (require "java.lang.Thread") "new") ((. (require "java.lang.Thread") "new"))) (setmetatable {} {"__index" (require "java.lang.Thread")})))
      (fn o.run [self]
        (var logUtil (LogUtil.getInstance))
        (var (try_ok try_error try_value) (pcall (fn []
      (var imageProcessorInput (java_outer_self:getImageProcessorInput))
      (var size (or (. (imageProcessorInput:getBufferedImageArray) "n") (length (imageProcessorInput:getBufferedImageArray))))
      (var bufferedImageArray (imageProcessorInput:getBufferedImageArray))
      (var bufferedImage nil)
      (for [index 0 (- size 1)]
        (set bufferedImage (. bufferedImageArray 1))
        (java_outer_self.jTextField1_pResizeImageJPanel:setText ((. (require "java.lang.Integer") "toString") (* (java_div (bufferedImage:getWidth) 16) 16)))
        (java_outer_self.jTextField2_pResizeImageJPanel:setText ((. (require "java.lang.Integer") "toString") (* (java_div (bufferedImage:getHeight) 16) 16))))
      (: (java_outer_self:getParent) "repaint")
      (values))))
        (if (not try_ok)
          (do
            (set try_error ((. (require "allbinary_java") "throwable") try_error))
            (if ((. (require "allbinary_java") "catches") try_error "Exception")
              (do
                (set try_ok true)
                (var e try_error)
                (logUtil:put java_outer_self.commonStrings_pResizeImageJPanel.EXCEPTION self java_outer_self.commonStrings_pResizeImageJPanel.RUN e)))))
        (if (not try_ok)
          (do
            (error try_error 0))))
      (java_overload o "run" 0 nil "")
      o)) "start")
  (values))
(java_overload ResizeImageJPanel "updateFor16Above" 0 nil "")
(fn ResizeImageJPanel.updateFor16Below [self]
  (: ((fn []
      (var java_outer_self self)
      (var o (or (and (. (require "java.lang.Thread") "new") ((. (require "java.lang.Thread") "new"))) (setmetatable {} {"__index" (require "java.lang.Thread")})))
      (fn o.run [self]
        (var logUtil (LogUtil.getInstance))
        (var (try_ok try_error try_value) (pcall (fn []
      (var imageProcessorInput (java_outer_self:getImageProcessorInput))
      (var size (or (. (imageProcessorInput:getBufferedImageArray) "n") (length (imageProcessorInput:getBufferedImageArray))))
      (var bufferedImageArray (imageProcessorInput:getBufferedImageArray))
      (var bufferedImage nil)
      (for [index 0 (- size 1)]
        (set bufferedImage (. bufferedImageArray 1))
        (java_outer_self.jTextField1_pResizeImageJPanel:setText ((. (require "java.lang.Integer") "toString") (* (+ (pick-values 1 (java_div (bufferedImage:getWidth) 16)) 1) 16)))
        (java_outer_self.jTextField2_pResizeImageJPanel:setText ((. (require "java.lang.Integer") "toString") (* (+ (pick-values 1 (java_div (bufferedImage:getHeight) 16)) 1) 16))))
      (: (java_outer_self:getParent) "repaint")
      (values))))
        (if (not try_ok)
          (do
            (set try_error ((. (require "allbinary_java") "throwable") try_error))
            (if ((. (require "allbinary_java") "catches") try_error "Exception")
              (do
                (set try_ok true)
                (var e try_error)
                (logUtil:put java_outer_self.commonStrings_pResizeImageJPanel.EXCEPTION self java_outer_self.commonStrings_pResizeImageJPanel.RUN e)))))
        (if (not try_ok)
          (do
            (error try_error 0))))
      (java_overload o "run" 0 nil "")
      o)) "start")
  (values))
(java_overload ResizeImageJPanel "updateFor16Below" 0 nil "")
(fn ResizeImageJPanel.getImageProcessorInput [self]
  self.imageProcessorInput_pResizeImageJPanel)
(java_overload ResizeImageJPanel "getImageProcessorInput" 0 nil "")
(fn ResizeImageJPanel.setImageProcessorInput [self imageProcessorInput]
  (set self.imageProcessorInput_pResizeImageJPanel imageProcessorInput))
(do
  (java_overload ResizeImageJPanel "setImageProcessorInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ImageProcessorInput")))) "ClassOrInterfaceType:ImageProcessorInput"))
(fn ResizeImageJPanel.initComponents [self]
  (set self.jLabel1_pResizeImageJPanel (JLabel.new))
  (set self.jComboBox1_pResizeImageJPanel (JComboBox.new))
  (set self.aboveJButton_pResizeImageJPanel (JButton.new))
  (set self.jTextField1_pResizeImageJPanel (JTextField.new))
  (set self.jLabel2_pResizeImageJPanel (JLabel.new))
  (set self.jLabel3_pResizeImageJPanel (JLabel.new))
  (set self.jTextField2_pResizeImageJPanel (JTextField.new))
  (set self.updateJButton_pResizeImageJPanel (JButton.new))
  (set self.floatPercentJTextField_pResizeImageJPanel (JTextField.new))
  (set self.adjustFor16AboveJButton_pResizeImageJPanel (JButton.new))
  (set self.adjustFor16BelowJButton_pResizeImageJPanel (JButton.new))
  (self.jLabel1_pResizeImageJPanel:setText "Percent:")
  (self.jComboBox1_pResizeImageJPanel:setModel (DefaultComboBoxModel.new ["Item 1" "Item 2" "Item 3" "Item 4"]))
  (self.aboveJButton_pResizeImageJPanel:setText "Process")
  (self.aboveJButton_pResizeImageJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.aboveJButtonActionPerformed self) java_outer_self) "aboveJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jLabel2_pResizeImageJPanel:setText "Width:")
  (self.jLabel3_pResizeImageJPanel:setText "Height:")
  (self.updateJButton_pResizeImageJPanel:setText "Update")
  (self.updateJButton_pResizeImageJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.updateJButtonActionPerformed self) java_outer_self) "updateJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.floatPercentJTextField_pResizeImageJPanel:setText "-1.000000")
  (self.floatPercentJTextField_pResizeImageJPanel:setMinimumSize (Dimension.new 120 22))
  (self.adjustFor16AboveJButton_pResizeImageJPanel:setText "Adjust for 16 Above")
  (self.adjustFor16AboveJButton_pResizeImageJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.adjustFor16AboveJButtonActionPerformed self) java_outer_self) "adjustFor16AboveJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.adjustFor16BelowJButton_pResizeImageJPanel:setText "Adjust for 16 Below")
  (self.adjustFor16BelowJButton_pResizeImageJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.adjustFor16BelowJButtonActionPerformed self) java_outer_self) "adjustFor16BelowJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (layout:createSequentialGroup) "addContainerGap") "addGroup" (: (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.jLabel1_pResizeImageJPanel) "addComponent" self.jLabel2_pResizeImageJPanel) "addComponent" self.jLabel3_pResizeImageJPanel)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING false) "addComponent" self.jComboBox1_pResizeImageJPanel 0 GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.jTextField1_pResizeImageJPanel) "addComponent" self.jTextField2_pResizeImageJPanel)) "addPreferredGap" LayoutStyle.ComponentPlacement.UNRELATED) "addGroup" (: (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.floatPercentJTextField_pResizeImageJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.adjustFor16AboveJButton_pResizeImageJPanel) "addComponent" self.adjustFor16BelowJButton_pResizeImageJPanel)) "addContainerGap" GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE"))) "addGroup" (: (: (: (: (layout:createSequentialGroup) "addComponent" self.updateJButton_pResizeImageJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.aboveJButton_pResizeImageJPanel) "addGap" 0 250 (. (require "java.lang.Short") "MAX_VALUE"))))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (: (: (layout:createSequentialGroup) "addContainerGap") "addGroup" (: (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel1_pResizeImageJPanel) "addComponent" self.jComboBox1_pResizeImageJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.floatPercentJTextField_pResizeImageJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jTextField1_pResizeImageJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.jLabel2_pResizeImageJPanel) "addComponent" self.adjustFor16AboveJButton_pResizeImageJPanel)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel3_pResizeImageJPanel) "addComponent" self.jTextField2_pResizeImageJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.adjustFor16BelowJButton_pResizeImageJPanel)) "addGap" 18 18 18) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.aboveJButton_pResizeImageJPanel) "addComponent" self.updateJButton_pResizeImageJPanel)) "addContainerGap" 175 (. (require "java.lang.Short") "MAX_VALUE"))))
  (values))
(java_overload ResizeImageJPanel "initComponents" 0 nil "")
(fn ResizeImageJPanel.aboveJButtonActionPerformed [self evt]
  (self:process)
  (values))
(do
  (java_overload ResizeImageJPanel "aboveJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ResizeImageJPanel.updateJButtonActionPerformed [self evt]
  (self:update)
  (values))
(do
  (java_overload ResizeImageJPanel "updateJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ResizeImageJPanel.adjustFor16AboveJButtonActionPerformed [self evt]
  (self:updateFor16Above)
  (values))
(do
  (java_overload ResizeImageJPanel "adjustFor16AboveJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ResizeImageJPanel.adjustFor16BelowJButtonActionPerformed [self evt]
  (self:updateFor16Below)
  (values))
(do
  (java_overload ResizeImageJPanel "adjustFor16BelowJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
ResizeImageJPanel

