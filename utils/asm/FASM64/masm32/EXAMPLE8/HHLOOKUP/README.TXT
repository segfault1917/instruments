Ok, this is my little HtmlHelp + custom interface test
thingy. I decided that it was small and simple and
informative enough to let hutch include it in the new
masm32 version :).

There's no prebuilt exe, as you will have to change a
build-time constant to point to your .chm or .col file.
Yes, laziness, but this is a test toy, not a fully-fledged
application. If you have the platformsdk, you will want
"platsdk.col" from you %platsdk%\help folder. If you have
MDSN, you will want a file named something like MSDNVS6A.COL,
located... well... somewhere :).

When you start the app, you'll notice the interface is
somewhat unusual. There's a blue "drag rectangle" which
you use to drag the application around, and there's a
gray editbox. To lookup a keyword in your htmlhelp file,
enter a keyword (like CreateFile), and hit enter. If all
goes well and you haven't messed up, the chm file should
pop up with the correct page.

Improvements? Remove app from task bar and create a tray
icon instead. Make a right-click popup menu on the drag
rectangle with a couple of options. "exit" and "full text
search" comes to mind.

Have fun.
