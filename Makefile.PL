use ExtUtils::MakeMaker;

WriteMakefile(
  NAME => 'File::ChangeNotify::Watcher::Win32',
  VERSION_FROM => 'lib/File/ChangeNotify/Watcher/Win32.pm',
  PREREQ_PM => {
    'Win32::FileSystemHelper' => '0.02',
    'File::ChangeNotify::Watcher' => '0.31',
  },
  AUTHOR => 'Guerra24',
);