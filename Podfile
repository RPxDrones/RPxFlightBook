inhibit_all_warnings!
use_frameworks!

def ios_platform_config
  platform :ios, '11.0'
end

def toolkit_common
  pod 'SnapKit', "~> 3.0"
  pod 'CocoaLumberjack/Swift'
  # pod 'BlocksKit', :git => "https://github.com/anton-matosov/BlocksKit.git", :branch => 'next'

  pod 'ReactiveCocoa', "~> 6.0"
  pod 'ReactiveSwift', "~> 2.0"
  pod 'SwiftyTimer', "~> 2.0"

  pod 'StylingKit/Main', :path => "./LibPods/StylingKit"
  pod 'StylingKitThemes', :path => "./LibPods/StylingKitThemes"
end

target 'RPxFlightBook' do
  ios_platform_config

  toolkit_common

  pod 'UITextView+Placeholder'

  pod 'TLIndexPathTools'
  pod 'RDHCollectionViewGridLayout'

  pod 'FBDigitalFont', '~> 0.0.4' # for digital stopwatch

  pod 'SDWebImage'
  # https://github.com/tranngoclinh88/CKNetworkImageComponent-SDWebImage

  # Facebook kits
  pod 'pop'
  pod 'Tweaks'

  # Presentation
  pod 'COSTouchVisualizer'

  # Google frameworks
  pod 'Firebase'
  pod 'Google-Mobile-Ads-SDK', '~> 7.0'

  pod 'Fabric'
  pod 'Crashlytics'
  # pod 'mopub-ios-sdk'

  pod 'VTAcknowledgementsViewController'

  pod 'TPKeyboardAvoiding'

  pod 'ImagePicker'
  pod "ImagePickerSheetController", :git => "git@github.com:lbrndnr/ImagePickerSheetController.git", :branch => "swift3"
end

target 'UIToolKit' do
  ios_platform_config
  
  toolkit_common
end

target 'UtilsKit' do
  ios_platform_config
end

def common_test
  pod 'OCMock'
  pod 'Expecta'
end

target 'UIToolKitTests' do
  ios_platform_config
  toolkit_common
  common_test
end

target 'UtilsKitTests' do
  ios_platform_config
  common_test
end

target 'RPxFlightBookTests' do
  ios_platform_config
  common_test
end

target 'RPxFlightBookUITests' do
  ios_platform_config
  common_test
end

post_install do |installer|
  plist_buddy = "/usr/libexec/PlistBuddy"
  installer.pods_project.targets.each do |target|
    plist = "Pods/Target Support Files/#{target}/Info.plist"
    original_version = `#{plist_buddy} -c "Print CFBundleShortVersionString" "#{plist}"`.strip
    changed_version = original_version[/(\d+\.){1,2}(\d+)?/]
    unless original_version == changed_version
      puts "Fix version of Pod \"#{target}\": #{original_version} => #{changed_version}"
      `#{plist_buddy} -c "Set CFBundleShortVersionString #{changed_version}" "#{plist}"`
    end
  end

  require 'fileutils'
  FileUtils.cp_r("Pods/Target Support Files/Pods-RPxFlightBook/Pods-RPxFlightBook-acknowledgements.plist", 'RPxFlightBook/App/Settings.bundle/Pods-Acknowledgements.plist', :remove_destination => true)
end
