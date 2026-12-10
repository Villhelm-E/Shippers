# Shippers Labeler
The accounting department at my employer, Ontario Refrigeration, asked if it was possible to label every receipt with the corresponding Purchase Order number. Not all receipts submitted by our employees display the PO number and the accounting department needs it to match with invoices. 

## Dependecies
The batch file requires ImageMagick, which has its own set of dependecies. ImageMagick handles the labeling and converting PDFs to JPGs.

## The Workflow
Dispatchers submit their shippers into a shared OneDrive folder with the PO in the file name. The receptionist then runs the batch file every day to process the shippers from days prior. The receptionist prints them from the output folder and then archives them.