Pod::Spec.new do |s|
  s.name             = 'little_lines_print'
  s.version          = '0.1.0'
  s.summary          = 'Native iOS print dialog for a local file path.'
  s.description      = <<-DESC
Presents UIPrintInteractionController for a local file, letting iOS render the
preview natively instead of round-tripping bytes back through Dart.
                       DESC
  s.homepage         = 'https://github.com/littlefortstudios/little_lines_print'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Little Fort Studios' => 'hello@littlefortstudios.com' }
  s.source           = { :path => '.' }
  s.source_files     = 'Classes/**/*'
  s.dependency 'Flutter'
  s.platform         = :ios, '12.0'
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES' }
  s.swift_version    = '5.0'
end
