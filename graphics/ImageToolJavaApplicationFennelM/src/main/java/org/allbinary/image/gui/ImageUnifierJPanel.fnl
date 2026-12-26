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
;; package org.allbinary.image.gui
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ImageUnifierJPanel {})
(tset package.loaded "org.allbinary.image.gui.ImageUnifierJPanel" ImageUnifierJPanel)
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
(var DefaultListModel (java_lazy "javax.swing.DefaultListModel"))
(var ImageIcon (java_lazy "javax.swing.ImageIcon"))
(var Icon (java_lazy "javax.swing.Icon"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var FileWrapperUtil (java_lazy "org.allbinary.logic.io.file.FileWrapperUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var ImagePersistanceUtil (java_lazy "org.allbinary.media.image.ImagePersistanceUtil"))
(var ImageProcessorInput (java_lazy "org.allbinary.media.image.ImageProcessorInput"))
(var ImageProcessorInputCompositeInterface (java_lazy "org.allbinary.media.image.ImageProcessorInputCompositeInterface"))
(var ImageStrings (java_lazy "org.allbinary.media.image.ImageStrings"))
(var ImageUnifierCell (java_lazy "org.allbinary.media.image.ImageUnifierCell"))
(var ImageUnifierProperties (java_lazy "org.allbinary.media.image.ImageUnifierProperties"))
(var ImageUnifierUtil (java_lazy "org.allbinary.media.image.ImageUnifierUtil"))
(var ImageUtil (java_lazy "org.allbinary.media.image.ImageUtil"))
(var ImagesRatioUtil (java_lazy "org.allbinary.media.image.ImagesRatioUtil"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Dimension (java_lazy "java.awt.Dimension"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var KeyAdapter (java_lazy "java.awt.event.KeyAdapter"))
(var KeyEvent (java_lazy "java.awt.event.KeyEvent"))
(var PropertyChangeEvent (java_lazy "java.beans.PropertyChangeEvent"))
(var PropertyChangeListener (java_lazy "java.beans.PropertyChangeListener"))
(var GroupLayout (java_lazy "javax.swing.GroupLayout"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var JList (java_lazy "javax.swing.JList"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var JScrollPane (java_lazy "javax.swing.JScrollPane"))
(var JTextField (java_lazy "javax.swing.JTextField"))
(var LayoutStyle (java_lazy "javax.swing.LayoutStyle"))
(var ImageIconUnique (java_lazy "org.allbinary.image.gui.ImageIconUnique"))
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
(set ImageUnifierJPanel.__index ImageUnifierJPanel)
(set ImageUnifierJPanel.className "ImageUnifierJPanel")
(set ImageUnifierJPanel.javaClassName "org.allbinary.image.gui.ImageUnifierJPanel")
(setmetatable ImageUnifierJPanel {"__index" JPanel})
(set ImageUnifierJPanel.java_implements " ImageProcessorInputCompositeInterface ")
(do
  (set ImageUnifierJPanel.java_interfaces (fn []
      [ImageProcessorInputCompositeInterface])))
(fn ImageUnifierJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pImageUnifierJPanel (CommonStrings.getInstance))
  (set self.imageStrings_pImageUnifierJPanel (ImageStrings.getInstance))
  (set self.imagesRatioUtil_pImageUnifierJPanel (ImagesRatioUtil.getInstance))
  (if (= self.imageProcessorInput_pImageUnifierJPanel nil)
    (do
      (set self.imageProcessorInput_pImageUnifierJPanel nil)))
  (if (= self.icon_pImageUnifierJPanel nil)
    (do
      (set self.icon_pImageUnifierJPanel nil)))
  (if (= self.imageUnifierProperties_pImageUnifierJPanel nil)
    (do
      (set self.imageUnifierProperties_pImageUnifierJPanel nil)))
  (if (= self.result_pImageUnifierJPanel nil)
    (do
      (set self.result_pImageUnifierJPanel nil)))
  (set self.isImageFillIn_pImageUnifierJPanel true)
  (if (= self.avgRatioJTextField_pImageUnifierJPanel nil)
    (do
      (set self.avgRatioJTextField_pImageUnifierJPanel nil)))
  (if (= self.cellHeightJTextField_pImageUnifierJPanel nil)
    (do
      (set self.cellHeightJTextField_pImageUnifierJPanel nil)))
  (if (= self.cellRatioJTextField_pImageUnifierJPanel nil)
    (do
      (set self.cellRatioJTextField_pImageUnifierJPanel nil)))
  (if (= self.cellWidthJTextField_pImageUnifierJPanel nil)
    (do
      (set self.cellWidthJTextField_pImageUnifierJPanel nil)))
  (if (= self.columnsJTextField_pImageUnifierJPanel nil)
    (do
      (set self.columnsJTextField_pImageUnifierJPanel nil)))
  (if (= self.downJButton_pImageUnifierJPanel nil)
    (do
      (set self.downJButton_pImageUnifierJPanel nil)))
  (if (= self.fudgeItJButton_pImageUnifierJPanel nil)
    (do
      (set self.fudgeItJButton_pImageUnifierJPanel nil)))
  (if (= self.imageJList_pImageUnifierJPanel nil)
    (do
      (set self.imageJList_pImageUnifierJPanel nil)))
  (if (= self.jButton1_pImageUnifierJPanel nil)
    (do
      (set self.jButton1_pImageUnifierJPanel nil)))
  (if (= self.jButton2_pImageUnifierJPanel nil)
    (do
      (set self.jButton2_pImageUnifierJPanel nil)))
  (if (= self.jButtonOrder_pImageUnifierJPanel nil)
    (do
      (set self.jButtonOrder_pImageUnifierJPanel nil)))
  (if (= self.jLabel1_pImageUnifierJPanel nil)
    (do
      (set self.jLabel1_pImageUnifierJPanel nil)))
  (if (= self.jLabel2_pImageUnifierJPanel nil)
    (do
      (set self.jLabel2_pImageUnifierJPanel nil)))
  (if (= self.jLabel3_pImageUnifierJPanel nil)
    (do
      (set self.jLabel3_pImageUnifierJPanel nil)))
  (if (= self.jLabel4_pImageUnifierJPanel nil)
    (do
      (set self.jLabel4_pImageUnifierJPanel nil)))
  (if (= self.jLabel5_pImageUnifierJPanel nil)
    (do
      (set self.jLabel5_pImageUnifierJPanel nil)))
  (if (= self.jLabel6_pImageUnifierJPanel nil)
    (do
      (set self.jLabel6_pImageUnifierJPanel nil)))
  (if (= self.jPanel1_pImageUnifierJPanel nil)
    (do
      (set self.jPanel1_pImageUnifierJPanel nil)))
  (if (= self.jScrollPane1_pImageUnifierJPanel nil)
    (do
      (set self.jScrollPane1_pImageUnifierJPanel nil)))
  (if (= self.jScrollPane2_pImageUnifierJPanel nil)
    (do
      (set self.jScrollPane2_pImageUnifierJPanel nil)))
  (if (= self.rowsJTextField_pImageUnifierJPanel nil)
    (do
      (set self.rowsJTextField_pImageUnifierJPanel nil)))
  (if (= self.upJButton_pImageUnifierJPanel nil)
    (do
      (set self.upJButton_pImageUnifierJPanel nil))))
(fn ImageUnifierJPanel._jinit [self imageProcessorInput]
  (java_super_init JPanel self)
  (ImageUnifierJPanel._init_fields self)
  (self:initComponents)
  (self:setImageProcessorInput imageProcessorInput)
  self)
(fn ImageUnifierJPanel.new [...]
  (var self (setmetatable {} ImageUnifierJPanel))
  (ImageUnifierJPanel._jinit self ...)
  self)
(fn ImageUnifierJPanel.init [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var imageProcessorInput (self:getImageProcessorInput))
      (var bufferedImageArray (imageProcessorInput:getBufferedImageArray))
      (set self.icon_pImageUnifierJPanel (java_new_array nil (or bufferedImageArray.n (length bufferedImageArray))))
      (var defaultListModel (DefaultListModel.new))
      (for [index 0 (- (or bufferedImageArray.n (length bufferedImageArray)) 1)]
        (var width (+ (: (. bufferedImageArray (+ index 1)) "getWidth") 0.0))
        (var height (+ (: (. bufferedImageArray (+ index 1)) "getHeight") 0.0))
        (var newWidth 52)
        (var oldRatio (/ width height))
        (var newHeight (java_int (/ (+ newWidth 0.0) oldRatio)))
        (var iconBufferedImage (: (ImageUtil.getInstance) "createBufferedImage" (. bufferedImageArray (+ index 1)) newWidth newHeight true))
        (tset self.icon_pImageUnifierJPanel (+ index 1) (ImageIconUnique.new iconBufferedImage index))
        (defaultListModel:addElement (. self.icon_pImageUnifierJPanel (+ index 1))))
      (self.imageJList_pImageUnifierJPanel:setModel defaultListModel)
      (self:updateOnPropertiesChange)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pImageUnifierJPanel.EXCEPTION self self.commonStrings_pImageUnifierJPanel.INIT e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload ImageUnifierJPanel "init" 0 nil "")
(fn ImageUnifierJPanel.updateImage_j0 [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var bufferedImageArray (: (self:getImageProcessorInput) "getBufferedImageArray"))
      (var tempBufferedImageArray (java_new_array nil (or bufferedImageArray.n (length bufferedImageArray))))
      (for [index 0 (- (or bufferedImageArray.n (length bufferedImageArray)) 1)]
        (var indexedImageIcon (: (self.imageJList_pImageUnifierJPanel:getModel) "getElementAt" index))
        (var bufferedImage (: (ImageUtil.getInstance) "createBufferedImage" (. bufferedImageArray (+ (indexedImageIcon:getId) 1)) (: (self.imageUnifierProperties_pImageUnifierJPanel:getImageUnifierCell) "getWidth") (: (self.imageUnifierProperties_pImageUnifierJPanel:getImageUnifierCell) "getHeight") false))
        (tset tempBufferedImageArray (+ index 1) bufferedImage))
      (var totalImages (- (band (+ (* (self.imageUnifierProperties_pImageUnifierJPanel:getRows) (self.imageUnifierProperties_pImageUnifierJPanel:getColumns)) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (var averageRatio (self.imagesRatioUtil_pImageUnifierJPanel:getAverage tempBufferedImageArray totalImages))
      (var averageRatioString ((. (require "allbinary_java") "to_string") averageRatio))
      (if (> (length averageRatioString) 4)
        (do
          (set averageRatioString (string.sub averageRatioString (+ 0 1) 4))))
      (self.avgRatioJTextField_pImageUnifierJPanel:setText averageRatioString)
      (self.fudgeItJButton_pImageUnifierJPanel:setEnabled false)
      (if (not (pick-values 1 (self.imagesRatioUtil_pImageUnifierJPanel:isEqual tempBufferedImageArray totalImages)))
        (do
          (if self.isImageFillIn_pImageUnifierJPanel
            (do
              (self.fudgeItJButton_pImageUnifierJPanel:setEnabled true)))))
      (self:updateImage tempBufferedImageArray)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pImageUnifierJPanel.EXCEPTION self "updateImage" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn ImageUnifierJPanel.updateImageWithFudgedImages [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var bufferedImageArray (: (self:getImageProcessorInput) "getBufferedImageArray"))
      (var tempBufferedImageArray (java_new_array nil (or bufferedImageArray.n (length bufferedImageArray))))
      (for [index 0 (- (or bufferedImageArray.n (length bufferedImageArray)) 1)]
        (var indexedImageIcon (: (self.imageJList_pImageUnifierJPanel:getModel) "getElementAt" index))
        (var bufferedImage (: (ImageUtil.getInstance) "createBufferedImage" (. bufferedImageArray (+ (indexedImageIcon:getId) 1)) (: (self.imageUnifierProperties_pImageUnifierJPanel:getImageUnifierCell) "getWidth") (: (self.imageUnifierProperties_pImageUnifierJPanel:getImageUnifierCell) "getHeight") false))
        (tset tempBufferedImageArray (+ index 1) bufferedImage))
      (var totalImages (- (band (+ (* (self.imageUnifierProperties_pImageUnifierJPanel:getRows) (self.imageUnifierProperties_pImageUnifierJPanel:getColumns)) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (var averageRatio (self.imagesRatioUtil_pImageUnifierJPanel:getAverage tempBufferedImageArray totalImages))
      (var fudgedBufferedImageArray (self.imagesRatioUtil_pImageUnifierJPanel:fudge tempBufferedImageArray totalImages averageRatio))
      (self:updateImage fudgedBufferedImageArray)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pImageUnifierJPanel.EXCEPTION self "updateImageWithFudgedImages" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload ImageUnifierJPanel "updateImageWithFudgedImages" 0 nil "")
(fn ImageUnifierJPanel.updateImage_j1 [self tempBufferedImageArray]
  (set self.result_pImageUnifierJPanel (: (ImageUnifierUtil.getInstance) "getImage" tempBufferedImageArray self.imageUnifierProperties_pImageUnifierJPanel))
  (var image (ImageIcon.new self.result_pImageUnifierJPanel))
  (var label (JLabel.new image))
  (: (self.jScrollPane2_pImageUnifierJPanel:getViewport) "add" label)
  (self:updateUI)
  (values))
(fn ImageUnifierJPanel.updateImage [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (self:updateImage_j0 ...))
    (do
      (if (= count 1)
        (do
          (self:updateImage_j1 ...))
        (do
          (var parent (. (getmetatable ImageUnifierJPanel) "__index"))
          (if parent.updateImage
            (do
              (parent.updateImage self ...))
            (do
              (error (.. "No method updateImage takes " (.. count " arguments")))
              (values))))))))
(set ImageUnifierJPanel.updateImage__jdispatcher ImageUnifierJPanel.updateImage)
(fn ImageUnifierJPanel.updateOnPropertiesChange [self]
  (if (and (and (and (> (: (self.rowsJTextField_pImageUnifierJPanel:getText) "length") 0) (> (: (self.columnsJTextField_pImageUnifierJPanel:getText) "length") 0)) (> (: (self.cellWidthJTextField_pImageUnifierJPanel:getText) "length") 0)) (> (: (self.cellHeightJTextField_pImageUnifierJPanel:getText) "length") 0))
    (do
      (set self.imageUnifierProperties_pImageUnifierJPanel (ImageUnifierProperties.new))
      (self.imageUnifierProperties_pImageUnifierJPanel:setRows (self.rowsJTextField_pImageUnifierJPanel:getText))
      (self.imageUnifierProperties_pImageUnifierJPanel:setColumns (self.columnsJTextField_pImageUnifierJPanel:getText))
      (var imageUnifierCell (ImageUnifierCell.new (self.cellWidthJTextField_pImageUnifierJPanel:getText) (self.cellHeightJTextField_pImageUnifierJPanel:getText)))
      (self.imageUnifierProperties_pImageUnifierJPanel:setImageUnifierCell imageUnifierCell)
      (var cellRatio (/ (+ (imageUnifierCell:getWidth) 0.0) (+ (imageUnifierCell:getHeight) 0.0)))
      (var cellRatioString ((. (require "allbinary_java") "to_string") cellRatio))
      (if (> (length cellRatioString) 4)
        (do
          (set cellRatioString (string.sub cellRatioString (+ 0 1) 4))))
      (self.cellRatioJTextField_pImageUnifierJPanel:setText cellRatioString)
      (self:updateImage))))
(java_overload ImageUnifierJPanel "updateOnPropertiesChange" 0 nil "")
(fn ImageUnifierJPanel.initComponents [self]
  (var commonPhoneStrings (CommonPhoneStrings.getInstance))
  (set self.jScrollPane1_pImageUnifierJPanel (JScrollPane.new))
  (set self.imageJList_pImageUnifierJPanel (JList.new))
  (set self.jScrollPane2_pImageUnifierJPanel (JScrollPane.new))
  (set self.jPanel1_pImageUnifierJPanel (JPanel.new))
  (set self.jButton1_pImageUnifierJPanel (JButton.new))
  (set self.upJButton_pImageUnifierJPanel (JButton.new))
  (set self.downJButton_pImageUnifierJPanel (JButton.new))
  (set self.fudgeItJButton_pImageUnifierJPanel (JButton.new))
  (set self.jLabel2_pImageUnifierJPanel (JLabel.new))
  (set self.columnsJTextField_pImageUnifierJPanel (JTextField.new))
  (set self.jLabel1_pImageUnifierJPanel (JLabel.new))
  (set self.rowsJTextField_pImageUnifierJPanel (JTextField.new))
  (set self.jLabel3_pImageUnifierJPanel (JLabel.new))
  (set self.cellWidthJTextField_pImageUnifierJPanel (JTextField.new))
  (set self.jLabel4_pImageUnifierJPanel (JLabel.new))
  (set self.cellHeightJTextField_pImageUnifierJPanel (JTextField.new))
  (set self.jLabel5_pImageUnifierJPanel (JLabel.new))
  (set self.cellRatioJTextField_pImageUnifierJPanel (JTextField.new))
  (set self.jLabel6_pImageUnifierJPanel (JLabel.new))
  (set self.avgRatioJTextField_pImageUnifierJPanel (JTextField.new))
  (set self.jButton2_pImageUnifierJPanel (JButton.new))
  (set self.jButtonOrder_pImageUnifierJPanel (JButton.new))
  (self:setMinimumSize (Dimension.new 500 375))
  (self:setPreferredSize (Dimension.new 0 0))
  (self.imageJList_pImageUnifierJPanel:setMinimumSize (Dimension.new 50 0))
  (self.jScrollPane1_pImageUnifierJPanel:setViewportView self.imageJList_pImageUnifierJPanel)
  (self.jButton1_pImageUnifierJPanel:setText "Save")
  (self.jButton1_pImageUnifierJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.jButton1ActionPerformed self) java_outer_self) "jButton1ActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.upJButton_pImageUnifierJPanel:setText "Up")
  (self.upJButton_pImageUnifierJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.upJButtonActionPerformed self) java_outer_self) "upJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.downJButton_pImageUnifierJPanel:setText "Down")
  (self.downJButton_pImageUnifierJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.downJButtonActionPerformed self) java_outer_self) "downJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.fudgeItJButton_pImageUnifierJPanel:setText "Fudge It!")
  (self.fudgeItJButton_pImageUnifierJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.fudgeItJButtonActionPerformed self) java_outer_self) "fudgeItJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jLabel2_pImageUnifierJPanel:setText "Columns:")
  (self.columnsJTextField_pImageUnifierJPanel:setText commonPhoneStrings.TWO)
  (self.columnsJTextField_pImageUnifierJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.columnsJTextFieldActionPerformed self) java_outer_self) "columnsJTextFieldActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.columnsJTextField_pImageUnifierJPanel:addPropertyChangeListener ((fn []
      (var java_outer_self self)
      (var o (or (and PropertyChangeListener.new (PropertyChangeListener.new)) (setmetatable {} {"__index" PropertyChangeListener})))
      (fn o.propertyChange [self evt]
        (: (or (and self.columnsJTextFieldPropertyChange self) java_outer_self) "columnsJTextFieldPropertyChange" evt)
        (values))
      (java_overload o "propertyChange" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PropertyChangeEvent")))) "ClassOrInterfaceType:PropertyChangeEvent")
      o)))
  (self.columnsJTextField_pImageUnifierJPanel:addKeyListener ((fn []
      (var java_outer_self self)
      (var o (or (and KeyAdapter.new (KeyAdapter.new)) (setmetatable {} {"__index" KeyAdapter})))
      (fn o.keyPressed [self evt]
        (: (or (and self.columnsJTextFieldKeyPressed self) java_outer_self) "columnsJTextFieldKeyPressed" evt)
        (values))
      (java_overload o "keyPressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "KeyEvent")))) "ClassOrInterfaceType:KeyEvent")
      (fn o.keyTyped [self evt]
        (: (or (and self.columnsJTextFieldKeyTyped self) java_outer_self) "columnsJTextFieldKeyTyped" evt)
        (values))
      (java_overload o "keyTyped" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "KeyEvent")))) "ClassOrInterfaceType:KeyEvent")
      o)))
  (self.jLabel1_pImageUnifierJPanel:setText "Rows:")
  (self.rowsJTextField_pImageUnifierJPanel:setText commonPhoneStrings.TWO)
  (self.rowsJTextField_pImageUnifierJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.rowsJTextFieldActionPerformed self) java_outer_self) "rowsJTextFieldActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jLabel3_pImageUnifierJPanel:setText "Cell Width:")
  (self.cellWidthJTextField_pImageUnifierJPanel:setText "200")
  (self.cellWidthJTextField_pImageUnifierJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.cellWidthJTextFieldActionPerformed self) java_outer_self) "cellWidthJTextFieldActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jLabel4_pImageUnifierJPanel:setText "Cell Height:")
  (self.cellHeightJTextField_pImageUnifierJPanel:setText "150")
  (self.cellHeightJTextField_pImageUnifierJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.cellHeightJTextFieldActionPerformed self) java_outer_self) "cellHeightJTextFieldActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jLabel5_pImageUnifierJPanel:setText "Cell Ratio:")
  (self.cellRatioJTextField_pImageUnifierJPanel:setEditable false)
  (self.jLabel6_pImageUnifierJPanel:setText "Avg Image Ratio:")
  (self.avgRatioJTextField_pImageUnifierJPanel:setEditable false)
  (self.jButton2_pImageUnifierJPanel:setText self.commonStrings_pImageUnifierJPanel.UPDATE)
  (self.jButton2_pImageUnifierJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.jButton2ActionPerformed self) java_outer_self) "jButton2ActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jButtonOrder_pImageUnifierJPanel:setText "Order")
  (self.jButtonOrder_pImageUnifierJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.jButtonOrderActionPerformed self) java_outer_self) "jButtonOrderActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (var jPanel1Layout (GroupLayout.new self.jPanel1_pImageUnifierJPanel))
  (self.jPanel1_pImageUnifierJPanel:setLayout jPanel1Layout)
  (jPanel1Layout:setHorizontalGroup (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" GroupLayout.Alignment.TRAILING (: (: (: (jPanel1Layout:createSequentialGroup) "addContainerGap") "addGroup" (: (: (: (: (: (: (: (: (: (: (: (: (: (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.TRAILING) "addComponent" self.jButton1_pImageUnifierJPanel GroupLayout.DEFAULT_SIZE 151 (. (require "java.lang.Short") "MAX_VALUE")) "addGroup" (: (: (: (jPanel1Layout:createSequentialGroup) "addComponent" self.upJButton_pImageUnifierJPanel GroupLayout.PREFERRED_SIZE 71 GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED 10 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.downJButton_pImageUnifierJPanel GroupLayout.PREFERRED_SIZE 70 GroupLayout.PREFERRED_SIZE)) "addComponent" self.fudgeItJButton_pImageUnifierJPanel GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 151 (. (require "java.lang.Short") "MAX_VALUE")) "addGroup" GroupLayout.Alignment.LEADING (: (: (jPanel1Layout:createSequentialGroup) "addComponent" self.jLabel3_pImageUnifierJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED 99 GroupLayout.PREFERRED_SIZE)) "addGroup" GroupLayout.Alignment.LEADING (: (: (jPanel1Layout:createSequentialGroup) "addComponent" self.jLabel4_pImageUnifierJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED 96 GroupLayout.PREFERRED_SIZE)) "addComponent" self.avgRatioJTextField_pImageUnifierJPanel GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 151 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.jLabel6_pImageUnifierJPanel GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 151 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.cellRatioJTextField_pImageUnifierJPanel GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 151 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.jLabel5_pImageUnifierJPanel GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 151 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.cellHeightJTextField_pImageUnifierJPanel GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 151 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.cellWidthJTextField_pImageUnifierJPanel GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 151 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.jButton2_pImageUnifierJPanel GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 151 (. (require "java.lang.Short") "MAX_VALUE")) "addGroup" GroupLayout.Alignment.LEADING (: (: (: (jPanel1Layout:createSequentialGroup) "addGroup" (: (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.jLabel2_pImageUnifierJPanel) "addComponent" self.jLabel1_pImageUnifierJPanel)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.rowsJTextField_pImageUnifierJPanel GroupLayout.DEFAULT_SIZE 103 (. (require "java.lang.Short") "MAX_VALUE")) "addGroup" (: (: (jPanel1Layout:createSequentialGroup) "addComponent" self.columnsJTextField_pImageUnifierJPanel GroupLayout.DEFAULT_SIZE 102 (. (require "java.lang.Short") "MAX_VALUE")) "addGap" 1 1 1)))) "addComponent" self.jButtonOrder_pImageUnifierJPanel GroupLayout.DEFAULT_SIZE 151 (. (require "java.lang.Short") "MAX_VALUE"))) "addContainerGap")))
  (jPanel1Layout:setVerticalGroup (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (jPanel1Layout:createSequentialGroup) "addContainerGap") "addComponent" self.jButton1_pImageUnifierJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.upJButton_pImageUnifierJPanel) "addComponent" self.downJButton_pImageUnifierJPanel)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jButtonOrder_pImageUnifierJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.fudgeItJButton_pImageUnifierJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel2_pImageUnifierJPanel) "addComponent" self.columnsJTextField_pImageUnifierJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel1_pImageUnifierJPanel) "addComponent" self.rowsJTextField_pImageUnifierJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jLabel3_pImageUnifierJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.cellWidthJTextField_pImageUnifierJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jLabel4_pImageUnifierJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.cellHeightJTextField_pImageUnifierJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jButton2_pImageUnifierJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jLabel5_pImageUnifierJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.cellRatioJTextField_pImageUnifierJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addGap" 7 7 7) "addComponent" self.jLabel6_pImageUnifierJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.avgRatioJTextField_pImageUnifierJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addGap" 66 66 66)))
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (layout:createSequentialGroup) "addComponent" self.jScrollPane1_pImageUnifierJPanel GroupLayout.PREFERRED_SIZE 84 GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jPanel1_pImageUnifierJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jScrollPane2_pImageUnifierJPanel GroupLayout.DEFAULT_SIZE 527 (. (require "java.lang.Short") "MAX_VALUE"))))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" GroupLayout.Alignment.TRAILING (: (: (layout:createSequentialGroup) "addGroup" (: (: (: (layout:createParallelGroup GroupLayout.Alignment.TRAILING) "addComponent" self.jPanel1_pImageUnifierJPanel GroupLayout.Alignment.LEADING 0 445 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.jScrollPane2_pImageUnifierJPanel GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 445 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.jScrollPane1_pImageUnifierJPanel GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 445 (. (require "java.lang.Short") "MAX_VALUE"))) "addContainerGap")))
  (values))
(java_overload ImageUnifierJPanel "initComponents" 0 nil "")
(fn ImageUnifierJPanel.jButton2ActionPerformed [self evt]
  (self:updateOnPropertiesChange)
  (values))
(do
  (java_overload ImageUnifierJPanel "jButton2ActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ImageUnifierJPanel.columnsJTextFieldKeyPressed [self evt] nil)
(do
  (java_overload ImageUnifierJPanel "columnsJTextFieldKeyPressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "KeyEvent")))) "ClassOrInterfaceType:KeyEvent"))
(fn ImageUnifierJPanel.columnsJTextFieldKeyTyped [self evt] nil)
(do
  (java_overload ImageUnifierJPanel "columnsJTextFieldKeyTyped" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "KeyEvent")))) "ClassOrInterfaceType:KeyEvent"))
(fn ImageUnifierJPanel.columnsJTextFieldPropertyChange [self evt] nil)
(do
  (java_overload ImageUnifierJPanel "columnsJTextFieldPropertyChange" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PropertyChangeEvent")))) "ClassOrInterfaceType:PropertyChangeEvent"))
(fn ImageUnifierJPanel.fudgeItJButtonActionPerformed [self evt]
  (self:updateImageWithFudgedImages)
  (values))
(do
  (java_overload ImageUnifierJPanel "fudgeItJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ImageUnifierJPanel.cellHeightJTextFieldActionPerformed [self evt]
  (self:updateOnPropertiesChange)
  (values))
(do
  (java_overload ImageUnifierJPanel "cellHeightJTextFieldActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ImageUnifierJPanel.cellWidthJTextFieldActionPerformed [self evt]
  (self:updateOnPropertiesChange)
  (values))
(do
  (java_overload ImageUnifierJPanel "cellWidthJTextFieldActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ImageUnifierJPanel.columnsJTextFieldActionPerformed [self evt]
  (self:updateOnPropertiesChange)
  (values))
(do
  (java_overload ImageUnifierJPanel "columnsJTextFieldActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ImageUnifierJPanel.rowsJTextFieldActionPerformed [self evt]
  (self:updateOnPropertiesChange)
  (values))
(do
  (java_overload ImageUnifierJPanel "rowsJTextFieldActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ImageUnifierJPanel.jButton1ActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (var fileArray (self.imageProcessorInput_pImageUnifierJPanel:getFiles))
      (var file (. fileArray 1))
      (var filePath (file:getAbsolutePath))
      (var extensionIndex (- (or (string.find filePath self.imageStrings_pImageUnifierJPanel.PNG_EXTENSION 1 true) 0) 1))
      (set filePath ((. (require "allbinary_java") "to_string") (: (: (: (: (: (: (: (StringMaker.new) "append" (string.sub filePath (+ 0 1) extensionIndex)) "append" (. (CommonSeps.getInstance) "UNDERSCORE")) "appendint" (self.imageUnifierProperties_pImageUnifierJPanel:getColumns)) "append" "_By_") "appendint" (self.imageUnifierProperties_pImageUnifierJPanel:getRows)) "append" "_Unified") "append" self.imageStrings_pImageUnifierJPanel.PNG_EXTENSION)))
      (self.logUtil:putF (.. "New File Path: " ((. (require "allbinary_java") "to_string") filePath)) self (. (StringUtil.getInstance) "EMPTY_STRING"))
      (var outputFile (File.new filePath))
      (: (ImagePersistanceUtil.getInstance) "saveWithBatik" (FileWrapperUtil.wrapFile outputFile) self.result_pImageUnifierJPanel)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pImageUnifierJPanel.EXCEPTION self "jButton1ActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload ImageUnifierJPanel "jButton1ActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ImageUnifierJPanel.downJButtonActionPerformed [self evt]
  (var index (self.imageJList_pImageUnifierJPanel:getSelectedIndex))
  (var defaultListModel (self.imageJList_pImageUnifierJPanel:getModel))
  (if (and (>= index 0) (< (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000) (defaultListModel:size)))
    (do
      (var indexedImageIcon (defaultListModel:remove index))
      (defaultListModel:insertElementAt indexedImageIcon (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (self.imageJList_pImageUnifierJPanel:setSelectedIndex (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (self:updateImage))))
(do
  (java_overload ImageUnifierJPanel "downJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ImageUnifierJPanel.upJButtonActionPerformed [self evt]
  (var index (self.imageJList_pImageUnifierJPanel:getSelectedIndex))
  (if (> index 0)
    (do
      (var defaultListModel (self.imageJList_pImageUnifierJPanel:getModel))
      (var indexedImageIcon (defaultListModel:remove index))
      (defaultListModel:insertElementAt indexedImageIcon (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (self.imageJList_pImageUnifierJPanel:setSelectedIndex (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (self:updateImage))))
(do
  (java_overload ImageUnifierJPanel "upJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ImageUnifierJPanel.jButtonOrderActionPerformed [self evt]
  (var defaultListModel (self.imageJList_pImageUnifierJPanel:getModel))
  (var size (defaultListModel:size))
  (var last (- size 1))
  (for [index last 0 (- 1)]
    (var indexedImageIcon (defaultListModel:remove last))
    (defaultListModel:insertElementAt indexedImageIcon (- last index)))
  (if (> size 0)
    (do
      (self.imageJList_pImageUnifierJPanel:setSelectedIndex 0)
      (self:updateImage))))
(do
  (java_overload ImageUnifierJPanel "jButtonOrderActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ImageUnifierJPanel.getImageProcessorInput [self]
  self.imageProcessorInput_pImageUnifierJPanel)
(java_overload ImageUnifierJPanel "getImageProcessorInput" 0 nil "")
(fn ImageUnifierJPanel.setImageProcessorInput [self imageProcessorInput]
  (set self.imageProcessorInput_pImageUnifierJPanel imageProcessorInput)
  (self:init)
  (values))
(do
  (java_overload ImageUnifierJPanel "setImageProcessorInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ImageProcessorInput")))) "ClassOrInterfaceType:ImageProcessorInput"))
ImageUnifierJPanel

