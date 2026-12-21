import Foundation
import Capacitor
import UIKit
import BarkoderSDK
import Barkoder

/**
 * Please read the Capacitor iOS Plugin Development Guide
 * here: https://capacitorjs.com/docs/plugins/ios
 */
@objc(BarkoderPlugin)
public class BarkoderPlugin: CAPPlugin, CAPBridgedPlugin {
    public let identifier = "BarkoderPlugin"
    public let jsName = "Barkoder"
    public let pluginMethods: [CAPPluginMethod] = [
        CAPPluginMethod(name: "initialize", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "registerWithLicenseKey", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setZoomFactor", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setFlashEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "startCamera", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "startScanning", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "stopScanning", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "pauseScanning", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "freezeScanning", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "unfreezeScanning", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "captureImage", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "scanImage", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setLocationLineColor", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setLocationLineWidth", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setRoiLineColor", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setRoiLineWidth", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setRoiOverlayBackgroundColor", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setRoiCenterMark", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setCloseSessionOnResultEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setImageResultEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setLocationInImageResultEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setRegionOfInterest", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setThreadsLimit", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setLocationInPreviewEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setPinchToZoomEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setRegionOfInterestVisible", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setBarkoderResolution", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setBeepOnSuccessEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setVibrateOnSuccessEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "showLogMessages", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setBarcodeTypeLengthRange", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setEncodingCharacterSet", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setDecodingSpeed", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setFormattingType", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "configureBarkoder", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setCode11ChecksumType", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setMsiChecksumType", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setCode39ChecksumType", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setBarcodeTypeEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setMulticodeCachingEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setMulticodeCachingDuration", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setMaximumResultsCount", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setBarcodeThumbnailOnResultEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setThresholdBetweenDuplicatesScans", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setResultConfirmationCount", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setResultConfirmationTimeoutMs", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setResultConfirmationMinDurationMs", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setUpcEanDeblurEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setMisshaped1DEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setEnableVINRestrictions", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setDatamatrixDpmModeEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setQrDpmModeEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setQrMicroDpmModeEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setQrMultiPartMergeEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "configureBarkoder", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setIdDocumentMasterChecksumEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setUPCEexpandToUPCA", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setUPCE1expandToUPCA", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setCustomOption", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setCustomOptionGlobal", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setScanningIndicatorColor", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setScanningIndicatorWidth", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setScanningIndicatorAnimation", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setScanningIndicatorAlwaysVisible", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setDynamicExposure", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setExposureCompensationSequence", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setCentricFocusAndExposure", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setEnableComposite", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setVideoStabilization", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setCamera", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setPreviewMirrored", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setShowDuplicatesLocations", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARMode", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARResultDisappearanceDelayMs", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARLocationTransitionSpeed", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setAROverlayRefresh", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARSelectedLocationColor", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARNonSelectedLocationColor", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARSelectedLocationLineWidth", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARNonSelectedLocationLineWidth", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARLocationType", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARDoubleTapToFreezeEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARImageResultEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARBarcodeThumbnailOnResultEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARResultLimit", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARContinueScanningOnLimit", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setAREmitResultsAtSessionEndOnly", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARHeaderHeight", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARHeaderShowMode", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARHeaderMaxTextHeight", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARHeaderMinTextHeight", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARHeaderTextColorSelected", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARHeaderTextColorNonSelected", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARHeaderHorizontalTextMargin", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARHeaderVerticalTextMargin", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARHeaderTextFormat", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "configureCloseButton", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "configureFlashButton", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "configureZoomButton", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "selectVisibleBarcodes", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "resetARCache", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setPowerSavingMode", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isFlashAvailable", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isCloseSessionOnResultEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isImageResultEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isLocationInImageResultEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isLocationInPreviewEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isPinchToZoomEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isPreviewMirrored", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isRegionOfInterestVisible", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isBeepOnSuccessEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isVibrateOnSuccessEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getVersion", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getLibVersion", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getLocationLineColorHex", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getRoiLineColorHex", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getRoiOverlayBackgroundColorHex", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getRoiCenterMark", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getMaxZoomFactor", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getCurrentZoomFactor", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getLocationLineWidth", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getRoiLineWidth", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getRegionOfInterest", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getBarcodeTypeLengthRange", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getMsiChecksumType", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getCode39ChecksumType", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getCode11ChecksumType", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getEncodingCharacterSet", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getDecodingSpeed", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getFormattingType", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getThreadsLimit", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getMaximumResultsCount", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isBarcodeTypeEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getMulticodeCachingEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getMulticodeCachingDuration", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isUpcEanDeblurEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isMisshaped1DEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isBarcodeThumbnailOnResultEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getThresholdBetweenDuplicatesScans", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getResultConfirmationCount", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getResultConfirmationTimeoutMs", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getResultConfirmationMinDurationMs", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isVINRestrictionsEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getBarkoderResolution", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isDatamatrixDpmModeEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isQrDpmModeEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isQrMicroDpmModeEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isQrMultiPartMergeEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isIdDocumentMasterChecksumEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getScanningIndicatorColorHex", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getScanningIndicatorWidth", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getScanningIndicatorAnimation", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isScanningIndicatorAlwaysVisible", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getShowDuplicatesLocations", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARMode", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARResultDisappearanceDelayMs", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARLocationTransitionSpeed", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getAROverlayRefresh", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARSelectedLocationColor", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARNonSelectedLocationColor", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARSelectedLocationLineWidth", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARNonSelectedLocationLineWidth", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARLocationType", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isARDoubleTapToFreezeEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isARImageResultEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isARBarcodeThumbnailOnResultEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARResultLimit", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARContinueScanningOnLimit", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getAREmitResultsAtSessionEndOnly", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARHeaderHeight", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARHeaderShowMode", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARHeaderMaxTextHeight", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARHeaderMinTextHeight", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARHeaderTextColorSelected", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARHeaderTextColorNonSelected", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARHeaderHorizontalTextMargin", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARHeaderVerticalTextMargin", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARHeaderTextFormat", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getPowerSavingMode", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getDeviceId", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARReturnOnlyMatchedResults", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARReturnOnlyMatchedResults", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARDisplayOnlyMatchedResults", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARDisplayOnlyMatchedResults", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setMatchFilter", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getMatchFilter", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setReturnOnlyMatchedResults", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getReturnOnlyMatchedResults", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setLocationCornerRadius", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setShowFrameCandidates", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setAutoBoostEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setResultConfirmationResetOnNewBarcodeMs", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setScanLayout", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARUseGyroscope", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARHideOutsideScanArea", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARCornerRadius", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARScanLayoutAutoAccept", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARScanLayoutTextInside", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARLocationTransitionAcceleration", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARLocationTransitionDeceleration", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARAppearDurationMs", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARAppearStartPercent", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARAppearCurve", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARRevealMaxSpeedPercent", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARGlideMaxJump", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARSkipTrackedRegions", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARSkipRefreshMs", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARSkipMaxResults", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARSkipMaxSpeedPercent", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARSkipLookWhileMoving", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARShowSkippedShade", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARPredictionMaxMs", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setARDecodingTimeoutMs", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setQrEffort", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setQrSmartGrid", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setQrDeblur", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setDatamatrixEffort", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setDatamatrixSmartGrid", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setDatamatrixDeblur", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setPdf417Effort", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setPdf417Deblur", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setAztecSmartGrid", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setAztecDeblur", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setCode128Deblur", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setDecodingTimeoutMs", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getLocationCornerRadius", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getShowFrameCandidates", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isAutoBoostEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getResultConfirmationResetOnNewBarcodeMs", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getScanLayout", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARUseGyroscope", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARHideOutsideScanArea", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARCornerRadius", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARScanLayoutAutoAccept", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARScanLayoutTextInside", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARLocationTransitionAcceleration", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARLocationTransitionDeceleration", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARAppearDurationMs", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARAppearStartPercent", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARAppearCurve", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARRevealMaxSpeedPercent", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARGlideMaxJump", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARSkipTrackedRegions", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARSkipRefreshMs", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARSkipMaxResults", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARSkipMaxSpeedPercent", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARSkipLookWhileMoving", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARShowSkippedShade", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARPredictionMaxMs", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getARDecodingTimeoutMs", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getQrEffort", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getQrSmartGrid", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getQrDeblur", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getDatamatrixEffort", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getDatamatrixSmartGrid", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getDatamatrixDeblur", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getPdf417Effort", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getPdf417Deblur", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getAztecSmartGrid", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getAztecDeblur", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getCode128Deblur", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getDecodingTimeoutMs", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "checkScanLayout", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "resetScanLayout", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "acceptScanLayout", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "configureScanLayoutButtons", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setRoiExposureMetering", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setOcrTextLanguages", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "addMLModelFile", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "addMLModelData", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "addMLModelFolder", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setMLModel", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setMLModelByName", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getOcrTextLanguages", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getAvailableTextLanguages", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getMLModelCount", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getMLModelInfo", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getMLModel", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setBarcodeTypeDecodingMethod", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getBarcodeTypeDecodingMethod", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setCustomOptionString", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getCustomOptionString", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setGlobalOption", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getGlobalOption", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "addMLModelAsset", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "addMLModelAssets", returnType: CAPPluginReturnPromise),
    ]
    
    var barkoderView: BarkoderView!
    var barkoderViewBounds: [String : Double]!
    var licenseKey: String = ""
    // Set when initialize() is called. The view is created a moment later on the main queue, which runs the work of
    // the calls that follow after it, so those calls don't have to wait for the view
    var initializeCalled = false
    
    @objc func initialize(_ call: CAPPluginCall) {
        initializeCalled = true
        
        DispatchQueue.main.async {
            self.barkoderViewBounds = [
                "width": call.getDouble("width") ?? 400,
                "height": call.getDouble("height") ?? 400,
                "x": call.getDouble("x") ?? 0,
                "y": call.getDouble("y") ?? 0,
            ]
            let frame = CGRect(x: self.barkoderViewBounds["x"] ?? 0, y: self.barkoderViewBounds["y"] ?? 0, width: self.barkoderViewBounds["width"] ?? 0, height: self.barkoderViewBounds["height"] ?? 0)
            self.barkoderView = BarkoderView(frame: frame)
            self.barkoderView.isUserInteractionEnabled = false
            self.createBarkoderConfig()
            
            if let webView = self.bridge?.webView {
                webView.superview?.addSubview(self.barkoderView)
            }
        }
        call.resolve([
            "barkoderView initialized": true
        ])
    }
    
    private func createBarkoderConfig() {
        // In order to perform scanning, config property need to be set before
        // If license key is not valid you will receive results with asterisks inside
        barkoderView.config = BarkoderConfig(licenseKey: licenseKey) { licenseResult in
                print("License Info: \(Config.getLicenseInfo())")
        }
    }
    
    @objc func registerWithLicenseKey(_ call: CAPPluginCall) {
        guard let licenseKey = call.getString("licenseKey") else {
            rejectInvalidArgument(call, "licenseKey")
            return
        }
        
        DispatchQueue.main.async {
            self.licenseKey = licenseKey
        }
        
        call.resolve([
            "licenseKey": licenseKey
        ])
    }
    
}

extension BarkoderPlugin: BarkoderResultDelegate {
    
    public func scanningFinished(_ decoderResults: [DecoderResult], thumbnails: [UIImage]?, image: UIImage?) {
        guard let barkoderResultsToJson = BarkoderUtil.barkoderResultsToJson(decoderResults, thumbnails: thumbnails, image: image) else { return }
        self.notifyListeners("barkoderResultEvent", data: barkoderResultsToJson)
    }
    
}

// MARK: - Setters

extension BarkoderPlugin {
    
    @objc func setZoomFactor(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let zoomFactor = call.getFloat("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.setZoomFactor(zoomFactor)
        }
        
        call.resolve()
    }
    
    @objc func setFlashEnabled(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let enabled = call.getBool("enabled") else {
            rejectInvalidArgument(call, "enabled")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.setFlash(enabled)
        }
        
        call.resolve()
    }
    
    @objc func startCamera(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.startCamera()
        }
        
        call.resolve()
    }
    
    @objc func startScanning(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        DispatchQueue.main.async {
            try? self.barkoderView.startScanning(self)
            self.barkoderView.isUserInteractionEnabled = true
        }
        
        call.resolve()
    }
    
    @objc func stopScanning(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.stopScanning()
            self.barkoderView.isUserInteractionEnabled = false
        }
        
        call.resolve()
    }
    
    @objc func pauseScanning(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.pauseScanning()
        }
        
        call.resolve()
    }
    
    @objc func freezeScanning(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.freezeScanning()
        }
        
        call.resolve()
    }
    
    @objc func unfreezeScanning(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.unfreezeScanning()
        }
        
        call.resolve()
    }
    
    @objc func captureImage(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.captureImage()
        }
        
        call.resolve()
    }
    
    @objc func scanImage(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let base64Image = call.getString("base64") else {
            rejectInvalidArgument(call, "base64")
            return
        }
        
        guard let imageData = Data(base64Encoded: base64Image, options: .ignoreUnknownCharacters),
              let image = UIImage(data: imageData) else {
            rejectInvalidArgument(call, "base64")
            return
        }
        
        DispatchQueue.main.async {
            guard let config = self.barkoderView.config else { return }
            
            BarkoderHelper.scanImage(image, bkdConfig: config, resultDelegate: self)
        }
        
        call.resolve()
    }
    
    @objc func setLocationLineColor(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let hexColor = call.getString("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.locationLineColor = UIColor(hexString: hexColor, call: call)
        }
        
        call.resolve()
    }
    
    @objc func setLocationLineWidth(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let lineWidth = call.getFloat("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.locationLineWidth = lineWidth
        }
        
        call.resolve()
    }
    
    @objc func setRoiLineColor(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let hexColor = call.getString("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.roiLineColor = UIColor(hexString: hexColor, call: call)
        }
        
        call.resolve()
    }
    
    @objc func setRoiLineWidth(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let lineWidth = call.getFloat("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.roiLineWidth = lineWidth
        }
        
        call.resolve()
    }
    
    @objc func setRoiOverlayBackgroundColor(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let hexColor = call.getString("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.roiOverlayBackgroundColor = UIColor(hexString: hexColor, call: call)
        }
        
        call.resolve()
    }

    @objc func setRoiCenterMark(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let index = call.getInt("value"),
              let roiCenterMark = BarkoderView.BarkoderRoiCenterMark(rawValue: index) else {
            rejectInvalidArgument(call, "value")
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.config?.roiCenterMark = roiCenterMark
        }

        call.resolve()
    }
    
    @objc func setCloseSessionOnResultEnabled(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let enabled = call.getBool("enabled") else {
            rejectInvalidArgument(call, "enabled")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.closeSessionOnResultEnabled = enabled
        }
        
        call.resolve()
    }
    
    @objc func setImageResultEnabled(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let enabled = call.getBool("enabled") else {
            rejectInvalidArgument(call, "enabled")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.imageResultEnabled = enabled
        }
        
        call.resolve()
    }
    
    @objc func setLocationInImageResultEnabled(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let enabled = call.getBool("enabled") else {
            rejectInvalidArgument(call, "enabled")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.locationInImageResultEnabled = enabled
        }
        
        call.resolve()
    }
    
    @objc func setRegionOfInterest(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let arguments = call.options as? [String: Any],
              let left = arguments["left"] as? CGFloat,
              let width = arguments["width"] as? CGFloat,
              let top = arguments["top"] as? CGFloat,
              let height = arguments["height"] as? CGFloat
        else {
            rejectInvalidArgument(call, "left, width, top, height")
            return
        }
        
        DispatchQueue.main.async {
            
            let roi = CGRect(
                x: left,
                y: top,
                width: width,
                height: height
            )
            
            do {
                try self.barkoderView.config?.setRegionOfInterest(roi)
                
                call.resolve()
            } catch {
                call.reject(
                    BarkoderPluginErrors.ROI_NOT_SET.errorMessage,
                    BarkoderPluginErrors.ROI_NOT_SET.errorCode
                )
            }
            
        }
        
    }
    
    @objc func setThreadsLimit(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let threadsLimit = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            
            do {
                try self.barkoderView.config?.setThreadsLimit(threadsLimit)
                
                call.resolve()
            } catch {
                call.reject(
                    BarkoderPluginErrors.THREADS_LIMIT_NOT_SET.errorMessage,
                    BarkoderPluginErrors.THREADS_LIMIT_NOT_SET.errorCode
                )
            }
            
        }
    }
    
    @objc func setLocationInPreviewEnabled(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let enabled = call.getBool("enabled") else {
            rejectInvalidArgument(call, "enabled")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.locationInPreviewEnabled = enabled
        }
        
        call.resolve()
    }
    
    @objc func setPinchToZoomEnabled(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let enabled = call.getBool("enabled") else {
            rejectInvalidArgument(call, "enabled")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.pinchToZoomEnabled = enabled
        }
        
        call.resolve()
    }
    
    @objc func setRegionOfInterestVisible(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let regionOfInterestVisible = call.getBool("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.regionOfInterestVisible = regionOfInterestVisible
        }
        
        call.resolve()
    }
    
    @objc func setBarkoderResolution(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let index = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        if let barkoderResolution = BarkoderView.BarkoderResolution.init(rawValue: index) {
            DispatchQueue.main.async {
                self.barkoderView.config?.barkoderResolution = barkoderResolution
            }
            
            call.resolve()
        } else {
            call.reject(
                BarkoderPluginErrors.INVALID_RESOLUTION.errorMessage,
                BarkoderPluginErrors.INVALID_RESOLUTION.errorCode
            )
        }
    }
    
    @objc func setBeepOnSuccessEnabled(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let enabled = call.getBool("enabled") else {
            rejectInvalidArgument(call, "enabled")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.beepOnSuccessEnabled = enabled
        }
        
        call.resolve()
    }
    
    @objc func setVibrateOnSuccessEnabled(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let enabled = call.getBool("enabled") else {
            rejectInvalidArgument(call, "enabled")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.vibrateOnSuccessEnabled = enabled
        }

        call.resolve()
    }

    @objc func showLogMessages(_ call: CAPPluginCall) {
        guard let show = call.getBool("enabled") else {
            rejectInvalidArgument(call, "enabled")
            return
        }
        
        DispatchQueue.main.async {
            // TODO: - Logic about log messages
        }
        
        call.resolve()
    }
    
    @objc func setBarcodeTypeLengthRange(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let arguments = call.options as? [String: Any],
              let typeRawValue = arguments["type"] as? UInt32,
              let min = arguments["min"] as? UInt32,
              let max = arguments["max"] as? UInt32
        else {
            rejectInvalidArgument(call, "type, min, max")
            return
        }
        
        DispatchQueue.main.async {
            guard let decoderConfig = self.barkoderView.config?.decoderConfig else {
                call.reject(
                    BarkoderPluginErrors.BARKODER_VIEW_DESTROYED.errorMessage,
                    BarkoderPluginErrors.BARKODER_VIEW_DESTROYED.errorCode
                )
                return
            }
            
            // The range is set on the view's decoder config, so it applies to scanning
            let specificConfig: SpecificConfig
            switch DecoderType(rawValue: typeRawValue) {
            case Code128:
                specificConfig = decoderConfig.code128
            case Code93:
                specificConfig = decoderConfig.code93
            case Code39:
                specificConfig = decoderConfig.code39
            case Code11:
                specificConfig = decoderConfig.code11
            case Msi:
                specificConfig = decoderConfig.msi
            case Codabar:
                specificConfig = decoderConfig.codabar
            case Pharmacode:
                specificConfig = decoderConfig.pharmacode
            case PharmacodeTwoTrack:
                specificConfig = decoderConfig.pharmacodeTwoTrack
            default:
                call.reject(
                    BarkoderPluginErrors.BARCODE_TYPE_NOT_SUPPORTED.errorMessage,
                    BarkoderPluginErrors.BARCODE_TYPE_NOT_SUPPORTED.errorCode
                )
                return
            }
            
            if specificConfig.setLengthRangeWithMinimum(Int32(min), maximum: Int32(max)) == 0 {
                call.resolve()
            } else {
                call.reject(
                    BarkoderPluginErrors.LENGTH_RANGE_NOT_VALID.errorMessage,
                    BarkoderPluginErrors.LENGTH_RANGE_NOT_VALID.errorCode
                )
            }
        }
    }
    
    @objc func setEncodingCharacterSet(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let characterSet = call.getString("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.encodingCharacterSet = characterSet
        }
        
        call.resolve()
    }
    
    @objc func setDecodingSpeed(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let index = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.decodingSpeed = DecodingSpeed.init(UInt32(index))
        }
        
        call.resolve()
    }
    
    @objc func setFormattingType(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let index = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.formatting = Formatting.init(UInt32(index))
        }
        
        call.resolve()
    }
        
    @objc func setCode11ChecksumType(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let index = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.code11.checksum = .init(UInt32(index))
        }
        
        call.resolve()
    }
    
    @objc func setMsiChecksumType(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let index = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.msi.checksum = .init(UInt32(index))
        }
        
        call.resolve()
    }
    
    @objc func setCode39ChecksumType(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let index = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.code39.checksum = .init(UInt32(index))
        }
        
        call.resolve()
    }
    
    @objc func setBarcodeTypeEnabled(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let arguments = call.options as? [String: Any],
              let enabled = arguments["enabled"] as? Bool,
              let typeRawValue = arguments["type"] as? UInt32 else {
            rejectInvalidArgument(call, "type, enabled")
            return
        }
        
        DispatchQueue.main.async {
            guard let decoderConfig = self.barkoderView.config?.decoderConfig else {
                call.reject(
                    BarkoderPluginErrors.BARKODER_VIEW_DESTROYED.errorMessage,
                    BarkoderPluginErrors.BARKODER_VIEW_DESTROYED.errorCode
                )
                return
            }

            guard let specificConfig = SpecificConfig(decoderType: .init(rawValue: typeRawValue)) else {
                call.reject(
                    BarkoderPluginErrors.BARCODE_TYPE_NOT_FOUNDED.errorMessage,
                    BarkoderPluginErrors.BARCODE_TYPE_NOT_FOUNDED.errorCode
                )
                return
            }
            
            switch specificConfig.decoderType() {
            case Aztec:
                decoderConfig.aztec.enabled = enabled
            case AztecCompact:
                decoderConfig.aztecCompact.enabled = enabled
            case QR:
                decoderConfig.qr.enabled = enabled
            case QRMicro:
                decoderConfig.qrMicro.enabled = enabled
            case Code128:
                decoderConfig.code128.enabled = enabled
            case Code93:
                decoderConfig.code93.enabled = enabled
            case Code39:
                decoderConfig.code39.enabled = enabled
            case Codabar:
                decoderConfig.codabar.enabled = enabled
            case Code11:
                decoderConfig.code11.enabled = enabled
            case Msi:
                decoderConfig.msi.enabled = enabled
            case UpcA:
                decoderConfig.upcA.enabled = enabled
            case UpcE:
                decoderConfig.upcE.enabled = enabled
            case UpcE1:
                decoderConfig.upcE1.enabled = enabled
            case Ean13:
                decoderConfig.ean13.enabled = enabled
            case Ean8:
                decoderConfig.ean8.enabled = enabled
            case PDF417:
                decoderConfig.pdf417.enabled = enabled
            case PDF417Micro:
                decoderConfig.pdf417Micro.enabled = enabled
            case Datamatrix:
                decoderConfig.datamatrix.enabled = enabled
            case Code25:
                decoderConfig.code25.enabled = enabled
            case Interleaved25:
                decoderConfig.interleaved25.enabled = enabled
            case ITF14:
                decoderConfig.itf14.enabled = enabled
            case IATA25:
                decoderConfig.iata25.enabled = enabled
            case Matrix25:
                decoderConfig.matrix25.enabled = enabled
            case Datalogic25:
                decoderConfig.datalogic25.enabled = enabled
            case COOP25:
                decoderConfig.coop25.enabled = enabled
            case Code32:
                decoderConfig.code32.enabled = enabled
            case Telepen:
                decoderConfig.telepen.enabled = enabled
            case Dotcode:
                decoderConfig.dotcode.enabled = enabled
            case IDDocument:
                decoderConfig.idDocument.enabled = enabled
            case Databar14:
                decoderConfig.databar14.enabled = enabled
            case DatabarLimited:
                decoderConfig.databarLimited.enabled = enabled
            case DatabarExpanded:
                decoderConfig.databarExpanded.enabled = enabled
            case PostalIMB:
                decoderConfig.postalIMB.enabled = enabled
            case Postnet:
                decoderConfig.postnet.enabled = enabled
            case Planet:
                decoderConfig.planet.enabled = enabled
            case AustralianPost:
                decoderConfig.australianPost.enabled = enabled
            case RoyalMail:
                decoderConfig.royalMail.enabled = enabled
            case KIX:
                decoderConfig.kix.enabled = enabled
            case JapanesePost:
                decoderConfig.japanesePost.enabled = enabled
            case MaxiCode:
                decoderConfig.maxiCode.enabled = enabled
            case OCRText:
                decoderConfig.ocrText.enabled = enabled
            case RMQR:
                decoderConfig.rmqr.enabled = enabled
            case Pharmacode:
                decoderConfig.pharmacode.enabled = enabled
            case PharmacodeTwoTrack:
                decoderConfig.pharmacodeTwoTrack.enabled = enabled
            case UPU4State:
                decoderConfig.upu4State.enabled = enabled
            case CanadaPost:
                decoderConfig.canadaPost.enabled = enabled
            case HanXin:
                decoderConfig.hanXin.enabled = enabled
            case Mailmark:
                decoderConfig.mailmark.enabled = enabled
            case CEPNet:
                decoderConfig.cepnet.enabled = enabled
            default:
                call.reject(
                    BarkoderPluginErrors.BARCODE_TYPE_NOT_FOUNDED.errorMessage,
                    BarkoderPluginErrors.BARCODE_TYPE_NOT_FOUNDED.errorCode
                )
                return
            }

            // Resolved here, after the type is known, so an unknown type only rejects
            call.resolve()
        }
    }
    
    @objc func setMulticodeCachingEnabled(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let multicodeCachingEnabled = call.getBool("enabled") else {
            rejectInvalidArgument(call, "enabled")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.setMulticodeCachingEnabled(multicodeCachingEnabled)
        }
        
        call.resolve()
    }
    
    @objc func setMulticodeCachingDuration(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let multicodeCachingDuration = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.setMulticodeCachingDuration(multicodeCachingDuration)
        }
        
        call.resolve()
    }
    
    @objc func setMaximumResultsCount(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let index = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.maximumResultsCount = Int32(index)
        }
        
        call.resolve()
    }
    
    @objc func setBarcodeThumbnailOnResultEnabled(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let enabled = call.getBool("enabled") else {
            rejectInvalidArgument(call, "enabled")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.barcodeThumbnailOnResult = enabled
        }
        
        call.resolve()
    }
    
    @objc func setThresholdBetweenDuplicatesScans(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let thresholdBetweenDuplicatesScans = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.thresholdBetweenDuplicatesScans = thresholdBetweenDuplicatesScans
        }
        
        call.resolve()
    }
    
    @objc func setResultConfirmationCount(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let resultConfirmationCount = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.resultConfirmationCount = resultConfirmationCount
        }
        
        call.resolve()
    }
    
    @objc func setResultConfirmationTimeoutMs(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let resultConfirmationTimeoutMs = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.resultConfirmationTimeoutMs = resultConfirmationTimeoutMs
        }
        
        call.resolve()
    }
    
    @objc func setResultConfirmationMinDurationMs(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let resultConfirmationMinDurationMs = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.resultConfirmationMinDurationMs = resultConfirmationMinDurationMs
        }
        
        call.resolve()
    }
    
    @objc func setUpcEanDeblurEnabled(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let enabled = call.getBool("enabled") else {
            rejectInvalidArgument(call, "enabled")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.upcEanDeblur = enabled
        }
        
        call.resolve()
    }
    
    @objc func setMisshaped1DEnabled(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let enabled = call.getBool("enabled") else {
            rejectInvalidArgument(call, "enabled")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.enableMisshaped1D = enabled
        }
        
        call.resolve()
    }
    
    @objc func setEnableVINRestrictions(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let enableVINRestrictions = call.getBool("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.enableVINRestrictions = enableVINRestrictions
        }
        
        call.resolve()
    }
    
    @objc func setDatamatrixDpmModeEnabled(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let enabled = call.getBool("enabled") else {
            rejectInvalidArgument(call, "enabled")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.datamatrix.dpmMode = enabled ? 1 : 0
        }
        
        call.resolve()
    }
    
    @objc func setQrDpmModeEnabled(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let enabled = call.getBool("enabled") else {
            rejectInvalidArgument(call, "enabled")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.qr.dpmMode = enabled ? 1 : 0
        }
        
        call.resolve()
    }
    
    @objc func setQrMicroDpmModeEnabled(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let enabled = call.getBool("enabled") else {
            rejectInvalidArgument(call, "enabled")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.qrMicro.dpmMode = enabled ? 1 : 0
        }
        
        call.resolve()
    }
    
    @objc func setQrMultiPartMergeEnabled(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let enabled = call.getBool("enabled") else {
            rejectInvalidArgument(call, "enabled")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.qr.multiPartMerge = enabled
        }
        
        call.resolve()
    }
    
    @objc func setIdDocumentMasterChecksumEnabled(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let enabled = call.getBool("enabled") else {
            rejectInvalidArgument(call, "enabled")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.idDocument.masterChecksum = StandardChecksum(rawValue: enabled == true ? 1 : 0)
        }
        
        call.resolve()
    }
    
    @objc func configureBarkoder(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        guard var barkoderConfigAsDictionary = call.getObject("barkoderConfig") else {
            rejectInvalidArgument(call, "barkoderConfig")
            return
        }

        guard let barkoderConfig = barkoderView.config else {
            call.reject(
                BarkoderPluginErrors.BARKODER_VIEW_DESTROYED.errorMessage,
                BarkoderPluginErrors.BARKODER_VIEW_DESTROYED.errorCode
            )
            return
        }
                
        let barkoderJsonData: Data
        
        // Changing values for colors from hexes to decimal values
        // Converting from Dictionary -> Data with utf8 encoding
        do {
            if let colorHexCode = barkoderConfigAsDictionary["roiLineColor"] as? String {
                barkoderConfigAsDictionary["roiLineColor"] = BarkoderUtil.parseColor(hexColor: colorHexCode)
            }
            
            if let colorHexCode = barkoderConfigAsDictionary["locationLineColor"] as? String {
                barkoderConfigAsDictionary["locationLineColor"] = BarkoderUtil.parseColor(hexColor: colorHexCode)
            }
            
            if let colorHexCode = barkoderConfigAsDictionary["roiOverlayBackgroundColor"] as? String {
                barkoderConfigAsDictionary["roiOverlayBackgroundColor"] = BarkoderUtil.parseColor(hexColor: colorHexCode)
            }
            
            if let colorHexCode = barkoderConfigAsDictionary["scanningIndicatorColor"] as? String {
                barkoderConfigAsDictionary["scanningIndicatorColor"] = BarkoderUtil.parseColor(hexColor: colorHexCode)
            }
            
            if let colorHexCode = barkoderConfigAsDictionary["selectedLocationColor"] as? String {
                barkoderConfigAsDictionary["selectedLocationColor"] = BarkoderUtil.parseColor(hexColor: colorHexCode)
            }

            if let colorHexCode = barkoderConfigAsDictionary["nonSelectedLocationColor"] as? String {
                barkoderConfigAsDictionary["nonSelectedLocationColor"] = BarkoderUtil.parseColor(hexColor: colorHexCode)
            }

            if let colorHexCode = barkoderConfigAsDictionary["headerTextColorSelected"] as? String {
                barkoderConfigAsDictionary["headerTextColorSelected"] = BarkoderUtil.parseColor(hexColor: colorHexCode)
            }

            if let colorHexCode = barkoderConfigAsDictionary["headerTextColorNonSelected"] as? String {
                barkoderConfigAsDictionary["headerTextColorNonSelected"] = BarkoderUtil.parseColor(hexColor: colorHexCode)
            }
            
            let sdkKeys = Dictionary(uniqueKeysWithValues: zip(
                [
                    "aztec", "aztecCompact", "qr", "qrMicro", "code128", "code93", "code39",
                    "codabar", "code11", "msi", "upcA", "upcE", "upcE1", "ean13", "ean8",
                    "pdf417", "pdf417Micro", "datamatrix", "code25", "interleaved25", "itf14",
                    "iata25", "matrix25", "datalogic25", "coop25", "code32", "telepen", "dotcode",
                    "idDocument", "databar14", "databarLimited", "databarExpanded",
                    "postalIMB", "postnet", "planet", "australianPost", "royalMail", "kix", "japanesePost", "maxiCode", "ocrText",
                    "rmqr", "pharmacode", "pharmacodeTwoTrack", "upu4State", "canadaPost", "hanXin", "mailmark", "cepnet",
                    "minLength", "maxLength", "threadsLimit", "roiX", "roiY", "roiWidth", "roiHeight"
                ],
                [
                    "Aztec", "Aztec Compact", "QR", "QR Micro", "Code 128", "Code 93", "Code 39",
                    "Codabar", "Code 11", "MSI", "Upc-A", "Upc-E", "Upc-E1", "Ean-13", "Ean-8",
                    "PDF 417", "PDF 417 Micro", "Datamatrix", "Code 25", "Interleaved 2 of 5", "ITF 14",
                    "IATA 25", "Matrix 25", "Datalogic 25", "COOP 25", "Code 32", "Telepen", "Dotcode",
                    "ID Document", "Databar 14", "Databar Limited", "Databar Expanded",
                    "Postal IMB", "Postnet", "Planet", "Australian Post", "Royal Mail", "KIX", "Japanese Post", "MaxiCode", "OCR Text",
                    "rMQR", "Pharmacode", "Pharmacode Two-Track", "UPU 4-State", "Canada Post", "Han Xin", "Mailmark", "CEPNet",
                    "minimumLength", "maximumLength", "maxThreads", "roi_x", "roi_y", "roi_w", "roi_h"
                ]
            ))
            
            barkoderJsonData = try JSONSerialization.data(
                withJSONObject: renameConfigKeys(barkoderConfigAsDictionary, sdkKeys: sdkKeys),
                options: .prettyPrinted
            )
        } catch {
            call.reject(
                BarkoderPluginErrors.BARKODER_CONFIG_IS_NOT_VALID.errorMessage,
                BarkoderPluginErrors.BARKODER_CONFIG_IS_NOT_VALID.errorCode
            )
            return
        }
        
        BarkoderHelper.applyConfigSettingsFromJson(
            barkoderConfig,
            jsonData: barkoderJsonData
        ) { [weak self] config, error in
            if let error = error {
                call.reject(
                    BarkoderPluginErrors.BARKODER_CONFIG_IS_NOT_VALID.errorMessage,
                    BarkoderPluginErrors.BARKODER_CONFIG_IS_NOT_VALID.errorCode
                )
            } else {
                DispatchQueue.main.async {
                    self?.barkoderView.config = config
                }
                call.resolve()
            }
        }
    }
    
    @objc func setUPCEexpandToUPCA(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let enabled = call.getBool("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.upcE.expandToUPCA = enabled
        }
        
        call.resolve()
    }

    @objc func setUPCE1expandToUPCA(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let enabled = call.getBool("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.upcE1.expandToUPCA = enabled
        }
        
        call.resolve()
    }

    @objc func setCustomOption(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let option = call.getString("option"),
              let value = call.getInt("value") else {
            rejectInvalidArgument(call, "option, value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.setcustomOption(option, value: Int32(value))
        }
        
        call.resolve()
    }
    
    @objc func setCustomOptionGlobal(_ call: CAPPluginCall) {
        guard let option = call.getString("option"),
              let value = call.getInt("value") else {
            rejectInvalidArgument(call, "option, value")
            return
        }
        
        DispatchQueue.main.async {
            Config.setcustomOptionGlobal(option, value: Int32(value))
        }

        call.resolve()
    }

    @objc func setMatchFilter(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getString("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.matchFilter = value
        }
        call.resolve()
    }

    @objc func setReturnOnlyMatchedResults(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getBool("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.returnOnlyMatchedResults = value
        }
        call.resolve()
    }

    @objc func setScanningIndicatorColor(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let hexColor = call.getString("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.scanningIndicatorColor = UIColor(hexString: hexColor, call: call)
        }
        
        call.resolve()
    }

    @objc func setScanningIndicatorWidth(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let width = call.getFloat("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.scanningIndicatorWidth = width
        }
        
        call.resolve()
    }

    @objc func setScanningIndicatorAnimation(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let animation = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.scanningIndicatorAnimation = animation
        }
        
        call.resolve()
    }

    @objc func setScanningIndicatorAlwaysVisible(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let visible = call.getBool("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.scanningIndicatorAlwaysVisible = visible
        }
        
        call.resolve()
    }
    
    @objc func setDynamicExposure(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let dynamicExposure = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.setDynamicExposure(dynamicExposure)
        }
        
        call.resolve()
    }
    
    @objc func setExposureCompensationSequence(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let values = call.getArray("values", NSNumber.self) else {
            rejectInvalidArgument(call, "values")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.setExposureCompensationSequence(values.map { $0.floatValue })
        }
        
        call.resolve()
    }
    
    @objc func setCentricFocusAndExposure(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let enabled = call.getBool("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.setCentricFocusAndExposure(enabled)
        }
        
        call.resolve()
    }
    
    @objc func setEnableComposite(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let enableComposite = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.enableComposite = Int32(enableComposite)
        }
        
        call.resolve()
    }
    
    @objc func setVideoStabilization(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let enabled = call.getBool("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.setVideoStabilization(enabled)
        }
        
        call.resolve()
    }
    
    @objc func setCamera(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getInt("value"),
              let cameraPosition = BarkoderView.BarkoderCameraPosition(rawValue: value) else {
            call.reject(
                BarkoderPluginErrors.INVALID_CAMERA_POSITION.errorMessage,
                BarkoderPluginErrors.INVALID_CAMERA_POSITION.errorCode
            )
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.setCamera(cameraPosition)
        }
        
        call.resolve()
    }

    @objc func setPreviewMirrored(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getBool("value") else {
            rejectInvalidArgument(call, "value")
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.previewMirrored = value
        }

        call.resolve()
    }
    
    @objc func setShowDuplicatesLocations(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let enabled = call.getBool("value") else {
            rejectInvalidArgument(call, "value")
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.config?.showDuplicatesLocations = enabled
        }

        call.resolve()
    }
    
    @objc func setARMode(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let index = call.getInt("value"),
              let mode = BarkoderARMode(rawValue: index) else {
            rejectInvalidArgument(call, "value")
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.arMode = mode
        }

        call.resolve()
    }

    @objc func setARResultDisappearanceDelayMs(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.resultDisappearanceDelayMs = value
        }

        call.resolve()
    }

    @objc func setARLocationTransitionSpeed(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getFloat("value") else {
            rejectInvalidArgument(call, "value")
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.locationTransitionSpeed = value
        }

        call.resolve()
    }

    @objc func setAROverlayRefresh(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let index = call.getInt("value"),
              let overlayRefresh = BarkoderAROverlayRefresh(rawValue: index) else {
            rejectInvalidArgument(call, "value")
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.overlayRefresh = overlayRefresh
        }

        call.resolve()
    }

    @objc func setARSelectedLocationColor(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let hex = call.getString("value") else {
            rejectInvalidArgument(call, "value")
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.selectedLocationColor = UIColor(hexString: hex, call: call)
        }

        call.resolve()
    }

    @objc func setARNonSelectedLocationColor(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let hex = call.getString("value") else {
            rejectInvalidArgument(call, "value")
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.nonSelectedLocationColor = UIColor(hexString: hex, call: call)
        }

        call.resolve()
    }

    @objc func setARSelectedLocationLineWidth(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let width = call.getFloat("value") else {
            rejectInvalidArgument(call, "value")
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.selectedLocationLineWidth = width
        }

        call.resolve()
    }

    @objc func setARNonSelectedLocationLineWidth(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let width = call.getFloat("value") else {
            rejectInvalidArgument(call, "value")
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.nonSelectedLocationLineWidth = width
        }

        call.resolve()
    }

    @objc func setARLocationType(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let index = call.getInt("value"),
              let type = BarkoderARLocationType(rawValue: index) else {
            rejectInvalidArgument(call, "value")
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.locationType = type
        }

        call.resolve()
    }

    @objc func setARDoubleTapToFreezeEnabled(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let enabled = call.getBool("enabled") else {
            rejectInvalidArgument(call, "enabled")
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.doubleTapToFreezeEnabled = enabled
        }

        call.resolve()
    }
    
    @objc func setARImageResultEnabled(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let enabled = call.getBool("enabled") else {
            rejectInvalidArgument(call, "enabled")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.imageResultEnabled = enabled
        }
        
        call.resolve()
    }
    
    @objc func setARBarcodeThumbnailOnResultEnabled(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let enabled = call.getBool("enabled") else {
            rejectInvalidArgument(call, "enabled")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.barcodeThumbnailOnResult = enabled
        }
        
        call.resolve()
    }
    
    @objc func setARResultLimit(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.resultLimit = value
        }
        call.resolve()
    }

    @objc func setARContinueScanningOnLimit(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let enabled = call.getBool("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.continueScanningOnLimit = enabled
        }
        call.resolve()
    }

    @objc func setAREmitResultsAtSessionEndOnly(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let enabled = call.getBool("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.emitResultsAtSessionEndOnly = enabled
        }
        call.resolve()
    }

    @objc func setARHeaderHeight(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let height = call.getFloat("value") else {
            rejectInvalidArgument(call, "value")
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.headerHeight = height
        }

        call.resolve()
    }

    @objc func setARHeaderShowMode(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let index = call.getInt("value"),
              let mode = BarkoderARHeaderShowMode(rawValue: index) else {
            rejectInvalidArgument(call, "value")
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.headerShowMode = mode
        }

        call.resolve()
    }

    @objc func setARHeaderMaxTextHeight(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getFloat("value") else {
            rejectInvalidArgument(call, "value")
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.headerMaxTextHeight = value
        }

        call.resolve()
    }

    @objc func setARHeaderMinTextHeight(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getFloat("value") else {
            rejectInvalidArgument(call, "value")
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.headerMinTextHeight = value
        }

        call.resolve()
    }

    @objc func setARHeaderTextColorSelected(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let hex = call.getString("value") else {
            rejectInvalidArgument(call, "value")
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.headerTextColorSelected = UIColor(hexString: hex, call: call)
        }

        call.resolve()
    }

    @objc func setARHeaderTextColorNonSelected(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let hex = call.getString("value") else {
            rejectInvalidArgument(call, "value")
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.headerTextColorNonSelected = UIColor(hexString: hex, call: call)
        }

        call.resolve()
    }

    @objc func setARHeaderHorizontalTextMargin(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getFloat("value") else {
            rejectInvalidArgument(call, "value")
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.headerHorizontalTextMargin = value
        }

        call.resolve()
    }

    @objc func setARHeaderVerticalTextMargin(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getFloat("value") else {
            rejectInvalidArgument(call, "value")
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.headerVerticalTextMargin = value
        }

        call.resolve()
    }

    @objc func setARHeaderTextFormat(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let format = call.getString("value") else {
            rejectInvalidArgument(call, "value")
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.headerTextFormat = format
        }

        call.resolve()
    }

    @objc func setARReturnOnlyMatchedResults(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getBool("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.returnOnlyMatchedResults = value
        }
        call.resolve()
    }

    @objc func setARDisplayOnlyMatchedResults(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getBool("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.displayOnlyMatchedResults = value
        }
        call.resolve()
    }
    
    @objc func configureCloseButton(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let arguments = call.options as? [String: Any],
              let visible = arguments["visible"] as? Bool,
              let positionX = arguments["positionX"] as? CGFloat,
              let positionY = arguments["positionY"] as? CGFloat,
              let iconSize = arguments["iconSize"] as? CGFloat,
              let tintColorHex = arguments["tintColor"] as? String,
              let backgroundColorHex = arguments["backgroundColor"] as? String,
              let cornerRadius = arguments["cornerRadius"] as? CGFloat,
              let padding = arguments["padding"] as? CGFloat,
              let useCustomIcon = arguments["useCustomIcon"] as? Bool,
              let base64customIcon = arguments["customIcon"] as? String
        else {
            rejectInvalidArgument(call, "visible, positionX, positionY, iconSize, tintColor, backgroundColor, cornerRadius, padding, useCustomIcon, customIcon")
            return
        }
        
        let position         = NSValue(cgPoint: CGPoint(x: positionX, y: positionY))
        let iconSizeNum      = NSNumber(value: Double(iconSize))
        let cornerRadiusNum  = NSNumber(value: Double(cornerRadius))
        let paddingNum       = NSNumber(value: Double(padding))
        let useCustomIconNum = NSNumber(value: useCustomIcon)
        
        let tintColor        = UIColor.fromHexOrNil(tintColorHex)
        let backgroundColor  = UIColor.fromHexOrNil(backgroundColorHex)

        let customImage = BarkoderUtil.image(fromBase64: base64customIcon)

        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            
            let onClose: (() -> Void) = { [weak self] in
                guard let self = self else { return }
                self.notifyListeners("barkoderCloseButtonTappedEvent", data: [:])
            }
            
            self.barkoderView.configureCloseButton(
                visible: visible,
                position: position,
                iconSize: iconSizeNum,
                tintColor: tintColor,
                backgroundColor: backgroundColor,
                cornerRadius: cornerRadiusNum,
                padding: paddingNum,
                useCustomIcon: useCustomIconNum,
                customIcon: customImage,
                onClose: onClose)
            
        }
        
        call.resolve()
    }
    
    @objc func configureFlashButton(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let arguments = call.options as? [String: Any],
              let visible = arguments["visible"] as? Bool,
              let positionX = arguments["positionX"] as? CGFloat,
              let positionY = arguments["positionY"] as? CGFloat,
              let iconSize = arguments["iconSize"] as? CGFloat,
              let tintColorHex = arguments["tintColor"] as? String,
              let backgroundColorHex = arguments["backgroundColor"] as? String,
              let cornerRadius = arguments["cornerRadius"] as? CGFloat,
              let padding = arguments["padding"] as? CGFloat,
              let useCustomIcon = arguments["useCustomIcon"] as? Bool,
              let base64customIconFlashOn = arguments["customIconFlashOn"] as? String,
              let base64customIconFlashOff = arguments["customIconFlashOff"] as? String
        else {
            rejectInvalidArgument(call, "visible, positionX, positionY, iconSize, tintColor, backgroundColor, cornerRadius, padding, useCustomIcon, customIconFlashOn, customIconFlashOff")
            return
        }
        
        let position         = NSValue(cgPoint: CGPoint(x: positionX, y: positionY))
        let iconSizeNum      = NSNumber(value: Double(iconSize))
        let cornerRadiusNum  = NSNumber(value: Double(cornerRadius))
        let paddingNum       = NSNumber(value: Double(padding))
        let useCustomIconNum = NSNumber(value: useCustomIcon)

        let tintColor        = UIColor.fromHexOrNil(tintColorHex)
        let backgroundColor  = UIColor.fromHexOrNil(backgroundColorHex)
        
        let customIconFlashOn = BarkoderUtil.image(fromBase64: base64customIconFlashOn)
        let customIconFlashOff = BarkoderUtil.image(fromBase64: base64customIconFlashOff)

        DispatchQueue.main.async {
            self.barkoderView.configureFlashButton(
                visible: visible,
                position: position,
                iconSize: iconSizeNum,
                tintColor: tintColor,
                backgroundColor: backgroundColor,
                cornerRadius: cornerRadiusNum,
                padding: paddingNum,
                useCustomIcon: useCustomIconNum,
                customIconFlashOn: customIconFlashOn,
                customIconFlashOff: customIconFlashOff
            )
        }
        
        call.resolve()
    }
    
    @objc func configureZoomButton(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let arguments = call.options as? [String: Any],
              let visible = arguments["visible"] as? Bool,
              let positionX = arguments["positionX"] as? CGFloat,
              let positionY = arguments["positionY"] as? CGFloat,
              let iconSize = arguments["iconSize"] as? CGFloat,
              let tintColorHex = arguments["tintColor"] as? String,
              let backgroundColorHex = arguments["backgroundColor"] as? String,
              let cornerRadius = arguments["cornerRadius"] as? CGFloat,
              let padding = arguments["padding"] as? CGFloat,
              let useCustomIcon = arguments["useCustomIcon"] as? Bool,
              let base64customIconZoomedIn = arguments["customIconZoomedIn"] as? String,
              let base64customIconZoomedOut = arguments["customIconZoomedOut"] as? String,
              let zoomedInFactor = arguments["zoomedInFactor"] as? CGFloat,
              let zoomedOutFactor = arguments["zoomedOutFactor"] as? CGFloat
        else {
            rejectInvalidArgument(call, "visible, positionX, positionY, iconSize, tintColor, backgroundColor, cornerRadius, padding, useCustomIcon, customIconZoomedIn, customIconZoomedOut, zoomedInFactor, zoomedOutFactor")
            return
        }
        
        let position         = NSValue(cgPoint: CGPoint(x: positionX, y: positionY))
        let iconSizeNum      = NSNumber(value: Double(iconSize))
        let cornerRadiusNum  = NSNumber(value: Double(cornerRadius))
        let paddingNum       = NSNumber(value: Double(padding))
        let zoomedInFactorNum      = NSNumber(value: Double(zoomedInFactor))
        let zoomedOutFactorNum       = NSNumber(value: Double(zoomedOutFactor))
        let useCustomIconNum = NSNumber(value: useCustomIcon)
        
        let tintColor        = UIColor.fromHexOrNil(tintColorHex)
        let backgroundColor  = UIColor.fromHexOrNil(backgroundColorHex)
        
        let customIconZoomedIn = BarkoderUtil.image(fromBase64: base64customIconZoomedIn)
        let customIconZoomedOut = BarkoderUtil.image(fromBase64: base64customIconZoomedOut)

        DispatchQueue.main.async {
            self.barkoderView.configureZoomButton(
                visible: visible,
                position: position,
                iconSize: iconSizeNum,
                tintColor: tintColor,
                backgroundColor: backgroundColor,
                cornerRadius: cornerRadiusNum,
                padding: paddingNum,
                useCustomIcon: useCustomIconNum,
                customIconZoomedIn: customIconZoomedIn,
                customIconZoomedOut: customIconZoomedOut,
                zoomedInFactor: zoomedInFactorNum,
                zoomedOutFactor: zoomedOutFactorNum
            )
        }
        
        call.resolve()
    }
    
    @objc func selectVisibleBarcodes(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.selectVisibleBarcodes()
        }
        
        call.resolve()
    }
    
    @objc func resetARCache(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.resetARCache()
        }
        
        call.resolve()
    }
    
    @objc func setPowerSavingMode(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.config?.powerSavingMode = value
        }

        call.resolve()
    }
    
    
    @objc func setLocationCornerRadius(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getFloat("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.locationCornerRadius = value
        }
        
        call.resolve()
    }
    
    @objc func setShowFrameCandidates(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getBool("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.showFrameCandidates = value
        }
        
        call.resolve()
    }
    
    @objc func setAutoBoostEnabled(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getBool("enabled") else {
            rejectInvalidArgument(call, "enabled")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.autoBoostEnabled = value
        }
        
        call.resolve()
    }
    
    @objc func setResultConfirmationResetOnNewBarcodeMs(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.resultConfirmationResetOnNewBarcodeMs = value
        }
        
        call.resolve()
    }
    
    @objc func setScanLayout(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getString("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.scanLayout = value
        }
        
        call.resolve()
    }
    
    @objc func setARUseGyroscope(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getBool("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.useGyroscope = value
        }
        
        call.resolve()
    }
    
    @objc func setARHideOutsideScanArea(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getBool("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.hideOutsideScanArea = value
        }
        
        call.resolve()
    }
    
    @objc func setARCornerRadius(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getFloat("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.cornerRadius = value
        }
        
        call.resolve()
    }
    
    @objc func setARScanLayoutAutoAccept(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getBool("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.scanLayoutAutoAccept = value
        }
        
        call.resolve()
    }
    
    @objc func setARScanLayoutTextInside(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getBool("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.scanLayoutTextInside = value
        }
        
        call.resolve()
    }
    
    @objc func setARLocationTransitionAcceleration(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getFloat("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.locationTransitionAcceleration = value
        }
        
        call.resolve()
    }
    
    @objc func setARLocationTransitionDeceleration(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getFloat("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.locationTransitionDeceleration = value
        }
        
        call.resolve()
    }
    
    @objc func setARAppearDurationMs(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.appearDurationMs = value
        }
        
        call.resolve()
    }
    
    @objc func setARAppearStartPercent(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.appearStartPercent = value
        }
        
        call.resolve()
    }
    
    @objc func setARAppearCurve(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.appearCurve = value
        }
        
        call.resolve()
    }
    
    @objc func setARRevealMaxSpeedPercent(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getFloat("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.revealMaxSpeedPercent = value
        }
        
        call.resolve()
    }
    
    @objc func setARGlideMaxJump(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getFloat("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.glideMaxJump = value
        }
        
        call.resolve()
    }
    
    @objc func setARSkipTrackedRegions(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getBool("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.skipTrackedRegions = value
        }
        
        call.resolve()
    }
    
    @objc func setARSkipRefreshMs(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.skipRefreshMs = value
        }
        
        call.resolve()
    }
    
    @objc func setARSkipMaxResults(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.skipMaxResults = value
        }
        
        call.resolve()
    }
    
    @objc func setARSkipMaxSpeedPercent(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getFloat("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.skipMaxSpeedPercent = value
        }
        
        call.resolve()
    }
    
    @objc func setARSkipLookWhileMoving(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getBool("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.skipLookWhileMoving = value
        }
        
        call.resolve()
    }
    
    @objc func setARShowSkippedShade(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getBool("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.showSkippedShade = value
        }
        
        call.resolve()
    }
    
    @objc func setARPredictionMaxMs(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.predictionMaxMs = value
        }
        
        call.resolve()
    }

    @objc func setARDecodingTimeoutMs(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.arConfig.decodingTimeoutMs = value
        }
        
        call.resolve()
    }
    
    @objc func setQrEffort(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.qr.effort = Int32(value)
        }
        
        call.resolve()
    }
    
    @objc func setQrSmartGrid(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.qr.smartGrid = Int32(value)
        }
        
        call.resolve()
    }
    
    @objc func setQrDeblur(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.qr.deblur = Int32(value)
        }
        
        call.resolve()
    }
    
    @objc func setDatamatrixEffort(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.datamatrix.effort = Int32(value)
        }
        
        call.resolve()
    }
    
    @objc func setDatamatrixSmartGrid(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.datamatrix.smartGrid = Int32(value)
        }
        
        call.resolve()
    }
    
    @objc func setDatamatrixDeblur(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.datamatrix.deblur = Int32(value)
        }
        
        call.resolve()
    }
    
    @objc func setPdf417Effort(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.pdf417.effort = Int32(value)
        }
        
        call.resolve()
    }
    
    @objc func setPdf417Deblur(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.pdf417.deblur = Int32(value)
        }
        
        call.resolve()
    }
    
    @objc func setAztecSmartGrid(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.aztec.smartGrid = Int32(value)
        }
        
        call.resolve()
    }
    
    @objc func setAztecDeblur(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.aztec.deblur = Int32(value)
        }
        
        call.resolve()
    }
    
    @objc func setCode128Deblur(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.code128Deblur = Int32(value)
        }
        
        call.resolve()
    }

    @objc func setDecodingTimeoutMs(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.decodingTimeoutMs = Int32(value)
        }
        
        call.resolve()
    }
    
    @objc func checkScanLayout(_ call: CAPPluginCall) {
        guard let layout = call.getString("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        call.resolve(["error": Config.checkScanLayout(layout)])
    }
    
    @objc func resetScanLayout(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.resetScanLayout()
        }
        
        call.resolve()
    }
    
    @objc func acceptScanLayout(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.acceptScanLayout()
        }
        
        call.resolve()
    }
    
    @objc func configureScanLayoutButtons(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        var frame: NSValue?
        if let frameObject = call.getObject("frame") {
            guard let x = frameObject["x"] as? Double,
                  let y = frameObject["y"] as? Double,
                  let width = frameObject["width"] as? Double,
                  let height = frameObject["height"] as? Double else {
                rejectInvalidArgument(call, "frame")
                return
            }
            frame = NSValue(cgRect: CGRect(x: x, y: y, width: width, height: height))
        }
        
        // An option left out keeps the SDK's default
        let visible = call.getBool("visible") ?? true
        let resetTitle = call.getString("resetTitle")
        let acceptTitle = call.getString("acceptTitle")
        let resetIcon = BarkoderUtil.image(fromBase64: call.getString("resetIcon"))
        let acceptIcon = BarkoderUtil.image(fromBase64: call.getString("acceptIcon"))
        let titleColor = UIColor.fromHexOrNil(call.getString("titleColor"))
        let resetColor = UIColor.fromHexOrNil(call.getString("resetColor"))
        let acceptColorWaiting = UIColor.fromHexOrNil(call.getString("acceptColorWaiting"))
        let acceptColorRequired = UIColor.fromHexOrNil(call.getString("acceptColorRequired"))
        let acceptColorComplete = UIColor.fromHexOrNil(call.getString("acceptColorComplete"))
        let cornerRadius = call.getDouble("cornerRadius").map { NSNumber(value: $0) }
        
        DispatchQueue.main.async {
            self.barkoderView.configureScanLayoutButtons(
                visible: visible,
                frame: frame,
                resetTitle: resetTitle,
                acceptTitle: acceptTitle,
                resetIcon: resetIcon,
                acceptIcon: acceptIcon,
                titleColor: titleColor,
                resetColor: resetColor,
                acceptColorWaiting: acceptColorWaiting,
                acceptColorRequired: acceptColorRequired,
                acceptColorComplete: acceptColorComplete,
                cornerRadius: cornerRadius
            ) { [weak self] state in
                self?.notifyListeners("barkoderScanLayoutStateChangedEvent", data: BarkoderUtil.scanLayoutStateToJson(state))
            }
            
            call.resolve()
        }
    }
    
    @objc func setRoiExposureMetering(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let value = call.getInt("value") else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.setROIExposureMetering(sizePercent: value)
        }
        
        call.resolve()
    }
    
    @objc func setOcrTextLanguages(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let languages = call.getArray("value", String.self) else {
            rejectInvalidArgument(call, "value")
            return
        }
        
        DispatchQueue.main.async {
            self.barkoderView.config?.decoderConfig?.ocrText.languages = languages
        }
        
        call.resolve()
    }
    
    @objc func addMLModelFile(_ call: CAPPluginCall) {
        guard let type = mlModelType(call), let path = call.getString("path") else {
            rejectInvalidArgument(call, "type, path")
            return
        }
        
        var error: NSString?
        let result = Config.addMLModelFile(type, path: path, name: call.getString("name"), error: &error)
        call.resolve(mlModelResult(result, error))
    }
    
    @objc func addMLModelData(_ call: CAPPluginCall) {
        guard let type = mlModelType(call), let base64 = call.getString("base64") else {
            rejectInvalidArgument(call, "type, base64")
            return
        }
        
        guard let data = Data(base64Encoded: base64, options: .ignoreUnknownCharacters) else {
            rejectInvalidArgument(call, "base64")
            return
        }
        
        var error: NSString?
        let result = Config.addMLModelData(type, data: data, name: call.getString("name"), error: &error)
        call.resolve(mlModelResult(result, error))
    }
    
    @objc func addMLModelFolder(_ call: CAPPluginCall) {
        guard let type = mlModelType(call), let path = call.getString("path") else {
            rejectInvalidArgument(call, "type, path")
            return
        }
        
        var error: NSString?
        let result = Config.addMLModelFolder(type, path: path, error: &error)
        call.resolve(mlModelResult(result, error))
    }
    
    @objc func setMLModel(_ call: CAPPluginCall) {
        guard let type = mlModelType(call), let index = call.getInt("index") else {
            rejectInvalidArgument(call, "type, index")
            return
        }
        
        var error: NSString?
        let result = Config.setMLModel(type, index: Int32(index), error: &error)
        call.resolve(mlModelResult(result, error))
    }
    
    @objc func setMLModelByName(_ call: CAPPluginCall) {
        guard let type = mlModelType(call), let name = call.getString("name") else {
            rejectInvalidArgument(call, "type, name")
            return
        }
        
        var error: NSString?
        let result = Config.setMLModelByName(type, name: name, error: &error)
        call.resolve(mlModelResult(result, error))
    }
}

// MARK: - Getters

extension BarkoderPlugin {
    
    @objc func isFlashAvailable(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.isFlashAvailable { flashAvailable in
                call.resolve(["isFlashAvailable": flashAvailable])
            }
        }
    }
    
    @objc func isCloseSessionOnResultEnabled(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["isCloseSessionOnResultEnabled": barkoderView.config?.closeSessionOnResultEnabled as Any])
    }
    
    @objc func isImageResultEnabled(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["isImageResultEnabled": barkoderView.config?.imageResultEnabled as Any])
    }
    
    @objc func isLocationInImageResultEnabled(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["isLocationInImageResultEnabled": barkoderView.config?.locationInImageResultEnabled as Any])
    }
    
    @objc func isLocationInPreviewEnabled(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["isLocationInPreviewEnabled": barkoderView.config?.locationInPreviewEnabled as Any])
    }
    
    @objc func isPinchToZoomEnabled(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["isPinchToZoomEnabled": barkoderView.config?.pinchToZoomEnabled as Any])
    }

    @objc func isPreviewMirrored(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["isPreviewMirrored": barkoderView.previewMirrored])
    }
    
    @objc func isRegionOfInterestVisible(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["isRegionOfInterestVisible": barkoderView.config?.regionOfInterestVisible as Any])
    }
    
    @objc func isBeepOnSuccessEnabled(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["isBeepOnSuccessEnabled": barkoderView.config?.beepOnSuccessEnabled as Any])
    }
    
    @objc func isVibrateOnSuccessEnabled(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["isVibrateOnSuccessEnabled": barkoderView.config?.vibrateOnSuccessEnabled as Any])
    }
    
    @objc func getVersion(_ call: CAPPluginCall) {
        call.resolve(["version": iBarkoder.GetVersion() as Any])
    }
    
    @objc func getLibVersion(_ call: CAPPluginCall) {
        call.resolve(["libVersion": iBarkoder.getLibVersion() as Any])
    }
    
    @objc func getLocationLineColorHex(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["locationLineColorHex": barkoderView.config?.locationLineColor.toHex() as Any])
    }
    
    @objc func getRoiLineColorHex(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["roiLineColorHex": barkoderView.config?.roiLineColor.toHex() as Any])
    }
    
    @objc func getRoiOverlayBackgroundColorHex(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["roiOverlayBackgroundColorHex": barkoderView.config?.roiOverlayBackgroundColor.toHex() as Any])
    }

    @objc func getRoiCenterMark(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["roiCenterMark": barkoderView.config?.roiCenterMark.rawValue as Any])
    }
    
    @objc func getMaxZoomFactor(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        DispatchQueue.main.async {
            self.barkoderView.getMaxZoomFactor { maxZoomFactor in
                call.resolve(["maxZoomFactor": maxZoomFactor])
            }
        }
    }
    
    @objc func getCurrentZoomFactor(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["currentZoomFactor": barkoderView.getCurrentZoomFactor() as Any])
    }
    
    @objc func getLocationLineWidth(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["locationLineWidth": barkoderView.config?.locationLineWidth as Any])
    }
    
    @objc func getRoiLineWidth(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["roiLineWidth": barkoderView.config?.roiLineWidth as Any])
    }
    
    @objc func getRegionOfInterest(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        guard let roi = barkoderView.config?.getRegionOfInterest() else {
            call.reject(
                BarkoderPluginErrors.BARKODER_CONFIG_IS_NOT_VALID.errorMessage,
                BarkoderPluginErrors.BARKODER_CONFIG_IS_NOT_VALID.errorCode
            )
            return
        }
        
        call.resolve(["roiX": roi.minX, "roiY": roi.minY, "roiWidth": roi.width, "roiHeight": roi.height])
    }
    
    @objc func getBarcodeTypeLengthRange(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let typeRawValue = call.getInt("type") else {
            rejectInvalidArgument(call, "type")
            return
        }
        
        DispatchQueue.main.async {
            
            guard let decoderConfig = self.barkoderView.config?.decoderConfig else {
                return
            }
            
            guard let specificConfig = SpecificConfig(decoderType: .init(rawValue: UInt32(typeRawValue))) else {
                call.reject(
                    BarkoderPluginErrors.BARCODE_TYPE_NOT_FOUNDED.errorMessage,
                    BarkoderPluginErrors.BARCODE_TYPE_NOT_FOUNDED.errorCode
                )
                return
            }
            
            switch specificConfig.decoderType() {
            case Code128:
                call.resolve([decoderConfig.code128.typeName(): [decoderConfig.code128.minimumLength, decoderConfig.code128.maximumLength] as Any])
            case Code93:
                call.resolve([decoderConfig.code93.typeName(): [decoderConfig.code93.minimumLength, decoderConfig.code93.maximumLength] as Any])
            case Code11:
                call.resolve([decoderConfig.code11.typeName(): [decoderConfig.code11.minimumLength, decoderConfig.code11.maximumLength] as Any])
            case Msi:
                call.resolve([decoderConfig.msi.typeName(): [decoderConfig.msi.minimumLength, decoderConfig.msi.maximumLength] as Any])
            case Codabar:
                call.resolve([decoderConfig.codabar.typeName(): [decoderConfig.codabar.minimumLength, decoderConfig.codabar.maximumLength] as Any])
            case Code39:
                call.resolve([decoderConfig.code39.typeName(): [decoderConfig.code39.minimumLength, decoderConfig.code39.maximumLength] as Any])
            case Pharmacode:
                call.resolve([decoderConfig.pharmacode.typeName(): [decoderConfig.pharmacode.minimumLength, decoderConfig.pharmacode.maximumLength] as Any])
            case PharmacodeTwoTrack:
                call.resolve([decoderConfig.pharmacodeTwoTrack.typeName(): [decoderConfig.pharmacodeTwoTrack.minimumLength, decoderConfig.pharmacodeTwoTrack.maximumLength] as Any])
            default:
                call.reject(
                    BarkoderPluginErrors.BARCODE_TYPE_NOT_SUPPORTED.errorMessage,
                    BarkoderPluginErrors.BARCODE_TYPE_NOT_SUPPORTED.errorCode
                )
            }
        }
    }
    
    @objc func getMsiChecksumType(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["msiChecksumType": barkoderView.config?.decoderConfig?.msi.checksum.rawValue as Any])
    }
    
    @objc func getCode39ChecksumType(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["code39ChecksumType": barkoderView.config?.decoderConfig?.code39.checksum.rawValue as Any])
    }
    
    @objc func getCode11ChecksumType(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["code11ChecksumType": barkoderView.config?.decoderConfig?.code11.checksum.rawValue as Any])
    }
    
    @objc func getEncodingCharacterSet(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["encodingCharacterSet": barkoderView.config?.decoderConfig?.encodingCharacterSet as Any])
    }
    
    @objc func getDecodingSpeed(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["decodingSpeed": barkoderView.config?.decoderConfig?.decodingSpeed.rawValue as Any])
    }
    
    @objc func getFormattingType(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["formattingType": barkoderView.config?.decoderConfig?.formatting.rawValue as Any])
    }
    
    @objc func getThreadsLimit(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["threadsLimit": barkoderView.config?.getThreadsLimit() as Any])
    }
    
    @objc func getMaximumResultsCount(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["maximumResultsCount": barkoderView.config?.decoderConfig?.maximumResultsCount as Any])
    }
    
    @objc func isBarcodeTypeEnabled(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let typeRawValue = call.getInt("type") else {
            rejectInvalidArgument(call, "type")
            return
        }
        
        DispatchQueue.main.async {
            
            guard let decoderConfig = self.barkoderView.config?.decoderConfig else {
                return
            }
            
            guard let specificConfig = SpecificConfig(decoderType: .init(rawValue: UInt32(typeRawValue))) else {
                call.reject(
                    BarkoderPluginErrors.BARCODE_TYPE_NOT_FOUNDED.errorMessage,
                    BarkoderPluginErrors.BARCODE_TYPE_NOT_FOUNDED.errorCode
                )
                return
            }
            
            switch specificConfig.decoderType() {
            case Aztec:
                call.resolve([decoderConfig.aztec.typeName(): decoderConfig.aztec.enabled])
            case AztecCompact:
                call.resolve([decoderConfig.aztecCompact.typeName(): decoderConfig.aztecCompact.enabled])
            case QR:
                call.resolve([decoderConfig.qr.typeName(): decoderConfig.qr.enabled])
            case QRMicro:
                call.resolve([decoderConfig.qrMicro.typeName(): decoderConfig.qrMicro.enabled])
            case Code128:
                call.resolve([decoderConfig.code128.typeName(): decoderConfig.code128.enabled])
            case Code93:
                call.resolve([decoderConfig.code93.typeName(): decoderConfig.code93.enabled])
            case Code39:
                call.resolve([decoderConfig.code39.typeName(): decoderConfig.code39.enabled])
            case Codabar:
                call.resolve([decoderConfig.codabar.typeName(): decoderConfig.codabar.enabled])
            case Code11:
                call.resolve([decoderConfig.code11.typeName(): decoderConfig.code11.enabled])
            case Msi:
                call.resolve([decoderConfig.msi.typeName(): decoderConfig.msi.enabled])
            case UpcA:
                call.resolve([decoderConfig.upcA.typeName(): decoderConfig.upcA.enabled])
            case UpcE:
                call.resolve([decoderConfig.upcE.typeName(): decoderConfig.upcE.enabled])
            case UpcE1:
                call.resolve([decoderConfig.upcE1.typeName(): decoderConfig.upcE1.enabled])
            case Ean13:
                call.resolve([decoderConfig.ean13.typeName(): decoderConfig.ean13.enabled])
            case Ean8:
                call.resolve([decoderConfig.ean8.typeName(): decoderConfig.ean8.enabled])
            case PDF417:
                call.resolve([decoderConfig.pdf417.typeName(): decoderConfig.pdf417.enabled])
            case PDF417Micro:
                call.resolve([decoderConfig.pdf417Micro.typeName(): decoderConfig.pdf417Micro.enabled])
            case Datamatrix:
                call.resolve([decoderConfig.datamatrix.typeName(): decoderConfig.datamatrix.enabled])
            case Code25:
                call.resolve([decoderConfig.code25.typeName(): decoderConfig.code25.enabled])
            case Interleaved25:
                call.resolve([decoderConfig.interleaved25.typeName(): decoderConfig.interleaved25.enabled])
            case ITF14:
                call.resolve([decoderConfig.itf14.typeName(): decoderConfig.itf14.enabled])
            case IATA25:
                call.resolve([decoderConfig.iata25.typeName(): decoderConfig.iata25.enabled])
            case Matrix25:
                call.resolve([decoderConfig.matrix25.typeName(): decoderConfig.matrix25.enabled])
            case Datalogic25:
                call.resolve([decoderConfig.datalogic25.typeName(): decoderConfig.datalogic25.enabled])
            case COOP25:
                call.resolve([decoderConfig.coop25.typeName(): decoderConfig.coop25.enabled])
            case Code32:
                call.resolve([decoderConfig.code32.typeName(): decoderConfig.code32.enabled])
            case Telepen:
                call.resolve([decoderConfig.telepen.typeName(): decoderConfig.telepen.enabled])
            case Dotcode:
                call.resolve([decoderConfig.dotcode.typeName(): decoderConfig.dotcode.enabled])
            case IDDocument:
                call.resolve([decoderConfig.idDocument.typeName(): decoderConfig.idDocument.enabled])
            case Databar14:
                call.resolve([decoderConfig.databar14.typeName(): decoderConfig.databar14.enabled])
            case DatabarLimited:
                call.resolve([decoderConfig.databarLimited.typeName(): decoderConfig.databarLimited.enabled])
            case DatabarExpanded:
                call.resolve([decoderConfig.databarExpanded.typeName(): decoderConfig.databarExpanded.enabled])
            case PostalIMB:
                call.resolve([decoderConfig.postalIMB.typeName(): decoderConfig.postalIMB.enabled])
            case Postnet:
                call.resolve([decoderConfig.postnet.typeName(): decoderConfig.postnet.enabled])
            case Planet:
                call.resolve([decoderConfig.planet.typeName(): decoderConfig.planet.enabled])
            case AustralianPost:
                call.resolve([decoderConfig.australianPost.typeName(): decoderConfig.australianPost.enabled])
            case RoyalMail:
                call.resolve([decoderConfig.royalMail.typeName(): decoderConfig.royalMail.enabled])
            case KIX:
                call.resolve([decoderConfig.kix.typeName(): decoderConfig.kix.enabled])
            case JapanesePost:
                call.resolve([decoderConfig.japanesePost.typeName(): decoderConfig.japanesePost.enabled])
            case MaxiCode:
                call.resolve([decoderConfig.maxiCode.typeName(): decoderConfig.maxiCode.enabled])
            case OCRText:
                call.resolve([decoderConfig.ocrText.typeName(): decoderConfig.ocrText.enabled])
            case RMQR:
                call.resolve([decoderConfig.rmqr.typeName(): decoderConfig.rmqr.enabled])
            case Pharmacode:
                call.resolve([decoderConfig.pharmacode.typeName(): decoderConfig.pharmacode.enabled])
            case PharmacodeTwoTrack:
                call.resolve([decoderConfig.pharmacodeTwoTrack.typeName(): decoderConfig.pharmacodeTwoTrack.enabled])
            case UPU4State:
                call.resolve([decoderConfig.upu4State.typeName(): decoderConfig.upu4State.enabled])
            case CanadaPost:
                call.resolve([decoderConfig.canadaPost.typeName(): decoderConfig.canadaPost.enabled])
            case HanXin:
                call.resolve([decoderConfig.hanXin.typeName(): decoderConfig.hanXin.enabled])
            case Mailmark:
                call.resolve([decoderConfig.mailmark.typeName(): decoderConfig.mailmark.enabled])
            case CEPNet:
                call.resolve([decoderConfig.cepnet.typeName(): decoderConfig.cepnet.enabled])
            default:
                call.reject(
                    BarkoderPluginErrors.BARCODE_TYPE_NOT_FOUNDED.errorMessage,
                    BarkoderPluginErrors.BARCODE_TYPE_NOT_FOUNDED.errorCode
                )
            }
        }
    }
    
    @objc func getMulticodeCachingEnabled(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["multicodeCachingEnabled": barkoderView.config?.getMulticodeCachingEnabled() as Any])
    }
    
    @objc func getMulticodeCachingDuration(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["multicodeCachingDuration": barkoderView.config?.getMulticodeCachingDuration() as Any])
    }
    
    @objc func isUpcEanDeblurEnabled(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["isUpcEanDeblurEnabled": barkoderView.config?.decoderConfig?.upcEanDeblur as Any])
    }
    
    @objc func isMisshaped1DEnabled(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["isMisshaped1DEnabled": barkoderView.config?.decoderConfig?.enableMisshaped1D as Any])
    }
    
    @objc func isBarcodeThumbnailOnResultEnabled(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["isBarcodeThumbnailOnResultEnabled": barkoderView.config?.barcodeThumbnailOnResult as Any])
    }
    
    @objc func getThresholdBetweenDuplicatesScans(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["thresholdBetweenDuplicatesScans": barkoderView.config?.thresholdBetweenDuplicatesScans as Any])
    }
    
    @objc func getResultConfirmationCount(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["resultConfirmationCount": barkoderView.config?.resultConfirmationCount as Any])
    }
    
    @objc func getResultConfirmationTimeoutMs(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["resultConfirmationTimeoutMs": barkoderView.config?.resultConfirmationTimeoutMs as Any])
    }
    
    @objc func getResultConfirmationMinDurationMs(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["resultConfirmationMinDurationMs": barkoderView.config?.resultConfirmationMinDurationMs as Any])
    }
    
    @objc func isVINRestrictionsEnabled(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["isVINRestrictionsEnabled": barkoderView.config?.decoderConfig?.enableVINRestrictions as Any])
    }
    
    @objc func getBarkoderResolution(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["barkoderResolution": barkoderView.config?.barkoderResolution.rawValue as Any])
    }
    
    @objc func isDatamatrixDpmModeEnabled(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["isDatamatrixDpmModeEnabled": barkoderView.config?.decoderConfig?.datamatrix.dpmMode == 1 ? true : false as Any])
    }
    
    @objc func isQrDpmModeEnabled(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["isQrDpmModeEnabled": barkoderView.config?.decoderConfig?.qr.dpmMode == 1 ? true : false as Any])
    }
    
    @objc func isQrMicroDpmModeEnabled(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["isQrMicroDpmModeEnabled": barkoderView.config?.decoderConfig?.qrMicro.dpmMode == 1 ? true : false as Any])
    }
    
    @objc func isQrMultiPartMergeEnabled(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["isQrMultiPartMergeEnabled": barkoderView.config?.decoderConfig?.qr.multiPartMerge as Any])
    }
    
    @objc func isIdDocumentMasterChecksumEnabled(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["isIdDocumentMasterChecksumEnabled": barkoderView.config?.decoderConfig?.idDocument.masterChecksum.rawValue == 1 ? true : false as Any])
    }

    @objc func getMatchFilter(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["matchFilter": barkoderView.config?.decoderConfig?.matchFilter as Any])
    }

    @objc func getReturnOnlyMatchedResults(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["returnOnlyMatchedResults": barkoderView.config?.decoderConfig?.returnOnlyMatchedResults as Any])
    }
    
    @objc func getScanningIndicatorColorHex(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["scanningIndicatorColorHex": barkoderView.config?.scanningIndicatorColor.toHex() as Any])
    }
    
    @objc func getScanningIndicatorWidth(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["scanningIndicatorWidth": barkoderView.config?.scanningIndicatorWidth as Any])
    }
    
    @objc func getScanningIndicatorAnimation(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["scanningIndicatorAnimation": barkoderView.config?.scanningIndicatorAnimation as Any])
    }
    
    @objc func isScanningIndicatorAlwaysVisible(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["isScanningIndicatorAlwaysVisible": barkoderView.config?.scanningIndicatorAlwaysVisible as Any])
    }
    
    @objc func getShowDuplicatesLocations(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["showDuplicatesLocations": barkoderView.config?.showDuplicatesLocations as Any])
    }
    
    @objc func getARMode(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arMode": barkoderView.config?.arConfig.arMode.rawValue as Any])
    }

    @objc func getARResultDisappearanceDelayMs(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arResultDisappearanceDelayMs": barkoderView.config?.arConfig.resultDisappearanceDelayMs as Any])
    }

    @objc func getARLocationTransitionSpeed(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arLocationTransitionSpeed": barkoderView.config?.arConfig.locationTransitionSpeed as Any])
    }

    @objc func getAROverlayRefresh(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arOverlayRefresh": barkoderView.config?.arConfig.overlayRefresh.rawValue as Any])
    }

    @objc func getARSelectedLocationColor(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arSelectedLocationColor": barkoderView.config?.arConfig.selectedLocationColor.toHex() as Any])
    }

    @objc func getARNonSelectedLocationColor(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arNonSelectedLocationColor": barkoderView.config?.arConfig.nonSelectedLocationColor.toHex() as Any])
    }

    @objc func getARSelectedLocationLineWidth(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arSelectedLocationLineWidth": barkoderView.config?.arConfig.selectedLocationLineWidth as Any])
    }

    @objc func getARNonSelectedLocationLineWidth(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arNonSelectedLocationLineWidth": barkoderView.config?.arConfig.nonSelectedLocationLineWidth as Any])
    }

    @objc func getARLocationType(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arLocationType": barkoderView.config?.arConfig.locationType.rawValue as Any])
    }

    @objc func isARDoubleTapToFreezeEnabled(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["isARDoubleTapToFreezeEnabled": barkoderView.config?.arConfig.doubleTapToFreezeEnabled as Any])
    }
    
    @objc func isARImageResultEnabled(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["isARImageResultEnabled": barkoderView.config?.arConfig.imageResultEnabled as Any])
    }
    
    @objc func isARBarcodeThumbnailOnResultEnabled(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["isARBarcodeThumbnailOnResultEnabled": barkoderView.config?.arConfig.barcodeThumbnailOnResult as Any])
    }
    
    @objc func getARResultLimit(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arResultLimit": barkoderView.config?.arConfig.resultLimit as Any])
    }

    @objc func getARContinueScanningOnLimit(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arContinueScanningOnLimit": barkoderView.config?.arConfig.continueScanningOnLimit as Any])
    }

    @objc func getAREmitResultsAtSessionEndOnly(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arEmitResultsAtSessionEndOnly": barkoderView.config?.arConfig.emitResultsAtSessionEndOnly as Any])
    }

    @objc func getARHeaderHeight(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arHeaderHeight": barkoderView.config?.arConfig.headerHeight as Any])
    }

    @objc func getARHeaderShowMode(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arHeaderShowMode": barkoderView.config?.arConfig.headerShowMode.rawValue as Any])
    }

    @objc func getARHeaderMaxTextHeight(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arHeaderMaxTextHeight": barkoderView.config?.arConfig.headerMaxTextHeight as Any])
    }

    @objc func getARHeaderMinTextHeight(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arHeaderMinTextHeight": barkoderView.config?.arConfig.headerMinTextHeight as Any])
    }

    @objc func getARHeaderTextColorSelected(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arHeaderTextColorSelected": barkoderView.config?.arConfig.headerTextColorSelected.toHex() as Any])
    }

    @objc func getARHeaderTextColorNonSelected(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arHeaderTextColorNonSelected": barkoderView.config?.arConfig.headerTextColorNonSelected.toHex() as Any])
    }

    @objc func getARHeaderHorizontalTextMargin(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arHeaderHorizontalTextMargin": barkoderView.config?.arConfig.headerHorizontalTextMargin as Any])
    }

    @objc func getARHeaderVerticalTextMargin(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arHeaderVerticalTextMargin": barkoderView.config?.arConfig.headerVerticalTextMargin as Any])
    }

    @objc func getARHeaderTextFormat(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arHeaderTextFormat": barkoderView.config?.arConfig.headerTextFormat as Any])
    }

    @objc func getARReturnOnlyMatchedResults(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arReturnOnlyMatchedResults": barkoderView.config?.arConfig.returnOnlyMatchedResults as Any])
    }

    @objc func getARDisplayOnlyMatchedResults(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arDisplayOnlyMatchedResults": barkoderView.config?.arConfig.displayOnlyMatchedResults as Any])
    }
    
    @objc func getPowerSavingMode(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["powerSavingMode": barkoderView.config?.powerSavingMode as Any])
    }
    
    @objc func getDeviceId(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["deviceId": barkoderView.config?.decoderConfig?.getDeviceId() as Any])
    }

    @objc func getLocationCornerRadius(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["locationCornerRadius": barkoderView.config?.locationCornerRadius as Any])
    }

    @objc func getShowFrameCandidates(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["showFrameCandidates": barkoderView.config?.showFrameCandidates as Any])
    }

    @objc func isAutoBoostEnabled(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["isAutoBoostEnabled": barkoderView.config?.autoBoostEnabled as Any])
    }

    @objc func getResultConfirmationResetOnNewBarcodeMs(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["resultConfirmationResetOnNewBarcodeMs": barkoderView.config?.resultConfirmationResetOnNewBarcodeMs as Any])
    }

    @objc func getScanLayout(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["scanLayout": barkoderView.config?.decoderConfig?.scanLayout as Any])
    }

    @objc func getARUseGyroscope(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arUseGyroscope": barkoderView.config?.arConfig.useGyroscope as Any])
    }

    @objc func getARHideOutsideScanArea(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arHideOutsideScanArea": barkoderView.config?.arConfig.hideOutsideScanArea as Any])
    }

    @objc func getARCornerRadius(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arCornerRadius": barkoderView.config?.arConfig.cornerRadius as Any])
    }

    @objc func getARScanLayoutAutoAccept(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arScanLayoutAutoAccept": barkoderView.config?.arConfig.scanLayoutAutoAccept as Any])
    }

    @objc func getARScanLayoutTextInside(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arScanLayoutTextInside": barkoderView.config?.arConfig.scanLayoutTextInside as Any])
    }

    @objc func getARLocationTransitionAcceleration(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arLocationTransitionAcceleration": barkoderView.config?.arConfig.locationTransitionAcceleration as Any])
    }

    @objc func getARLocationTransitionDeceleration(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arLocationTransitionDeceleration": barkoderView.config?.arConfig.locationTransitionDeceleration as Any])
    }

    @objc func getARAppearDurationMs(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arAppearDurationMs": barkoderView.config?.arConfig.appearDurationMs as Any])
    }

    @objc func getARAppearStartPercent(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arAppearStartPercent": barkoderView.config?.arConfig.appearStartPercent as Any])
    }

    @objc func getARAppearCurve(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arAppearCurve": barkoderView.config?.arConfig.appearCurve as Any])
    }

    @objc func getARRevealMaxSpeedPercent(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arRevealMaxSpeedPercent": barkoderView.config?.arConfig.revealMaxSpeedPercent as Any])
    }

    @objc func getARGlideMaxJump(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arGlideMaxJump": barkoderView.config?.arConfig.glideMaxJump as Any])
    }

    @objc func getARSkipTrackedRegions(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arSkipTrackedRegions": barkoderView.config?.arConfig.skipTrackedRegions as Any])
    }

    @objc func getARSkipRefreshMs(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arSkipRefreshMs": barkoderView.config?.arConfig.skipRefreshMs as Any])
    }

    @objc func getARSkipMaxResults(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arSkipMaxResults": barkoderView.config?.arConfig.skipMaxResults as Any])
    }

    @objc func getARSkipMaxSpeedPercent(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arSkipMaxSpeedPercent": barkoderView.config?.arConfig.skipMaxSpeedPercent as Any])
    }

    @objc func getARSkipLookWhileMoving(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arSkipLookWhileMoving": barkoderView.config?.arConfig.skipLookWhileMoving as Any])
    }

    @objc func getARShowSkippedShade(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arShowSkippedShade": barkoderView.config?.arConfig.showSkippedShade as Any])
    }

    @objc func getARPredictionMaxMs(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arPredictionMaxMs": barkoderView.config?.arConfig.predictionMaxMs as Any])
    }

    @objc func getARDecodingTimeoutMs(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["arDecodingTimeoutMs": barkoderView.config?.arConfig.decodingTimeoutMs as Any])
    }

    @objc func getQrEffort(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["qrEffort": barkoderView.config?.decoderConfig?.qr.effort as Any])
    }

    @objc func getQrSmartGrid(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["qrSmartGrid": barkoderView.config?.decoderConfig?.qr.smartGrid as Any])
    }

    @objc func getQrDeblur(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["qrDeblur": barkoderView.config?.decoderConfig?.qr.deblur as Any])
    }

    @objc func getDatamatrixEffort(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["datamatrixEffort": barkoderView.config?.decoderConfig?.datamatrix.effort as Any])
    }

    @objc func getDatamatrixSmartGrid(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["datamatrixSmartGrid": barkoderView.config?.decoderConfig?.datamatrix.smartGrid as Any])
    }

    @objc func getDatamatrixDeblur(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["datamatrixDeblur": barkoderView.config?.decoderConfig?.datamatrix.deblur as Any])
    }

    @objc func getPdf417Effort(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["pdf417Effort": barkoderView.config?.decoderConfig?.pdf417.effort as Any])
    }

    @objc func getPdf417Deblur(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["pdf417Deblur": barkoderView.config?.decoderConfig?.pdf417.deblur as Any])
    }

    @objc func getAztecSmartGrid(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["aztecSmartGrid": barkoderView.config?.decoderConfig?.aztec.smartGrid as Any])
    }

    @objc func getAztecDeblur(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["aztecDeblur": barkoderView.config?.decoderConfig?.aztec.deblur as Any])
    }

    @objc func getCode128Deblur(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["code128Deblur": barkoderView.config?.decoderConfig?.code128Deblur as Any])
    }

    @objc func getDecodingTimeoutMs(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["decodingTimeoutMs": barkoderView.config?.decoderConfig?.decodingTimeoutMs as Any])
    }

    @objc func getOcrTextLanguages(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["ocrTextLanguages": barkoderView.config?.decoderConfig?.ocrText.languages ?? []])
    }

    @objc func getAvailableTextLanguages(_ call: CAPPluginCall) {
        call.resolve(["availableTextLanguages": Config.getAvailableTextLanguages()])
    }

    @objc func getMLModelCount(_ call: CAPPluginCall) {
        guard let type = mlModelType(call) else {
            rejectInvalidArgument(call, "type")
            return
        }

        call.resolve(["mlModelCount": Int(Config.getMLModelCount(type))])
    }

    @objc func getMLModelInfo(_ call: CAPPluginCall) {
        guard let type = mlModelType(call), let index = call.getInt("index") else {
            rejectInvalidArgument(call, "type, index")
            return
        }

        call.resolve(["mlModelInfo": Config.getMLModelInfo(type, index: Int32(index)) ?? NSNull()])
    }

    @objc func getMLModel(_ call: CAPPluginCall) {
        guard let type = mlModelType(call) else {
            rejectInvalidArgument(call, "type")
            return
        }

        call.resolve(["mlModel": Int(Config.getMLModel(type))])
    }

    @objc func setBarcodeTypeDecodingMethod(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let typeRawValue = call.getInt("type"), let method = decodingMethodOf(call.getInt("method")) else {
            rejectInvalidArgument(call, "type, method")
            return
        }

        DispatchQueue.main.async {
            guard let decoderConfig = self.barkoderView.config?.decoderConfig,
                  let specificConfig = self.specificConfigRef(decoderConfig, typeRawValue) else {
                call.reject(
                    BarkoderPluginErrors.BARCODE_TYPE_NOT_FOUNDED.errorMessage,
                    BarkoderPluginErrors.BARCODE_TYPE_NOT_FOUNDED.errorCode
                )
                return
            }

            specificConfig.decodingMethod = method
            call.resolve()
        }
    }

    @objc func getBarcodeTypeDecodingMethod(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let typeRawValue = call.getInt("type") else {
            rejectInvalidArgument(call, "type")
            return
        }

        DispatchQueue.main.async {
            guard let decoderConfig = self.barkoderView.config?.decoderConfig,
                  let specificConfig = self.specificConfigRef(decoderConfig, typeRawValue) else {
                call.reject(
                    BarkoderPluginErrors.BARCODE_TYPE_NOT_FOUNDED.errorMessage,
                    BarkoderPluginErrors.BARCODE_TYPE_NOT_FOUNDED.errorCode
                )
                return
            }

            call.resolve([specificConfig.typeName(): Int(specificConfig.decodingMethod.rawValue)])
        }
    }

    @objc func setCustomOptionString(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let option = call.getString("option"), let value = call.getString("value") else {
            rejectInvalidArgument(call, "option, value")
            return
        }

        DispatchQueue.main.async {
            let result = self.barkoderView.config?.decoderConfig?.setcustomOptionString(option, value: value)
            call.resolve(["result": Int(result ?? -1)])
        }
    }

    @objc func getCustomOptionString(_ call: CAPPluginCall) {
        guard checkInitialized(call) else {
            return
        }

        guard let option = call.getString("option") else {
            rejectInvalidArgument(call, "option")
            return
        }

        DispatchQueue.main.async {
            call.resolve(["customOptionString": self.barkoderView.config?.decoderConfig?.getcustomOptionString(option) ?? ""])
        }
    }

    @objc func setGlobalOption(_ call: CAPPluginCall) {
        guard let option = globalOptionOf(call.getInt("option")), let value = call.getInt("value") else {
            rejectInvalidArgument(call, "option, value")
            return
        }

        call.resolve(["result": Int(Config.setGlobalOption(option, value: Int32(value)))])
    }

    @objc func getGlobalOption(_ call: CAPPluginCall) {
        guard let option = globalOptionOf(call.getInt("option")) else {
            rejectInvalidArgument(call, "option")
            return
        }

        call.resolve(["globalOption": Int(Config.getGlobalOption(option))])
    }

    @objc func addMLModelAsset(_ call: CAPPluginCall) {
        guard let type = mlModelType(call), let path = call.getString("path") else {
            rejectInvalidArgument(call, "type, path")
            return
        }

        var error: NSString?
        let result = Config.addMLModelFile(type, path: webAssetPath(path), name: call.getString("name"), error: &error)
        call.resolve(mlModelResult(result, error))
    }

    @objc func addMLModelAssets(_ call: CAPPluginCall) {
        guard let type = mlModelType(call), let path = call.getString("path") else {
            rejectInvalidArgument(call, "type, path")
            return
        }

        var error: NSString?
        let result = Config.addMLModelFolder(type, path: webAssetPath(path), error: &error)
        call.resolve(mlModelResult(result, error))
    }
}

// MARK: - Helpers

private extension BarkoderPlugin {

    // How a 1D barcode type is read, by its number (BarkoderDecodingMethod); nil for an unknown number
    func decodingMethodOf(_ value: Any?) -> DecodingMethod? {
        guard let value = value as? Int, value >= 0, value <= Int(DecodingMethod_LineAndSegmented.rawValue) else {
            return nil
        }
        return DecodingMethod(rawValue: UInt32(value))
    }

    // A global option of the lib by its number (BarkoderGlobalOption); nil for an unknown number
    func globalOptionOf(_ value: Any?) -> GlobalOption? {
        guard let value = value as? Int, value >= 0, value <= Int(GlobalOption_SetMaximumTotalThreads.rawValue) else {
            return nil
        }
        return GlobalOption(rawValue: UInt32(value))
    }

    // The decoder config of a barcode type (BarcodeType number) inside the scanner's config; nil for an unknown number
    func specificConfigRef(_ decoderConfig: Config, _ typeRawValue: Int) -> SpecificConfig? {
        guard typeRawValue >= 0 else {
            return nil
        }
        switch DecoderType(rawValue: UInt32(typeRawValue)) {
        case Aztec: return decoderConfig.aztec
        case AztecCompact: return decoderConfig.aztecCompact
        case QR: return decoderConfig.qr
        case QRMicro: return decoderConfig.qrMicro
        case Code128: return decoderConfig.code128
        case Code93: return decoderConfig.code93
        case Code39: return decoderConfig.code39
        case Codabar: return decoderConfig.codabar
        case Code11: return decoderConfig.code11
        case Msi: return decoderConfig.msi
        case UpcA: return decoderConfig.upcA
        case UpcE: return decoderConfig.upcE
        case UpcE1: return decoderConfig.upcE1
        case Ean13: return decoderConfig.ean13
        case Ean8: return decoderConfig.ean8
        case PDF417: return decoderConfig.pdf417
        case PDF417Micro: return decoderConfig.pdf417Micro
        case Datamatrix: return decoderConfig.datamatrix
        case Code25: return decoderConfig.code25
        case Interleaved25: return decoderConfig.interleaved25
        case ITF14: return decoderConfig.itf14
        case IATA25: return decoderConfig.iata25
        case Matrix25: return decoderConfig.matrix25
        case Datalogic25: return decoderConfig.datalogic25
        case COOP25: return decoderConfig.coop25
        case Code32: return decoderConfig.code32
        case Telepen: return decoderConfig.telepen
        case Dotcode: return decoderConfig.dotcode
        case IDDocument: return decoderConfig.idDocument
        case Databar14: return decoderConfig.databar14
        case DatabarLimited: return decoderConfig.databarLimited
        case DatabarExpanded: return decoderConfig.databarExpanded
        case PostalIMB: return decoderConfig.postalIMB
        case Postnet: return decoderConfig.postnet
        case Planet: return decoderConfig.planet
        case AustralianPost: return decoderConfig.australianPost
        case RoyalMail: return decoderConfig.royalMail
        case KIX: return decoderConfig.kix
        case JapanesePost: return decoderConfig.japanesePost
        case MaxiCode: return decoderConfig.maxiCode
        case OCRText: return decoderConfig.ocrText
        case RMQR: return decoderConfig.rmqr
        case Pharmacode: return decoderConfig.pharmacode
        case PharmacodeTwoTrack: return decoderConfig.pharmacodeTwoTrack
        case UPU4State: return decoderConfig.upu4State
        case CanadaPost: return decoderConfig.canadaPost
        case HanXin: return decoderConfig.hanXin
        case Mailmark: return decoderConfig.mailmark
        case CEPNet: return decoderConfig.cepnet
        default: return nil
        }
    }

    // A path in the app's web assets: Capacitor puts them in the app bundle, in its public folder
    func webAssetPath(_ path: String) -> String {
        let relative = String(path.drop(while: { $0 == "/" }))
        return Bundle.main.bundleURL.appendingPathComponent("public").appendingPathComponent(relative).path
    }
    
    // The ML model type by its number (BarkoderMLModelType in TypeScript); nil for an unknown number
    func mlModelType(_ call: CAPPluginCall) -> BKModelType? {
        switch call.getInt("type") {
        case BKModelType.locator.rawValue:
            return .locator
        case BKModelType.mrzOcr.rawValue:
            return .mrzOcr
        default:
            return nil
        }
    }
    
    // The result of an ML model call: the SDK's number and its error text
    func mlModelResult(_ result: Int32, _ error: NSString?) -> [String: Any] {
        return ["result": Int(result), "error": (error as String?) ?? ""]
    }
    
    // A call that needs the view, made before initialize(), rejects instead of crashing the app. Its work runs on the
    // main queue after initialize()'s, so having called initialize() is enough
    func checkInitialized(_ call: CAPPluginCall) -> Bool {
        if barkoderView != nil || initializeCalled {
            return true
        }
        call.reject("Barkoder isn't initialized: call initialize() first")
        return false
    }
    
    // For a call that uses the view right away instead of on the main queue, the view itself has to exist already
    func checkViewReady(_ call: CAPPluginCall) -> Bool {
        if barkoderView != nil {
            return true
        }
        call.reject("Barkoder isn't initialized: call initialize() first")
        return false
    }
    
    // A required argument is missing or has the wrong type. Rejecting keeps the JS promise from waiting forever
    func rejectInvalidArgument(_ call: CAPPluginCall, _ name: String) {
        call.reject("Missing or invalid argument: \(name)")
    }
    
    // Renames the keys that equal a key of sdkKeys, at every level. A substring is never replaced ("qr" leaves
    // "qrMicro" alone) and values are never touched, so a matchFilter or header text format stays as it was given
    func renameConfigKeys(_ dictionary: [String: Any], sdkKeys: [String: String]) -> [String: Any] {
        var renamed: [String: Any] = [:]
        for (key, value) in dictionary {
            if let nested = value as? [String: Any] {
                renamed[sdkKeys[key] ?? key] = renameConfigKeys(nested, sdkKeys: sdkKeys)
            } else {
                renamed[sdkKeys[key] ?? key] = value
            }
        }
        return renamed
    }
}
