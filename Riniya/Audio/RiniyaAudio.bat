@echo off

@echo Installing audio...


cd override
oggdec QI#ZAK*.ogg
del QI#ZAK*.ogg
del oggdec.exe


@echo Finished installing audio.
