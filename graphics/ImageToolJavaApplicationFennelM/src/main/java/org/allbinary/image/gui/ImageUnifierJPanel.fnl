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
(fn java_is_interface [interface name depth]
  (var jf_ret_9 false)
  (var jf_val_9 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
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
  (if jf_ret_11 jf_val_11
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
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.imageStrings (ImageStrings.getInstance))
  (set self.imagesRatioUtil (ImagesRatioUtil.getInstance))
  (if (= self.imageProcessorInput nil)
    (do
      (set self.imageProcessorInput nil)))
  (if (= self.icon nil)
    (do
      (set self.icon nil)))
  (if (= self.imageUnifierProperties nil)
    (do
      (set self.imageUnifierProperties nil)))
  (if (= self.result nil)
    (do
      (set self.result nil)))
  (set self.isImageFillIn true)
  (if (= self.avgRatioJTextField nil)
    (do
      (set self.avgRatioJTextField nil)))
  (if (= self.cellHeightJTextField nil)
    (do
      (set self.cellHeightJTextField nil)))
  (if (= self.cellRatioJTextField nil)
    (do
      (set self.cellRatioJTextField nil)))
  (if (= self.cellWidthJTextField nil)
    (do
      (set self.cellWidthJTextField nil)))
  (if (= self.columnsJTextField nil)
    (do
      (set self.columnsJTextField nil)))
  (if (= self.downJButton nil)
    (do
      (set self.downJButton nil)))
  (if (= self.fudgeItJButton nil)
    (do
      (set self.fudgeItJButton nil)))
  (if (= self.imageJList nil)
    (do
      (set self.imageJList nil)))
  (if (= self.jButton1 nil)
    (do
      (set self.jButton1 nil)))
  (if (= self.jButton2 nil)
    (do
      (set self.jButton2 nil)))
  (if (= self.jButtonOrder nil)
    (do
      (set self.jButtonOrder nil)))
  (if (= self.jLabel1 nil)
    (do
      (set self.jLabel1 nil)))
  (if (= self.jLabel2 nil)
    (do
      (set self.jLabel2 nil)))
  (if (= self.jLabel3 nil)
    (do
      (set self.jLabel3 nil)))
  (if (= self.jLabel4 nil)
    (do
      (set self.jLabel4 nil)))
  (if (= self.jLabel5 nil)
    (do
      (set self.jLabel5 nil)))
  (if (= self.jLabel6 nil)
    (do
      (set self.jLabel6 nil)))
  (if (= self.jPanel1 nil)
    (do
      (set self.jPanel1 nil)))
  (if (= self.jScrollPane1 nil)
    (do
      (set self.jScrollPane1 nil)))
  (if (= self.jScrollPane2 nil)
    (do
      (set self.jScrollPane2 nil)))
  (if (= self.rowsJTextField nil)
    (do
      (set self.rowsJTextField nil)))
  (if (= self.upJButton nil)
    (do
      (set self.upJButton nil))))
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
      (set self.icon (java_new_array nil (or bufferedImageArray.n (length bufferedImageArray))))
      (var defaultListModel (DefaultListModel.new))
      (for [index 0 (- (or bufferedImageArray.n (length bufferedImageArray)) 1)]
        (var width (: (. bufferedImageArray (+ index 1)) "getWidth"))
        (var height (: (. bufferedImageArray (+ index 1)) "getHeight"))
        (var newWidth 52)
        (var oldRatio (/ width height))
        (var newHeight (java_int (/ (+ newWidth 0.0) oldRatio)))
        (var iconBufferedImage (: (ImageUtil.getInstance) "createBufferedImage" (. bufferedImageArray (+ index 1)) newWidth newHeight true))
        (tset self.icon (+ index 1) (ImageIconUnique.new iconBufferedImage index))
        (defaultListModel:addElement (. self.icon (+ index 1))))
      (self.imageJList:setModel defaultListModel)
      (self:updateOnPropertiesChange)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.INIT e))))
(java_overload ImageUnifierJPanel "init" 0)
(fn ImageUnifierJPanel.updateImage_j0 [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var bufferedImageArray (: (self:getImageProcessorInput) "getBufferedImageArray"))
      (var tempBufferedImageArray (java_new_array nil (or bufferedImageArray.n (length bufferedImageArray))))
      (for [index 0 (- (or bufferedImageArray.n (length bufferedImageArray)) 1)]
        (var indexedImageIcon (: (self.imageJList:getModel) "getElementAt" index))
        (var bufferedImage (: (ImageUtil.getInstance) "createBufferedImage" (. bufferedImageArray (+ (indexedImageIcon:getId) 1)) (: (self.imageUnifierProperties:getImageUnifierCell) "getWidth") (: (self.imageUnifierProperties:getImageUnifierCell) "getHeight") false))
        (tset tempBufferedImageArray (+ index 1) bufferedImage))
      (var totalImages (* (self.imageUnifierProperties:getRows) (self.imageUnifierProperties:getColumns)))
      (var averageRatio (self.imagesRatioUtil:getAverage tempBufferedImageArray totalImages))
      (var averageRatioString (tostring averageRatio))
      (if (> (length averageRatioString) 4)
        (do
          (set averageRatioString (string.sub averageRatioString (+ 0 1) 4))))
      (self.avgRatioJTextField:setText averageRatioString)
      (self.fudgeItJButton:setEnabled false)
      (if (not (pick-values 1 (self.imagesRatioUtil:isEqual tempBufferedImageArray totalImages)))
        (do
          (if self.isImageFillIn
            (do
              (self.fudgeItJButton:setEnabled true)))))
      (self:updateImage tempBufferedImageArray)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "updateImage" e))))
(fn ImageUnifierJPanel.updateImageWithFudgedImages [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var bufferedImageArray (: (self:getImageProcessorInput) "getBufferedImageArray"))
      (var tempBufferedImageArray (java_new_array nil (or bufferedImageArray.n (length bufferedImageArray))))
      (for [index 0 (- (or bufferedImageArray.n (length bufferedImageArray)) 1)]
        (var indexedImageIcon (: (self.imageJList:getModel) "getElementAt" index))
        (var bufferedImage (: (ImageUtil.getInstance) "createBufferedImage" (. bufferedImageArray (+ (indexedImageIcon:getId) 1)) (: (self.imageUnifierProperties:getImageUnifierCell) "getWidth") (: (self.imageUnifierProperties:getImageUnifierCell) "getHeight") false))
        (tset tempBufferedImageArray (+ index 1) bufferedImage))
      (var totalImages (* (self.imageUnifierProperties:getRows) (self.imageUnifierProperties:getColumns)))
      (var averageRatio (self.imagesRatioUtil:getAverage tempBufferedImageArray totalImages))
      (var fudgedBufferedImageArray (self.imagesRatioUtil:fudge tempBufferedImageArray totalImages averageRatio))
      (self:updateImage fudgedBufferedImageArray)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "updateImageWithFudgedImages" e))))
(java_overload ImageUnifierJPanel "updateImageWithFudgedImages" 0)
(fn ImageUnifierJPanel.updateImage_j1 [self tempBufferedImageArray]
  (set self.result (: (ImageUnifierUtil.getInstance) "getImage" tempBufferedImageArray self.imageUnifierProperties))
  (var image (ImageIcon.new self.result))
  (var label (JLabel.new image))
  (: (self.jScrollPane2:getViewport) "add" label)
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
  (if (and (and (and (> (: (self.rowsJTextField:getText) "length") 0) (> (: (self.columnsJTextField:getText) "length") 0)) (> (: (self.cellWidthJTextField:getText) "length") 0)) (> (: (self.cellHeightJTextField:getText) "length") 0))
    (do
      (set self.imageUnifierProperties (ImageUnifierProperties.new))
      (self.imageUnifierProperties:setRows (self.rowsJTextField:getText))
      (self.imageUnifierProperties:setColumns (self.columnsJTextField:getText))
      (var imageUnifierCell (ImageUnifierCell.new (self.cellWidthJTextField:getText) (self.cellHeightJTextField:getText)))
      (self.imageUnifierProperties:setImageUnifierCell imageUnifierCell)
      (var cellRatio (/ (+ (imageUnifierCell:getWidth) 0.0) (imageUnifierCell:getHeight)))
      (var cellRatioString (tostring cellRatio))
      (if (> (length cellRatioString) 4)
        (do
          (set cellRatioString (string.sub cellRatioString (+ 0 1) 4))))
      (self.cellRatioJTextField:setText cellRatioString)
      (self:updateImage))))
(java_overload ImageUnifierJPanel "updateOnPropertiesChange" 0)
(fn ImageUnifierJPanel.initComponents [self]
  (var commonPhoneStrings (CommonPhoneStrings.getInstance))
  (set self.jScrollPane1 (JScrollPane.new))
  (set self.imageJList (JList.new))
  (set self.jScrollPane2 (JScrollPane.new))
  (set self.jPanel1 (JPanel.new))
  (set self.jButton1 (JButton.new))
  (set self.upJButton (JButton.new))
  (set self.downJButton (JButton.new))
  (set self.fudgeItJButton (JButton.new))
  (set self.jLabel2 (JLabel.new))
  (set self.columnsJTextField (JTextField.new))
  (set self.jLabel1 (JLabel.new))
  (set self.rowsJTextField (JTextField.new))
  (set self.jLabel3 (JLabel.new))
  (set self.cellWidthJTextField (JTextField.new))
  (set self.jLabel4 (JLabel.new))
  (set self.cellHeightJTextField (JTextField.new))
  (set self.jLabel5 (JLabel.new))
  (set self.cellRatioJTextField (JTextField.new))
  (set self.jLabel6 (JLabel.new))
  (set self.avgRatioJTextField (JTextField.new))
  (set self.jButton2 (JButton.new))
  (set self.jButtonOrder (JButton.new))
  (self:setMinimumSize (Dimension.new 500 375))
  (self:setPreferredSize (Dimension.new 0 0))
  (self.imageJList:setMinimumSize (Dimension.new 50 0))
  (self.jScrollPane1:setViewportView self.imageJList)
  (self.jButton1:setText "Save")
  (self.jButton1:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.jButton1ActionPerformed self) java_outer_self) "jButton1ActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.upJButton:setText "Up")
  (self.upJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.upJButtonActionPerformed self) java_outer_self) "upJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.downJButton:setText "Down")
  (self.downJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.downJButtonActionPerformed self) java_outer_self) "downJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.fudgeItJButton:setText "Fudge It!")
  (self.fudgeItJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.fudgeItJButtonActionPerformed self) java_outer_self) "fudgeItJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.jLabel2:setText "Columns:")
  (self.columnsJTextField:setText commonPhoneStrings.TWO)
  (self.columnsJTextField:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.columnsJTextFieldActionPerformed self) java_outer_self) "columnsJTextFieldActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.columnsJTextField:addPropertyChangeListener ((fn []
      (var java_outer_self self)
      (var o (or (and PropertyChangeListener.new (PropertyChangeListener.new)) (setmetatable {} {"__index" PropertyChangeListener})))
      (fn o.propertyChange [self evt]
        (: (or (and self.columnsJTextFieldPropertyChange self) java_outer_self) "columnsJTextFieldPropertyChange" evt)
        (values))
      (java_overload o "propertyChange" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PropertyChangeEvent")))))
      o)))
  (self.columnsJTextField:addKeyListener ((fn []
      (var java_outer_self self)
      (var o (or (and KeyAdapter.new (KeyAdapter.new)) (setmetatable {} {"__index" KeyAdapter})))
      (fn o.keyPressed [self evt]
        (: (or (and self.columnsJTextFieldKeyPressed self) java_outer_self) "columnsJTextFieldKeyPressed" evt)
        (values))
      (java_overload o "keyPressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "KeyEvent")))))
      (fn o.keyTyped [self evt]
        (: (or (and self.columnsJTextFieldKeyTyped self) java_outer_self) "columnsJTextFieldKeyTyped" evt)
        (values))
      (java_overload o "keyTyped" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "KeyEvent")))))
      o)))
  (self.jLabel1:setText "Rows:")
  (self.rowsJTextField:setText commonPhoneStrings.TWO)
  (self.rowsJTextField:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.rowsJTextFieldActionPerformed self) java_outer_self) "rowsJTextFieldActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.jLabel3:setText "Cell Width:")
  (self.cellWidthJTextField:setText "200")
  (self.cellWidthJTextField:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.cellWidthJTextFieldActionPerformed self) java_outer_self) "cellWidthJTextFieldActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.jLabel4:setText "Cell Height:")
  (self.cellHeightJTextField:setText "150")
  (self.cellHeightJTextField:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.cellHeightJTextFieldActionPerformed self) java_outer_self) "cellHeightJTextFieldActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.jLabel5:setText "Cell Ratio:")
  (self.cellRatioJTextField:setEditable false)
  (self.jLabel6:setText "Avg Image Ratio:")
  (self.avgRatioJTextField:setEditable false)
  (self.jButton2:setText self.commonStrings.UPDATE)
  (self.jButton2:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.jButton2ActionPerformed self) java_outer_self) "jButton2ActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.jButtonOrder:setText "Order")
  (self.jButtonOrder:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.jButtonOrderActionPerformed self) java_outer_self) "jButtonOrderActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (var jPanel1Layout (GroupLayout.new self.jPanel1))
  (self.jPanel1:setLayout jPanel1Layout)
  (jPanel1Layout:setHorizontalGroup (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" GroupLayout.Alignment.TRAILING (: (: (: (jPanel1Layout:createSequentialGroup) "addContainerGap") "addGroup" (: (: (: (: (: (: (: (: (: (: (: (: (: (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.TRAILING) "addComponent" self.jButton1 GroupLayout.DEFAULT_SIZE 151 (. (require "java.lang.Short") "MAX_VALUE")) "addGroup" (: (: (: (jPanel1Layout:createSequentialGroup) "addComponent" self.upJButton GroupLayout.PREFERRED_SIZE 71 GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED 10 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.downJButton GroupLayout.PREFERRED_SIZE 70 GroupLayout.PREFERRED_SIZE)) "addComponent" self.fudgeItJButton GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 151 (. (require "java.lang.Short") "MAX_VALUE")) "addGroup" GroupLayout.Alignment.LEADING (: (: (jPanel1Layout:createSequentialGroup) "addComponent" self.jLabel3) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED 99 GroupLayout.PREFERRED_SIZE)) "addGroup" GroupLayout.Alignment.LEADING (: (: (jPanel1Layout:createSequentialGroup) "addComponent" self.jLabel4) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED 96 GroupLayout.PREFERRED_SIZE)) "addComponent" self.avgRatioJTextField GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 151 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.jLabel6 GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 151 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.cellRatioJTextField GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 151 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.jLabel5 GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 151 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.cellHeightJTextField GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 151 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.cellWidthJTextField GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 151 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.jButton2 GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 151 (. (require "java.lang.Short") "MAX_VALUE")) "addGroup" GroupLayout.Alignment.LEADING (: (: (: (jPanel1Layout:createSequentialGroup) "addGroup" (: (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.jLabel2) "addComponent" self.jLabel1)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.rowsJTextField GroupLayout.DEFAULT_SIZE 103 (. (require "java.lang.Short") "MAX_VALUE")) "addGroup" (: (: (jPanel1Layout:createSequentialGroup) "addComponent" self.columnsJTextField GroupLayout.DEFAULT_SIZE 102 (. (require "java.lang.Short") "MAX_VALUE")) "addGap" 1 1 1)))) "addComponent" self.jButtonOrder GroupLayout.DEFAULT_SIZE 151 (. (require "java.lang.Short") "MAX_VALUE"))) "addContainerGap")))
  (jPanel1Layout:setVerticalGroup (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (jPanel1Layout:createSequentialGroup) "addContainerGap") "addComponent" self.jButton1) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.upJButton) "addComponent" self.downJButton)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jButtonOrder) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.fudgeItJButton) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel2) "addComponent" self.columnsJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel1) "addComponent" self.rowsJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jLabel3) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.cellWidthJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jLabel4) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.cellHeightJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jButton2) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jLabel5) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.cellRatioJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addGap" 7 7 7) "addComponent" self.jLabel6) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.avgRatioJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addGap" 66 66 66)))
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (layout:createSequentialGroup) "addComponent" self.jScrollPane1 GroupLayout.PREFERRED_SIZE 84 GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jPanel1 GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jScrollPane2 GroupLayout.DEFAULT_SIZE 527 (. (require "java.lang.Short") "MAX_VALUE"))))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" GroupLayout.Alignment.TRAILING (: (: (layout:createSequentialGroup) "addGroup" (: (: (: (layout:createParallelGroup GroupLayout.Alignment.TRAILING) "addComponent" self.jPanel1 GroupLayout.Alignment.LEADING 0 445 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.jScrollPane2 GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 445 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.jScrollPane1 GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 445 (. (require "java.lang.Short") "MAX_VALUE"))) "addContainerGap")))
  (values))
(java_overload ImageUnifierJPanel "initComponents" 0)
(fn ImageUnifierJPanel.jButton2ActionPerformed [self evt]
  (self:updateOnPropertiesChange)
  (values))
(do
  (java_overload ImageUnifierJPanel "jButton2ActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ImageUnifierJPanel.columnsJTextFieldKeyPressed [self evt] nil)
(do
  (java_overload ImageUnifierJPanel "columnsJTextFieldKeyPressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "KeyEvent"))))))
(fn ImageUnifierJPanel.columnsJTextFieldKeyTyped [self evt] nil)
(do
  (java_overload ImageUnifierJPanel "columnsJTextFieldKeyTyped" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "KeyEvent"))))))
(fn ImageUnifierJPanel.columnsJTextFieldPropertyChange [self evt] nil)
(do
  (java_overload ImageUnifierJPanel "columnsJTextFieldPropertyChange" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PropertyChangeEvent"))))))
(fn ImageUnifierJPanel.fudgeItJButtonActionPerformed [self evt]
  (self:updateImageWithFudgedImages)
  (values))
(do
  (java_overload ImageUnifierJPanel "fudgeItJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ImageUnifierJPanel.cellHeightJTextFieldActionPerformed [self evt]
  (self:updateOnPropertiesChange)
  (values))
(do
  (java_overload ImageUnifierJPanel "cellHeightJTextFieldActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ImageUnifierJPanel.cellWidthJTextFieldActionPerformed [self evt]
  (self:updateOnPropertiesChange)
  (values))
(do
  (java_overload ImageUnifierJPanel "cellWidthJTextFieldActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ImageUnifierJPanel.columnsJTextFieldActionPerformed [self evt]
  (self:updateOnPropertiesChange)
  (values))
(do
  (java_overload ImageUnifierJPanel "columnsJTextFieldActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ImageUnifierJPanel.rowsJTextFieldActionPerformed [self evt]
  (self:updateOnPropertiesChange)
  (values))
(do
  (java_overload ImageUnifierJPanel "rowsJTextFieldActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ImageUnifierJPanel.jButton1ActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (var fileArray (self.imageProcessorInput:getFiles))
      (var file (. fileArray 1))
      (var filePath (file:getAbsolutePath))
      (var extensionIndex (- (or (string.find filePath self.imageStrings.PNG_EXTENSION 1 true) 0) 1))
      (set filePath (tostring (: (: (: (: (: (: (: (StringMaker.new) "append" (string.sub filePath (+ 0 1) extensionIndex)) "append" (. (CommonSeps.getInstance) "UNDERSCORE")) "appendint" (java_int (self.imageUnifierProperties:getColumns))) "append" "_By_") "appendint" (java_int (self.imageUnifierProperties:getRows))) "append" "_Unified") "append" self.imageStrings.PNG_EXTENSION)))
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "New File Path: ") ((. (require "allbinary_java") "to_string") filePath)) self (. (StringUtil.getInstance) "EMPTY_STRING"))
      (var outputFile (File.new filePath))
      (: (ImagePersistanceUtil.getInstance) "saveWithBatik" (FileWrapperUtil.wrapFile outputFile) self.result)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "jButton1ActionPerformed" e))))
(do
  (java_overload ImageUnifierJPanel "jButton1ActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ImageUnifierJPanel.downJButtonActionPerformed [self evt]
  (var index (self.imageJList:getSelectedIndex))
  (var defaultListModel (self.imageJList:getModel))
  (if (and (>= index 0) (< (+ index 1) (defaultListModel:size)))
    (do
      (var indexedImageIcon (defaultListModel:remove index))
      (defaultListModel:insertElementAt indexedImageIcon (+ index 1))
      (self.imageJList:setSelectedIndex (+ index 1))
      (self:updateImage))))
(do
  (java_overload ImageUnifierJPanel "downJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ImageUnifierJPanel.upJButtonActionPerformed [self evt]
  (var index (self.imageJList:getSelectedIndex))
  (if (> index 0)
    (do
      (var defaultListModel (self.imageJList:getModel))
      (var indexedImageIcon (defaultListModel:remove index))
      (defaultListModel:insertElementAt indexedImageIcon (- index 1))
      (self.imageJList:setSelectedIndex (- index 1))
      (self:updateImage))))
(do
  (java_overload ImageUnifierJPanel "upJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ImageUnifierJPanel.jButtonOrderActionPerformed [self evt]
  (var defaultListModel (self.imageJList:getModel))
  (var size (defaultListModel:size))
  (var last (- size 1))
  (for [index last 0 (- 1)]
    (var indexedImageIcon (defaultListModel:remove last))
    (defaultListModel:insertElementAt indexedImageIcon (- last index)))
  (if (> size 0)
    (do
      (self.imageJList:setSelectedIndex 0)
      (self:updateImage))))
(do
  (java_overload ImageUnifierJPanel "jButtonOrderActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ImageUnifierJPanel.getImageProcessorInput [self]
  self.imageProcessorInput)
(java_overload ImageUnifierJPanel "getImageProcessorInput" 0)
(fn ImageUnifierJPanel.setImageProcessorInput [self imageProcessorInput]
  (set self.imageProcessorInput imageProcessorInput)
  (self:init)
  (values))
(do
  (java_overload ImageUnifierJPanel "setImageProcessorInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ImageProcessorInput"))))))
ImageUnifierJPanel

