#!/bin/sh
 # AnyKernel3 by osm0sis
 ## Boot image replacement
 blockdev --setrw /dev/block/mapper/system 2>/dev/null || true
 blockdev --setrw /dev/block/mapper/vendor 2>/dev/null || true
 ui_print "- Preparing flash environment"
 . $TMPDIR/anykernel/tools/boot.sh
 ui_print "- Extracting new kernel"
 cp -f $TMPDIR/Image $TMPDIR/boot/Image
 ui_print "- Writing boot image"
 write_boot
 ui_print "- Flash completed!"
 exit 0