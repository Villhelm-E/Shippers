# Shippers Labeler
The accounting department at my employer, Ontario Refrigeration, asked if it was possible to label every receipt with the corresponding Purchase Order number. 

## The Batch File
ImageMagick is a dependency, which has its own set of dependencies. The batch file uses ImageMagick to convert PDFs in a folder to JPGs and label the PO at the bottom (which it pulls from the file name). Finally, it deletes the original file. The labeled files can then be printed and archived.

## Features
The batch file skips any files uploaded on the same day the file is run so that it outputs complete days of receipts.
The command line display has color coded progress prompts and error messages.