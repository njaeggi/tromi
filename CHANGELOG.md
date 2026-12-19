# Changelog

## [0.4.0] - 2026-12-19

### Features
- Introduce transactions overview page
- Tables now support pagination, currently only active on transaction table
- Transaction table is now orderable by date, quantity and total cost
- Material table is now sortable by name, quantity and unit cost
- Material table can be filtered by type
- Introduce dashboard graphs
- Bill of materials can be excluded from the care label
- Version number is displayed in the navigation
- Material quantity is entered with a keypad on the deduct page

### Fixed/Improved
- Uploaded files are persisted in a Docker volume
- Content security policy is enforced

## [0.3.0] - 2026-11-06

### Features
- Care labels can be exported as PDF from the product page, front and back sections can be rotated and a custom size can be selected.
- Legal information of the brand can be configured in settings and printed on care labels
- Bill of materials can have a care label specific name
- Materials can be marked as animal origin, they are marked on care labels with the non-textile parts of animal origin notice ([Regulation (EU) No 1007/2011](https://eur-lex.europa.eu/eli/reg/2011/1007/oj))
- New product show page with its list of materials
- New material show page with specification and sourcing attributes
- Unit cost is displayed as per-quantity
- Destroying a collection destroys all products within it

### Fixed/Improved
- Flash messages ease in from the side
- Products require manufacturing_country
- Ribbon widths are measured in mm instead of cm
- Image uploads are limited to PNG and JPG

## [0.2.0] - 2026-10-25

### Features
- Products now belong to a collection and are managed from the collection page
- Product SKU generation based on a custom pattern defined in settings
- Products now feature more attributes (Care attributes, Manufacturing country, Line)
- Bill of materials can be reordered via drag & drop, the first material is the main material
- Materials now feature more attributes for sourcing information
- Materials get a new type button
- Material units now get shown in forms and lists
- Brand logo upload with a new image field
- Image field now supports drag & drop
- Forms are now split into labelled groups
- Removed thread material type

### Fixed

- Fixed nav bar to only reload turbo frame instead of full page
- Fixed active menu link styling
- Session expiry reloads the full page so the login form renders outside the app navigation

## [0.1.0] - 2026-10-13

First release.
