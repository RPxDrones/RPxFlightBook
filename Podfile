platform :ios, '9.0'

inhibit_all_warnings!
use_frameworks!

target 'RPxTracker' do
  pod 'Masonry'
  pod 'CocoaLumberjack/Swift'
  pod 'BlocksKit', :git => "https://github.com/anton-matosov/BlocksKit.git", :branch => 'next'
# pod 'BlocksKit', :path => "/Users/amatosov.ctr/Develop/BlocksKit"
  pod 'MagicalRecord/CocoaLumberjack', :git => "https://github.com/magicalpanda/MagicalRecord.git"
  pod 'ReactiveCocoa', "~> 4.0.0-alpha-3"
  pod 'Rex', "~> 0.9-alpha-3" # RAC 4 alpha 1
  pod 'TLIndexPathTools'
  pod 'RDHCollectionViewGridLayout'

  pod 'FBDigitalFont', '~> 0.0.4' # for digital stopwatch
  pod 'HTPressableButton'
  pod 'LinqToObjectiveC'
  pod 'Typhoon'
  # pod 'PixateFreestyle', :path => "/Users/amatosov.ctr/Develop/pixate-freestyle-ios"
  pod 'PixateFreestyle', :git => "https://github.com/anton-matosov/pixate-freestyle-ios.git", :branch => 'master'
  
  pod 'SDWebImage'
  # https://github.com/tranngoclinh88/CKNetworkImageComponent-SDWebImage

  # Facebook kits
  pod 'pop'
  pod 'Tweaks'
  pod 'KVOController'
  pod 'AsyncDisplayKit'

  # Screen recording
  pod 'Lookback', :configurations => ['Debug']
  pod 'LookbackSafe', :configurations => ['Release']

  # Presentation
  pod 'COSTouchVisualizer'
end


target 'RPxTrackerTests' do
    pod 'OCMock'
    pod 'Expecta'
end

target 'RPxTrackerUITests' do
    pod 'OCMock'
    pod 'Expecta'
end
