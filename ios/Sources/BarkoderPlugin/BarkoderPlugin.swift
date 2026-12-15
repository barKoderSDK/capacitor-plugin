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
        CAPPluginMethod(name: "setResultConfirmationResetOnNewBarcodeMs", returnType: CAPPluginReturnPromise),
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
        CAPPluginMethod(name: "getResultConfirmationResetOnNewBarcodeMs", returnType: CAPPluginReturnPromise),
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
        guard let arguments = call.options as? [String: Any],
              let typeRawValue = arguments["type"] as? UInt32,
              let min = arguments["min"] as? UInt32,
              let max = arguments["max"] as? UInt32
        else {
            rejectInvalidArgument(call, "type, min, max")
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
        case Code128, Code93, Code39, Code11, Msi, Codabar:
            specificConfig.setLengthRangeWithMinimum(Int32(min), maximum: Int32(max))
            
            call.resolve()
        default:
            call.reject(
                BarkoderPluginErrors.BARCODE_TYPE_NOT_SUPPORTED.errorMessage,
                BarkoderPluginErrors.BARCODE_TYPE_NOT_SUPPORTED.errorCode
            )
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
                    "minLength", "maxLength", "threadsLimit", "roiX", "roiY", "roiWidth", "roiHeight"
                ],
                [
                    "Aztec", "Aztec Compact", "QR", "QR Micro", "Code 128", "Code 93", "Code 39",
                    "Codabar", "Code 11", "MSI", "Upc-A", "Upc-E", "Upc-E1", "Ean-13", "Ean-8",
                    "PDF 417", "PDF 417 Micro", "Datamatrix", "Code 25", "Interleaved 2 of 5", "ITF 14",
                    "IATA 25", "Matrix 25", "Datalogic 25", "COOP 25", "Code 32", "Telepen", "Dotcode",
                    "ID Document", "Databar 14", "Databar Limited", "Databar Expanded",
                    "Postal IMB", "Postnet", "Planet", "Australian Post", "Royal Mail", "KIX", "Japanese Post", "MaxiCode", "OCR Text",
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

    @objc func getResultConfirmationResetOnNewBarcodeMs(_ call: CAPPluginCall) {
        guard checkViewReady(call) else {
            return
        }

        call.resolve(["resultConfirmationResetOnNewBarcodeMs": barkoderView.config?.resultConfirmationResetOnNewBarcodeMs as Any])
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
}

// MARK: - Helpers

private extension BarkoderPlugin {
    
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
