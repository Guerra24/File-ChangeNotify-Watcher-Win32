package File::ChangeNotify::Watcher::Win32;

use strict;
use warnings;
use utf8;
use namespace::autoclean;

our $VERSION = 0.02;

use Win32::FileSystemHelper;

use Moo;

with 'File::ChangeNotify::Watcher';

sub sees_all_events {0}

sub BUILD {
    my $self = shift;

    Win32::FileSystemHelper::initialize( $self->directories->[0], $self->filter );

    return;
}

sub wait_for_events {
    my $self = shift;

    my @events;

    while ( my $event = Win32::FileSystemHelper::event_blocking() ) {
        my @data = split( /\|/, $event );
        push @events, $self->event_class->new(
            path => $data[0],
            type => $data[1],
        );
    }

    return @events;
}

sub new_events {
    my $self = shift;

    my @events;

    while ( my $event = Win32::FileSystemHelper::event() ) {
        my @data = split( /\|/, $event );
        push @events, $self->event_class->new(
            path => $data[0],
            type => $data[1],
        );
    }

    return @events;
}

sub dispose {
    my $self = shift;

    Win32::FileSystemHelper::cleanup();
}

1;