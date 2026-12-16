Pod::Spec.new do |s|
  s.name             = 'archive_extract'
  s.version          = '0.1.0'
  s.summary          = 'Native 7z extraction using system libarchive.'
  s.homepage         = 'https://github.com/moonfin'
  s.license          = { :type => 'MIT' }
  s.author           = 'Moonfin'
  s.source           = { :path => '.' }
  s.source_files     = 'Classes/**/*.swift'
  s.dependency 'Flutter'
  s.dependency 'LzmaSDK-ObjC'
  # Required-reason APIs of the LzmaSDK this plugin links (review 2026-11-07).
  s.resource_bundles  = { 'archive_extract_privacy' => ['PrivacyInfo.xcprivacy'] }
  s.platform         = :ios, '12.0'
  s.swift_version    = '5.0'
  s.pod_target_xcconfig = {
    'DEFINES_MODULE' => 'YES'
  }
end
