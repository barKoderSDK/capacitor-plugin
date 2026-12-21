import { Plugin } from '@capacitor/core';
export interface BarkoderPlugin extends Plugin {
    initialize(options: {
        width: number;
        height: number;
        x: number;
        y: number;
    }): Promise<any>;
    registerWithLicenseKey(options: {
        licenseKey: string;
    }): Promise<any>;
    /**
     * Sets the zoom factor for the device's camera, adjusting the level of zoom during barcode scanning
     */
    setZoomFactor(options: {
        value: number;
    }): Promise<any>;
    /**
     * Enables or disables the device's flash (torch) for illumination during barcode scanning
     */
    setFlashEnabled(options: {
        enabled: boolean;
    }): Promise<any>;
    startCamera(): Promise<any>;
    /**
     * Initiates the barcode scanning process, allowing the application to detect and decode barcodes from the device's camera feed
     */
    startScanning(): Promise<any>;
    /**
     * Halts the barcode scanning process, stopping the camera from capturing and processing barcode information
     */
    stopScanning(): Promise<any>;
    /**
     * Temporarily suspends the barcode scanning process, pausing the camera feed without completely stopping the scanning session
     */
    pauseScanning(): Promise<any>;
    /**
     * Freezes the current AR scanning session by capturing a still image from the camera feed.
     * Use only when AR mode is enabled to temporarily freeze the view while keeping overlays visible.
     */
    freezeScanning(): Promise<any>;
    /**
     * Unfreezes the AR scanning session by removing the still image and reactivating the camera and overlays.
     * Use only when AR mode is enabled to restore the live AR view and continue scanning.
     */
    unfreezeScanning(): Promise<any>;
    /**
     * Captures the latest camera frame
     */
    captureImage(): Promise<any>;
    /**
     * Scan barcodes from base64 string image
     */
    scanImage(options: {
        base64: string;
    }): Promise<any>;
    /**
     * Sets the color of the lines used to indicate the location of detected barcodes on the camera feed
     */
    setLocationLineColor(options: {
        value: string;
    }): Promise<any>;
    /**
     * Sets the width of the lines indicating the location of detected barcodes on the camera feed
     */
    setLocationLineWidth(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the color of the lines outlining the Region of Interest (ROI) for barcode scanning on the camera feed
     */
    setRoiLineColor(options: {
        value: string;
    }): Promise<any>;
    /**
     * Sets the width of the lines outlining the Region of Interest (ROI) for barcode scanning on the camera feed
     */
    setRoiLineWidth(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the background color of the overlay within the Region of Interest (ROI) for barcode scanning on the camera feed
     */
    setRoiOverlayBackgroundColor(options: {
        value: string;
    }): Promise<any>;
    /**
     * Sets the style of the visual marker drawn at the center of the Region of Interest (ROI).
     */
    setRoiCenterMark(options: {
        value: BarkoderRoiCenterMark;
    }): Promise<any>;
    /**
     * Enables or disables the automatic closing of the scanning session upon detecting a barcode result
     */
    setCloseSessionOnResultEnabled(options: {
        enabled: boolean;
    }): Promise<any>;
    /**
     * Enables or disables the capturing and processing of image data when a barcode is successfully detected
     */
    setImageResultEnabled(options: {
        enabled: boolean;
    }): Promise<any>;
    /**
     * Enables or disables the inclusion of barcode location information within the image data result
     */
    setLocationInImageResultEnabled(options: {
        enabled: boolean;
    }): Promise<any>;
    /**
     * Defines the Region of Interest (ROI) on the camera preview for barcode scanning, specifying an area where the application focuses on detecting barcodes
     */
    setRegionOfInterest(options: {
        left: number;
        top: number;
        width: number;
        height: number;
    }): Promise<any>;
    /**
     * Sets the threads limit
     */
    setThreadsLimit(options: {
        value: number;
    }): Promise<any>;
    /**
     * Enables or disables the display of barcode location information on the camera preview
     */
    setLocationInPreviewEnabled(options: {
        enabled: boolean;
    }): Promise<any>;
    /**
     * Enables or disables the pinch-to-zoom feature for adjusting the zoom level during barcode scanning
     */
    setPinchToZoomEnabled(options: {
        enabled: boolean;
    }): Promise<any>;
    /**
     * Sets the visibility of the Region of Interest (ROI) on the camera preview
     */
    setRegionOfInterestVisible(options: {
        value: boolean;
    }): Promise<any>;
    /**
     * Sets the resolution for barcode scanning
     */
    setBarkoderResolution(options: {
        value: BarkoderResolution;
    }): Promise<any>;
    /**
     * Enables or disables the audible beep sound upon successfully decoding a barcode
     */
    setBeepOnSuccessEnabled(options: {
        enabled: boolean;
    }): Promise<any>;
    /**
     * Enables or disables the device vibration upon successfully decoding a barcode.
     */
    setVibrateOnSuccessEnabled(options: {
        enabled: boolean;
    }): Promise<any>;
    showLogMessages(options: {
        enabled: boolean;
    }): Promise<any>;
    /**
     * Sets the length range for the specified barcode type
     */
    setBarcodeTypeLengthRange(options: {
        type: BarcodeType;
        min: number;
        max: number;
    }): Promise<any>;
    /**
     * Sets the encoding character set for barcode scanning
     */
    setEncodingCharacterSet(options: {
        value: string;
    }): Promise<any>;
    /**
     * Sets the decoding speed for barcode scanning
     */
    setDecodingSpeed(options: {
        value: DecodingSpeed;
    }): Promise<any>;
    /**
     * Sets the formatting type for barcode scanning
     */
    setFormattingType(options: {
        value: FormattingType;
    }): Promise<any>;
    /**
     * Sets the Code11 checksum type
     */
    setCode11ChecksumType(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the MSI checksum type
     */
    setMsiChecksumType(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the Code39 checksum type
     */
    setCode39ChecksumType(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets whether a specific barcode type is enabled
     */
    setBarcodeTypeEnabled(options: {
        type: BarcodeType;
        enabled: boolean;
    }): Promise<any>;
    /**
     * Sets whether multi-code caching is enabled
     */
    setMulticodeCachingEnabled(options: {
        enabled: boolean;
    }): Promise<any>;
    /**
     * Sets the caching duration (in milliseconds) for multi-code results
     */
    setMulticodeCachingDuration(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the maximum number of results to be returned from barcode scanning
     */
    setMaximumResultsCount(options: {
        value: number;
    }): Promise<any>;
    /**
     * A boolean indicating whether to enable barcode thumbnail on result.
     */
    setBarcodeThumbnailOnResultEnabled(options: {
        enabled: boolean;
    }): Promise<any>;
    /**
     * Sets the threshold between duplicate scans
     */
    setThresholdBetweenDuplicatesScans(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets how many times the same barcode must be detected within the result confirmation timeout before it is returned
     */
    setResultConfirmationCount(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the time window (in milliseconds) in which the required detections of the same barcode must occur
     */
    setResultConfirmationTimeoutMs(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the minimum time (in milliseconds) a barcode must stay in view, counted from its first detection, before it is returned
     */
    setResultConfirmationMinDurationMs(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets whether the deblurring feature for UPC/EAN barcodes is enabled
     */
    setUpcEanDeblurEnabled(options: {
        enabled: boolean;
    }): Promise<any>;
    /**
     * Sets whether the detection of misshaped 1D barcodes is enabled
     */
    setMisshaped1DEnabled(options: {
        enabled: boolean;
    }): Promise<any>;
    /**
     * Sets whether Vehicle Identification Number (VIN) restrictions are enabled
     */
    setEnableVINRestrictions(options: {
        value: boolean;
    }): Promise<any>;
    /**
     * Sets whether the Direct Part Marking (DPM) mode for Datamatrix barcodes is enabled.
     */
    setDatamatrixDpmModeEnabled(options: {
        enabled: boolean;
    }): Promise<any>;
    /**
     * Sets whether the Direct Part Marking (DPM) mode for QR barcodes is enabled.
     */
    setQrDpmModeEnabled(options: {
        enabled: boolean;
    }): Promise<any>;
    /**
     * Sets whether the Direct Part Marking (DPM) mode for QR Micro barcodes is enabled.
     */
    setQrMicroDpmModeEnabled(options: {
        enabled: boolean;
    }): Promise<any>;
    /**
     * Sets whether the QR multi-part merge mode is enabled.
     */
    setQrMultiPartMergeEnabled(options: {
        enabled: boolean;
    }): Promise<any>;
    /**
     * Configures the Barkoder functionality based on the provided configuration
     */
    configureBarkoder(options: {
        barkoderConfig: BarkoderConfig;
    }): Promise<any>;
    /**
     *  Sets whether Master checksum should be requiered when scanning ID Documents
     */
    setIdDocumentMasterChecksumEnabled(options: {
        enabled: boolean;
    }): Promise<any>;
    /**
     * Sets whether the UPC-E barcodes should be expanded to UPC-A format
     */
    setUPCEexpandToUPCA(options: {
        value: boolean;
    }): Promise<any>;
    /**
     * Sets whether the UPC-E1 barcodes should be expanded to UPC-A format
     */
    setUPCE1expandToUPCA(options: {
        value: boolean;
    }): Promise<any>;
    /**
     * Sets a custom option with a string option and integer value
     */
    setCustomOption(options: {
        option: string;
        value: number;
    }): Promise<any>;
    /**
     * Sets a custom global option with a string option and integer value
     */
    setCustomOptionGlobal(options: {
        option: string;
        value: number;
    }): Promise<any>;
    /**
     * Sets the color of the lines outlining the scanning indicator for barcode scanning on the camera feed
     */
    setScanningIndicatorColor(options: {
        value: string;
    }): Promise<any>;
    /**
     * Sets the width of the scanning indicator for barcode scanning on the camera feed
     */
    setScanningIndicatorWidth(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the animation of the scanning indicator for barcode scanning on the camera feed
     */
    setScanningIndicatorAnimation(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the scanning indicator to be always shown on the camera feed
     */
    setScanningIndicatorAlwaysVisible(options: {
        value: boolean;
    }): Promise<any>;
    /**
     * Sets the camera's exposure dynamically based on the provided intensity, cycling through predefined compensation values
     */
    setDynamicExposure(options: {
        value: number;
    }): Promise<any>;
    /**
     * Cycles through the supplied exposure compensation values, such as [-1, 0, 1]. An empty array stops cycling and resets compensation to zero
     */
    setExposureCompensationSequence(options: {
        values: number[];
    }): Promise<any>;
    /**
     * Set the camera to use the center of the viewfinder for focus and exposure
     */
    setCentricFocusAndExposure(options: {
        value: boolean;
    }): Promise<any>;
    /**
     * Sets wheter Composite Mode should be enabled when scanning
     */
    setEnableComposite(options: {
        value: number;
    }): Promise<any>;
    /**
     * Enable or disable video stabilization for smoother video capture
     */
    setVideoStabilization(options: {
        value: boolean;
    }): Promise<any>;
    /**
     * Sets the camera to be used for scanning (back/front)
     */
    setCamera(options: {
        value: BarkoderCameraPosition;
    }): Promise<any>;
    /**
      * Controls whether the front camera preview is horizontally mirrored.
     */
    setPreviewMirrored(options: {
        value: boolean;
    }): Promise<any>;
    /**
     * Enables or disables showing duplicate barcode locations on the preview overlay.
     */
    setShowDuplicatesLocations(options: {
        value: boolean;
    }): Promise<any>;
    /**
     * Sets the AR mode used for barcode scanning visualization (e.g., interactive, non-interactive, or off).
     */
    setARMode(options: {
        value: BarkoderARMode;
    }): Promise<any>;
    /**
     * Sets the delay (in milliseconds) after which a detected AR result is considered expired and removed.
     */
    setARResultDisappearanceDelayMs(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the speed at which barcode location overlays transition positions.
     */
    setARLocationTransitionSpeed(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the refresh mode for the AR overlay on the camera preview.
     */
    setAROverlayRefresh(options: {
        value: BarkoderAROverlayRefresh;
    }): Promise<any>;
    /**
     * Sets the color used for drawing the overlay around selected barcodes in AR mode.
     */
    setARSelectedLocationColor(options: {
        value: string;
    }): Promise<any>;
    /**
     * Sets the color used for drawing the overlay around non-selected barcodes in AR mode.
     */
    setARNonSelectedLocationColor(options: {
        value: string;
    }): Promise<any>;
    /**
     * Sets the line width of the overlay for selected barcodes in AR mode.
     */
    setARSelectedLocationLineWidth(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the line width of the overlay for non-selected barcodes in AR mode.
     */
    setARNonSelectedLocationLineWidth(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the style of location overlays drawn around detected barcodes (tight, bounding box, or none).
     */
    setARLocationType(options: {
        value: BarkoderARLocationType;
    }): Promise<any>;
    /**
     * Enables or disables the ability to freeze/unfreeze scanning via a double-tap gesture in AR mode.
     */
    setARDoubleTapToFreezeEnabled(options: {
        enabled: boolean;
    }): Promise<any>;
    /**
     * Enables or disables the capturing and processing of image data when a barcode is selected for AR mode.
     */
    setARImageResultEnabled(options: {
        enabled: boolean;
    }): Promise<any>;
    /**
     * Enables or disables the barcode thumbnail on result for AR mode.
     */
    setARBarcodeThumbnailOnResultEnabled(options: {
        enabled: boolean;
    }): Promise<any>;
    /**
     * Sets the maximum number of results allowed in a single AR scanning session.
     */
    setARResultLimit(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets whether scanning continues when the result limit is reached (only in `.interactiveDisabled` mode).
     */
    setARContinueScanningOnLimit(options: {
        value: boolean;
    }): Promise<any>;
    /**
     * Sets whether results are emitted only at AR session end (or when the limit is reached).
     */
    setAREmitResultsAtSessionEndOnly(options: {
        value: boolean;
    }): Promise<any>;
    /**
     * Sets the height of the header text label shown above the barcode in AR mode.
     */
    setARHeaderHeight(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the condition under which the header text is shown above the barcode (always, on selected, or never).
     */
    setARHeaderShowMode(options: {
        value: BarkoderARHeaderShowMode;
    }): Promise<any>;
    /**
     * Sets the maximum text height used for rendering AR header text above barcodes.
     */
    setARHeaderMaxTextHeight(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the minimum text height used for rendering AR header text above barcodes.
     */
    setARHeaderMinTextHeight(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the text color of the header when the barcode is in a selected state.
     */
    setARHeaderTextColorSelected(options: {
        value: string;
    }): Promise<any>;
    /**
     * Sets the text color of the header when the barcode is not selected.
     */
    setARHeaderTextColorNonSelected(options: {
        value: string;
    }): Promise<any>;
    /**
     * Sets the horizontal margin applied to the header text in AR mode, creating equal padding on both sides.
     */
    setARHeaderHorizontalTextMargin(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the vertical margin applied to the header text in AR mode, creating equal padding on both sides.
     */
    setARHeaderVerticalTextMargin(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the format string for the AR header text above each barcode, using placeholders like [barcode_text], [barcode_type].
     */
    setARHeaderTextFormat(options: {
        value: string;
    }): Promise<any>;
    /**
     * Configures the close button displayed during scanning.
     * visible - Show the button while scanning.
     * positionX - X position in points.
     * positionY - Y position in points.
     * iconSize - Glyph point size.
     * tintColor - Icon tint. Hex string (e.g., "#3472c9"); leave "" to use the default.
     * backgroundColor - Button background. Hex string; default is clear. Leave "" to use the default.
     * cornerRadius - Corner radius.
     * padding - Inner padding around the glyph.
     * useCustomIcon - Set true to use a provided custom icon.
     * customIcon - Custom icon as a Base64-encoded image string.
     */
    configureCloseButton(options: {
        visible: boolean;
        positionX: number;
        positionY: number;
        iconSize: number;
        tintColor: string;
        backgroundColor: string;
        cornerRadius: number;
        padding: number;
        useCustomIcon: boolean;
        customIcon: string;
    }): Promise<any>;
    /**
     * Configures the flash (torch) button displayed during scanning; auto-hides if the device torch is unavailable.
     * visible - Show the button while scanning.
     * positionX - X position in points.
     * positionY - Y position in points.
     * iconSize - Glyph point size.
     * tintColor - Icon tint. Hex string (e.g., "#3472c9"); leave "" to use the default.
     * backgroundColor - Button background. Hex string; default is clear. Leave "" to use the default.
     * cornerRadius - Corner radius.
     * padding - Inner padding around the glyph.
     * useCustomIcon - Set true to use provided custom icons.
     * customIconFlashOn - Custom ON-state icon as a Base64-encoded image string.
     * customIconFlashOff - Custom OFF-state icon as a Base64-encoded image string.
     */
    configureFlashButton(options: {
        visible: boolean;
        positionX: number;
        positionY: number;
        iconSize: number;
        tintColor: string;
        backgroundColor: string;
        cornerRadius: number;
        padding: number;
        useCustomIcon: boolean;
        customIconFlashOn: string;
        customIconFlashOff: string;
    }): Promise<any>;
    /**
     * Configures the zoom button displayed during scanning.
     * visible - Show the button while scanning.
     * positionX - X position in points.
     * positionY - Y position in points.
     * iconSize - Glyph point size.
     * tintColor - Icon tint. Hex string (e.g., "#3472c9"); leave "" to use the default.
     * backgroundColor - Button background. Hex string; default is clear. Leave "" to use the default.
     * cornerRadius - Corner radius.
     * padding - Inner padding around the glyph.
     * useCustomIcon - Set true to use provided custom icons.
     * customIconZoomedIn - Custom icon for the zoomed-in state as a Base64-encoded image string.
     * customIconZoomedOut - Custom icon for the zoomed-out state as a Base64-encoded image string.
     * zoomedInFactor - Zoom factor when toggled in.
     * zoomedOutFactor - Zoom factor when toggled out.
     */
    configureZoomButton(options: {
        visible: boolean;
        positionX: number;
        positionY: number;
        iconSize: number;
        tintColor: string;
        backgroundColor: string;
        cornerRadius: number;
        padding: number;
        useCustomIcon: boolean;
        customIconZoomedIn: string;
        customIconZoomedOut: string;
        zoomedInFactor: number;
        zoomedOutFactor: number;
    }): Promise<any>;
    /**
     * Selects all barcodes that are currently visible in AR mode.
     */
    selectVisibleBarcodes(): Promise<any>;
    /**
     * Clears the current AR result cache and removes all rendered AR barcode overlays without stopping the camera, ending the scanning session, or emitting results.
     */
    resetARCache(): Promise<any>;
    /**
     * When AR mode is `matchFilter`, controls whether only matched results are returned.
     * If `false`, all detected results are returned, while unmatched results remain marked through `isMatched`.
     * This option only applies when `arMode == matchFilter` and a match filter is active.
     */
    setARReturnOnlyMatchedResults(options: {
        value: boolean;
    }): Promise<any>;
    /**
     * Retrieves whether only matched results are returned in AR match filter mode.
     */
    getARReturnOnlyMatchedResults(): Promise<any>;
    /**
     * When AR mode is `matchFilter`, controls whether only matched results are displayed.
     * If `false`, all decoded results are displayed, including unmatched results.
     * This option only applies when `arMode == matchFilter` and a match filter is active.
     */
    setARDisplayOnlyMatchedResults(options: {
        value: boolean;
    }): Promise<any>;
    /**
     * Retrieves whether only matched results are displayed in AR match filter mode.
     */
    getARDisplayOnlyMatchedResults(): Promise<any>;
    /**
     * Power saving mode level. Higher values reduce CPU/battery usage by limiting frame processing. 0 = disabled (no constraints).
     */
    setPowerSavingMode(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the corner radius (in points) of everything drawn outside AR mode: barcode locations, frame candidates and the outlines in result images. 0 gives sharp corners. Default is 4.
     */
    setLocationCornerRadius(options: {
        value: number;
    }): Promise<any>;
    /**
     * Shows a gray outline where the decoder sees a barcode it hasn't read yet. The outline appears once the barcode has been seen for about 1 second (camera scanning only).
     */
    setShowFrameCandidates(options: {
        value: boolean;
    }): Promise<any>;
    /**
     * Enables or disables auto boost: while the user keeps aiming at a barcode the decoder sees but can't read, some frames decode it with stronger settings.
     * Applies to the whole app. A result from a boosted frame has `extra.boosted == "1"`.
     */
    setAutoBoostEnabled(options: {
        enabled: boolean;
    }): Promise<any>;
    /**
     * With result confirmation on: a barcode still being confirmed starts its confirmation over when another barcode is read and it hasn't been read for this many milliseconds. 0 turns it off (default).
     */
    setResultConfirmationResetOnNewBarcodeMs(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the scan layout: the layout JSON, or the layout editor's packed form, as one string. An empty string removes the layout.
     * Needs the OCR Text licence and the custom option `enable_ocr_functionality` set to 1. Every label comes back as one result of the `layout` type (barcodeType 44).
     */
    setScanLayout(options: {
        value: string;
    }): Promise<any>;
    /**
     * Checks a scan layout without setting it. `error` is an empty string when the layout can be used, otherwise it says what's wrong with it.
     */
    checkScanLayout(options: {
        value: string;
    }): Promise<any>;
    /**
     * Drops the scan layout label being collected; the next frame starts a new one. In AR mode this is the Reset button.
     */
    resetScanLayout(): Promise<any>;
    /**
     * Returns the scan layout label collected so far (once its required fields are read) and starts the next one. In AR mode this is the Accept button.
     */
    acceptScanLayout(): Promise<any>;
    /**
     * Configures the Reset / Accept buttons shown inside the preview for scan layouts in AR mode. Every option is optional; one left out keeps its default.
     * Their state comes in the `barkoderScanLayoutStateChangedEvent` event as a `BarkoderScanLayoutState`, also when the buttons are hidden and with auto accept.
     * visible - Show the buttons. False hides them so the app can draw its own; the event still gives their state.
     * frame - Position and size of the buttons in points, inside the scanner view. Default: at the bottom, centred, about 80 % of the width, 46 points high.
     * resetTitle, acceptTitle - Button titles. Default "Reset" and "Accept".
     * resetIcon, acceptIcon - Button icons as Base64-encoded image strings.
     * titleColor - Title color. Hex string; default white.
     * resetColor - Reset button color. Hex string; default red.
     * acceptColorWaiting - Accept button color while required fields aren't read yet (the button is disabled). Hex string; default dark gray.
     * acceptColorRequired - Accept button color when the required fields are read but an optional one isn't. Hex string; default orange.
     * acceptColorComplete - Accept button color when every field is read. Hex string; default green.
     * cornerRadius - Corner radius of the buttons in points. Default 12.
     */
    configureScanLayoutButtons(options: {
        visible?: boolean;
        frame?: {
            x: number;
            y: number;
            width: number;
            height: number;
        };
        resetTitle?: string;
        acceptTitle?: string;
        resetIcon?: string;
        acceptIcon?: string;
        titleColor?: string;
        resetColor?: string;
        acceptColorWaiting?: string;
        acceptColorRequired?: string;
        acceptColorComplete?: string;
        cornerRadius?: number;
    }): Promise<any>;
    /**
     * Meters auto exposure on the middle of the region of interest instead of the camera's own metering.
     * The value is the metered area as a percent of the region (for example 30). 0 turns it off (default).
     */
    setRoiExposureMetering(options: {
        value: number;
    }): Promise<any>;
    /**
     * Enables or disables the use of the gyroscope for AR tracking, which helps on fast turns and through blurred frames.
     */
    setARUseGyroscope(options: {
        value: boolean;
    }): Promise<any>;
    /**
     * Sets whether a barcode's AR box is hidden while the barcode is outside where the decoder reads (outside the region of interest, off the scan line, or away from the centre with center scan). Default is true.
     */
    setARHideOutsideScanArea(options: {
        value: boolean;
    }): Promise<any>;
    /**
     * Sets the corner radius of the AR boxes in points (scan layout boxes too). 0 gives sharp corners. Default is 4.
     */
    setARCornerRadius(options: {
        value: number;
    }): Promise<any>;
    /**
     * Scan layouts in AR mode: returns the label by itself, without Accept / Reset buttons, once every field is confirmed, or 10 seconds after it was first read when its required fields are read.
     */
    setARScanLayoutAutoAccept(options: {
        value: boolean;
    }): Promise<any>;
    /**
     * Scan layouts in AR mode: writes a text field's value inside its box. False writes it above the box, like a header. Default is true.
     */
    setARScanLayoutTextInside(options: {
        value: boolean;
    }): Promise<any>;
    /**
     * Sets how gently an AR box starts gliding (0 to 1). Works like a CSS cubic-bezier curve together with the deceleration.
     */
    setARLocationTransitionAcceleration(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets how gently an AR box stops gliding (0 to 1).
     */
    setARLocationTransitionDeceleration(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets how long a new AR box takes to fade in, in milliseconds.
     */
    setARAppearDurationMs(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the size a new AR box starts at, as a percent of the box: above 100 it shrinks onto the barcode, below 100 it grows.
     */
    setARAppearStartPercent(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets how a new AR box settles onto the barcode: 0 smoothstep, 1 linear, 2 to 4 ease-out (quadratic, cubic, quintic).
     */
    setARAppearCurve(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the camera speed (percent of the image per frame) below which an AR box hidden after a fast move shows again. 0 shows it at once.
     */
    setARRevealMaxSpeedPercent(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets how far (in barcode sizes) an AR box glides to a corrected position; farther, it's drawn anew. 0 never glides.
     */
    setARGlideMaxJump(options: {
        value: number;
    }): Promise<any>;
    /**
     * Lets the decoder skip the codes AR tracking holds steadily, so each frame it only looks for new codes (much less work with many codes in view). A skipped code is still read again every `skipRefreshMs`. Default is true.
     */
    setARSkipTrackedRegions(options: {
        value: boolean;
    }): Promise<any>;
    /**
     * With the skip on (`setARSkipTrackedRegions`): a skipped code is read again this long after its last read, in milliseconds (give or take a fifth per code). Default is 1500.
     */
    setARSkipRefreshMs(options: {
        value: number;
    }): Promise<any>;
    /**
     * With the skip on: the decoder stops after this many results per frame (only new codes are left to find). 0 keeps 200, as without the skip. Default is 0.
     */
    setARSkipMaxResults(options: {
        value: number;
    }): Promise<any>;
    /**
     * With the skip on: codes are skipped only while the camera moves slower than this percent of the image's long side per frame; faster, every code is read. Default is 5.
     */
    setARSkipMaxSpeedPercent(options: {
        value: number;
    }): Promise<any>;
    /**
     * With the skip on: codes are also skipped while the camera moves, as long as their look was confirmed in the last 300 ms (a blurred look isn't, so a fast pan reads them again). False skips them only while the camera is still. Default is false.
     */
    setARSkipLookWhileMoving(options: {
        value: boolean;
    }): Promise<any>;
    /**
     * With the skip on: the box of a code the decoder skipped on its last frame is drawn a shade darker. Default is false.
     */
    setARShowSkippedShade(options: {
        value: boolean;
    }): Promise<any>;
    /**
     * Sets how far ahead (at most, in milliseconds) an AR box is drawn along its motion, making up for the camera's delay. 0 draws it where its camera frame had it. Default is 120.
     */
    setARPredictionMaxMs(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets AR mode's decoding timeout in milliseconds: a frame's decode stops after this long. Used instead of the decoder's decoding timeout. 0 means no limit. Default is 400.
     */
    setARDecodingTimeoutMs(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the QR decoding effort: -1 by decoding speed (default), 0 to 3.
     */
    setQrEffort(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the QR module grid pass on unread 2D regions: -1 by decoding speed (default), 0 off, 1 to 3.
     */
    setQrSmartGrid(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets QR deblurring for blurred symbols: 0 off (default), 1 fast to 3 best and slowest.
     */
    setQrDeblur(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the Datamatrix decoding effort: -1 by decoding speed (default), 0 to 2.
     */
    setDatamatrixEffort(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the Datamatrix module grid pass on unread 2D regions: -1 by decoding speed (default), 0 off, 1 to 3.
     */
    setDatamatrixSmartGrid(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets Datamatrix deblurring for blurred symbols: 0 off (default), 1 fast to 3 best and slowest.
     */
    setDatamatrixDeblur(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the PDF417 decoding effort (also MicroPDF417): -1 by decoding speed (default), 0 to 3.
     */
    setPdf417Effort(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets PDF417 deblurring for blurred symbols: 0 off (default), 1 fast to 3 best and slowest.
     */
    setPdf417Deblur(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the Aztec module grid pass on unread 2D regions (also Aztec Compact): -1 by decoding speed (default), 0 off, 1 to 3.
     */
    setAztecSmartGrid(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets Aztec deblurring for blurred symbols (also Aztec Compact): 0 off (default), 1 to 2 best and slowest.
     */
    setAztecDeblur(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets Code 128 deblurring: 0 off, 1 fast, 2 normal, 3 slow.
     */
    setCode128Deblur(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the decoding timeout in milliseconds: a frame's decode stops after this long. 0 means no limit (default). AR mode uses setARDecodingTimeoutMs instead.
     */
    setDecodingTimeoutMs(options: {
        value: number;
    }): Promise<any>;
    /**
     * Sets the OCR Text recognition languages, for example ["en", "de"]; the order is the priority. An empty array uses the recognizer's defaults. `getAvailableTextLanguages` lists the codes this build accepts.
     */
    setOcrTextLanguages(options: {
        value: string[];
    }): Promise<any>;
    /**
     * Adds an ML model (a .bkm file) for the given type from a file path. Resolves with `result`: the model's index within its type, -1 refused, -2 a model of another type; and `error` with the reason.
     */
    addMLModelFile(options: {
        type: BarkoderMLModelType;
        path: string;
        name?: string;
    }): Promise<any>;
    /**
     * Adds an ML model for the given type from its bytes as a Base64 string. Resolves with `result` and `error` like `addMLModelFile`.
     */
    addMLModelData(options: {
        type: BarkoderMLModelType;
        base64: string;
        name?: string;
    }): Promise<any>;
    /**
     * Adds every ML model of the given type in a folder. Resolves with `result`: how many models of that type are now available, -1 when the folder can't be read; and `error` with the refused files.
     */
    addMLModelFolder(options: {
        type: BarkoderMLModelType;
        path: string;
    }): Promise<any>;
    /**
     * Selects the ML model of the given type by its index (0 = the built-in default). Resolves with `result` 0, or -1 with the reason in `error` (the current model stays selected).
     */
    setMLModel(options: {
        type: BarkoderMLModelType;
        index: number;
    }): Promise<any>;
    /**
     * Selects the ML model of the given type by its name. Resolves with `result` and `error` like `setMLModel`.
     */
    setMLModelByName(options: {
        type: BarkoderMLModelType;
        name: string;
    }): Promise<any>;
    /**
     * Sets how a 1D barcode type is read: the SDK's choice (default), by segments, along lines, or both. Barcode types that aren't 1D ignore it. UPC-A / UPC-E / UPC-E1 / EAN-13 / EAN-8, ITF / ITF-14 and Code 39 / Code 32 share one decoder each, which uses the union of their methods.
     */
    setBarcodeTypeDecodingMethod(options: {
        type: BarcodeType;
        method: BarkoderDecodingMethod;
    }): Promise<any>;
    /**
     * Sets a custom option of the barKoder lib whose value is text (setCustomOption is for numbers). Resolves with `result`: 0, or -1 when this lib doesn't know the option.
     */
    setCustomOptionString(options: {
        option: string;
        value: string;
    }): Promise<any>;
    /**
     * Sets a global option of the barKoder lib; it applies to every scanner in the app. Resolves with `result`, the lib's result code.
     */
    setGlobalOption(options: {
        option: BarkoderGlobalOption;
        value: number;
    }): Promise<any>;
    /**
     * Adds an ML model shipped inside the app: a path in its web assets, as in the web build (for example "assets/models/my_model.bkm"). Resolves with `result` and `error`, like addMLModelFile.
     */
    addMLModelAsset(options: {
        type: BarkoderMLModelType;
        path: string;
        name?: string;
    }): Promise<any>;
    /**
     * Adds every ML model of the given type in a folder of the app's web assets (for example "assets/models"). Resolves with `result` and `error`, like addMLModelFolder.
     */
    addMLModelAssets(options: {
        type: BarkoderMLModelType;
        path: string;
    }): Promise<any>;
    /**
     * Checks whether the device has a built-in flash (torch) that can be used for illumination during barcode scanning
     */
    isFlashAvailable(): Promise<any>;
    /**
     * Enables or disables the automatic closing of the scanning session upon detecting a barcode result
     */
    isCloseSessionOnResultEnabled(): Promise<any>;
    /**
     * Enables or disables the capturing and processing of image data when a barcode is successfully detected
     */
    isImageResultEnabled(): Promise<any>;
    /**
     * Enables or disables the inclusion of barcode location information within the image data result
     */
    isLocationInImageResultEnabled(): Promise<any>;
    /**
     * Checks if location in preview is enabled
     */
    isLocationInPreviewEnabled(): Promise<any>;
    /**
     * Checks if pinch to zoom is enabled
     */
    isPinchToZoomEnabled(): Promise<any>;
    /**
      * Retrieves whether the front camera preview is horizontally mirrored.
     */
    isPreviewMirrored(): Promise<any>;
    /**
     * Checks if the region of interest (ROI) is visible
     */
    isRegionOfInterestVisible(): Promise<any>;
    /**
     * Retrieves the value indicating whether a beep sound is played on successful barcode scanning
     */
    isBeepOnSuccessEnabled(): Promise<any>;
    /**
     * Retrieves the value indicating whether vibration is enabled on successful barcode scanning
     */
    isVibrateOnSuccessEnabled(): Promise<any>;
    /**
     * Retrieves the version of the Barkoder SDK
     */
    getVersion(): Promise<any>;
    /**
     * Retrieves the version of the Barkoder library
     */
    getLibVersion(): Promise<any>;
    /**
     * Retrieves the hexadecimal color code representing the line color used to indicate the location of detected barcodes
     */
    getLocationLineColorHex(): Promise<any>;
    /**
     * Retrieves the hexadecimal color code representing the line color of the Region of Interest (ROI) on the camera preview
     */
    getRoiLineColorHex(): Promise<any>;
    /**
     * Retrieves the hexadecimal color code representing the background color of the overlay within the Region of Interest (ROI) on the camera preview
     */
    getRoiOverlayBackgroundColorHex(): Promise<any>;
    /**
     * Retrieves the style of the visual marker drawn at the center of the Region of Interest (ROI).
     */
    getRoiCenterMark(): Promise<any>;
    /**
     * Retrieves the maximum available zoom factor for the device's camera
     */
    getMaxZoomFactor(): Promise<any>;
    /**
     * Retrieves the current zoom factor for the device's camera
     */
    getCurrentZoomFactor(): Promise<any>;
    /**
     * Retrieves the current width setting for the lines indicating the location of detected barcodes on the camera feed
     */
    getLocationLineWidth(): Promise<any>;
    /**
     * Retrieves the current width setting for the lines outlining the Region of Interest (ROI) on the camera preview
     */
    getRoiLineWidth(): Promise<any>;
    /**
     * Retrieves the region of interest (ROI)
     */
    getRegionOfInterest(): Promise<any>;
    /**
     * Retrieves the length range of a specific barcode type
     */
    getBarcodeTypeLengthRange(options: {
        type: number;
    }): Promise<any>;
    /**
     * Retrieves the MSI checksum type
     */
    getMsiChecksumType(): Promise<any>;
    /**
     * Retrieves the checksum type for Code 39 barcodes
     */
    getCode39ChecksumType(): Promise<any>;
    /**
     * Retrieves the Code11 checksum type
     */
    getCode11ChecksumType(): Promise<any>;
    /**
     * Retrieves the character set used for encoding barcode data
     */
    getEncodingCharacterSet(): Promise<any>;
    /**
     * Retrieves the current decoding speed setting for barcode scanning
     */
    getDecodingSpeed(): Promise<any>;
    /**
     * Retrieves the formatting type used for presenting decoded barcode data.
     */
    getFormattingType(): Promise<any>;
    /**
     * Retrieves the threads limit
     */
    getThreadsLimit(): Promise<any>;
    /**
     * Retrieves the maximum number of results to be returned from barcode scanning at once
     */
    getMaximumResultsCount(): Promise<any>;
    /**
     * Checks if a specific barcode type is enabled
     */
    isBarcodeTypeEnabled(options: {
        type: number;
    }): Promise<any>;
    /**
     * Retrieves whether multi-code caching is enabled
     */
    getMulticodeCachingEnabled(): Promise<any>;
    /**
     * Retrieves the caching duration (in milliseconds) for multi-code results
     */
    getMulticodeCachingDuration(): Promise<any>;
    /**
     * Retrieves the value indicating whether deblurring is enabled for UPC/EAN barcodes
     */
    isUpcEanDeblurEnabled(): Promise<any>;
    /**
     * Checks if the detection of misshaped 1D barcodes is enabled
     */
    isMisshaped1DEnabled(): Promise<any>;
    /**
     * Retrieve whether to enable barcode thumbnail on result
     */
    isBarcodeThumbnailOnResultEnabled(): Promise<any>;
    /**
     * Retrieves the threshold between duplicate scans
     */
    getThresholdBetweenDuplicatesScans(): Promise<any>;
    /**
     * Retrieves how many times the same barcode must be detected before it is returned
     */
    getResultConfirmationCount(): Promise<any>;
    /**
     * Retrieves the time window (in milliseconds) in which the required detections of the same barcode must occur
     */
    getResultConfirmationTimeoutMs(): Promise<any>;
    /**
     * Retrieves the minimum time (in milliseconds) a barcode must stay in view before it is returned
     */
    getResultConfirmationMinDurationMs(): Promise<any>;
    /**
     * Checks if VIN restrictions are enabled
     */
    isVINRestrictionsEnabled(): Promise<any>;
    /**
     * Retrieves the resolution for barcode scanning
     */
    getBarkoderResolution(): Promise<any>;
    /**
     * Retrieves whether Direct Part Marking (DPM) mode for Datamatrix barcodes is enabled
     */
    isDatamatrixDpmModeEnabled(): Promise<any>;
    /**
     * Retrieves whether Direct Part Marking (DPM) mode for QR barcodes is enabled
     */
    isQrDpmModeEnabled(): Promise<any>;
    /**
     * Retrieves whether Direct Part Marking (DPM) mode for QR Micro barcodes is enabled
     */
    isQrMicroDpmModeEnabled(): Promise<any>;
    /**
     * Retrieves whether the QR multi-part merge mode is enabled
     */
    isQrMultiPartMergeEnabled(): Promise<any>;
    /**
     * Retrieves whether Master checksum is enabled when scanning ID Documents
     */
    isIdDocumentMasterChecksumEnabled(): Promise<any>;
    /**
     * Retrieves the hexadecimal color code representing the line color of the scanning indicator on the camera preview
     */
    getScanningIndicatorColorHex(): Promise<any>;
    /**
     * Retrieves the current width setting for the scanning indicator on the camera preview
     */
    getScanningIndicatorWidth(): Promise<any>;
    /**
     * Retrieves the current animation setting for the scanning indicator on the camera preview
     */
    getScanningIndicatorAnimation(): Promise<any>;
    /**
     * Retrieves if the scanning indicator is set to be always visible on the camera preview
     */
    isScanningIndicatorAlwaysVisible(): Promise<any>;
    /**
     * Retrieves whether showing duplicate barcode locations is enabled.
     */
    getShowDuplicatesLocations(): Promise<any>;
    /**
     * Retrieves the current AR mode used for barcode scanning.
     */
    getARMode(): Promise<any>;
    /**
     * Retrieves the delay (in milliseconds) after which AR results disappear once detected.
     */
    getARResultDisappearanceDelayMs(): Promise<any>;
    /**
     * Retrieves the transition speed for moving AR barcode locations on the screen.
     */
    getARLocationTransitionSpeed(): Promise<any>;
    /**
     * Retrieves the current AR overlay refresh mode.
     */
    getAROverlayRefresh(): Promise<any>;
    /**
     * Retrieves the color used to highlight selected barcode locations in AR mode.
     */
    getARSelectedLocationColor(): Promise<any>;
    /**
     * Retrieves the color used to highlight non-selected barcode locations in AR mode.
     */
    getARNonSelectedLocationColor(): Promise<any>;
    /**
     * Retrieves the line width used for selected barcode locations in AR mode.
     */
    getARSelectedLocationLineWidth(): Promise<any>;
    /**
     * Retrieves the line width used for non-selected barcode locations in AR mode.
     */
    getARNonSelectedLocationLineWidth(): Promise<any>;
    /**
     * Retrieves the location type style used for drawing AR overlays (tight, bounding box, or none).
     */
    getARLocationType(): Promise<any>;
    /**
     * Checks if the double-tap-to-freeze feature is enabled in AR mode.
     */
    isARDoubleTapToFreezeEnabled(): Promise<any>;
    /**
     * Retrieves whether image result is enabled for AR mode.
     */
    isARImageResultEnabled(): Promise<any>;
    /**
     * Retrieves whether barcode thumbnail on result is enabled for AR mode.
     */
    isARBarcodeThumbnailOnResultEnabled(): Promise<any>;
    /**
     * Retrieves the maximum number of results allowed in a single AR scanning session.
     */
    getARResultLimit(): Promise<any>;
    /**
     * Retrieves whether scanning continues when the result limit is reached (only in `.interactiveDisabled` mode).
     */
    getARContinueScanningOnLimit(): Promise<any>;
    /**
     * Retrieves whether results are emitted only at AR session end (or when the limit is reached).
     */
    getAREmitResultsAtSessionEndOnly(): Promise<any>;
    /**
     * Retrieves the height of the header text shown above barcodes in AR mode.
     */
    getARHeaderHeight(): Promise<any>;
    /**
     * Retrieves the display mode for AR header text (always, on selected, or never).
     */
    getARHeaderShowMode(): Promise<any>;
    /**
     * Retrieves the maximum height for AR header text.
     */
    getARHeaderMaxTextHeight(): Promise<any>;
    /**
     * Retrieves the minimum height for AR header text.
     */
    getARHeaderMinTextHeight(): Promise<any>;
    /**
     * Retrieves the color used for header text when a barcode is selected in AR mode.
     */
    getARHeaderTextColorSelected(): Promise<any>;
    /**
     * Retrieves the color used for header text when a barcode is not selected in AR mode.
     */
    getARHeaderTextColorNonSelected(): Promise<any>;
    /**
     * Retrieves the horizontal margin applied to the AR header text.
     */
    getARHeaderHorizontalTextMargin(): Promise<any>;
    /**
     * Retrieves the vertical margin applied to the AR header text.
     */
    getARHeaderVerticalTextMargin(): Promise<any>;
    /**
     * Retrieves the format string used for rendering AR header text above barcodes.
     */
    getARHeaderTextFormat(): Promise<any>;
    /**
     * Retrieves the power saving mode level.
     */
    getPowerSavingMode(): Promise<any>;
    /**
     * Retrieves the Device ID.
     */
    getDeviceId(): Promise<any>;
    /**
     * Defines the string match filter applied to decoded results.
     * Results expose their match status through `isMatched`.
     */
    setMatchFilter(options: {
        value: string;
    }): Promise<any>;
    /**
     * Retrieves the string match filter applied to decoded results.
     */
    getMatchFilter(): Promise<any>;
    /**
     * Controls whether only results matching `matchFilter` are returned.
     * If `false`, all decoded results are returned, including unmatched results.
     * This option only applies when a match filter is active.
     */
    setReturnOnlyMatchedResults(options: {
        value: boolean;
    }): Promise<any>;
    /**
     * Retrieves whether only results matching `matchFilter` are returned.
     */
    getReturnOnlyMatchedResults(): Promise<any>;
    /**
     * Retrieves the corner radius (in points) of everything drawn outside AR mode.
     */
    getLocationCornerRadius(): Promise<any>;
    /**
     * Retrieves whether frame candidates (barcodes seen but not read yet) are shown.
     */
    getShowFrameCandidates(): Promise<any>;
    /**
     * Retrieves whether auto boost is enabled.
     */
    isAutoBoostEnabled(): Promise<any>;
    /**
     * Retrieves the time (in milliseconds) after which a barcode still being confirmed starts its confirmation over when another barcode is read.
     */
    getResultConfirmationResetOnNewBarcodeMs(): Promise<any>;
    /**
     * Retrieves the scan layout that is set; an empty string when there is none.
     */
    getScanLayout(): Promise<any>;
    /**
     * Retrieves whether the gyroscope is used for AR tracking.
     */
    getARUseGyroscope(): Promise<any>;
    /**
     * Retrieves whether a barcode's AR box is hidden while the barcode is outside where the decoder reads.
     */
    getARHideOutsideScanArea(): Promise<any>;
    /**
     * Retrieves the corner radius of the AR boxes in points.
     */
    getARCornerRadius(): Promise<any>;
    /**
     * Retrieves whether scan layout labels are returned by themselves in AR mode, without Accept / Reset buttons.
     */
    getARScanLayoutAutoAccept(): Promise<any>;
    /**
     * Retrieves whether a scan layout text field's value is written inside its box in AR mode.
     */
    getARScanLayoutTextInside(): Promise<any>;
    /**
     * Retrieves how gently an AR box starts gliding (0 to 1).
     */
    getARLocationTransitionAcceleration(): Promise<any>;
    /**
     * Retrieves how gently an AR box stops gliding (0 to 1).
     */
    getARLocationTransitionDeceleration(): Promise<any>;
    /**
     * Retrieves how long a new AR box takes to fade in, in milliseconds.
     */
    getARAppearDurationMs(): Promise<any>;
    /**
     * Retrieves the size a new AR box starts at, as a percent of the box.
     */
    getARAppearStartPercent(): Promise<any>;
    /**
     * Retrieves how a new AR box settles onto the barcode: 0 smoothstep, 1 linear, 2 to 4 ease-out.
     */
    getARAppearCurve(): Promise<any>;
    /**
     * Retrieves the camera speed (percent of the image per frame) below which a hidden AR box shows again.
     */
    getARRevealMaxSpeedPercent(): Promise<any>;
    /**
     * Retrieves how far (in barcode sizes) an AR box glides to a corrected position.
     */
    getARGlideMaxJump(): Promise<any>;
    /**
     * Retrieves whether the decoder skips the codes AR tracking holds steadily.
     */
    getARSkipTrackedRegions(): Promise<any>;
    /**
     * Retrieves how long after its last read a skipped code is read again, in milliseconds.
     */
    getARSkipRefreshMs(): Promise<any>;
    /**
     * Retrieves the decoder's results limit per frame while the skip is on (0: 200).
     */
    getARSkipMaxResults(): Promise<any>;
    /**
     * Retrieves the camera speed (percent of the image's long side per frame) below which codes are skipped.
     */
    getARSkipMaxSpeedPercent(): Promise<any>;
    /**
     * Retrieves whether codes are also skipped while the camera moves.
     */
    getARSkipLookWhileMoving(): Promise<any>;
    /**
     * Retrieves whether the box of a skipped code is drawn a shade darker.
     */
    getARShowSkippedShade(): Promise<any>;
    /**
     * Retrieves how far ahead (at most, in milliseconds) an AR box is drawn along its motion.
     */
    getARPredictionMaxMs(): Promise<any>;
    /**
     * Retrieves AR mode's decoding timeout in milliseconds.
     */
    getARDecodingTimeoutMs(): Promise<any>;
    /**
     * Retrieves the QR decoding effort.
     */
    getQrEffort(): Promise<any>;
    /**
     * Retrieves the QR module grid pass level.
     */
    getQrSmartGrid(): Promise<any>;
    /**
     * Retrieves the QR deblurring level.
     */
    getQrDeblur(): Promise<any>;
    /**
     * Retrieves the Datamatrix decoding effort.
     */
    getDatamatrixEffort(): Promise<any>;
    /**
     * Retrieves the Datamatrix module grid pass level.
     */
    getDatamatrixSmartGrid(): Promise<any>;
    /**
     * Retrieves the Datamatrix deblurring level.
     */
    getDatamatrixDeblur(): Promise<any>;
    /**
     * Retrieves the PDF417 decoding effort.
     */
    getPdf417Effort(): Promise<any>;
    /**
     * Retrieves the PDF417 deblurring level.
     */
    getPdf417Deblur(): Promise<any>;
    /**
     * Retrieves the Aztec module grid pass level.
     */
    getAztecSmartGrid(): Promise<any>;
    /**
     * Retrieves the Aztec deblurring level.
     */
    getAztecDeblur(): Promise<any>;
    /**
     * Retrieves the Code 128 deblurring level.
     */
    getCode128Deblur(): Promise<any>;
    /**
     * Retrieves the decoding timeout in milliseconds.
     */
    getDecodingTimeoutMs(): Promise<any>;
    /**
     * Retrieves the OCR Text recognition languages.
     */
    getOcrTextLanguages(): Promise<any>;
    /**
     * Retrieves the OCR Text recognition languages this build can read, the codes `setOcrTextLanguages` accepts. Empty without the OCR Text decoder.
     */
    getAvailableTextLanguages(): Promise<any>;
    /**
     * Retrieves how many ML models of the given type there are (built-in plus added).
     */
    getMLModelCount(options: {
        type: BarkoderMLModelType;
    }): Promise<any>;
    /**
     * Retrieves information about the ML model of the given type at the given index (name, source, state, ...); null for a wrong index.
     */
    getMLModelInfo(options: {
        type: BarkoderMLModelType;
        index: number;
    }): Promise<any>;
    /**
     * Retrieves the index of the selected ML model of the given type (0 = the built-in default, -1 when there is no model of that type).
     */
    getMLModel(options: {
        type: BarkoderMLModelType;
    }): Promise<any>;
    /**
     * Retrieves how a 1D barcode type is read: resolves with the barcode type's name and its BarkoderDecodingMethod.
     */
    getBarcodeTypeDecodingMethod(options: {
        type: BarcodeType;
    }): Promise<any>;
    /**
     * Retrieves the text of a custom option set with setCustomOptionString; empty when the option isn't known or set.
     */
    getCustomOptionString(options: {
        option: string;
    }): Promise<any>;
    /**
     * Retrieves a global option of the barKoder lib.
     */
    getGlobalOption(options: {
        option: BarkoderGlobalOption;
    }): Promise<any>;
}
export declare enum DecodingSpeed {
    fast = 0,
    normal = 1,
    slow = 2,
    rigorous = 3
}
export declare enum FormattingType {
    disabled = 0,
    automatic = 1,
    gs1 = 2,
    aamva = 3,
    sadl = 4,
    bcbp = 5
}
export declare enum MsiChecksumType {
    disabled = 0,
    mod10 = 1,
    mod11 = 2,
    mod1010 = 3,
    mod1110 = 4,
    mod11IBM = 5,
    mod1110IBM = 6
}
export declare enum Code39ChecksumType {
    disabled = 0,
    enabled = 1
}
export declare enum Code11ChecksumType {
    disabled = 0,
    single = 1,
    double = 2
}
export declare enum BarkoderCameraPosition {
    BACK = 0,
    FRONT = 1
}
export declare enum BarkoderResolution {
    HD = 0,
    FHD = 1,
    UHD = 2
}
export declare enum BarkoderRoiCenterMark {
    none = 0,
    crosshair = 1,
    point = 2
}
export declare enum BarcodeType {
    aztec = 0,
    aztecCompact = 1,
    qr = 2,
    qrMicro = 3,
    code128 = 4,
    code93 = 5,
    code39 = 6,
    codabar = 7,
    code11 = 8,
    msi = 9,
    upcA = 10,
    upcE = 11,
    upcE1 = 12,
    ean13 = 13,
    ean8 = 14,
    pdf417 = 15,
    pdf417Micro = 16,
    datamatrix = 17,
    code25 = 18,
    interleaved25 = 19,
    itf14 = 20,
    iata25 = 21,
    matrix25 = 22,
    datalogic25 = 23,
    coop25 = 24,
    code32 = 25,
    telepen = 26,
    dotcode = 27,
    idDocument = 28,
    databar14 = 29,
    databarLimited = 30,
    databarExpanded = 31,
    postalIMB = 32,
    postnet = 33,
    planet = 34,
    australianPost = 35,
    royalMail = 36,
    kix = 37,
    japanesePost = 38,
    maxiCode = 39,
    ocrText = 40,
    rmqr = 41,
    pharmacode = 42,
    pharmacodeTwoTrack = 43,
    upu4State = 44,
    canadaPost = 45,
    hanXin = 46,
    mailmark = 47,
    cepnet = 48
}
export declare enum BarkoderARMode {
    off = 0,
    interactiveDisabled = 1,
    interactiveEnabled = 2,
    nonInteractive = 3,
    matchFilter = 4
}
export declare enum BarkoderAROverlayRefresh {
    smooth = 0,
    normal = 1
}
export declare enum BarkoderARLocationType {
    none = 0,
    tight = 1,
    boundingBox = 2
}
export declare enum BarkoderARHeaderShowMode {
    never = 0,
    always = 1,
    onSelected = 2
}
export declare enum BarkoderScanLayoutAcceptState {
    waiting = 0,
    required = 1,
    complete = 2
}
export declare enum BarkoderMLModelType {
    locator = 0,
    mrzOcr = 1
}
/**
 * How a 1D barcode type is read (setBarcodeTypeDecodingMethod); barcode types that aren't 1D ignore it.
 */
export declare enum BarkoderDecodingMethod {
    /** The SDK's choice (default) */
    automatic = 0,
    segmented = 1,
    line = 2,
    lineAndSegmented = 3
}
/**
 * Global options of the barKoder lib (setGlobalOption / getGlobalOption); they apply to every scanner in the app.
 */
export declare enum BarkoderGlobalOption {
    /** ML locator input size at decoding speed fast: long side in pixels (64-2048, rounded up to 32; 0 = built-in). Set before the scanner starts */
    mlInputSizeFast = 7,
    /** The same at decoding speed normal */
    mlInputSizeNormal = 8,
    /** The same at decoding speed slow */
    mlInputSizeSlow = 9,
    /** The same at decoding speed rigorous */
    mlInputSizeRigorous = 10,
    /** All CPU threads for decoding together (1-64; default 4, at most the cores; 0 = no limit) */
    maximumTotalThreads = 11
}
export declare class BarkoderConfig {
    locationLineColor?: string;
    locationLineWidth?: number;
    roiLineColor?: string;
    roiLineWidth?: number;
    roiOverlayBackgroundColor?: string;
    roiCenterMark?: BarkoderRoiCenterMark;
    scanningIndicatorColor?: string;
    scanningIndicatorWidth?: number;
    scanningIndicatorAnimation?: number;
    scanningIndicatorAlwaysVisible?: boolean;
    closeSessionOnResultEnabled?: boolean;
    imageResultEnabled?: boolean;
    barcodeThumbnailOnResult?: boolean;
    locationInImageResultEnabled?: boolean;
    locationInPreviewEnabled?: boolean;
    pinchToZoomEnabled?: boolean;
    regionOfInterestVisible?: boolean;
    barkoderResolution?: BarkoderResolution;
    powerSavingMode?: number;
    beepOnSuccessEnabled?: boolean;
    vibrateOnSuccessEnabled?: boolean;
    thresholdBetweenDuplicatesScans?: number;
    showDuplicatesLocations?: boolean;
    resultConfirmationCount?: number;
    resultConfirmationTimeoutMs?: number;
    resultConfirmationMinDurationMs?: number;
    resultConfirmationResetOnNewBarcodeMs?: number;
    locationCornerRadius?: number;
    showFrameCandidates?: boolean;
    autoBoostEnabled?: boolean;
    decoder?: DekoderConfig;
    arConfig?: BarkoderARConfig;
    constructor(config: Partial<BarkoderConfig>);
}
export declare class DekoderConfig {
    aztec?: AztecBarcodeConfig;
    aztecCompact?: BarcodeConfig;
    qr?: QRBarcodeConfig;
    qrMicro?: BarcodeConfigWithDpmMode;
    code128?: BarcodeConfigWithLength;
    code93?: BarcodeConfigWithLength;
    code39?: Code39BarcodeConfig;
    codabar?: BarcodeConfigWithLength;
    code11?: Code11BarcodeConfig;
    msi?: MSIBarcodeConfig;
    upcA?: BarcodeConfig;
    upcE?: BarcodeConfig;
    upcE1?: BarcodeConfig;
    ean13?: BarcodeConfig;
    ean8?: BarcodeConfig;
    pdf417?: PDF417BarcodeConfig;
    pdf417Micro?: BarcodeConfig;
    datamatrix?: DatamatrixBarcodeConfig;
    code25?: BarcodeConfig;
    interleaved25?: BarcodeConfig;
    itf14?: BarcodeConfig;
    iata25?: BarcodeConfig;
    matrix25?: BarcodeConfig;
    datalogic25?: BarcodeConfig;
    coop25?: BarcodeConfig;
    code32?: BarcodeConfig;
    telepen?: BarcodeConfig;
    dotcode?: BarcodeConfig;
    idDocument?: IdDocumentBarcodeConfig;
    databar14?: BarcodeConfig;
    databarLimited?: BarcodeConfig;
    databarExpanded?: BarcodeConfig;
    postalIMB?: BarcodeConfig;
    postnet?: BarcodeConfig;
    planet?: BarcodeConfig;
    australianPost?: BarcodeConfig;
    royalMail?: BarcodeConfig;
    kix?: BarcodeConfig;
    japanesePost?: BarcodeConfig;
    maxiCode?: BarcodeConfig;
    ocrText?: BarcodeConfig;
    rmqr?: BarcodeConfig;
    pharmacode?: BarcodeConfigWithLength;
    pharmacodeTwoTrack?: BarcodeConfigWithLength;
    upu4State?: BarcodeConfig;
    canadaPost?: BarcodeConfig;
    hanXin?: BarcodeConfig;
    mailmark?: BarcodeConfig;
    cepnet?: BarcodeConfig;
    general?: GeneralSettings;
    constructor(config: Partial<DekoderConfig>);
}
export declare class BarkoderARConfig {
    arMode?: BarkoderARMode;
    resultDisappearanceDelayMs?: number;
    locationTransitionSpeed?: number;
    overlayRefresh?: BarkoderAROverlayRefresh;
    selectedLocationColor?: string;
    nonSelectedLocationColor?: string;
    selectedLocationLineWidth?: number;
    nonSelectedLocationLineWidth?: number;
    locationType?: BarkoderARLocationType;
    doubleTapToFreezeEnabled?: boolean;
    imageResultEnabled?: boolean;
    barcodeThumbnailOnResult?: boolean;
    resultLimit?: number;
    continueScanningOnLimit?: boolean;
    emitResultsAtSessionEndOnly?: boolean;
    headerHeight?: number;
    headerShowMode?: BarkoderARHeaderShowMode;
    headerMaxTextHeight?: number;
    headerMinTextHeight?: number;
    headerTextColorSelected?: string;
    headerTextColorNonSelected?: string;
    headerHorizontalTextMargin?: number;
    headerVerticalTextMargin?: number;
    headerTextFormat?: string;
    returnOnlyMatchedResults?: boolean;
    displayOnlyMatchedResults?: boolean;
    useGyroscope?: boolean;
    hideOutsideScanArea?: boolean;
    cornerRadius?: number;
    scanLayoutAutoAccept?: boolean;
    scanLayoutTextInside?: boolean;
    locationTransitionAcceleration?: number;
    locationTransitionDeceleration?: number;
    appearDurationMs?: number;
    appearStartPercent?: number;
    appearCurve?: number;
    revealMaxSpeedPercent?: number;
    glideMaxJump?: number;
    skipTrackedRegions?: boolean;
    skipRefreshMs?: number;
    skipMaxResults?: number;
    skipMaxSpeedPercent?: number;
    skipLookWhileMoving?: boolean;
    showSkippedShade?: boolean;
    predictionMaxMs?: number;
    decodingTimeoutMs?: number;
    constructor(config: Partial<BarkoderARConfig>);
}
export declare class BarcodeConfig {
    enabled?: boolean;
    constructor(config: Partial<BarcodeConfig>);
}
export declare class BarcodeConfigWithLength {
    enabled?: boolean;
    minLength?: number;
    maxLength?: number;
    constructor(config: Partial<BarcodeConfigWithLength>);
    setLengthRange(minLength: number, maxLength: number): void;
}
export declare class MSIBarcodeConfig {
    enabled?: boolean;
    minLength?: number;
    maxLength?: number;
    checksum?: MsiChecksumType;
    constructor(config: Partial<MSIBarcodeConfig>);
    setLengthRange(minLength: number, maxLength: number): void;
}
export declare class Code39BarcodeConfig {
    enabled?: boolean;
    minLength?: number;
    maxLength?: number;
    checksum?: Code39ChecksumType;
    constructor(config: Partial<Code39BarcodeConfig>);
    setLengthRange(minLength: number, maxLength: number): void;
}
export declare class Code11BarcodeConfig {
    enabled?: boolean;
    minLength?: number;
    maxLength?: number;
    checksum?: Code11ChecksumType;
    constructor(config: Partial<Code11BarcodeConfig>);
    setLengthRange(minLength: number, maxLength: number): void;
}
export declare class BarcodeConfigWithDpmMode {
    enabled?: boolean;
    dpmMode?: number;
    minLength?: number;
    maxLength?: number;
    constructor(config: Partial<BarcodeConfigWithDpmMode>);
    setLengthRange(minLength: number, maxLength: number): void;
}
export declare class QRBarcodeConfig {
    enabled?: boolean;
    dpmMode?: number;
    multiPartMerge?: boolean;
    effort?: number;
    smartGrid?: number;
    deblur?: number;
    minLength?: number;
    maxLength?: number;
    constructor(config: Partial<QRBarcodeConfig>);
    setLengthRange(minLength: number, maxLength: number): void;
}
export declare class DatamatrixBarcodeConfig {
    enabled?: boolean;
    dpmMode?: number;
    minLength?: number;
    maxLength?: number;
    effort?: number;
    smartGrid?: number;
    deblur?: number;
    constructor(config: Partial<DatamatrixBarcodeConfig>);
    setLengthRange(minLength: number, maxLength: number): void;
}
export declare class PDF417BarcodeConfig {
    enabled?: boolean;
    effort?: number;
    deblur?: number;
    constructor(config: Partial<PDF417BarcodeConfig>);
}
export declare class AztecBarcodeConfig {
    enabled?: boolean;
    smartGrid?: number;
    deblur?: number;
    constructor(config: Partial<AztecBarcodeConfig>);
}
export declare enum IdDocumentMasterChecksumType {
    disabled = 0,
    enabled = 1
}
export declare class IdDocumentBarcodeConfig {
    enabled?: boolean;
    masterChecksum?: IdDocumentMasterChecksumType;
    constructor(config: Partial<IdDocumentBarcodeConfig>);
}
export declare class GeneralSettings {
    threadsLimit?: number;
    decodingSpeed?: DecodingSpeed;
    roiX?: number;
    roiY?: number;
    roiWidth?: number;
    roiHeight?: number;
    formattingType?: FormattingType;
    encodingCharacterSet?: string;
    maximumResultsCount?: number;
    multicodeCachingDuration?: number;
    multicodeCachingEnabled?: boolean;
    upcEanDeblur?: boolean;
    enableMisshaped1D?: boolean;
    code128Deblur?: number;
    decodingTimeoutMs?: number;
    scanLayout?: string;
    matchFilter?: string;
    returnOnlyMatchedResults?: boolean;
    constructor(config: Partial<GeneralSettings>);
    setROI(x: number, y: number, width: number, height: number): void;
}
export declare class BarkoderResult {
    decoderResults: DecoderResult[];
    resultThumbnailsAsBase64?: string[] | null;
    resultImageAsBase64?: string | null;
    constructor(resultMap: Record<string, any>);
    private convertToBase64;
}
export declare class DecoderResult {
    barcodeType: number;
    barcodeTypeName: string;
    binaryDataAsBase64: string;
    textualData: string;
    characterSet?: string | null;
    extra?: Record<string, any> | null;
    mrzImagesAsBase64?: {
        name: string;
        base64: string;
    }[];
    locationPoints?: {
        x: number;
        y: number;
    }[];
    sadlImageAsBase64?: string | null;
    isMatched: boolean;
    constructor(resultMap: Record<string, any>);
    private convertToBase64;
}
export declare class BarkoderScanLayoutState {
    acceptState: BarkoderScanLayoutAcceptState;
    canReset: boolean;
    fieldsRead: number;
    fieldCount: number;
    missing: string[];
    label: DecoderResult | null;
    constructor(stateMap: Record<string, any>);
}
