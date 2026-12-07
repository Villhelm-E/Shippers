@echo off
setlocal enabledelayedexpansion
 
echo [32mStarting PO labeling process...[0m
echo.

REM Check if ImageMagick is installed
where magick >nul 2>nul
if %errorlevel% neq 0 (
    echo [31mERROR: ImageMagick is not installed or not in PATH[0m
    echo Please download and install ImageMagick from: https://imagemagick.org/script/download.php#windows
    echo Make sure to check "Add application directory to your system path" during installation
    pause
    exit /b 1
)
 
REM Set the source folder path
set "source_folder=%cd%"

REM Retreive today's date
set "_yyyy=%date:~10,4%"
set "_mm=%date:~4,2%"
set "_dd=%date:~7,2%"

REM Pad digits with leading zeros
Set _mm=%_mm:~-2%
Set _dd=%_dd:~-2%

REM Display the date/time:
Set _isodate=%_yyyy%%_mm%%_dd%
 
REM Counter for processed files
set count=0

REM Process each image file
for %%f in ("%source_folder%\*.jpg" "%source_folder%\*.jpeg" "%source_folder%\*.png" "%source_folder%\*.bmp" "%source_folder%\*.tiff" "%source_folder%\*.gif" "%source_folder%\*.heic" "%source_folder%\*.HEIC" "%source_folder%\*.pdf" "%source_folder%\*.PDF") do (

    REM store modified date to variable moddate
    set "d=%%~tf"
    set month=!d:~0,2%!
    set day=!d:~3,2%!
    set year=!d:~6,4%!
    set moddate=!year!!month!!day!

    REM Only run code on files modified before today
    if %_isodate% gtr !moddate! (
        REM increment by 1 for each file processed
        set /a count+=1
	
        echo [32mProcessing: %%~nxf[0m
	
		REM Get just the filename without path
		set "filename=%%~nf"

		REM Get just the extension
		set "ext=%%~xf"

		REM run this code if file is a PDF
		if /I %%~xf EQU .pdf (
	    	REM Convert PDF to JPG
    	    echo [34mConverting %%~nxf to !filename!.jpg[0m
	    	magick -density 300 "%%f" -alpha remove "%source_folder%\!filename!.jpg"

			if ERRORLEVEL 1 (
				REM If PDF file is corrupted, skip it and prompt an error message
				echo [31mWARNING: Skipping %%~nxf because of an error with the file[0m
				echo.

				REM Don't count this file because we're skipping it
				set /a count-=1

			) else (
				REM multi-page PDFs will generate files suffixed by -0, -1, etc.
				if exist "%source_folder%\!filename!-0.jpg" (
				
					REM Code to handle multi-page PDFs is hardcoded until I can figure out how to automate it. No shipper has had more than 10 pages so far

					REM Annotate and delete page 0
					magick "%source_folder%\!filename!-0.jpg" -gravity south -background white -splice 0x100 -fill black -pointsize 100 -annotate +0+0 "!filename!" "%source_folder%\To Print\!filename!-0.jpg"
				
					echo Labelling and moving !filename!.jpg to [32mTo Print[0m folder
					echo.
					del "!filename!-0.jpg"
				
					REM Annotate and delete page 1
					magick "%source_folder%\!filename!-1.jpg" -gravity south -background white -splice 0x100 -fill black -pointsize 100 -annotate +0+0 "!filename!" "%source_folder%\To Print\!filename!-1.jpg"
			
					del "!filename!-1.jpg"

					REM Annotate and delete page 2
					if exist "%source_folder%\!filename!-2.jpg" (
						magick "%source_folder%\!filename!-2.jpg" -gravity south -background white -splice 0x100 -fill black -pointsize 100 -annotate +0+0 "!filename!" "%source_folder%\To Print\!filename!-2.jpg"
			
						del "!filename!-2.jpg"
					)

					REM Annotate and delete page 3
					if exist "%source_folder%\!filename!-3.jpg" (
						magick "%source_folder%\!filename!-3.jpg" -gravity south -background white -splice 0x100 -fill black -pointsize 100 -annotate +0+0 "!filename!" "%source_folder%\To Print\!filename!-3.jpg"
			
						del "!filename!-3.jpg"
					)

					REM Annotate and delete page 4
					if exist "%source_folder%\!filename!-4.jpg" (
						magick "%source_folder%\!filename!-4.jpg" -gravity south -background white -splice 0x100 -fill black -pointsize 100 -annotate +0+0 "!filename!" "%source_folder%\To Print\!filename!-4.jpg"
			
						del "!filename!-4.jpg"
					)

					REM Annotate and delete page 5
					if exist "%source_folder%\!filename!-5.jpg" (
						magick "%source_folder%\!filename!-5.jpg" -gravity south -background white -splice 0x100 -fill black -pointsize 100 -annotate +0+0 "!filename!" "%source_folder%\To Print\!filename!-5.jpg"
			
						del "!filename!-5.jpg"
					)

					REM Annotate and delete page 6
					if exist "%source_folder%\!filename!-6.jpg" (
						magick "%source_folder%\!filename!-6.jpg" -gravity south -background white -splice 0x100 -fill black -pointsize 100 -annotate +0+0 "!filename!" "%source_folder%\To Print\!filename!-6.jpg"
			
						del "!filename!-6.jpg"
					)

					REM Annotate and delete page 7
					if exist "%source_folder%\!filename!-7.jpg" (
						magick "%source_folder%\!filename!-7.jpg" -gravity south -background white -splice 0x100 -fill black -pointsize 100 -annotate +0+0 "!filename!" "%source_folder%\To Print\!filename!-7.jpg"
			
						del "!filename!-7.jpg"
					)

					REM Annotate and delete page 8
					if exist "%source_folder%\!filename!-8.jpg" (
						magick "%source_folder%\!filename!-8.jpg" -gravity south -background white -splice 0x100 -fill black -pointsize 100 -annotate +0+0 "!filename!" "%source_folder%\To Print\!filename!-8.jpg"
			
						del "!filename!-8.jpg"
					)

					REM Annotate and delete page 9
					if exist "%source_folder%\!filename!-9.jpg" (
						magick "%source_folder%\!filename!-9.jpg" -gravity south -background white -splice 0x100 -fill black -pointsize 100 -annotate +0+0 "!filename!" "%source_folder%\To Print\!filename!-9.jpg"
			
						del "!filename!-9.jpg"
					)

				) else (
					echo Labelling and moving !filename!.jpg to [32mTo Print[0m folder
					echo.
					magick "%source_folder%\!filename!.jpg" -gravity south -background white -splice 0x100 -fill black -pointsize 100 -annotate +0+0 "!filename!" "%source_folder%\To Print\!filename!.jpg"
					
					del "%source_folder%\!filename!.jpg"
			
				)
				del "%source_folder%\!filename!.pdf"
			)
	    
		) else (
			REM run this code if file is an HEIC
			if /I %%~xf EQU .heic (
				REM Convert HEIC to JPG
				echo [34mConverting %%~nxf to !filename!.jpg[0m
				magick "%%f" "%source_folder%\!filename!.jpg"
				echo Labelling and moving !filename!!ext! to [32mTo Print[0m folder
				echo.
				magick "!filename!.jpg" -gravity south -background white -splice 0x100 -fill black -pointsize 100 -annotate +0+0 "!filename!" "%source_folder%\To Print\!filename!.jpg"
				del "%%f"
				del "%source_folder%\!filename!.jpg"
			) else (
				REM this code runs for any image file that is not an HEIC
				REM Run the magick script to label the image and move it to the "To Print" folder
				echo Labelling and moving !filename!!ext! to [32mTo Print[0m folder
				echo.
				magick "!filename!%%~xf" -gravity south -background white -splice 0x100 -fill black -pointsize 100 -annotate +0+0 "!filename!" "%source_folder%\To Print\!filename!!ext!"
				REM delete original image
				del "%source_folder%\!filename!!ext!"
			)
		)
    )
)

if %count% equ 0 (
    echo [31mNo image files found in the Shippers folder[0m
    echo Supported formats: JPG, JPEG, PNG, BMP, TIFF, GIF, HEIC, PDF
) else (
    echo Successfully processed [32m%count%[0m shippers
)

echo.
echo [33mProcess complete![0m
pause

exit

:s_error
echo [31mWMIC not available[0m
pause