
ios_version = '9.0'

inhibit_all_warnings!
use_frameworks!

def toolkit_common
  pod 'Masonry'
  pod 'CocoaLumberjack/Swift'
  pod 'BlocksKit', :git => "https://github.com/anton-matosov/BlocksKit.git", :branch => 'next'

  pod 'ReactiveCocoa', "4.2.1"
  pod 'Rex'

  pod 'StylingKit', :path => "./LibPods/StylingKit"
  pod 'StylingKitThemes', :path => "./LibPods/StylingKitThemes"
end

target 'RPxFlightBook' do
  toolkit_common

  pod 'UITextView+Placeholder'

  pod 'TLIndexPathTools'
  pod 'RDHCollectionViewGridLayout'

  pod 'FBDigitalFont', '~> 0.0.4' # for digital stopwatch
  pod 'MagicalRecord', :git => "https://github.com/anton-matosov/MagicalRecord.git", :branch => 'shorthand-private-swift'

  pod 'SDWebImage'
  # https://github.com/tranngoclinh88/CKNetworkImageComponent-SDWebImage

  # Facebook kits
  pod 'pop'
  pod 'Tweaks'

  # Screen recording
  pod 'Lookback', :configurations => ['Debug']
  pod 'LookbackSafe', :configurations => ['Release']

  # Presentation
  pod 'COSTouchVisualizer'

  # Google frameworks
  pod 'Firebase'
  pod 'Google-Mobile-Ads-SDK', '~> 7.0'

  pod 'Fabric'
  pod 'Crashlytics'
  pod 'mopub-ios-sdk'

  pod 'VTAcknowledgementsViewController'

  pod 'TPKeyboardAvoiding'

  pod 'ImagePicker'
  pod "ImagePickerSheetController"
end

target 'UIToolKit' do
  platform :ios, ios_version
  toolkit_common
end

target 'UtilsKit' do
  platform :ios, ios_version
end

def common_test
  pod 'OCMock'
  pod 'Expecta'
end

target 'UIToolKitTests' do
  platform :ios, ios_version
  toolkit_common
  common_test
end

target 'UtilsKitTests' do
  platform :ios, ios_version
  common_test
end

target 'RPxFlightBookTests' do
  platform :ios, ios_version
  common_test
end

target 'RPxFlightBookUITests' do
  platform :ios, ios_version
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
