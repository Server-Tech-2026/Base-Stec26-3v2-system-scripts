#!/bin/bash

NUMTIPS=10
CURTIP=`cat .curtip`
TIPDIR=./tips

TIPFILE=$TIPDIR/$CURTIP.txt

echo "================================================"
echo " TIP OF TODAY ($TIPFILE) "
echo "------------------------------------------------"
cat $TIPFILE
echo "================================================"

NEXT=`expr $CURTIP % $NUMTIPS`
NEXT=`expr $NEXT + 1`

echo $NEXT > .curtip

