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
(var ImageToolJFrame {})
(tset package.loaded "org.allbinary.image.gui.ImageToolJFrame" ImageToolJFrame)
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
(var Arrays (java_lazy "java.util.Arrays"))
(var Comparator (java_lazy "java.util.Comparator"))
(var ImageIO (java_lazy "javax.imageio.ImageIO"))
(var FileJDialog (java_lazy "org.allbinary.gui.dialog.FileJDialog"))
(var FileJDialogListenerInterface (java_lazy "org.allbinary.gui.dialog.FileJDialogListenerInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var ImageProcessorInput (java_lazy "org.allbinary.media.image.ImageProcessorInput"))
(var ImageProcessorInputCompositeInterface (java_lazy "org.allbinary.media.image.ImageProcessorInputCompositeInterface"))
(var ColorRange (java_lazy "org.allbinary.media.image.analysis.ColorRange"))
(var ColorRangeInterface (java_lazy "org.allbinary.media.image.analysis.ColorRangeInterface"))
(var ImageAnalysis (java_lazy "org.allbinary.media.image.analysis.ImageAnalysis"))
(var ImageAnalysisResults (java_lazy "org.allbinary.media.image.analysis.ImageAnalysisResults"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Dimension (java_lazy "java.awt.Dimension"))
(var GridLayout (java_lazy "java.awt.GridLayout"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JDialog (java_lazy "javax.swing.JDialog"))
(var JFrame (java_lazy "javax.swing.JFrame"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var JMenu (java_lazy "javax.swing.JMenu"))
(var JMenuBar (java_lazy "javax.swing.JMenuBar"))
(var JMenuItem (java_lazy "javax.swing.JMenuItem"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var JTextField (java_lazy "javax.swing.JTextField"))
(var WindowConstants (java_lazy "javax.swing.WindowConstants"))
(var CanvasImageJPanel (java_lazy "org.allbinary.image.gui.CanvasImageJPanel"))
(var CreateIconImagesJPanel (java_lazy "org.allbinary.image.gui.CreateIconImagesJPanel"))
(var ImageAnalysisResultsJPanel (java_lazy "org.allbinary.image.gui.ImageAnalysisResultsJPanel"))
(var ImageUnifierJPanel (java_lazy "org.allbinary.image.gui.ImageUnifierJPanel"))
(var MirrorImageJPanel (java_lazy "org.allbinary.image.gui.MirrorImageJPanel"))
(var MirrorSpriteImageJPanel (java_lazy "org.allbinary.image.gui.MirrorSpriteImageJPanel"))
(var ResizeImageJPanel (java_lazy "org.allbinary.image.gui.ResizeImageJPanel"))
(var RotationImageJPanel (java_lazy "org.allbinary.image.gui.RotationImageJPanel"))
(var RotationSpriteImageJPanel (java_lazy "org.allbinary.image.gui.RotationSpriteImageJPanel"))
(var SpriteSplitterImageJPanel (java_lazy "org.allbinary.image.gui.SpriteSplitterImageJPanel"))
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
  (var jf_ret_14 false)
  (var jf_val_14 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_14]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_14 true) (set jf_val_14 true))))))
          (if jf_ret_14 jf_val_14
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_16 false)
  (var jf_val_16 nil)
  (var class class)
  (while (and (not jf_ret_16) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_16 true) (set jf_val_16 true)))
    (when (not jf_ret_16)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_16 true) (set jf_val_16 true)))
      (when (not jf_ret_16)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_16]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_16 true) (set jf_val_16 true))))))
        (when (not jf_ret_16)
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
  (if jf_ret_16 jf_val_16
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
(set ImageToolJFrame.__index ImageToolJFrame)
(set ImageToolJFrame.className "ImageToolJFrame")
(set ImageToolJFrame.javaClassName "org.allbinary.image.gui.ImageToolJFrame")
(setmetatable ImageToolJFrame {"__index" JFrame})
(set ImageToolJFrame.java_implements " FileJDialogListenerInterface ")
(do
  (set ImageToolJFrame.java_interfaces (fn []
      [FileJDialogListenerInterface])))
(fn ImageToolJFrame._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.fileJDialog nil)
    (do
      (set self.fileJDialog nil)))
  (if (= self.imageProcessorInput nil)
    (do
      (set self.imageProcessorInput nil)))
  (if (= self.analysisActionJDialog nil)
    (do
      (set self.analysisActionJDialog nil)))
  (if (= self.analyzeJMenuItem nil)
    (do
      (set self.analyzeJMenuItem nil)))
  (if (= self.blueJLabel nil)
    (do
      (set self.blueJLabel nil)))
  (if (= self.colorRangeJLabel nil)
    (do
      (set self.colorRangeJLabel nil)))
  (if (= self.createStripImageJMenuItem nil)
    (do
      (set self.createStripImageJMenuItem nil)))
  (if (= self.fileJMenu nil)
    (do
      (set self.fileJMenu nil)))
  (if (= self.generateSpriteSplitterMenuItem nil)
    (do
      (set self.generateSpriteSplitterMenuItem nil)))
  (if (= self.generateRotationMenuItem nil)
    (do
      (set self.generateRotationMenuItem nil)))
  (if (= self.generateMirrorSpriteMenuItem nil)
    (do
      (set self.generateMirrorSpriteMenuItem nil)))
  (if (= self.generateRotationSpriteJMenuItem nil)
    (do
      (set self.generateRotationSpriteJMenuItem nil)))
  (if (= self.greenJLabel nil)
    (do
      (set self.greenJLabel nil)))
  (if (= self.jPanel1 nil)
    (do
      (set self.jPanel1 nil)))
  (if (= self.mainJMenuBar nil)
    (do
      (set self.mainJMenuBar nil)))
  (if (= self.maxBlueJTextField nil)
    (do
      (set self.maxBlueJTextField nil)))
  (if (= self.maxGreenJTextField nil)
    (do
      (set self.maxGreenJTextField nil)))
  (if (= self.maxJLabel nil)
    (do
      (set self.maxJLabel nil)))
  (if (= self.maxRedJTextField nil)
    (do
      (set self.maxRedJTextField nil)))
  (if (= self.minBlueJTextField nil)
    (do
      (set self.minBlueJTextField nil)))
  (if (= self.minGreenJTextField nil)
    (do
      (set self.minGreenJTextField nil)))
  (if (= self.minJLabel nil)
    (do
      (set self.minJLabel nil)))
  (if (= self.minRedJTextField nil)
    (do
      (set self.minRedJTextField nil)))
  (if (= self.mirrorJMenuItem nil)
    (do
      (set self.mirrorJMenuItem nil)))
  (if (= self.okJButton nil)
    (do
      (set self.okJButton nil)))
  (if (= self.openImageJMenuItem nil)
    (do
      (set self.openImageJMenuItem nil)))
  (if (= self.processingJMenu nil)
    (do
      (set self.processingJMenu nil)))
  (if (= self.redJLabel nil)
    (do
      (set self.redJLabel nil)))
  (if (= self.scaleImagesJMenuItem nil)
    (do
      (set self.scaleImagesJMenuItem nil)))
  (if (= self.canvasImagesJMenuItem nil)
    (do
      (set self.canvasImagesJMenuItem nil)))
  (if (= self.createIconImagesJMenuItem nil)
    (do
      (set self.createIconImagesJMenuItem nil)))
  (if (= self.titleJLabel nil)
    (do
      (set self.titleJLabel nil))))
(fn ImageToolJFrame._jinit [self]
  (java_super_init JFrame self)
  (ImageToolJFrame._init_fields self)
  (self:initComponents)
  (var commonPhoneStrings (CommonPhoneStrings.getInstance))
  (self:setSize 640 480)
  (: (self:getMaxRedJTextField) "setText" "255")
  (: (self:getMaxGreenJTextField) "setText" "255")
  (: (self:getMaxBlueJTextField) "setText" "255")
  (: (self:getMinRedJTextField) "setText" commonPhoneStrings.ZERO)
  (: (self:getMinGreenJTextField) "setText" commonPhoneStrings.ZERO)
  (: (self:getMinBlueJTextField) "setText" commonPhoneStrings.ZERO)
  (set self.fileJDialog (FileJDialog.new))
  (self.fileJDialog:addFinishedListener self)
  self)
(fn ImageToolJFrame.new [...]
  (var self (setmetatable {} ImageToolJFrame))
  (ImageToolJFrame._jinit self ...)
  self)
(fn ImageToolJFrame.initComponents [self]
  (set self.analysisActionJDialog (JDialog.new))
  (set self.titleJLabel (JLabel.new))
  (set self.colorRangeJLabel (JLabel.new))
  (set self.redJLabel (JLabel.new))
  (set self.minJLabel (JLabel.new))
  (set self.maxJLabel (JLabel.new))
  (set self.greenJLabel (JLabel.new))
  (set self.blueJLabel (JLabel.new))
  (set self.minRedJTextField (JTextField.new))
  (set self.maxRedJTextField (JTextField.new))
  (set self.maxGreenJTextField (JTextField.new))
  (set self.minBlueJTextField (JTextField.new))
  (set self.maxBlueJTextField (JTextField.new))
  (set self.okJButton (JButton.new))
  (set self.minGreenJTextField (JTextField.new))
  (set self.jPanel1 (JPanel.new))
  (set self.mainJMenuBar (JMenuBar.new))
  (set self.fileJMenu (JMenu.new))
  (set self.openImageJMenuItem (JMenuItem.new))
  (set self.processingJMenu (JMenu.new))
  (set self.analyzeJMenuItem (JMenuItem.new))
  (set self.generateSpriteSplitterMenuItem (JMenuItem.new))
  (set self.generateRotationMenuItem (JMenuItem.new))
  (set self.generateMirrorSpriteMenuItem (JMenuItem.new))
  (set self.generateRotationSpriteJMenuItem (JMenuItem.new))
  (set self.createStripImageJMenuItem (JMenuItem.new))
  (set self.mirrorJMenuItem (JMenuItem.new))
  (set self.scaleImagesJMenuItem (JMenuItem.new))
  (set self.canvasImagesJMenuItem (JMenuItem.new))
  (set self.createIconImagesJMenuItem (JMenuItem.new))
  (self.analysisActionJDialog:setMinimumSize (Dimension.new 350 250))
  (self.titleJLabel:setText "              Color At Action Options            ")
  (self.colorRangeJLabel:setText "Color Range")
  (self.redJLabel:setText "Red:")
  (self.minJLabel:setText "Minimum")
  (self.maxJLabel:setText "Maximum")
  (self.greenJLabel:setText "Green:")
  (self.blueJLabel:setText "Blue:")
  (self.okJButton:setText "OK")
  (self.okJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.okJButtonActionPerformed self) java_outer_self) "okJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (var analysisActionJDialogLayout (GroupLayout.new (self.analysisActionJDialog:getContentPane)))
  (: (self.analysisActionJDialog:getContentPane) "setLayout" analysisActionJDialogLayout)
  (analysisActionJDialogLayout:setHorizontalGroup (: (analysisActionJDialogLayout:createParallelGroup (. (require "org.jdesktop.layout.GroupLayout") "LEADING")) "add" (: (: (analysisActionJDialogLayout:createSequentialGroup) "addContainerGap") "add" (: (: (analysisActionJDialogLayout:createParallelGroup (. (require "org.jdesktop.layout.GroupLayout") "LEADING")) "add" (: (: (: (: (: (: (analysisActionJDialogLayout:createSequentialGroup) "add" (: (: (: (: (analysisActionJDialogLayout:createParallelGroup (. (require "org.jdesktop.layout.GroupLayout") "LEADING")) "add" self.blueJLabel) "add" self.greenJLabel) "add" self.redJLabel) "add" self.colorRangeJLabel)) "add" 29 29 29) "add" (: (: (analysisActionJDialogLayout:createParallelGroup (. (require "org.jdesktop.layout.GroupLayout") "LEADING")) "add" (. (require "org.jdesktop.layout.GroupLayout") "TRAILING") self.minJLabel (. (require "org.jdesktop.layout.GroupLayout") "DEFAULT_SIZE") 58 (. (require "java.lang.Short") "MAX_VALUE")) "add" (: (: (: (: (analysisActionJDialogLayout:createParallelGroup (. (require "org.jdesktop.layout.GroupLayout") "TRAILING") false) "add" (. (require "org.jdesktop.layout.GroupLayout") "LEADING") self.minBlueJTextField) "add" (. (require "org.jdesktop.layout.GroupLayout") "LEADING") self.minGreenJTextField) "add" (. (require "org.jdesktop.layout.GroupLayout") "LEADING") self.minRedJTextField (. (require "org.jdesktop.layout.GroupLayout") "DEFAULT_SIZE") 42 (. (require "java.lang.Short") "MAX_VALUE")) "add" (. (require "org.jdesktop.layout.GroupLayout") "LEADING") self.okJButton))) "addPreferredGap" (. (require "org.jdesktop.layout.LayoutStyle") "RELATED")) "add" (: (: (analysisActionJDialogLayout:createParallelGroup (. (require "org.jdesktop.layout.GroupLayout") "TRAILING")) "add" (. (require "org.jdesktop.layout.GroupLayout") "LEADING") (: (: (analysisActionJDialogLayout:createSequentialGroup) "add" (: (: (analysisActionJDialogLayout:createParallelGroup (. (require "org.jdesktop.layout.GroupLayout") "TRAILING") false) "add" (. (require "org.jdesktop.layout.GroupLayout") "LEADING") self.maxRedJTextField) "add" (. (require "org.jdesktop.layout.GroupLayout") "LEADING") (: (: (analysisActionJDialogLayout:createSequentialGroup) "add" 1 1 1) "add" (: (: (analysisActionJDialogLayout:createParallelGroup (. (require "org.jdesktop.layout.GroupLayout") "LEADING")) "add" self.maxBlueJTextField) "add" self.maxGreenJTextField (. (require "org.jdesktop.layout.GroupLayout") "PREFERRED_SIZE") 43 (. (require "org.jdesktop.layout.GroupLayout") "PREFERRED_SIZE"))))) "addPreferredGap" (. (require "org.jdesktop.layout.LayoutStyle") "RELATED") 17 (. (require "java.lang.Short") "MAX_VALUE"))) "add" (. (require "org.jdesktop.layout.GroupLayout") "LEADING") self.maxJLabel (. (require "org.jdesktop.layout.GroupLayout") "DEFAULT_SIZE") 61 (. (require "java.lang.Short") "MAX_VALUE"))) "addContainerGap")) "add" (. (require "org.jdesktop.layout.GroupLayout") "TRAILING") (: (: (analysisActionJDialogLayout:createSequentialGroup) "add" self.titleJLabel) "add" 25 25 25)))))
  (analysisActionJDialogLayout:setVerticalGroup (: (analysisActionJDialogLayout:createParallelGroup (. (require "org.jdesktop.layout.GroupLayout") "LEADING")) "add" (: (: (: (: (: (: (: (: (: (: (: (: (analysisActionJDialogLayout:createSequentialGroup) "add" self.titleJLabel) "addPreferredGap" (. (require "org.jdesktop.layout.LayoutStyle") "RELATED")) "add" (: (: (: (analysisActionJDialogLayout:createParallelGroup (. (require "org.jdesktop.layout.GroupLayout") "BASELINE")) "add" self.minJLabel) "add" self.colorRangeJLabel) "add" self.maxJLabel)) "addPreferredGap" (. (require "org.jdesktop.layout.LayoutStyle") "RELATED")) "add" (: (: (analysisActionJDialogLayout:createParallelGroup (. (require "org.jdesktop.layout.GroupLayout") "TRAILING")) "add" self.redJLabel) "add" (: (: (analysisActionJDialogLayout:createParallelGroup (. (require "org.jdesktop.layout.GroupLayout") "BASELINE")) "add" self.minRedJTextField (. (require "org.jdesktop.layout.GroupLayout") "PREFERRED_SIZE") (. (require "org.jdesktop.layout.GroupLayout") "DEFAULT_SIZE") (. (require "org.jdesktop.layout.GroupLayout") "PREFERRED_SIZE")) "add" self.maxRedJTextField (. (require "org.jdesktop.layout.GroupLayout") "PREFERRED_SIZE") (. (require "org.jdesktop.layout.GroupLayout") "DEFAULT_SIZE") (. (require "org.jdesktop.layout.GroupLayout") "PREFERRED_SIZE")))) "addPreferredGap" (. (require "org.jdesktop.layout.LayoutStyle") "RELATED")) "add" (: (: (analysisActionJDialogLayout:createParallelGroup (. (require "org.jdesktop.layout.GroupLayout") "TRAILING")) "add" self.greenJLabel) "add" (: (: (analysisActionJDialogLayout:createParallelGroup (. (require "org.jdesktop.layout.GroupLayout") "BASELINE")) "add" self.minGreenJTextField (. (require "org.jdesktop.layout.GroupLayout") "PREFERRED_SIZE") (. (require "org.jdesktop.layout.GroupLayout") "DEFAULT_SIZE") (. (require "org.jdesktop.layout.GroupLayout") "PREFERRED_SIZE")) "add" self.maxGreenJTextField (. (require "org.jdesktop.layout.GroupLayout") "PREFERRED_SIZE") (. (require "org.jdesktop.layout.GroupLayout") "DEFAULT_SIZE") (. (require "org.jdesktop.layout.GroupLayout") "PREFERRED_SIZE")))) "addPreferredGap" (. (require "org.jdesktop.layout.LayoutStyle") "RELATED")) "add" (: (: (analysisActionJDialogLayout:createParallelGroup (. (require "org.jdesktop.layout.GroupLayout") "TRAILING")) "add" self.blueJLabel) "add" (: (: (analysisActionJDialogLayout:createParallelGroup (. (require "org.jdesktop.layout.GroupLayout") "BASELINE")) "add" self.minBlueJTextField (. (require "org.jdesktop.layout.GroupLayout") "PREFERRED_SIZE") (. (require "org.jdesktop.layout.GroupLayout") "DEFAULT_SIZE") (. (require "org.jdesktop.layout.GroupLayout") "PREFERRED_SIZE")) "add" self.maxBlueJTextField (. (require "org.jdesktop.layout.GroupLayout") "PREFERRED_SIZE") (. (require "org.jdesktop.layout.GroupLayout") "DEFAULT_SIZE") (. (require "org.jdesktop.layout.GroupLayout") "PREFERRED_SIZE")))) "add" 16 16 16) "add" self.okJButton) "addContainerGap" (. (require "org.jdesktop.layout.GroupLayout") "DEFAULT_SIZE") (. (require "java.lang.Short") "MAX_VALUE"))))
  (self:setDefaultCloseOperation WindowConstants.EXIT_ON_CLOSE)
  (: (self:getContentPane) "setLayout" (GridLayout.new 1 0))
  (self.jPanel1:setLayout (GridLayout.new 1 0))
  (: (self:getContentPane) "add" self.jPanel1)
  (self.fileJMenu:setText "File")
  (self.fileJMenu:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.fileJMenuActionPerformed self) java_outer_self) "fileJMenuActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.openImageJMenuItem:setText "Open")
  (self.openImageJMenuItem:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.openImageJMenuItemActionPerformed self) java_outer_self) "openImageJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.fileJMenu:add self.openImageJMenuItem)
  (self.mainJMenuBar:add self.fileJMenu)
  (self.processingJMenu:setText "Processing")
  (self.processingJMenu:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.processingJMenuActionPerformed self) java_outer_self) "processingJMenuActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.analyzeJMenuItem:setText "Image Analyze")
  (self.analyzeJMenuItem:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.analyzeJMenuItemActionPerformed self) java_outer_self) "analyzeJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.processingJMenu:add self.analyzeJMenuItem)
  (self.generateMirrorSpriteMenuItem:setText "Mirror Sprite Generator")
  (self.generateMirrorSpriteMenuItem:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.generateMirrorSpriteMenuItemActionPerformed self) java_outer_self) "generateMirrorSpriteMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.processingJMenu:add self.generateMirrorSpriteMenuItem)
  (self.generateRotationSpriteJMenuItem:setText "Rotation Sprite Generator")
  (self.generateRotationSpriteJMenuItem:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.generateRotationSpriteJMenuItemActionPerformed self) java_outer_self) "generateRotationSpriteJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.processingJMenu:add self.generateRotationSpriteJMenuItem)
  (self.generateSpriteSplitterMenuItem:setText "Sprite Splitter Generator")
  (self.generateSpriteSplitterMenuItem:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.generateSpriteSplitterMenuItemActionPerformed self) java_outer_self) "generateSpriteSplitterMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.processingJMenu:add self.generateSpriteSplitterMenuItem)
  (self.generateRotationMenuItem:setText "Rotate Image Generator")
  (self.generateRotationMenuItem:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.generateRotationMenuItemActionPerformed self) java_outer_self) "generateRotationMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.processingJMenu:add self.generateRotationMenuItem)
  (self.createStripImageJMenuItem:setText "Multi Image Unifier")
  (self.createStripImageJMenuItem:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.createStripImageJMenuItemActionPerformed self) java_outer_self) "createStripImageJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.processingJMenu:add self.createStripImageJMenuItem)
  (self.mirrorJMenuItem:setText "Mirror Image(s)")
  (self.mirrorJMenuItem:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.mirrorJMenuItemActionPerformed self) java_outer_self) "mirrorJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.processingJMenu:add self.mirrorJMenuItem)
  (self.scaleImagesJMenuItem:setText "Scale Image(s)")
  (self.scaleImagesJMenuItem:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.scaleImagesJMenuItemActionPerformed self) java_outer_self) "scaleImagesJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.processingJMenu:add self.scaleImagesJMenuItem)
  (self.canvasImagesJMenuItem:setText "Canvas Image(s)")
  (self.canvasImagesJMenuItem:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.canvasImagesJMenuItemActionPerformed self) java_outer_self) "canvasImagesJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.processingJMenu:add self.canvasImagesJMenuItem)
  (self.createIconImagesJMenuItem:setText "Create Icon Image(s)")
  (self.createIconImagesJMenuItem:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.createIconsJMenuItemActionPerformed self) java_outer_self) "createIconsJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.processingJMenu:add self.createIconImagesJMenuItem)
  (self.mainJMenuBar:add self.processingJMenu)
  (self:setJMenuBar self.mainJMenuBar)
  (self:pack)
  (values))
(java_overload ImageToolJFrame "initComponents" 0)
(fn ImageToolJFrame.createStripImageJMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (var imageUnifierJPanel (ImageUnifierJPanel.new self.imageProcessorInput))
      (self.jPanel1:removeAll)
      (self.jPanel1:add imageUnifierJPanel)
      (self.jPanel1:updateUI)
      (set ImageToolJFrame.imageProcessorInputCompositeInterface imageUnifierJPanel))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "createStripImageJMenuItemActionPerformed" e))))
(do
  (java_overload ImageToolJFrame "createStripImageJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ImageToolJFrame.okJButtonActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF "Starting" self "okJButtonActionPerformed")
      (var imageAnalysisResultsArray (: (ImageAnalysis.getInstance) "process" (self.imageProcessorInput:getBufferedImageArray) (self:getColorRangeInterface)))
      (self.jPanel1:removeAll)
      (self.jPanel1:add (ImageAnalysisResultsJPanel.new imageAnalysisResultsArray))
      (self.jPanel1:updateUI)
      (self.analysisActionJDialog:setVisible false)
      (set ImageToolJFrame.imageProcessorInputCompositeInterface nil))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "okJButtonActionPerformed" e))))
(do
  (java_overload ImageToolJFrame "okJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ImageToolJFrame.processingJMenuActionPerformed [self evt] nil)
(do
  (java_overload ImageToolJFrame "processingJMenuActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ImageToolJFrame.openImageJMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF "Starting" self "openImageJMenuItemActionPerformed")
      (self.fileJDialog:setVisible true)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "openImageJMenuItemActionPerformed" e))))
(do
  (java_overload ImageToolJFrame "openImageJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ImageToolJFrame.onFiles [self files]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Reading ") ((. (require "allbinary_java") "to_string") (or files.n (length files))))) ((. (require "allbinary_java") "to_string") " files.")) self "onFiles")
      (Arrays.sort files ((fn []
      (var o (or (and Comparator.new (Comparator.new)) (setmetatable {} {"__index" Comparator})))
      (fn o.compare [self file1 file2]
        (var fileNameIndexValue1 (self:extractIndexNumberIfAnyFromFileName (file1:getName)))
        (var fileNameIndexValue2 (self:extractIndexNumberIfAnyFromFileName (file2:getName)))
        (- fileNameIndexValue1 fileNameIndexValue2))
      (java_overload o "compare" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "File"))) (or (= java_a2 nil) (java_is java_a2 "File")))))
      (fn o.extractIndexNumberIfAnyFromFileName [self name]
        (var i 0)
        (var (try_ok try_error try_value) (pcall (fn []
      (var start (+ (name:lastIndexOf "_") 1))
      (var end_ (name:lastIndexOf "."))
      (var number (string.sub name (+ start 1) end_))
      (set i (math.tointeger (tonumber number))))))
        (if (not try_ok)
          (do
            (var e try_error)
            (if (not= (type e) "table")
              (do
                (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
            (set i 0)))
        i)
      (java_overload o "extractIndexNumberIfAnyFromFileName" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))))
      o)))
      (var bufferedImageArray (java_new_array nil (or files.n (length files))))
      (for [index 0 (- (or files.n (length files)) 1)]
        (tset bufferedImageArray (+ index 1) (ImageIO.read (. files (+ index 1))))
        (if (rawequal (. bufferedImageArray (+ index 1)) nil)
          (do
            (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "Unable to read file: ") ((. (require "allbinary_java") "to_string") (: (. files (+ index 1)) "getPath")))) 0))))
      (set self.imageProcessorInput (ImageProcessorInput.new files bufferedImageArray))
      (self.fileJDialog:setVisible false)
      (if (not (rawequal ImageToolJFrame.imageProcessorInputCompositeInterface nil))
        (do
          (ImageToolJFrame.imageProcessorInputCompositeInterface:setImageProcessorInput self.imageProcessorInput))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "onFiles" e))))
(do
  (java_overload ImageToolJFrame "onFiles" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))))))
(fn ImageToolJFrame.fileJMenuActionPerformed [self evt] nil)
(do
  (java_overload ImageToolJFrame "fileJMenuActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ImageToolJFrame.analyzeJMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF "Starting" self "analyzeJMenuItemActionPerformed")
      (self.analysisActionJDialog:setVisible true)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "analyzeJMenuItemActionPerformed" e))))
(do
  (java_overload ImageToolJFrame "analyzeJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ImageToolJFrame.generateRotationSpriteJMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF "Starting" self "generateRotationSpriteJMenuItemActionPerformed")
      (var spriteImageJPanel (RotationSpriteImageJPanel.new self.imageProcessorInput))
      (self.jPanel1:removeAll)
      (self.jPanel1:add spriteImageJPanel)
      (self.jPanel1:updateUI)
      (set ImageToolJFrame.imageProcessorInputCompositeInterface spriteImageJPanel))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "generateRotationSpriteJMenuItemActionPerformed" e))))
(do
  (java_overload ImageToolJFrame "generateRotationSpriteJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ImageToolJFrame.generateSpriteSplitterMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF "Starting" self "generateRotationSpriteJMenuItemActionPerformed")
      (var imageJPanel (SpriteSplitterImageJPanel.new self.imageProcessorInput))
      (self.jPanel1:removeAll)
      (self.jPanel1:add imageJPanel)
      (self.jPanel1:updateUI)
      (set ImageToolJFrame.imageProcessorInputCompositeInterface imageJPanel))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "generateRotationMenuItemActionPerformed" e))))
(do
  (java_overload ImageToolJFrame "generateSpriteSplitterMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ImageToolJFrame.generateRotationMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF "Starting" self "generateRotationSpriteJMenuItemActionPerformed")
      (var rotationImageJPanel (RotationImageJPanel.new self.imageProcessorInput))
      (self.jPanel1:removeAll)
      (self.jPanel1:add rotationImageJPanel)
      (self.jPanel1:updateUI)
      (set ImageToolJFrame.imageProcessorInputCompositeInterface rotationImageJPanel))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "generateRotationMenuItemActionPerformed" e))))
(do
  (java_overload ImageToolJFrame "generateRotationMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ImageToolJFrame.scaleImagesJMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self "scaleImagesJMenuItemActionPerformed")
      (var resizeImageJPanel (ResizeImageJPanel.new self.imageProcessorInput))
      (self.jPanel1:removeAll)
      (self.jPanel1:add resizeImageJPanel)
      (self.jPanel1:updateUI)
      (set ImageToolJFrame.imageProcessorInputCompositeInterface resizeImageJPanel))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "scaleImagesJMenuItemActionPerformed" e))))
(do
  (java_overload ImageToolJFrame "scaleImagesJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ImageToolJFrame.createIconsJMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self "createIconsJMenuItemActionPerformed")
      (var createIconImagesJPanel (CreateIconImagesJPanel.new self.imageProcessorInput))
      (self.jPanel1:removeAll)
      (self.jPanel1:add createIconImagesJPanel)
      (self.jPanel1:updateUI)
      (set ImageToolJFrame.imageProcessorInputCompositeInterface createIconImagesJPanel))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "scaleImagesJMenuItemActionPerformed" e))))
(do
  (java_overload ImageToolJFrame "createIconsJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ImageToolJFrame.canvasImagesJMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self "canvasImagesJMenuItemActionPerformed")
      (var resizeImageJPanel (CanvasImageJPanel.new self.imageProcessorInput))
      (self.jPanel1:removeAll)
      (self.jPanel1:add resizeImageJPanel)
      (self.jPanel1:updateUI)
      (set ImageToolJFrame.imageProcessorInputCompositeInterface resizeImageJPanel))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "scaleImagesJMenuItemActionPerformed" e))))
(do
  (java_overload ImageToolJFrame "canvasImagesJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ImageToolJFrame.generateMirrorSpriteMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF "Starting" self "generateMirrorSpriteJMenuItemActionPerformed")
      (var spriteImageJPanel (MirrorSpriteImageJPanel.new self.imageProcessorInput))
      (self.jPanel1:removeAll)
      (self.jPanel1:add spriteImageJPanel)
      (self.jPanel1:updateUI)
      (set ImageToolJFrame.imageProcessorInputCompositeInterface spriteImageJPanel))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "generateMirrorSpriteJMenuItemActionPerformed" e))))
(do
  (java_overload ImageToolJFrame "generateMirrorSpriteMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ImageToolJFrame.mirrorJMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF "Starting" self "generateMirrorJMenuItemActionPerformed")
      (var mirrorImageJPanel (MirrorImageJPanel.new self.imageProcessorInput))
      (self.jPanel1:removeAll)
      (self.jPanel1:add mirrorImageJPanel)
      (self.jPanel1:updateUI)
      (set ImageToolJFrame.imageProcessorInputCompositeInterface mirrorImageJPanel))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "generateMirrorJMenuItemActionPerformed" e))))
(do
  (java_overload ImageToolJFrame "mirrorJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ImageToolJFrame.getColorRangeInterface [self]
  (var colorRangeInterface (ColorRange.new))
  (colorRangeInterface:setMinRed ((. (require "allbinary_java") "number_value") (: (self:getMinRedJTextField) "getText") "intValue"))
  (colorRangeInterface:setMaxRed ((. (require "allbinary_java") "number_value") (: (self:getMaxRedJTextField) "getText") "intValue"))
  (colorRangeInterface:setMinGreen ((. (require "allbinary_java") "number_value") (: (self:getMinGreenJTextField) "getText") "intValue"))
  (colorRangeInterface:setMaxGreen ((. (require "allbinary_java") "number_value") (: (self:getMaxGreenJTextField) "getText") "intValue"))
  (colorRangeInterface:setMinBlue ((. (require "allbinary_java") "number_value") (: (self:getMinBlueJTextField) "getText") "intValue"))
  (colorRangeInterface:setMaxBlue ((. (require "allbinary_java") "number_value") (: (self:getMaxBlueJTextField) "getText") "intValue"))
  colorRangeInterface)
(java_overload ImageToolJFrame "getColorRangeInterface" 0)
(fn ImageToolJFrame.getMaxBlueJTextField [self]
  self.maxBlueJTextField)
(java_overload ImageToolJFrame "getMaxBlueJTextField" 0)
(fn ImageToolJFrame.setMaxBlueJTextField [self maxBlueJTextField]
  (set self.maxBlueJTextField self.maxBlueJTextField))
(do
  (java_overload ImageToolJFrame "setMaxBlueJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField"))))))
(fn ImageToolJFrame.getMaxGreenJTextField [self]
  self.maxGreenJTextField)
(java_overload ImageToolJFrame "getMaxGreenJTextField" 0)
(fn ImageToolJFrame.setMaxGreenJTextField [self maxGreenJTextField]
  (set self.maxGreenJTextField self.maxGreenJTextField))
(do
  (java_overload ImageToolJFrame "setMaxGreenJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField"))))))
(fn ImageToolJFrame.getMaxRedJTextField [self]
  self.maxRedJTextField)
(java_overload ImageToolJFrame "getMaxRedJTextField" 0)
(fn ImageToolJFrame.setMaxRedJTextField [self maxRedJTextField]
  (set self.maxRedJTextField self.maxRedJTextField))
(do
  (java_overload ImageToolJFrame "setMaxRedJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField"))))))
(fn ImageToolJFrame.getMinBlueJTextField [self]
  self.minBlueJTextField)
(java_overload ImageToolJFrame "getMinBlueJTextField" 0)
(fn ImageToolJFrame.setMinBlueJTextField [self minBlueJTextField]
  (set self.minBlueJTextField self.minBlueJTextField))
(do
  (java_overload ImageToolJFrame "setMinBlueJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField"))))))
(fn ImageToolJFrame.getMinGreenJTextField [self]
  self.minGreenJTextField)
(java_overload ImageToolJFrame "getMinGreenJTextField" 0)
(fn ImageToolJFrame.setMinGreenJTextField [self minGreenJTextField]
  (set self.minGreenJTextField self.minGreenJTextField))
(do
  (java_overload ImageToolJFrame "setMinGreenJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField"))))))
(fn ImageToolJFrame.getMinRedJTextField [self]
  self.minRedJTextField)
(java_overload ImageToolJFrame "getMinRedJTextField" 0)
(fn ImageToolJFrame.setMinRedJTextField [self minRedJTextField]
  (set self.minRedJTextField self.minRedJTextField))
(do
  (java_overload ImageToolJFrame "setMinRedJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField"))))))
(set ImageToolJFrame.imageProcessorInputCompositeInterface nil)
ImageToolJFrame

