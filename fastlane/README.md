fastlane documentation
================
# Installation
```
sudo gem install fastlane
```
# Available Actions
## iOS
### ios tests
```
fastlane ios tests
```
Runs all the tests
### ios beta
```
fastlane ios beta
```
Submit a new Beta Build to Apple TestFlight

This will also make sure the profile is up to date
### ios deploy
```
fastlane ios deploy
```
Deploy a new version to the App Store
### ios develop
```
fastlane ios develop
```
Lane for develop branch builds
### ios master
```
fastlane ios master
```
Lane for master branch builds
### ios release
```
fastlane ios release
```
Lane for release branch builds
### ios download_metadata
```
fastlane ios download_metadata
```
Downloads existing metadata and stores it locally. This overwrites the local files.

----

This README.md is auto-generated and will be re-generated every time to run [fastlane](https://fastlane.tools).  
More information about fastlane can be found on [https://fastlane.tools](https://fastlane.tools).  
The documentation of fastlane can be found on [GitHub](https://github.com/fastlane/fastlane).