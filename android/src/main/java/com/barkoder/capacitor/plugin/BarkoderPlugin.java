package com.barkoder.capacitor.plugin;

import static android.content.ContentValues.TAG;

import com.barkoder.BarkoderHelper;
import com.barkoder.enums.BarkoderARHeaderShowMode;
import com.barkoder.enums.BarkoderARLocationType;
import com.barkoder.enums.BarkoderARMode;
import com.barkoder.enums.BarkoderCameraPosition;
import com.barkoder.enums.BarkoderRoiCenterMark;
import com.barkoder.enums.BarkoderResolution;
import com.barkoder.interfaces.BarkoderResultCallback;
import com.barkoder.overlaymanager.BarkoderAROverlayRefresh;
import com.getcapacitor.JSArray;
import com.getcapacitor.JSObject;
import com.getcapacitor.Plugin;
import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;
import com.getcapacitor.annotation.CapacitorPlugin;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;

import com.barkoder.Barkoder;
import com.barkoder.BarkoderConfig;
import com.barkoder.BarkoderLog;
import com.barkoder.BarkoderView;

import org.json.JSONException;
import org.json.JSONObject;

import java.lang.ref.SoftReference;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

@CapacitorPlugin(name = "Barkoder")
public class BarkoderPlugin extends Plugin implements BarkoderResultCallback {

    BarkoderView barkoderView;
    Integer barkoderViewParentId;
    Integer DEFAULT_WIDTH = 400;
    Integer DEFAULT_HEIGHT = 400;
    String licenseKey = "";
    // Set when initialize() is called. The view is created a moment later on the UI thread, which runs the work of
    // the calls that follow after it, so those calls don't have to wait for the view
    private volatile boolean initializeCalled = false;

    @PluginMethod
    public void initialize(PluginCall call) {
        final Integer width = call.getInt("width", DEFAULT_WIDTH);
        final Integer height = call.getInt("height", DEFAULT_HEIGHT);
        final Integer x = call.getInt("x", 0);
        final Integer y = call.getInt("y", 0);

        if (width == null || height == null || x == null || y == null) {
            return;
        }

        initializeCalled = true;

        getBridge().getActivity().runOnUiThread(() -> {
            FrameLayout barkoderViewParent = new FrameLayout(getBridge().getContext());
            barkoderViewParentId = View.generateViewId();
            barkoderViewParent.setId(barkoderViewParentId);

            barkoderView = new BarkoderView(getBridge().getContext());
            createBarkoderConfig(getBridge().getContext());

            FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(getScaledPixels(width), getScaledPixels(height));
            lp.topMargin = getScaledPixels(y);
            lp.leftMargin = getScaledPixels(x);

            barkoderView.setLayoutParams(lp);

            barkoderViewParent.addView(barkoderView);

            ((ViewGroup) getBridge().getWebView().getParent()).addView(barkoderViewParent);
        });

        call.resolve(toJSObjectBool("barkoderView initialized", true));
    }

    public void createBarkoderConfig(Context context) {
        // In order to perform scanning, config property need to be set before
        // If license key is not valid you will receive results with asterisks inside
        barkoderView.config = new BarkoderConfig(context, licenseKey,
                licenseCheckResult -> {
                    BarkoderLog.i(TAG, "License Info: " + Barkoder.GetLicenseInfo());
                });
    }

    @PluginMethod
    public void registerWithLicenseKey(PluginCall call) {
        String licenseKey = call.getString("licenseKey");
        if (licenseKey == null) {
            rejectInvalidArgument(call, "licenseKey");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> this.licenseKey = licenseKey);

        call.resolve(toJSObjectString("licenseKey", licenseKey));
    }

    @Override
    public void scanningFinished(Barkoder.Result[] results, Bitmap[] thumbnails, Bitmap image) {
        JSObject barkoderResultsToJS = BarkoderUtil.barkoderResultsToJS(results, thumbnails, image);
        notifyListeners("barkoderResultEvent", barkoderResultsToJS);
    }

    // - Setters

    @PluginMethod
    public void setZoomFactor(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Float zoomFactor = call.getFloat("value");
        if (zoomFactor == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.setZoomFactor(zoomFactor));

        call.resolve();
    }

    @PluginMethod
    public void setFlashEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            rejectInvalidArgument(call, "enabled");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.setFlashEnabled(enabled));

        call.resolve();
    }

    @PluginMethod
    public void startCamera(PluginCall call) {
        if (!checkViewReady(call)) {
            return;
        }

        barkoderView.startCamera();

        call.resolve();
    }

    @PluginMethod
    public void startScanning(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> barkoderView.startScanning(this));
        call.resolve();
    }

    @PluginMethod
    public void stopScanning(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> barkoderView.stopScanning());

        call.resolve();
    }

    @PluginMethod
    public void pauseScanning(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> barkoderView.pauseScanning());

        call.resolve();
    }

    @PluginMethod
    public void freezeScanning(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> barkoderView.freezeScanning());

        call.resolve();
    }

    @PluginMethod
    public void unfreezeScanning(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> barkoderView.unfreezeScanning());

        call.resolve();
    }

    @PluginMethod
    public void captureImage(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> barkoderView.captureImage());

        call.resolve();
    }

    @PluginMethod
    public void scanImage(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        String base64 = call.getString("base64");
        if (base64 == null) {
            rejectInvalidArgument(call, "base64");
            return;
        }

        // Decoded before resolving, so a string that isn't an image rejects instead of resolving
        Bitmap image;
        try {
            byte[] imageData = android.util.Base64.decode(base64, android.util.Base64.DEFAULT);
            image = BitmapFactory.decodeByteArray(imageData, 0, imageData.length);
        } catch (IllegalArgumentException ex) {
            image = null;
        }
        if (image == null) {
            rejectInvalidArgument(call, "base64");
            return;
        }

        final Bitmap decodedImage = image;
        getBridge().getActivity().runOnUiThread(
                () -> BarkoderHelper.scanImage(decodedImage, barkoderView.config, this, this.barkoderView.getContext()));

        call.resolve();
    }

    @PluginMethod
    public void setLocationLineColor(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        String hexColor = call.getString("value");
        if (hexColor == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity().runOnUiThread(
                () -> barkoderView.config.setLocationLineColor(BarkoderUtil.hexColorToIntColor(hexColor)));

        call.resolve();
    }

    @PluginMethod
    public void setLocationLineWidth(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Float lineWidth = call.getFloat("value");
        if (lineWidth == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.setLocationLineWidth(lineWidth));

        call.resolve();
    }

    @PluginMethod
    public void setRoiLineColor(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        String hexColor = call.getString("value");
        if (hexColor == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.setRoiLineColor(BarkoderUtil.hexColorToIntColor(hexColor)));

        call.resolve();
    }

    @PluginMethod
    public void setRoiLineWidth(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Float lineWidth = call.getFloat("value");
        if (lineWidth == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.setRoiLineWidth(lineWidth));

        call.resolve();
    }

    @PluginMethod
    public void setRoiOverlayBackgroundColor(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        String hexColor = call.getString("value");
        if (hexColor == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity().runOnUiThread(
                () -> barkoderView.config.setRoiOverlayBackgroundColor(BarkoderUtil.hexColorToIntColor(hexColor)));

        call.resolve();
    }

    @PluginMethod
    public void setRoiCenterMark(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Integer index = call.getInt("value");
        if (index == null) {
            rejectInvalidArgument(call, "value");
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
                BarkoderRoiCenterMark roiCenterMark = BarkoderRoiCenterMark.values()[index];
                barkoderView.config.setRoiCenterMark(roiCenterMark);

                call.resolve();
        });
    }

    @PluginMethod
    public void setCloseSessionOnResultEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            rejectInvalidArgument(call, "enabled");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.setCloseSessionOnResultEnabled(enabled));

        call.resolve();
    }

    @PluginMethod
    public void setImageResultEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            rejectInvalidArgument(call, "enabled");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.setImageResultEnabled(enabled));

        call.resolve();
    }

    @PluginMethod
    public void setLocationInImageResultEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            rejectInvalidArgument(call, "enabled");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.setLocationInImageResultEnabled(enabled));

        call.resolve();
    }

    @PluginMethod
    public void setRegionOfInterest(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        JSONObject arguments = call.getData();
        final double left, width, top, height;
        try {
            left = arguments.getDouble("left");
            width = arguments.getDouble("width");
            top = arguments.getDouble("top");
            height = arguments.getDouble("height");
        } catch (JSONException ex) {
            rejectInvalidArgument(call, "left, top, width, height");
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            try {
                barkoderView.config.setRegionOfInterest((float) left, (float) top, (float) width, (float) height);

                call.resolve();
            } catch (IllegalArgumentException ex) {
                sendErrorReject(BarkoderPluginErrors.ROI_NOT_SET, ex.getMessage(), call);
            }
        });
    }

    @PluginMethod
    public void setThreadsLimit(PluginCall call) {
        Integer threadsLimit = call.getInt("value");
        if (threadsLimit == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            try {
                BarkoderConfig.SetThreadsLimit(threadsLimit);

                call.resolve();
            } catch (IllegalArgumentException ex) {
                sendErrorReject(BarkoderPluginErrors.THREADS_LIMIT_NOT_SET, ex.getMessage(), call);
            }
        });
    }

    @PluginMethod
    public void setLocationInPreviewEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            rejectInvalidArgument(call, "enabled");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.setLocationInPreviewEnabled(enabled));

        call.resolve();
    }

    @PluginMethod
    public void setPinchToZoomEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            rejectInvalidArgument(call, "enabled");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.setPinchToZoomEnabled(enabled));

        call.resolve();
    }

    @PluginMethod
    public void setRegionOfInterestVisible(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean regionOfInterestVisible = call.getBoolean("value");
        if (regionOfInterestVisible == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.setRegionOfInterestVisible(regionOfInterestVisible));

        call.resolve();
    }

    @PluginMethod
    public void setBarkoderResolution(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Integer resolutionIndex = call.getInt("value");
        if (resolutionIndex == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            try {
                BarkoderResolution bkdResolution = BarkoderResolution.values()[resolutionIndex];
                barkoderView.config.setBarkoderResolution(bkdResolution);

                call.resolve();
            } catch (Exception ex) {
                sendErrorReject(BarkoderPluginErrors.INVALID_RESOLUTION, ex.getMessage(), call);
            }
        });
    }

    @PluginMethod
    public void setBeepOnSuccessEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            rejectInvalidArgument(call, "enabled");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.setBeepOnSuccessEnabled(enabled));

        call.resolve();
    }

    @PluginMethod
    public void setVibrateOnSuccessEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            rejectInvalidArgument(call, "enabled");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.setVibrateOnSuccessEnabled(enabled));

        call.resolve();
    }

    @PluginMethod
    public void showLogMessages(PluginCall call) {
        Boolean show = call.getBoolean("enabled");
        if (show == null) {
            rejectInvalidArgument(call, "enabled");
            return;
        }

        // TODO: - Logic about log messages
        // getBridge().getActivity().runOnUiThread(() -> );

        call.resolve();
    }

    @PluginMethod
    public void setBarcodeTypeLengthRange(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        JSONObject arguments = call.getData();
        final int barcodeTypeOrdinal, min, max;
        try {
            barcodeTypeOrdinal = arguments.getInt("type");
            min = arguments.getInt("min");
            max = arguments.getInt("max");
        } catch (JSONException ex) {
            rejectInvalidArgument(call, "type, min, max");
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            if (barcodeTypeOrdinal == Barkoder.BarcodeType.Code128.ordinal() ||
                    barcodeTypeOrdinal == Barkoder.BarcodeType.Code93.ordinal() ||
                    barcodeTypeOrdinal == Barkoder.BarcodeType.Code39.ordinal() ||
                    barcodeTypeOrdinal == Barkoder.BarcodeType.Codabar.ordinal() ||
                    barcodeTypeOrdinal == Barkoder.BarcodeType.Code11.ordinal() ||
                    barcodeTypeOrdinal == Barkoder.BarcodeType.Msi.ordinal()) {
                try {
                    final Barkoder.SpecificConfig specificConfig = BarkoderUtil
                            .getSpecificConfigRefFromBarcodeTypeOrdinal(barcodeTypeOrdinal,
                                    barkoderView.config.getDecoderConfig());

                    if (specificConfig != null) {
                        if (specificConfig.setLengthRange(min, max) == 0)
                            call.resolve();
                        else
                            sendErrorReject(BarkoderPluginErrors.LENGTH_RANGE_NOT_VALID, null, call);
                    } else {
                        sendErrorReject(BarkoderPluginErrors.BARCODE_TYPE_NOT_FOUNDED, null, call);
                    }
                } catch (Exception ex) {
                    sendErrorReject(BarkoderPluginErrors.BARCODE_TYPE_NOT_FOUNDED, ex.getMessage(), call);
                }
            } else {
                sendErrorReject(BarkoderPluginErrors.BARCODE_TYPE_NOT_SUPPORTED, null, call);
            }
        });
    }

    @PluginMethod
    public void setEncodingCharacterSet(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        String characterSet = call.getString("value");
        if (characterSet == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.getDecoderConfig().encodingCharacterSet = characterSet);

        call.resolve();
    }

    @PluginMethod
    public void setDecodingSpeed(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Integer decodingSpeedOrdinal = call.getInt("value");
        if (decodingSpeedOrdinal == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.getDecoderConfig().decodingSpeed = Barkoder.DecodingSpeed
                        .valueOf(decodingSpeedOrdinal));

        call.resolve();
    }

    @PluginMethod
    public void setFormattingType(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Integer formattingTypeOrdinal = call.getInt("value");
        if (formattingTypeOrdinal == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.getDecoderConfig().formattingType = Barkoder.FormattingType
                        .valueOf(formattingTypeOrdinal));

        call.resolve();
    }

    @PluginMethod
    public void setCode11ChecksumType(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Integer checksumTypeOrdinal = call.getInt("value");
        if (checksumTypeOrdinal == null) {
            rejectInvalidArgument(call, "value");
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            try {
                barkoderView.config.getDecoderConfig().Code11.checksumType = Barkoder.Code11ChecksumType
                        .valueOf(checksumTypeOrdinal);

                call.resolve();
            } catch (Exception ex) {
                sendErrorReject(BarkoderPluginErrors.CHECKSUM_TYPE_NOT_FOUNDED, ex.getMessage(), call);
            }
        });
    }

    @PluginMethod
    public void setMsiChecksumType(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Integer checksumTypeOrdinal = call.getInt("value");
        if (checksumTypeOrdinal == null) {
            rejectInvalidArgument(call, "value");
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            try {
                barkoderView.config.getDecoderConfig().Msi.checksumType = Barkoder.MsiChecksumType
                        .valueOf(checksumTypeOrdinal);

                call.resolve();
            } catch (Exception ex) {
                sendErrorReject(BarkoderPluginErrors.CHECKSUM_TYPE_NOT_FOUNDED, ex.getMessage(), call);
            }
        });
    }

    @PluginMethod
    public void setCode39ChecksumType(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Integer checksumTypeOrdinal = call.getInt("value");
        if (checksumTypeOrdinal == null) {
            rejectInvalidArgument(call, "value");
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            try {
                barkoderView.config.getDecoderConfig().Code39.checksumType = Barkoder.Code39ChecksumType
                        .valueOf(checksumTypeOrdinal);

                call.resolve();
            } catch (Exception ex) {
                sendErrorReject(BarkoderPluginErrors.CHECKSUM_TYPE_NOT_FOUNDED, ex.getMessage(), call);
            }
        });
    }

    @PluginMethod
    public void setBarcodeTypeEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        JSONObject arguments = call.getData();
        final int barcodeTypeOrdinal;
        final boolean enabled;
        try {
            barcodeTypeOrdinal = arguments.getInt("type");
            enabled = arguments.getBoolean("enabled");
        } catch (JSONException ex) {
            rejectInvalidArgument(call, "type, enabled");
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            try {
                final Barkoder.SpecificConfig specificConfig = BarkoderUtil.getSpecificConfigRefFromBarcodeTypeOrdinal(
                        barcodeTypeOrdinal,
                        barkoderView.config.getDecoderConfig());

                if (specificConfig != null) {
                    specificConfig.enabled = enabled;

                    call.resolve();
                } else {
                    sendErrorReject(BarkoderPluginErrors.BARCODE_TYPE_NOT_FOUNDED, null, call);
                }
            } catch (Exception ex) {
                sendErrorReject(BarkoderPluginErrors.BARCODE_TYPE_NOT_FOUNDED, ex.getMessage(), call);
            }
        });
    }

    @PluginMethod
    public void setMulticodeCachingEnabled(PluginCall call) {
        Boolean multicodeCachingEnabled = call.getBoolean("enabled");
        if (multicodeCachingEnabled == null) {
            rejectInvalidArgument(call, "enabled");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> BarkoderConfig.SetMulticodeCachingEnabled(multicodeCachingEnabled));

        call.resolve();
    }

    @PluginMethod
    public void setMulticodeCachingDuration(PluginCall call) {
        Integer multicodeCachingDuration = call.getInt("value");
        if (multicodeCachingDuration == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> BarkoderConfig.SetMulticodeCachingDuration(multicodeCachingDuration));

        call.resolve();
    }

    @PluginMethod
    public void setMaximumResultsCount(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Integer maximumResultsCount = call.getInt("value");
        if (maximumResultsCount == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.getDecoderConfig().maximumResultsCount = maximumResultsCount);

        call.resolve();
    }

    @PluginMethod
    public void setBarcodeThumbnailOnResultEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            rejectInvalidArgument(call, "enabled");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.setThumbnailOnResultEnabled(enabled));

        call.resolve();
    }

    @PluginMethod
    public void setThresholdBetweenDuplicatesScans(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Integer thresholdBetweenDuplicatesScans = call.getInt("value");
        if (thresholdBetweenDuplicatesScans == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity().runOnUiThread(
                () -> barkoderView.config.setThresholdBetweenDuplicatesScans(thresholdBetweenDuplicatesScans));

        call.resolve();
    }

    @PluginMethod
    public void setResultConfirmationCount(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Integer resultConfirmationCount = call.getInt("value");
        if (resultConfirmationCount == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity().runOnUiThread(
                () -> barkoderView.config.setResultConfirmationCount(resultConfirmationCount));

        call.resolve();
    }

    @PluginMethod
    public void setResultConfirmationTimeoutMs(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Integer resultConfirmationTimeoutMs = call.getInt("value");
        if (resultConfirmationTimeoutMs == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity().runOnUiThread(
                () -> barkoderView.config.setResultConfirmationTimeoutMs(resultConfirmationTimeoutMs));

        call.resolve();
    }

    @PluginMethod
    public void setResultConfirmationMinDurationMs(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Integer resultConfirmationMinDurationMs = call.getInt("value");
        if (resultConfirmationMinDurationMs == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity().runOnUiThread(
                () -> barkoderView.config.setResultConfirmationMinDurationMs(resultConfirmationMinDurationMs));

        call.resolve();
    }

    @PluginMethod
    public void setResultConfirmationResetOnNewBarcodeMs(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Integer value = call.getInt("value");
        if (value == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.setResultConfirmationResetOnNewBarcodeMs(value));

        call.resolve();
    }

    @PluginMethod
    public void setUpcEanDeblurEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            rejectInvalidArgument(call, "enabled");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.getDecoderConfig().upcEanDeblur = enabled);

        call.resolve();
    }

    @PluginMethod
    public void setMisshaped1DEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            rejectInvalidArgument(call, "enabled");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.getDecoderConfig().enableMisshaped1D = enabled);

        call.resolve();
    }

    @PluginMethod
    public void setEnableVINRestrictions(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean enableVINRestrictions = call.getBoolean("value");
        if (enableVINRestrictions == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity().runOnUiThread(
                () -> barkoderView.config.getDecoderConfig().enableVINRestrictions = enableVINRestrictions);

        call.resolve();
    }

    @PluginMethod
    public void setDatamatrixDpmModeEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            rejectInvalidArgument(call, "enabled");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.getDecoderConfig().Datamatrix.dpmMode = enabled);

        call.resolve();
    }

    @PluginMethod
    public void setQrDpmModeEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            rejectInvalidArgument(call, "enabled");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.getDecoderConfig().QR.dpmMode = enabled);

        call.resolve();
    }

    @PluginMethod
    public void setQrMultiPartMergeEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            rejectInvalidArgument(call, "enabled");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.getDecoderConfig().QR.multiPartMerge = enabled);
        
        call.resolve();
    }

    @PluginMethod
    public void setQrMicroDpmModeEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            rejectInvalidArgument(call, "enabled");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.getDecoderConfig().QRMicro.dpmMode = enabled);

        call.resolve();
    }

    @PluginMethod
    public void configureBarkoder(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        JSONObject configAsJson = call.getObject("barkoderConfig");
        if (configAsJson == null) {
            rejectInvalidArgument(call, "barkoderConfig");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            try {
                // Its easier for the users to send us hex color from the cross platform
                if (configAsJson.has("roiLineColor")) {
                    String colorAsHex = configAsJson.getString("roiLineColor");
                    configAsJson.put("roiLineColor", BarkoderUtil.hexColorToIntColor(colorAsHex));
                }

                if (configAsJson.has("roiOverlayBackgroundColor")) {
                    String colorAsHex = configAsJson.getString("roiOverlayBackgroundColor");
                    configAsJson.put("roiOverlayBackgroundColor", BarkoderUtil.hexColorToIntColor(colorAsHex));
                }

                if (configAsJson.has("locationLineColor")) {
                    String colorAsHex = configAsJson.getString("locationLineColor");
                    configAsJson.put("locationLineColor", BarkoderUtil.hexColorToIntColor(colorAsHex));
                }

                if (configAsJson.has("scanningIndicatorColor")) {
                    String colorAsHex = configAsJson.getString("scanningIndicatorColor");
                    configAsJson.put("scanningIndicatorColor", BarkoderUtil.hexColorToIntColor(colorAsHex));
                }

                if (configAsJson.has("selectedLocationColor")) {
                  String colorAsHex = configAsJson.getString("selectedLocationColor");
                  configAsJson.put("selectedLocationColor", BarkoderUtil.hexColorToIntColor(colorAsHex));
                }

                if (configAsJson.has("nonSelectedLocationColor")) {
                  String colorAsHex = configAsJson.getString("nonSelectedLocationColor");
                  configAsJson.put("nonSelectedLocationColor", BarkoderUtil.hexColorToIntColor(colorAsHex));
                }

                if (configAsJson.has("headerTextColorSelected")) {
                  String colorAsHex = configAsJson.getString("headerTextColorSelected");
                  configAsJson.put("headerTextColorSelected", BarkoderUtil.hexColorToIntColor(colorAsHex));
                }

                if (configAsJson.has("headerTextColorNonSelected")) {
                  String colorAsHex = configAsJson.getString("headerTextColorNonSelected");
                  configAsJson.put("headerTextColorNonSelected", BarkoderUtil.hexColorToIntColor(colorAsHex));
                }

                String[] keys = {
                    "aztec", "aztecCompact", "qr", "qrMicro", "code128", "code93", "code39",
                    "codabar", "code11", "msi", "upcA", "upcE", "upcE1", "ean13", "ean8",
                    "pdf417", "pdf417Micro", "datamatrix", "code25", "interleaved25", "itf14",
                    "iata25", "matrix25", "datalogic25", "coop25", "code32", "telepen", "dotcode",
                    "idDocument", "databar14", "databarLimited", "databarExpanded",
                    "postalIMB", "postnet", "planet", "australianPost", "royalMail", "kix", "japanesePost", "maxiCode", "ocrText",
                    "minLength", "maxLength", "threadsLimit", "roiX", "roiY", "roiWidth", "roiHeight"
                };

                String[] values = {
                    "Aztec", "Aztec Compact", "QR", "QR Micro", "Code 128", "Code 93", "Code 39",
                    "Codabar", "Code 11", "MSI", "Upc-A", "Upc-E", "Upc-E1", "Ean-13", "Ean-8",
                    "PDF 417", "PDF 417 Micro", "Datamatrix", "Code 25", "Interleaved 2 of 5", "ITF 14",
                    "IATA 25", "Matrix 25", "Datalogic 25", "COOP 25", "Code 32", "Telepen", "Dotcode",
                    "ID Document", "Databar 14", "Databar Limited", "Databar Expanded",
                    "Postal IMB", "Postnet", "Planet", "Australian Post", "Royal Mail", "KIX", "Japanese Post", "MaxiCode", "OCR Text",
                    "minimumLength", "maximumLength", "maxThreads", "roi_x", "roi_y", "roi_w", "roi_h"
                };

                Map<String, String> map = new HashMap<>();
                for (int i = 0; i < keys.length; i++) {
                    map.put(keys[i], values[i]);
                }

                JSONObject convertedConfigAsJson = renameConfigKeys(configAsJson, map);

                BarkoderHelper.applyJsonToConfig(barkoderView.config, convertedConfigAsJson);

                call.resolve();
            } catch (Exception ex) {
                sendErrorReject(BarkoderPluginErrors.BARKODER_CONFIG_IS_NOT_VALID, ex.getMessage(), call);
            }
        });
    }

    @PluginMethod
    public void setIdDocumentMasterChecksumEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            rejectInvalidArgument(call, "enabled");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.getDecoderConfig().IDDocument.masterChecksumType = Barkoder.StandardChecksumType.valueOf(enabled ? 1 : 0));

        call.resolve();
    }

    @PluginMethod
    public void setUPCEexpandToUPCA(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean value = call.getBoolean("value");
        if (value == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.getDecoderConfig().UpcE.expandToUPCA = value);

        call.resolve();
    }

    @PluginMethod
    public void setUPCE1expandToUPCA(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean value = call.getBoolean("value");
        if (value == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.getDecoderConfig().UpcE1.expandToUPCA = value);

        call.resolve();
    }

    @PluginMethod
    public void setCustomOption(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        JSONObject arguments = call.getData();
        final String option;
        final int value;
        try {
            option = arguments.getString("option");
            value = arguments.getInt("value");
        } catch (JSONException ex) {
            rejectInvalidArgument(call, "option, value");
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            Barkoder.SetCustomOption(barkoderView.config.getDecoderConfig(), option, value);
        });

        call.resolve();
    }

    @PluginMethod
    public void setCustomOptionGlobal(PluginCall call) {
        JSONObject arguments = call.getData();
        final String option;
        final int value;
        try {
            option = arguments.getString("option");
            value = arguments.getInt("value");
        } catch (JSONException ex) {
            rejectInvalidArgument(call, "option, value");
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            Barkoder.SetCustomOptionGlobal(option, value);
        });

        call.resolve();
    }

    @PluginMethod
    public void setMatchFilter(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        String value = call.getString("value");
        if (value == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.getDecoderConfig().matchFilter = value);

        call.resolve();
    }

    @PluginMethod
    public void setReturnOnlyMatchedResults(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean value = call.getBoolean("value");
        if (value == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.getDecoderConfig().returnOnlyMatchedResults = value);

        call.resolve();
    }

    @PluginMethod
    public void setScanningIndicatorColor(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        String hexColor = call.getString("value");
        if (hexColor == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.setScanningIndicatorColor(BarkoderUtil.hexColorToIntColor(hexColor)));

        call.resolve();
    }

    @PluginMethod
    public void setScanningIndicatorWidth(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Float lineWidth = call.getFloat("value");
        if (lineWidth == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.setScanningIndicatorWidth(lineWidth));

        call.resolve();
    }

    @PluginMethod
    public void setScanningIndicatorAnimation(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Integer animation = call.getInt("value");
        if (animation == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.setScanningIndicatorAnimation(animation));

        call.resolve();
    }

    @PluginMethod
    public void setScanningIndicatorAlwaysVisible(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean value = call.getBoolean("value");
        if (value == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.setScanningIndicatorAlwaysVisible(value));

        call.resolve();
    }

    @PluginMethod
    public void setDynamicExposure(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Integer dynamicExposure = call.getInt("value");
        if (dynamicExposure == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.setDynamicExposure(dynamicExposure));

        call.resolve();
    }

    @PluginMethod
    public void setExposureCompensationSequence(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        JSArray values = call.getArray("values");
        if (values == null) {
            rejectInvalidArgument(call, "values");
            return;
        }
        float[] exposureCompensationSequence = new float[values.length()];
        for (int i = 0; i < values.length(); i++) {
            Object value = values.opt(i);
            if (!(value instanceof Number)) {
                rejectInvalidArgument(call, "values");
                return;
            }
            exposureCompensationSequence[i] = ((Number) value).floatValue();
        }
        getBridge().getActivity().runOnUiThread(
                () -> barkoderView.setExposureCompensationSequence(exposureCompensationSequence));

        call.resolve();
    }

    @PluginMethod
    public void setCentricFocusAndExposure(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean value = call.getBoolean("value");
        if (value == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.setCentricFocusAndExposure(value));

        call.resolve();
    }

    @PluginMethod
    public void setEnableComposite(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Integer value = call.getInt("value");
        if (value == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.getDecoderConfig().enableComposite = value);

        call.resolve();
    }

    @PluginMethod
    public void setVideoStabilization(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean value = call.getBoolean("value");
        if (value == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.setVideoStabilization(value));

        call.resolve();
    }

    @PluginMethod
    public void setCamera(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Integer value = call.getInt("value");

        if (value == null || value < 0 || value >= BarkoderCameraPosition.values().length) {
            sendErrorReject(BarkoderPluginErrors.INVALID_CAMERA_POSITION, BarkoderPluginErrors.INVALID_CAMERA_POSITION.getErrorMessage(), call);
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
                BarkoderCameraPosition cameraPosition = BarkoderCameraPosition.values()[value];
                barkoderView.setCamera(cameraPosition);
        });

        call.resolve();
    }

    @PluginMethod
    public void setPreviewMirrored(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean value = call.getBoolean("value");
        if (value == null) {
            rejectInvalidArgument(call, "value");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.setPreviewMirrored(value));

        call.resolve();
    }

    @PluginMethod
    public void setShowDuplicatesLocations(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean value = call.getBoolean("value");
        if (value == null) {
            rejectInvalidArgument(call, "value");
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            barkoderView.config.setShowDuplicatesLocations(value);
        });

        call.resolve();
    }

    @PluginMethod
    public void setARMode(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      Integer index = call.getInt("value");
      if (index == null) {
        rejectInvalidArgument(call, "value");
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        BarkoderARMode bkdARMode = BarkoderARMode.values()[index];
        barkoderView.config.getArConfig().setARModeEnabled(bkdARMode);
      });

      call.resolve();
    }

    @PluginMethod
    public void setARResultDisappearanceDelayMs(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      Integer value = call.getInt("value");
      if (value == null) {
        rejectInvalidArgument(call, "value");
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setResultDisappearanceDelayMs(value);
      });

      call.resolve();
    }

    @PluginMethod
    public void setARLocationTransitionSpeed(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      Float value = call.getFloat("value");
      if (value == null) {
        rejectInvalidArgument(call, "value");
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setLocationTransitionSpeed(value);
      });

      call.resolve();
    }

    @PluginMethod
    public void setAROverlayRefresh(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      Integer index = call.getInt("value");
      if (index == null) {
        rejectInvalidArgument(call, "value");
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        BarkoderAROverlayRefresh bkdOverlayRefresh = BarkoderAROverlayRefresh.values()[index];
        barkoderView.config.getArConfig().setOverlayRefresh(bkdOverlayRefresh);
      });

      call.resolve();
    }

    @PluginMethod
    public void setARSelectedLocationColor(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      String hex = call.getString("value");
      if (hex == null) {
        rejectInvalidArgument(call, "value");
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setSelectedLocationColor(BarkoderUtil.hexColorToIntColor(hex));
      });

      call.resolve();
    }

    @PluginMethod
    public void setARNonSelectedLocationColor(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      String hex = call.getString("value");
      if (hex == null) {
        rejectInvalidArgument(call, "value");
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setNonSelectedLocationColor(BarkoderUtil.hexColorToIntColor(hex));
      });

      call.resolve();
    }

    @PluginMethod
    public void setARSelectedLocationLineWidth(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      Float value = call.getFloat("value");
      if (value == null) {
        rejectInvalidArgument(call, "value");
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setSelectedLocationLineWidth(value);
      });

      call.resolve();
    }

    @PluginMethod
    public void setARNonSelectedLocationLineWidth(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      Float value = call.getFloat("value");
      if (value == null) {
        rejectInvalidArgument(call, "value");
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setNonSelectedLocationLineWidth(value);
      });

      call.resolve();
    }

    @PluginMethod
    public void setARLocationType(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      Integer index = call.getInt("value");
      if (index == null) {
        rejectInvalidArgument(call, "value");
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        BarkoderARLocationType bkdARLocationType = BarkoderARLocationType.values()[index];
        barkoderView.config.getArConfig().setLocationType(bkdARLocationType);
      });

      call.resolve();
    }

    @PluginMethod
    public void setARDoubleTapToFreezeEnabled(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      Boolean enabled = call.getBoolean("enabled");
      if (enabled == null) {
        rejectInvalidArgument(call, "enabled");
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setDoubleTapToFreezeEnabled(enabled);
      });

      call.resolve();
    }

    @PluginMethod
    public void setARImageResultEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            rejectInvalidArgument(call, "enabled");
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            barkoderView.config.getArConfig().setImageResultEnabled(enabled);
        });

        call.resolve();
    }

    @PluginMethod
    public void setARBarcodeThumbnailOnResultEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            rejectInvalidArgument(call, "enabled");
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            barkoderView.config.getArConfig().setBarcodeThumbnailOnResultEnabled(enabled);
        });

        call.resolve();
    }

    @PluginMethod
    public void setARResultLimit(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      Integer value = call.getInt("value");
      if (value == null) {
        rejectInvalidArgument(call, "value");
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setResultLimit(value);
      });

      call.resolve();
    }

    @PluginMethod
    public void setARContinueScanningOnLimit(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      Boolean value = call.getBoolean("value");
      if (value == null) {
        rejectInvalidArgument(call, "value");
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setContinueScanningOnLimit(value);
      });

      call.resolve();
    }

    @PluginMethod
    public void setAREmitResultsAtSessionEndOnly(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      Boolean value = call.getBoolean("value");
      if (value == null) {
        rejectInvalidArgument(call, "value");
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setEmitResultsAtSessionEndOnly(value);
      });

      call.resolve();
    }

    @PluginMethod
    public void setARHeaderHeight(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      Float value = call.getFloat("value");
      if (value == null) {
        rejectInvalidArgument(call, "value");
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setHeaderHeight(value);
      });

      call.resolve();
    }

    @PluginMethod
    public void setARHeaderShowMode(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      Integer index = call.getInt("value");
      if (index == null) {
        rejectInvalidArgument(call, "value");
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        BarkoderARHeaderShowMode bkdARHeaderShowMode = BarkoderARHeaderShowMode.values()[index];
        barkoderView.config.getArConfig().setHeaderShowMode(bkdARHeaderShowMode);
      });

      call.resolve();
    }

    @PluginMethod
    public void setARHeaderMaxTextHeight(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      Float value = call.getFloat("value");
      if (value == null) {
        rejectInvalidArgument(call, "value");
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setHeaderMaxTextHeight(value);
      });

      call.resolve();
    }

    @PluginMethod
    public void setARHeaderMinTextHeight(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      Float value = call.getFloat("value");
      if (value == null) {
        rejectInvalidArgument(call, "value");
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setHeaderMinTextHeight(value);
      });

      call.resolve();
    }

    @PluginMethod
    public void setARHeaderTextColorSelected(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      String hex = call.getString("value");
      if (hex == null) {
        rejectInvalidArgument(call, "value");
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setHeaderTextColorSelected(BarkoderUtil.hexColorToIntColor(hex));
      });

      call.resolve();
    }

    @PluginMethod
    public void setARHeaderTextColorNonSelected(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      String hex = call.getString("value");
      if (hex == null) {
        rejectInvalidArgument(call, "value");
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setHeaderTextColorNonSelected(BarkoderUtil.hexColorToIntColor(hex));
      });

      call.resolve();
    }

    @PluginMethod
    public void setARHeaderHorizontalTextMargin(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      Float value = call.getFloat("value");
      if (value == null) {
        rejectInvalidArgument(call, "value");
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setHeaderHorizontalTextMargin(value);
      });

      call.resolve();
    }

    @PluginMethod
    public void setARHeaderVerticalTextMargin(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      Float value = call.getFloat("value");
      if (value == null) {
        rejectInvalidArgument(call, "value");
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setHeaderVerticalTextMargin(value);
      });

      call.resolve();
    }

    @PluginMethod
    public void setARHeaderTextFormat(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      String value = call.getString("value");
      if (value == null) {
        rejectInvalidArgument(call, "value");
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setHeaderTextFormat(value);
      });

      call.resolve();
    }

    @PluginMethod
    public void setARReturnOnlyMatchedResults(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean value = call.getBoolean("value");
        if (value == null) {
            rejectInvalidArgument(call, "value");
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            barkoderView.config.getArConfig().setReturnOnlyMatchedResults(value);
        });

        call.resolve();
    }

    @PluginMethod
    public void setARDisplayOnlyMatchedResults(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Boolean value = call.getBoolean("value");
        if (value == null) {
            rejectInvalidArgument(call, "value");
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            barkoderView.config.getArConfig().setDisplayOnlyMatchedResults(value);
        });

        call.resolve();
    }

    @PluginMethod
    public void configureCloseButton(PluginCall call) throws JSONException {
        if (!checkInitialized(call)) {
            return;
        }

        final JSONObject data = call.getData();

        final boolean visible;
        final float positionX, positionY;
        try {
            visible = data.getBoolean("visible");
            positionX = (float) data.getDouble("positionX");
            positionY = (float) data.getDouble("positionY");
        } catch (JSONException ex) {
            rejectInvalidArgument(call, "visible, positionX, positionY");
            return;
        }
        final Float iconSize = (!data.isNull("iconSize") && data.has("iconSize"))
                ? (float) data.getDouble("iconSize") : null;

        final String tintHex = (!data.isNull("tintColor") && data.has("tintColor")) ? data.getString("tintColor") : null;
        final String bgHex   = (!data.isNull("backgroundColor") && data.has("backgroundColor")) ? data.getString("backgroundColor") : null;

        final Integer tintColor = BarkoderUtil.hexColorToIntColorOrNull(tintHex);
        final Integer backgroundColor = BarkoderUtil.hexColorToIntColorOrNull(bgHex);

        final Float cornerRadius = (!data.isNull("cornerRadius") && data.has("cornerRadius"))
                ? (float) data.getDouble("cornerRadius") : null;

        final Float padding = (!data.isNull("padding") && data.has("padding"))
                ? (float) data.getDouble("padding") : null;

        final Boolean useCustomIcon = (!data.isNull("useCustomIcon") && data.has("useCustomIcon"))
                ? data.getBoolean("useCustomIcon") : null;

        final String base64CustomIcon = (!data.isNull("customIcon") && data.has("customIcon"))
                ? data.getString("customIcon") : null;

        final Bitmap customIcon = BarkoderUtil.decodeBase64BitmapOrNull(base64CustomIcon);

        getBridge().getActivity().runOnUiThread(() -> {
            barkoderView.configureCloseButton(
                    visible,
                    new float[]{ positionX, positionY },
                    iconSize,
                    tintColor,
                    backgroundColor,
                    cornerRadius,
                    padding,
                    useCustomIcon,
                    customIcon,
                    () -> {
                        notifyListeners("barkoderCloseButtonTappedEvent", new JSObject());
                    }
            );
            call.resolve();
        });

    }

    @PluginMethod
    public void configureFlashButton(PluginCall call) throws JSONException {
        if (!checkInitialized(call)) {
            return;
        }

        final JSONObject data = call.getData();

        final boolean visible;
        final float positionX, positionY;
        try {
            visible = data.getBoolean("visible");
            positionX = (float) data.getDouble("positionX");
            positionY = (float) data.getDouble("positionY");
        } catch (JSONException ex) {
            rejectInvalidArgument(call, "visible, positionX, positionY");
            return;
        }

        final Float iconSize = (!data.isNull("iconSize") && data.has("iconSize"))
                ? (float) data.getDouble("iconSize") : null;

        final String tintHex = (!data.isNull("tintColor") && data.has("tintColor")) ? data.getString("tintColor") : null;
        final String bgHex   = (!data.isNull("backgroundColor") && data.has("backgroundColor")) ? data.getString("backgroundColor") : null;

        final Integer tintColor = BarkoderUtil.hexColorToIntColorOrNull(tintHex);
        final Integer backgroundColor = BarkoderUtil.hexColorToIntColorOrNull(bgHex);

        final Float cornerRadius = (!data.isNull("cornerRadius") && data.has("cornerRadius"))
                ? (float) data.getDouble("cornerRadius") : null;

        final Float padding = (!data.isNull("padding") && data.has("padding"))
                ? (float) data.getDouble("padding") : null;

        final Boolean useCustomIcon = (!data.isNull("useCustomIcon") && data.has("useCustomIcon"))
                ? data.getBoolean("useCustomIcon") : null;

        final String base64CustomIconFlashOn = (!data.isNull("customIconFlashOn") && data.has("customIconFlashOn"))
                ? data.getString("customIconFlashOn") : null;

        final String base64CustomIconFlashOff = (!data.isNull("customIconFlashOff") && data.has("customIconFlashOff"))
                ? data.getString("customIconFlashOff") : null;

        final Bitmap customIconFlashOn = BarkoderUtil.decodeBase64BitmapOrNull(base64CustomIconFlashOn);
        final Bitmap customIconFlashOff = BarkoderUtil.decodeBase64BitmapOrNull(base64CustomIconFlashOff);

        getBridge().getActivity().runOnUiThread(() -> {
            barkoderView.configureFlashButton(
                    visible,
                    new float[]{ positionX, positionY },
                    iconSize,
                    tintColor,
                    backgroundColor,
                    cornerRadius,
                    padding,
                    useCustomIcon,
                    customIconFlashOn,
                    customIconFlashOff
            );
            call.resolve();
        });
    }

    @PluginMethod
    public void configureZoomButton(PluginCall call) throws JSONException {
        if (!checkInitialized(call)) {
            return;
        }

        final JSONObject data = call.getData();

        final boolean visible;
        final float positionX, positionY;
        try {
            visible = data.getBoolean("visible");
            positionX = (float) data.getDouble("positionX");
            positionY = (float) data.getDouble("positionY");
        } catch (JSONException ex) {
            rejectInvalidArgument(call, "visible, positionX, positionY");
            return;
        }

        final Float iconSize = (!data.isNull("iconSize") && data.has("iconSize"))
                ? (float) data.getDouble("iconSize") : null;

        final String tintHex = (!data.isNull("tintColor") && data.has("tintColor")) ? data.getString("tintColor") : null;
        final String bgHex   = (!data.isNull("backgroundColor") && data.has("backgroundColor")) ? data.getString("backgroundColor") : null;

        final Integer tintColor = BarkoderUtil.hexColorToIntColorOrNull(tintHex);
        final Integer backgroundColor = BarkoderUtil.hexColorToIntColorOrNull(bgHex);

        final Float cornerRadius = (!data.isNull("cornerRadius") && data.has("cornerRadius"))
                ? (float) data.getDouble("cornerRadius") : null;

        final Float padding = (!data.isNull("padding") && data.has("padding"))
                ? (float) data.getDouble("padding") : null;

        final Boolean useCustomIcon = (!data.isNull("useCustomIcon") && data.has("useCustomIcon"))
                ? data.getBoolean("useCustomIcon") : null;

        final String base64CustomIconZoomedIn = (!data.isNull("customIconZoomedIn") && data.has("customIconZoomedIn"))
                ? data.getString("customIconZoomedIn") : null;

        final String base64CustomIconZoomedOut = (!data.isNull("customIconZoomedOut") && data.has("customIconZoomedOut"))
                ? data.getString("customIconZoomedOut") : null;

        final Float zoomedInFactor = (!data.isNull("zoomedInFactor") && data.has("zoomedInFactor"))
                ? (float) data.getDouble("zoomedInFactor") : null;
        final Float zoomedOutFactor = (!data.isNull("zoomedOutFactor") && data.has("zoomedOutFactor"))
                ? (float) data.getDouble("zoomedOutFactor") : null;

        final Bitmap customIconZoomedIn = BarkoderUtil.decodeBase64BitmapOrNull(base64CustomIconZoomedIn);
        final Bitmap customIconZoomedOut = BarkoderUtil.decodeBase64BitmapOrNull(base64CustomIconZoomedOut);

        getBridge().getActivity().runOnUiThread(() -> {
            barkoderView.configureZoomButton(
                    visible,
                    new float[]{ positionX, positionY },
                    iconSize,
                    tintColor,
                    backgroundColor,
                    cornerRadius,
                    padding,
                    useCustomIcon,
                    customIconZoomedIn,
                    customIconZoomedOut,
                    zoomedInFactor,
                    zoomedOutFactor
            );
            call.resolve();
        });
    }

    @PluginMethod
    public void selectVisibleBarcodes(PluginCall call) {
        if (!checkViewReady(call)) {
            return;
        }

        barkoderView.selectVisibleBarcodes();

        call.resolve();
    }

    @PluginMethod
    public void resetARCache(PluginCall call) {
        if (!checkViewReady(call)) {
            return;
        }

        barkoderView.resetArCache();

        call.resolve();
    }

    @PluginMethod
    public void setPowerSavingMode(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        Integer value = call.getInt("value");
        if (value == null) {
            rejectInvalidArgument(call, "value");
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            barkoderView.config.setPowerSavingMode(value);
        });

        call.resolve();
    }

    // Getters

    @PluginMethod
    public void isFlashAvailable(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            barkoderView.isFlashAvailable(value -> call.resolve(toJSObjectBool("isFlashAvailable", value)));
        });
    }

    @PluginMethod
    public void isCloseSessionOnResultEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isCloseSessionOnResultEnabled",
                    barkoderView.config.isCloseSessionOnResultEnabled()));
        });
    }

    @PluginMethod
    public void isImageResultEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isImageResultEnabled", barkoderView.config.isImageResultEnabled()));
        });
    }

    @PluginMethod
    public void isLocationInImageResultEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isLocationInImageResultEnabled",
                    barkoderView.config.isLocationInImageResultEnabled()));
        });
    }

    @PluginMethod
    public void isLocationInPreviewEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(
                    toJSObjectBool("isLocationInPreviewEnabled", barkoderView.config.isLocationInPreviewEnabled()));
        });
    }

    @PluginMethod
    public void isPinchToZoomEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isPinchToZoomEnabled", barkoderView.config.isPinchToZoomEnabled()));
        });
    }

    @PluginMethod
    public void isPreviewMirrored(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isPreviewMirrored", barkoderView.isPreviewMirrored()));
        });
    }

    @PluginMethod
    public void isRegionOfInterestVisible(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isRegionOfInterestVisible", barkoderView.config.isRegionOfInterestVisible()));
        });
    }

    @PluginMethod
    public void isBeepOnSuccessEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isBeepOnSuccessEnabled", barkoderView.config.isBeepOnSuccessEnabled()));
        });
    }

    @PluginMethod
    public void isVibrateOnSuccessEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isVibrateOnSuccessEnabled", barkoderView.config.isVibrateOnSuccessEnabled()));
        });
    }

    @PluginMethod
    public void getVersion(PluginCall call) {
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectString("version", Barkoder.GetVersion()));
        });
    }

    @PluginMethod
    public void getLibVersion(PluginCall call) {
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectString("libVersion", Barkoder.GetLibVersion()));
        });
    }

    @PluginMethod
    public void getLocationLineColorHex(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            String hexColor = String.format("#%08X", barkoderView.config.getLocationLineColor());
            call.resolve(toJSObjectString("locationLineColorHex", hexColor));
        });
    }

    @PluginMethod
    public void getRoiLineColorHex(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            String hexColor = String.format("#%08X", barkoderView.config.getRoiLineColor());
            call.resolve(toJSObjectString("roiLineColorHex", hexColor));
        });
    }

    @PluginMethod
    public void getRoiOverlayBackgroundColorHex(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            String hexColor = String.format("#%08X", barkoderView.config.getRoiOverlayBackgroundColor());
            call.resolve(toJSObjectString("roiOverlayBackgroundColorHex", hexColor));
        });
    }

    @PluginMethod
    public void getRoiCenterMark(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectInt("roiCenterMark", barkoderView.config.getRoiCenterMark().ordinal()));
        });
    }

    @PluginMethod
    public void getMaxZoomFactor(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            barkoderView.getMaxZoomFactor(value -> call.resolve(toJSObjectFloat("maxZoomFactor", value)));
        });
    }

    @PluginMethod
    public void getCurrentZoomFactor(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectFloat("currentZoomFactor", barkoderView.getCurrentZoomFactor()));
        });
    }

    @PluginMethod
    public void getLocationLineWidth(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectFloat("locationLineWidth", barkoderView.config.getLocationLineWidth()));
        });
    }

    @PluginMethod
    public void getRoiLineWidth(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectFloat("roiLineWidth", barkoderView.config.getRoiLineWidth()));
        });
    }

    @PluginMethod
    public void getRegionOfInterest(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            Barkoder.BKRect roiRect = barkoderView.config.getRegionOfInterest();
            JSObject jsObject = new JSObject();
            jsObject.put("roiX", roiRect.left);
            jsObject.put("roiY", roiRect.top);
            jsObject.put("roiWidth", roiRect.width);
            jsObject.put("roiHeight", roiRect.height);
            call.resolve(jsObject);
        });
    }

    @PluginMethod
    public void getBarcodeTypeLengthRange(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        final int barcodeTypeOrdinal;
        try {
            barcodeTypeOrdinal = call.getData().getInt("type");
        } catch (JSONException ex) {
            rejectInvalidArgument(call, "type");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            if (barcodeTypeOrdinal == Barkoder.BarcodeType.Code128.ordinal() ||
                    barcodeTypeOrdinal == Barkoder.BarcodeType.Code93.ordinal() ||
                    barcodeTypeOrdinal == Barkoder.BarcodeType.Code39.ordinal() ||
                    barcodeTypeOrdinal == Barkoder.BarcodeType.Codabar.ordinal() ||
                    barcodeTypeOrdinal == Barkoder.BarcodeType.Code11.ordinal() ||
                    barcodeTypeOrdinal == Barkoder.BarcodeType.Msi.ordinal()) {
                try {
                    final Barkoder.SpecificConfig specificConfig = BarkoderUtil
                            .getSpecificConfigRefFromBarcodeTypeOrdinal(barcodeTypeOrdinal,
                                    barkoderView.config.getDecoderConfig());

                    if (specificConfig != null) {
                        JSObject jsObject = new JSObject();
                        jsObject.put(specificConfig.typeName,
                                Arrays.asList(specificConfig.minimumLength, specificConfig.maximumLength));
                        call.resolve(jsObject);
                    } else {
                        sendErrorReject(BarkoderPluginErrors.BARCODE_TYPE_NOT_FOUNDED, null, call);
                    }
                } catch (Exception ex) {
                    sendErrorReject(BarkoderPluginErrors.BARCODE_TYPE_NOT_FOUNDED, ex.getMessage(), call);
                }
            } else {
                sendErrorReject(BarkoderPluginErrors.BARCODE_TYPE_NOT_SUPPORTED, null, call);
            }
        });
    }

    @PluginMethod
    public void getMsiChecksumType(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectInt("msiChecksumType",
                    barkoderView.config.getDecoderConfig().Msi.checksumType.ordinal()));
        });
    }

    @PluginMethod
    public void getCode39ChecksumType(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectInt("code39ChecksumType",
                    barkoderView.config.getDecoderConfig().Code39.checksumType.ordinal()));
        });
    }

    @PluginMethod
    public void getCode11ChecksumType(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectInt("code11ChecksumType",
                    barkoderView.config.getDecoderConfig().Code11.checksumType.ordinal()));
        });
    }

    @PluginMethod
    public void getEncodingCharacterSet(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectString("encodingCharacterSet",
                    barkoderView.config.getDecoderConfig().encodingCharacterSet));
        });
    }

    @PluginMethod
    public void getDecodingSpeed(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(
                    toJSObjectInt("decodingSpeed", barkoderView.config.getDecoderConfig().decodingSpeed.ordinal()));
        });
    }

    @PluginMethod
    public void getFormattingType(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectInt("formattingType",
                    barkoderView.config.getDecoderConfig().formattingType.ordinal()));
        });
    }

    @PluginMethod
    public void getThreadsLimit(PluginCall call) {
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectInt("threadsLimit", BarkoderConfig.GetThreadsLimit()));
        });
    }

    @PluginMethod
    public void getMaximumResultsCount(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectInt("maximumResultsCount",
                    barkoderView.config.getDecoderConfig().maximumResultsCount));
        });
    }

    @PluginMethod
    public void isBarcodeTypeEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        final int barcodeTypeOrdinal;
        try {
            barcodeTypeOrdinal = call.getData().getInt("type");
        } catch (JSONException ex) {
            rejectInvalidArgument(call, "type");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            try {
                final Barkoder.SpecificConfig specificConfig = BarkoderUtil.getSpecificConfigRefFromBarcodeTypeOrdinal(
                        barcodeTypeOrdinal,
                        barkoderView.config.getDecoderConfig());

                if (specificConfig != null) {
                    JSObject jsObject = new JSObject();
                    jsObject.put(specificConfig.typeName, specificConfig.enabled);
                    call.resolve(jsObject);
                } else {
                    sendErrorReject(BarkoderPluginErrors.BARCODE_TYPE_NOT_FOUNDED, null, call);
                }
            } catch (Exception ex) {
                sendErrorReject(BarkoderPluginErrors.BARCODE_TYPE_NOT_FOUNDED, ex.getMessage(), call);
            }
        });
    }

    @PluginMethod
    public void getMulticodeCachingEnabled(PluginCall call) {
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("multicodeCachingEnabled", BarkoderConfig.IsMulticodeCachingEnabled()));
        });
    }

    @PluginMethod
    public void getMulticodeCachingDuration(PluginCall call) {
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectInt("multicodeCachingDuration", BarkoderConfig.GetMulticodeCachingDuration()));
        });
    }

    @PluginMethod
    public void isUpcEanDeblurEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isUpcEanDeblurEnabled", barkoderView.config.getDecoderConfig().upcEanDeblur));
        });
    }

    @PluginMethod
    public void isMisshaped1DEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(
                    toJSObjectBool("isMisshaped1DEnabled", barkoderView.config.getDecoderConfig().enableMisshaped1D));
        });
    }

    @PluginMethod
    public void isBarcodeThumbnailOnResultEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isBarcodeThumbnailOnResultEnabled",
                    barkoderView.config.getThumbnailOnResulEnabled()));
        });
    }

    @PluginMethod
    public void getThresholdBetweenDuplicatesScans(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectInt("thresholdBetweenDuplicatesScans",
                    barkoderView.config.getThresholdBetweenDuplicatesScans()));
        });
    }

    @PluginMethod
    public void getResultConfirmationCount(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectInt("resultConfirmationCount",
                    barkoderView.config.getResultConfirmationCount()));
        });
    }

    @PluginMethod
    public void getResultConfirmationTimeoutMs(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectInt("resultConfirmationTimeoutMs",
                    barkoderView.config.getResultConfirmationTimeoutMs()));
        });
    }

    @PluginMethod
    public void getResultConfirmationMinDurationMs(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectInt("resultConfirmationMinDurationMs",
                    barkoderView.config.getResultConfirmationMinDurationMs()));
        });
    }

    @PluginMethod
    public void getResultConfirmationResetOnNewBarcodeMs(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectInt("resultConfirmationResetOnNewBarcodeMs", barkoderView.config.getResultConfirmationResetOnNewBarcodeMs()));
        });
    }

    @PluginMethod
    public void isVINRestrictionsEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isVINRestrictionsEnabled",
                    barkoderView.config.getDecoderConfig().enableVINRestrictions));
        });
    }

    @PluginMethod
    public void getBarkoderResolution(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectInt("barkoderResolution", barkoderView.config.getBarkoderResolution().ordinal()));
        });
    }

    @PluginMethod
    public void isDatamatrixDpmModeEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isDatamatrixDpmModeEnabled",
                    barkoderView.config.getDecoderConfig().Datamatrix.dpmMode));
        });
    }

    @PluginMethod
    public void isQrDpmModeEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isQrDpmModeEnabled",
                    barkoderView.config.getDecoderConfig().QR.dpmMode));
        });
    }

    @PluginMethod
    public void isQrMultiPartMergeEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isQrMultiPartMergeEnabled",
                    barkoderView.config.getDecoderConfig().QR.multiPartMerge));
        });
    }

    @PluginMethod
    public void isQrMicroDpmModeEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isQrMicroDpmModeEnabled",
                    barkoderView.config.getDecoderConfig().QRMicro.dpmMode));
        });
    }

    @PluginMethod
    public void isIdDocumentMasterChecksumEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isIdDocumentMasterChecksumEnabled",
                    barkoderView.config.getDecoderConfig().IDDocument.masterChecksumType.ordinal() == 1));
        });
    }

    @PluginMethod
    public void getMatchFilter(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectString("matchFilter", barkoderView.config.getDecoderConfig().matchFilter));
        });
    }

    @PluginMethod
    public void getReturnOnlyMatchedResults(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("returnOnlyMatchedResults", barkoderView.config.getDecoderConfig().returnOnlyMatchedResults));
        });
    }

    @PluginMethod
    public void getScanningIndicatorColorHex(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            String hexColor = String.format("#%08X", barkoderView.config.getScanningIndicatorColor());
            call.resolve(toJSObjectString("scanningIndicatorColorHex", hexColor));
        });
    }

    @PluginMethod
    public void getScanningIndicatorWidth(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectFloat("scanningIndicatorWidth", barkoderView.config.getScanningIndicatorWidth()));
        });
    }

    @PluginMethod
    public void getScanningIndicatorAnimation(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectInt("scanningIndicatorAnimation", barkoderView.config.getScanningIndicatorAnimation()));
        });
    }

    @PluginMethod
    public void isScanningIndicatorAlwaysVisible(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isScanningIndicatorAlwaysVisible",
                    barkoderView.config.isScanningIndicatorAlwaysVisible()));
        });
    }

    @PluginMethod
    public void getShowDuplicatesLocations(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectBool("showDuplicatesLocations", barkoderView.config.getShowDuplicatesLocations()));
      });
    }

    @PluginMethod
    public void getARMode(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        int mode = barkoderView.config.getArConfig().getARMode().ordinal();
        call.resolve(toJSObjectInt("arMode", mode));
      });
    }

    @PluginMethod
    public void getARResultDisappearanceDelayMs(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectInt("arResultDisappearanceDelayMs", barkoderView.config.getArConfig().getResultDisappearanceDelayMs()));
      });
    }

    @PluginMethod
    public void getARLocationTransitionSpeed(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectFloat("arLocationTransitionSpeed", barkoderView.config.getArConfig().getLocationTransitionSpeed()));
      });
    }

    @PluginMethod
    public void getAROverlayRefresh(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectInt("arOverlayRefresh", barkoderView.config.getArConfig().getOverlayRefresh().ordinal()));
      });
    }

    @PluginMethod
    public void getARSelectedLocationColor(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        String hexColor = String.format("#%08X", barkoderView.config.getArConfig().getSelectedLocationColor());
        call.resolve(toJSObjectString("arSelectedLocationColor", hexColor));
      });
    }

    @PluginMethod
    public void getARNonSelectedLocationColor(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        String hexColor = String.format("#%08X", barkoderView.config.getArConfig().getNonSelectedLocationColor());
        call.resolve(toJSObjectString("arNonSelectedLocationColor", hexColor));
      });
    }

    @PluginMethod
    public void getARSelectedLocationLineWidth(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectFloat("arSelectedLocationLineWidth", barkoderView.config.getArConfig().getSelectedLocationLineWidth()));
      });
    }

    @PluginMethod
    public void getARNonSelectedLocationLineWidth(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectFloat("arNonSelectedLocationLineWidth", barkoderView.config.getArConfig().getNonSelectedLocationLineWidth()));
      });
    }

    @PluginMethod
    public void getARLocationType(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectInt("arLocationType", barkoderView.config.getArConfig().getLocationType().ordinal()));
      });
    }

    @PluginMethod
    public void isARDoubleTapToFreezeEnabled(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectBool("isARDoubleTapToFreezeEnabled", barkoderView.config.getArConfig().isDoubleTapToFreezeEnabled()));
      });
    }

    @PluginMethod
    public void isARImageResultEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isARImageResultEnabled", barkoderView.config.getArConfig().isImageResultEnabled()));
        });
    }

    @PluginMethod
    public void isARBarcodeThumbnailOnResultEnabled(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isARBarcodeThumbnailOnResultEnabled", barkoderView.config.getArConfig().isBarcodeThumbnailOnResultEnabled()));
        });
    }

    @PluginMethod
    public void getARResultLimit(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectInt("arResultLimit", barkoderView.config.getArConfig().getResultLimit()));
      });
    }

    @PluginMethod
    public void getARContinueScanningOnLimit(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectBool("arContinueScanningOnLimit", barkoderView.config.getArConfig().getContinueScanningOnLimit()));
      });
    }

    @PluginMethod
    public void getAREmitResultsAtSessionEndOnly(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectBool("arEmitResultsAtSessionEndOnly", barkoderView.config.getArConfig().getEmitResultsAtSessionEndOnly()));
      });
    }

    @PluginMethod
    public void getARHeaderHeight(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectFloat("arHeaderHeight", barkoderView.config.getArConfig().getHeaderHeight()));
      });
    }

    @PluginMethod
    public void getARHeaderShowMode(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectInt("arHeaderShowMode", barkoderView.config.getArConfig().getHeaderShowMode().ordinal()));
      });
    }

    @PluginMethod
    public void getARHeaderMaxTextHeight(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectFloat("arHeaderMaxTextHeight", barkoderView.config.getArConfig().getHeaderMaxTextHeight()));
      });
    }

    @PluginMethod
    public void getARHeaderMinTextHeight(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectFloat("arHeaderMinTextHeight", barkoderView.config.getArConfig().getHeaderMinTextHeight()));
      });
    }

    @PluginMethod
    public void getARHeaderTextColorSelected(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        String hexColor = String.format("#%08X", barkoderView.config.getArConfig().getHeaderTextColorSelected());
        call.resolve(toJSObjectString("arHeaderTextColorSelected", hexColor));
      });
    }

    @PluginMethod
    public void getARHeaderTextColorNonSelected(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        String hexColor = String.format("#%08X", barkoderView.config.getArConfig().getHeaderTextColorNonSelected());
        call.resolve(toJSObjectString("arHeaderTextColorNonSelected", hexColor));
      });
    }

    @PluginMethod
    public void getARHeaderHorizontalTextMargin(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectFloat("arHeaderHorizontalTextMargin", barkoderView.config.getArConfig().getHeaderHorizontalTextMargin()));
      });
    }

    @PluginMethod
    public void getARHeaderVerticalTextMargin(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectFloat("arHeaderVerticalTextMargin", barkoderView.config.getArConfig().getHeaderVerticalTextMargin()));
      });
    }

    @PluginMethod
    public void getARHeaderTextFormat(PluginCall call) {
      if (!checkInitialized(call)) {
        return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectString("arHeaderTextFormat", barkoderView.config.getArConfig().getHeaderTextFormat()));
      });
    }

    @PluginMethod
    public void getARReturnOnlyMatchedResults(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("arReturnOnlyMatchedResults", barkoderView.config.getArConfig().getReturnOnlyMatchedResults()));
        });
    }

    @PluginMethod
    public void getARDisplayOnlyMatchedResults(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("arDisplayOnlyMatchedResults", barkoderView.config.getArConfig().getDisplayOnlyMatchedResults()));
        });
    }

    @PluginMethod
    public void getPowerSavingMode(PluginCall call) {
        if (!checkInitialized(call)) {
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectInt("powerSavingMode", barkoderView.config.getPowerSavingMode()));
        });
    }

    @PluginMethod
    public void getDeviceId(PluginCall call) {
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectString("deviceId", Barkoder.GetDeviceId()));
        });
    }

    // Helpers

    public JSObject toJSObjectBool(String message, Boolean boolValue) {
        JSObject jsObject = new JSObject();
        return jsObject.put(message, boolValue);
    }

    public JSObject toJSObjectString(String message, String stringValue) {
        JSObject jsObject = new JSObject();
        return jsObject.put(message, stringValue);
    }

    public JSObject toJSObjectFloat(String message, Float floatValue) {
        JSObject jsObject = new JSObject();
        return jsObject.put(message, floatValue);
    }

    public JSObject toJSObjectInt(String message, Integer intValue) {
        JSObject jsObject = new JSObject();
        return jsObject.put(message, intValue);
    }

    private void sendErrorReject(BarkoderPluginErrors error, String message, PluginCall call) {
        call.reject(error.getErrorMessage() + (message != null ? message : ""), error.getErrorCode());
    }

    // Renames the keys that equal a key of the map, at every level. A substring is never replaced ("qr" leaves
    // "qrMicro" alone) and values are never touched, so a matchFilter or header text format stays as it was given
    private static JSONObject renameConfigKeys(JSONObject source, Map<String, String> sdkKeys) throws JSONException {
        JSONObject renamed = new JSONObject();
        Iterator<String> keys = source.keys();
        while (keys.hasNext()) {
            String key = keys.next();
            Object value = source.get(key);
            String sdkKey = sdkKeys.get(key);
            renamed.put(sdkKey != null ? sdkKey : key,
                    value instanceof JSONObject ? renameConfigKeys((JSONObject) value, sdkKeys) : value);
        }
        return renamed;
    }

    // A call that needs the view, made before initialize(), rejects instead of crashing the app. Its work runs on the
    // UI thread after initialize()'s, so having called initialize() is enough
    private boolean checkInitialized(PluginCall call) {
        if (barkoderView != null || initializeCalled) {
            return true;
        }
        call.reject("Barkoder isn't initialized: call initialize() first");
        return false;
    }

    // For a call that uses the view right away instead of on the UI thread, the view itself has to exist already
    private boolean checkViewReady(PluginCall call) {
        if (barkoderView != null) {
            return true;
        }
        call.reject("Barkoder isn't initialized: call initialize() first");
        return false;
    }

    // A required argument is missing or has the wrong type. Rejecting keeps the JS promise from waiting forever
    private void rejectInvalidArgument(PluginCall call, String name) {
        call.reject("Missing or invalid argument: " + name);
    }

    public int getScaledPixels(float pixels) {
        // Get the screen's density scale
        final float scale = getBridge().getActivity().getResources().getDisplayMetrics().density;
        // Convert the dps to pixels, based on density scale
        return (int) (pixels * scale + 0.5f);
    }

}
