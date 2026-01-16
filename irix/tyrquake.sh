#!/bin/sh

BASEDIR=/usr/games/tyrquake
export BASEDIR
cd $BASEDIR
exec $BASEDIR/tyr-glquake "$@"
