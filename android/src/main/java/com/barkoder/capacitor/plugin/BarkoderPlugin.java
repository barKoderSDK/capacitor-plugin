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
import java.util.Map;

@CapacitorPlugin(name = "Barkoder")
public class BarkoderPlugin extends Plugin implements BarkoderResultCallback {

    BarkoderView barkoderView;
    Integer barkoderViewParentId;
    Integer DEFAULT_WIDTH = 400;
    Integer DEFAULT_HEIGHT = 400;
    String licenseKey = "";
    // set as soon as initialize() is accepted: the view itself is built a moment later on the UI thread, and calls
    // that follow at once (the README does not await initialize) are queued behind it, in order
    private volatile boolean initRequested = false;

    /** Rejects the call (instead of a NullPointerException on the UI thread that ends the app) when initialize() was never called. */
    private boolean ready(PluginCall call, String method) {
        if (barkoderView == null && !initRequested) {
            call.reject("Barkoder." + method + "(): call initialize() first");
            return false;
        }
        return true;
    }

    @PluginMethod
    public void initialize(PluginCall call) {
        final Integer width = call.getInt("width", DEFAULT_WIDTH);
        final Integer height = call.getInt("height", DEFAULT_HEIGHT);
        final Integer x = call.getInt("x", 0);
        final Integer y = call.getInt("y", 0);

        if (width == null || height == null || x == null || y == null) {
            call.reject("Barkoder.initialize(): missing or invalid argument 'width' or 'height' or 'x' or 'y'");
            return;
        }

        initRequested = true;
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
            call.reject("Barkoder.registerWithLicenseKey(): missing or invalid argument 'licenseKey'");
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
        if (!ready(call, "setZoomFactor")) {
            return;
        }
        Float zoomFactor = call.getFloat("value");
        if (zoomFactor == null) {
            call.reject("Barkoder.setZoomFactor(): missing or invalid argument 'value'");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.setZoomFactor(zoomFactor));

        call.resolve();
    }

    @PluginMethod
    public void setFlashEnabled(PluginCall call) {
        if (!ready(call, "setFlashEnabled")) {
            return;
        }
        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            call.reject("Barkoder.setFlashEnabled(): missing or invalid argument 'enabled'");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.setFlashEnabled(enabled));

        call.resolve();
    }

    @PluginMethod
    public void startCamera(PluginCall call) {
        if (!ready(call, "startCamera")) {
            return;
        }
        barkoderView.startCamera();

        call.resolve();
    }

    @PluginMethod
    public void startScanning(PluginCall call) {
        if (!ready(call, "startScanning")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.startScanning(this));
        call.resolve();
    }

    @PluginMethod
    public void stopScanning(PluginCall call) {
        if (!ready(call, "stopScanning")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.stopScanning());

        call.resolve();
    }

    @PluginMethod
    public void pauseScanning(PluginCall call) {
        if (!ready(call, "pauseScanning")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.pauseScanning());

        call.resolve();
    }

    @PluginMethod
    public void freezeScanning(PluginCall call) {
        if (!ready(call, "freezeScanning")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.freezeScanning());

        call.resolve();
    }

    @PluginMethod
    public void unfreezeScanning(PluginCall call) {
        if (!ready(call, "unfreezeScanning")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.unfreezeScanning());

        call.resolve();
    }

    @PluginMethod
    public void captureImage(PluginCall call) {
        if (!ready(call, "captureImage")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.captureImage());

        call.resolve();
    }

    @PluginMethod
    public void scanImage(PluginCall call) {
        String base64 = call.getString("base64");
        if (base64 == null) {
            call.reject("Barkoder.scanImage(): missing or invalid argument 'base64'");
            return;
        }
        if (!ready(call, "scanImage")) {
            return;
        }

        // accept a data URL too ("data:image/png;base64,....": the browser's own form of a picture)
        if (base64.startsWith("data:")) {
            int comma = base64.indexOf(',');
            if (comma >= 0) {
                base64 = base64.substring(comma + 1);
            }
        }

        final Bitmap image;
        try {
            byte[] imageData = android.util.Base64.decode(base64, android.util.Base64.DEFAULT);
            image = BitmapFactory.decodeByteArray(imageData, 0, imageData.length);
        } catch (IllegalArgumentException ex) {
            call.reject("Barkoder.scanImage(): 'base64' is not valid base64");
            return;
        }
        if (image == null) {
            call.reject("Barkoder.scanImage(): 'base64' is not a readable picture");
            return;
        }

        getBridge().getActivity().runOnUiThread(
                () -> BarkoderHelper.scanImage(image, barkoderView.config, this, this.barkoderView.getContext()));

        // the result arrives as a barkoderResultEvent
        call.resolve();
    }

    @PluginMethod
    public void setLocationLineColor(PluginCall call) {
        if (!ready(call, "setLocationLineColor")) {
            return;
        }
        String hexColor = call.getString("value");
        if (hexColor == null) {
            call.reject("Barkoder.setLocationLineColor(): missing or invalid argument 'value'");
            return;
        }
        getBridge().getActivity().runOnUiThread(
                () -> barkoderView.config.setLocationLineColor(BarkoderUtil.hexColorToIntColor(hexColor)));

        call.resolve();
    }

    @PluginMethod
    public void setLocationLineWidth(PluginCall call) {
        if (!ready(call, "setLocationLineWidth")) {
            return;
        }
        Float lineWidth = call.getFloat("value");
        if (lineWidth == null) {
            call.reject("Barkoder.setLocationLineWidth(): missing or invalid argument 'value'");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.setLocationLineWidth(lineWidth));

        call.resolve();
    }

    @PluginMethod
    public void setRoiLineColor(PluginCall call) {
        if (!ready(call, "setRoiLineColor")) {
            return;
        }
        String hexColor = call.getString("value");
        if (hexColor == null) {
            call.reject("Barkoder.setRoiLineColor(): missing or invalid argument 'value'");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.setRoiLineColor(BarkoderUtil.hexColorToIntColor(hexColor)));

        call.resolve();
    }

    @PluginMethod
    public void setRoiLineWidth(PluginCall call) {
        if (!ready(call, "setRoiLineWidth")) {
            return;
        }
        Float lineWidth = call.getFloat("value");
        if (lineWidth == null) {
            call.reject("Barkoder.setRoiLineWidth(): missing or invalid argument 'value'");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.setRoiLineWidth(lineWidth));

        call.resolve();
    }

    @PluginMethod
    public void setRoiOverlayBackgroundColor(PluginCall call) {
        if (!ready(call, "setRoiOverlayBackgroundColor")) {
            return;
        }
        String hexColor = call.getString("value");
        if (hexColor == null) {
            call.reject("Barkoder.setRoiOverlayBackgroundColor(): missing or invalid argument 'value'");
            return;
        }
        getBridge().getActivity().runOnUiThread(
                () -> barkoderView.config.setRoiOverlayBackgroundColor(BarkoderUtil.hexColorToIntColor(hexColor)));

        call.resolve();
    }

    @PluginMethod
    public void setRoiCenterMark(PluginCall call) {
        if (!ready(call, "setRoiCenterMark")) {
            return;
        }
        Integer index = call.getInt("value");
        if (index == null) {
            call.reject("Barkoder.setRoiCenterMark(): missing or invalid argument 'value'");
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
        if (!ready(call, "setCloseSessionOnResultEnabled")) {
            return;
        }
        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            call.reject("Barkoder.setCloseSessionOnResultEnabled(): missing or invalid argument 'enabled'");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.setCloseSessionOnResultEnabled(enabled));

        call.resolve();
    }

    @PluginMethod
    public void setImageResultEnabled(PluginCall call) {
        if (!ready(call, "setImageResultEnabled")) {
            return;
        }
        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            call.reject("Barkoder.setImageResultEnabled(): missing or invalid argument 'enabled'");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.setImageResultEnabled(enabled));

        call.resolve();
    }

    @PluginMethod
    public void setLocationInImageResultEnabled(PluginCall call) {
        if (!ready(call, "setLocationInImageResultEnabled")) {
            return;
        }
        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            call.reject("Barkoder.setLocationInImageResultEnabled(): missing or invalid argument 'enabled'");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.setLocationInImageResultEnabled(enabled));

        call.resolve();
    }

    @PluginMethod
    public void setRegionOfInterest(PluginCall call) {
        if (!ready(call, "setRegionOfInterest")) {
            return;
        }
        try {
            JSONObject arguments = call.getData();
            Double left = arguments.getDouble("left");
            Double width = arguments.getDouble("width");
            Double top = arguments.getDouble("top");
            Double height = arguments.getDouble("height");

            getBridge().getActivity().runOnUiThread(() -> {
                try {
                    barkoderView.config.setRegionOfInterest(left.floatValue(), top.floatValue(), width.floatValue(),
                            height.floatValue());

                    call.resolve();
                } catch (IllegalArgumentException ex) {
                    sendErrorReject(BarkoderPluginErrors.ROI_NOT_SET, ex.getMessage(), call);
                }
            });
        } catch (JSONException e) {
            call.reject("Barkoder.setRegionOfInterest(): missing or invalid argument (" + e.getMessage() + ")");
        }
    }

    @PluginMethod
    public void setThreadsLimit(PluginCall call) {
        Integer threadsLimit = call.getInt("value");
        if (threadsLimit == null) {
            call.reject("Barkoder.setThreadsLimit(): missing or invalid argument 'value'");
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
        if (!ready(call, "setLocationInPreviewEnabled")) {
            return;
        }
        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            call.reject("Barkoder.setLocationInPreviewEnabled(): missing or invalid argument 'enabled'");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.setLocationInPreviewEnabled(enabled));

        call.resolve();
    }

    @PluginMethod
    public void setPinchToZoomEnabled(PluginCall call) {
        if (!ready(call, "setPinchToZoomEnabled")) {
            return;
        }
        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            call.reject("Barkoder.setPinchToZoomEnabled(): missing or invalid argument 'enabled'");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.setPinchToZoomEnabled(enabled));

        call.resolve();
    }

    @PluginMethod
    public void setRegionOfInterestVisible(PluginCall call) {
        if (!ready(call, "setRegionOfInterestVisible")) {
            return;
        }
        Boolean regionOfInterestVisible = call.getBoolean("value");
        if (regionOfInterestVisible == null) {
            call.reject("Barkoder.setRegionOfInterestVisible(): missing or invalid argument 'value'");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.setRegionOfInterestVisible(regionOfInterestVisible));

        call.resolve();
    }

    @PluginMethod
    public void setBarkoderResolution(PluginCall call) {
        if (!ready(call, "setBarkoderResolution")) {
            return;
        }
        Integer resolutionIndex = call.getInt("value");
        if (resolutionIndex == null) {
            call.reject("Barkoder.setBarkoderResolution(): missing or invalid argument 'value'");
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
        if (!ready(call, "setBeepOnSuccessEnabled")) {
            return;
        }
        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            call.reject("Barkoder.setBeepOnSuccessEnabled(): missing or invalid argument 'enabled'");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.setBeepOnSuccessEnabled(enabled));

        call.resolve();
    }

    @PluginMethod
    public void setVibrateOnSuccessEnabled(PluginCall call) {
        if (!ready(call, "setVibrateOnSuccessEnabled")) {
            return;
        }
        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            call.reject("Barkoder.setVibrateOnSuccessEnabled(): missing or invalid argument 'enabled'");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.setVibrateOnSuccessEnabled(enabled));

        call.resolve();
    }

    @PluginMethod
    public void showLogMessages(PluginCall call) {
        // The TypeScript definitions declare { enabled }; { value } was what the native code read, so both are accepted.
        Boolean show = call.getBoolean("enabled");
        if (show == null) {
            show = call.getBoolean("value");
        }
        if (show == null) {
            call.reject("Barkoder.showLogMessages(): missing or invalid argument 'enabled'");
            return;
        }

        // The SDK has no switch for its log output yet (BarkoderLog only writes), so there is nothing to turn on or off.
        // The call is accepted and answered; it used to never answer.
        call.resolve();
    }

    @PluginMethod
    public void setBarcodeTypeLengthRange(PluginCall call) {
        if (!ready(call, "setBarcodeTypeLengthRange")) {
            return;
        }
        try {
            JSONObject arguments = call.getData();
            Integer barcodeTypeOrdinal = arguments.getInt("type");
            Integer min = arguments.getInt("min");
            Integer max = arguments.getInt("max");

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
        } catch (JSONException e) {
            call.reject("Barkoder.setBarcodeTypeLengthRange(): missing or invalid argument (" + e.getMessage() + ")");
        }
    }

    @PluginMethod
    public void setEncodingCharacterSet(PluginCall call) {
        if (!ready(call, "setEncodingCharacterSet")) {
            return;
        }
        String characterSet = call.getString("value");
        if (characterSet == null) {
            call.reject("Barkoder.setEncodingCharacterSet(): missing or invalid argument 'value'");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.getDecoderConfig().encodingCharacterSet = characterSet);

        call.resolve();
    }

    @PluginMethod
    public void setDecodingSpeed(PluginCall call) {
        if (!ready(call, "setDecodingSpeed")) {
            return;
        }
        Integer decodingSpeedOrdinal = call.getInt("value");
        if (decodingSpeedOrdinal == null) {
            call.reject("Barkoder.setDecodingSpeed(): missing or invalid argument 'value'");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.getDecoderConfig().decodingSpeed = Barkoder.DecodingSpeed
                        .valueOf(decodingSpeedOrdinal));

        call.resolve();
    }

    @PluginMethod
    public void setFormattingType(PluginCall call) {
        if (!ready(call, "setFormattingType")) {
            return;
        }
        Integer formattingTypeOrdinal = call.getInt("value");
        if (formattingTypeOrdinal == null) {
            call.reject("Barkoder.setFormattingType(): missing or invalid argument 'value'");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.getDecoderConfig().formattingType = Barkoder.FormattingType
                        .valueOf(formattingTypeOrdinal));

        call.resolve();
    }

    @PluginMethod
    public void setCode11ChecksumType(PluginCall call) {
        if (!ready(call, "setCode11ChecksumType")) {
            return;
        }
        Integer checksumTypeOrdinal = call.getInt("value");
        if (checksumTypeOrdinal == null) {
            call.reject("Barkoder.setCode11ChecksumType(): missing or invalid argument 'value'");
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
        if (!ready(call, "setMsiChecksumType")) {
            return;
        }
        Integer checksumTypeOrdinal = call.getInt("value");
        if (checksumTypeOrdinal == null) {
            call.reject("Barkoder.setMsiChecksumType(): missing or invalid argument 'value'");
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
        if (!ready(call, "setCode39ChecksumType")) {
            return;
        }
        Integer checksumTypeOrdinal = call.getInt("value");
        if (checksumTypeOrdinal == null) {
            call.reject("Barkoder.setCode39ChecksumType(): missing or invalid argument 'value'");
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
        if (!ready(call, "setBarcodeTypeEnabled")) {
            return;
        }
        try {
            JSONObject arguments = call.getData();
            Integer barcodeTypeOrdinal = arguments.getInt("type");
            Boolean enabled = arguments.getBoolean("enabled");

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
        } catch (JSONException e) {
            call.reject("Barkoder.setBarcodeTypeEnabled(): missing or invalid argument (" + e.getMessage() + ")");
        }
    }

    @PluginMethod
    public void setMulticodeCachingEnabled(PluginCall call) {
        Boolean multicodeCachingEnabled = call.getBoolean("enabled");
        if (multicodeCachingEnabled == null) {
            call.reject("Barkoder.setMulticodeCachingEnabled(): missing or invalid argument 'enabled'");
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
            call.reject("Barkoder.setMulticodeCachingDuration(): missing or invalid argument 'value'");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> BarkoderConfig.SetMulticodeCachingDuration(multicodeCachingDuration));

        call.resolve();
    }

    @PluginMethod
    public void setMaximumResultsCount(PluginCall call) {
        if (!ready(call, "setMaximumResultsCount")) {
            return;
        }
        Integer maximumResultsCount = call.getInt("value");
        if (maximumResultsCount == null) {
            call.reject("Barkoder.setMaximumResultsCount(): missing or invalid argument 'value'");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.getDecoderConfig().maximumResultsCount = maximumResultsCount);

        call.resolve();
    }

    @PluginMethod
    public void setBarcodeThumbnailOnResultEnabled(PluginCall call) {
        if (!ready(call, "setBarcodeThumbnailOnResultEnabled")) {
            return;
        }
        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            call.reject("Barkoder.setBarcodeThumbnailOnResultEnabled(): missing or invalid argument 'enabled'");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.setThumbnailOnResultEnabled(enabled));

        call.resolve();
    }

    @PluginMethod
    public void setThresholdBetweenDuplicatesScans(PluginCall call) {
        if (!ready(call, "setThresholdBetweenDuplicatesScans")) {
            return;
        }
        Integer thresholdBetweenDuplicatesScans = call.getInt("value");
        if (thresholdBetweenDuplicatesScans == null) {
            call.reject("Barkoder.setThresholdBetweenDuplicatesScans(): missing or invalid argument 'value'");
            return;
        }
        getBridge().getActivity().runOnUiThread(
                () -> barkoderView.config.setThresholdBetweenDuplicatesScans(thresholdBetweenDuplicatesScans));

        call.resolve();
    }

    @PluginMethod
    public void setUpcEanDeblurEnabled(PluginCall call) {
        if (!ready(call, "setUpcEanDeblurEnabled")) {
            return;
        }
        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            call.reject("Barkoder.setUpcEanDeblurEnabled(): missing or invalid argument 'enabled'");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.getDecoderConfig().upcEanDeblur = enabled);

        call.resolve();
    }

    @PluginMethod
    public void setMisshaped1DEnabled(PluginCall call) {
        if (!ready(call, "setMisshaped1DEnabled")) {
            return;
        }
        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            call.reject("Barkoder.setMisshaped1DEnabled(): missing or invalid argument 'enabled'");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.getDecoderConfig().enableMisshaped1D = enabled);

        call.resolve();
    }

    @PluginMethod
    public void setEnableVINRestrictions(PluginCall call) {
        if (!ready(call, "setEnableVINRestrictions")) {
            return;
        }
        Boolean enableVINRestrictions = call.getBoolean("value");
        if (enableVINRestrictions == null) {
            call.reject("Barkoder.setEnableVINRestrictions(): missing or invalid argument 'value'");
            return;
        }
        getBridge().getActivity().runOnUiThread(
                () -> barkoderView.config.getDecoderConfig().enableVINRestrictions = enableVINRestrictions);

        call.resolve();
    }

    @PluginMethod
    public void setDatamatrixDpmModeEnabled(PluginCall call) {
        if (!ready(call, "setDatamatrixDpmModeEnabled")) {
            return;
        }
        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            call.reject("Barkoder.setDatamatrixDpmModeEnabled(): missing or invalid argument 'enabled'");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.getDecoderConfig().Datamatrix.dpmMode = enabled);

        call.resolve();
    }

    @PluginMethod
    public void setQrDpmModeEnabled(PluginCall call) {
        if (!ready(call, "setQrDpmModeEnabled")) {
            return;
        }
        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            call.reject("Barkoder.setQrDpmModeEnabled(): missing or invalid argument 'enabled'");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.getDecoderConfig().QR.dpmMode = enabled);

        call.resolve();
    }

    @PluginMethod
    public void setQrMultiPartMergeEnabled(PluginCall call) {
        if (!ready(call, "setQrMultiPartMergeEnabled")) {
            return;
        }
        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            call.reject("Barkoder.setQrMultiPartMergeEnabled(): missing or invalid argument 'enabled'");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.getDecoderConfig().QR.multiPartMerge = enabled);
        
        call.resolve();
    }

    @PluginMethod
    public void setQrMicroDpmModeEnabled(PluginCall call) {
        if (!ready(call, "setQrMicroDpmModeEnabled")) {
            return;
        }
        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            call.reject("Barkoder.setQrMicroDpmModeEnabled(): missing or invalid argument 'enabled'");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.getDecoderConfig().QRMicro.dpmMode = enabled);

        call.resolve();
    }

    @PluginMethod
    public void configureBarkoder(PluginCall call) {
        if (!ready(call, "configureBarkoder")) {
            return;
        }
        JSONObject configAsJson = call.getObject("barkoderConfig");
        if (configAsJson == null) {
            call.reject("Barkoder.configureBarkoder(): missing or invalid argument 'barkoderConfig'");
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

                String convertedBarkoderConfigAsString = configAsJson.toString();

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

                for (Map.Entry<String, String> entry : map.entrySet()) {
                    convertedBarkoderConfigAsString = convertedBarkoderConfigAsString.replaceAll(entry.getKey(),
                            entry.getValue());
                }

                JSONObject convertedConfigAsJson = new JSONObject(convertedBarkoderConfigAsString);

                BarkoderHelper.applyJsonToConfig(barkoderView.config, convertedConfigAsJson);

                call.resolve();
            } catch (Exception ex) {
                sendErrorReject(BarkoderPluginErrors.BARKODER_CONFIG_IS_NOT_VALID, ex.getMessage(), call);
            }
        });
    }

    @PluginMethod
    public void setIdDocumentMasterChecksumEnabled(PluginCall call) {
        if (!ready(call, "setIdDocumentMasterChecksumEnabled")) {
            return;
        }
        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            call.reject("Barkoder.setIdDocumentMasterChecksumEnabled(): missing or invalid argument 'enabled'");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.getDecoderConfig().IDDocument.masterChecksumType = Barkoder.StandardChecksumType.valueOf(enabled ? 1 : 0));

        call.resolve();
    }

    @PluginMethod
    public void setUPCEexpandToUPCA(PluginCall call) {
        if (!ready(call, "setUPCEexpandToUPCA")) {
            return;
        }
        Boolean value = call.getBoolean("value");
        if (value == null) {
            call.reject("Barkoder.setUPCEexpandToUPCA(): missing or invalid argument 'value'");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.getDecoderConfig().UpcE.expandToUPCA = value);

        call.resolve();
    }

    @PluginMethod
    public void setUPCE1expandToUPCA(PluginCall call) {
        if (!ready(call, "setUPCE1expandToUPCA")) {
            return;
        }
        Boolean value = call.getBoolean("value");
        if (value == null) {
            call.reject("Barkoder.setUPCE1expandToUPCA(): missing or invalid argument 'value'");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.getDecoderConfig().UpcE1.expandToUPCA = value);

        call.resolve();
    }

    @PluginMethod
    public void setCustomOption(PluginCall call) {
        if (!ready(call, "setCustomOption")) {
            return;
        }
        try {
            JSONObject arguments = call.getData();
            String option = arguments.getString("option");
            Integer value = arguments.getInt("value");

            getBridge().getActivity().runOnUiThread(() -> {
                Barkoder.SetCustomOption(barkoderView.config.getDecoderConfig(), option, value);
                call.resolve();
            });
        } catch (JSONException e) {
            call.reject("Barkoder.setCustomOption(): missing or invalid argument (" + e.getMessage() + ")");
        }
    }

    @PluginMethod
    public void setCustomOptionGlobal(PluginCall call) {
        try {
            JSONObject arguments = call.getData();
            String option = arguments.getString("option");
            Integer value = arguments.getInt("value");

            getBridge().getActivity().runOnUiThread(() -> {
                Barkoder.SetCustomOptionGlobal(option, value);
                call.resolve();
            });
        } catch (JSONException e) {
            call.reject("Barkoder.setCustomOptionGlobal(): missing or invalid argument (" + e.getMessage() + ")");
        }
    }

    @PluginMethod
    public void setMatchFilter(PluginCall call) {
        if (!ready(call, "setMatchFilter")) {
            return;
        }
        String value = call.getString("value");
        if (value == null) {
            call.reject("Barkoder.setMatchFilter(): missing or invalid argument 'value'");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.getDecoderConfig().matchFilter = value);

        call.resolve();
    }

    @PluginMethod
    public void setReturnOnlyMatchedResults(PluginCall call) {
        if (!ready(call, "setReturnOnlyMatchedResults")) {
            return;
        }
        Boolean value = call.getBoolean("value");
        if (value == null) {
            call.reject("Barkoder.setReturnOnlyMatchedResults(): missing or invalid argument 'value'");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.getDecoderConfig().returnOnlyMatchedResults = value);

        call.resolve();
    }

    @PluginMethod
    public void setScanningIndicatorColor(PluginCall call) {
        if (!ready(call, "setScanningIndicatorColor")) {
            return;
        }
        String hexColor = call.getString("value");
        if (hexColor == null) {
            call.reject("Barkoder.setScanningIndicatorColor(): missing or invalid argument 'value'");
            return;
        }
        getBridge().getActivity()
                .runOnUiThread(() -> barkoderView.config.setScanningIndicatorColor(BarkoderUtil.hexColorToIntColor(hexColor)));

        call.resolve();
    }

    @PluginMethod
    public void setScanningIndicatorWidth(PluginCall call) {
        if (!ready(call, "setScanningIndicatorWidth")) {
            return;
        }
        Float lineWidth = call.getFloat("value");
        if (lineWidth == null) {
            call.reject("Barkoder.setScanningIndicatorWidth(): missing or invalid argument 'value'");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.setScanningIndicatorWidth(lineWidth));

        call.resolve();
    }

    @PluginMethod
    public void setScanningIndicatorAnimation(PluginCall call) {
        if (!ready(call, "setScanningIndicatorAnimation")) {
            return;
        }
        Integer animation = call.getInt("value");
        if (animation == null) {
            call.reject("Barkoder.setScanningIndicatorAnimation(): missing or invalid argument 'value'");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.setScanningIndicatorAnimation(animation));

        call.resolve();
    }

    @PluginMethod
    public void setScanningIndicatorAlwaysVisible(PluginCall call) {
        if (!ready(call, "setScanningIndicatorAlwaysVisible")) {
            return;
        }
        Boolean value = call.getBoolean("value");
        if (value == null) {
            call.reject("Barkoder.setScanningIndicatorAlwaysVisible(): missing or invalid argument 'value'");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.setScanningIndicatorAlwaysVisible(value));

        call.resolve();
    }

    @PluginMethod
    public void setDynamicExposure(PluginCall call) {
        if (!ready(call, "setDynamicExposure")) {
            return;
        }
        Integer dynamicExposure = call.getInt("value");
        if (dynamicExposure == null) {
            call.reject("Barkoder.setDynamicExposure(): missing or invalid argument 'value'");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.setDynamicExposure(dynamicExposure));

        call.resolve();
    }

    @PluginMethod
    public void setCentricFocusAndExposure(PluginCall call) {
        if (!ready(call, "setCentricFocusAndExposure")) {
            return;
        }
        Boolean value = call.getBoolean("value");
        if (value == null) {
            call.reject("Barkoder.setCentricFocusAndExposure(): missing or invalid argument 'value'");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.setCentricFocusAndExposure(value));

        call.resolve();
    }

    @PluginMethod
    public void setEnableComposite(PluginCall call) {
        if (!ready(call, "setEnableComposite")) {
            return;
        }
        Integer value = call.getInt("value");
        if (value == null) {
            call.reject("Barkoder.setEnableComposite(): missing or invalid argument 'value'");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.config.getDecoderConfig().enableComposite = value);

        call.resolve();
    }

    @PluginMethod
    public void setVideoStabilization(PluginCall call) {
        if (!ready(call, "setVideoStabilization")) {
            return;
        }
        Boolean value = call.getBoolean("value");
        if (value == null) {
            call.reject("Barkoder.setVideoStabilization(): missing or invalid argument 'value'");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.setVideoStabilization(value));

        call.resolve();
    }

    @PluginMethod
    public void setCamera(PluginCall call) {
        if (!ready(call, "setCamera")) {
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
        if (!ready(call, "setPreviewMirrored")) {
            return;
        }
        Boolean value = call.getBoolean("value");
        if (value == null) {
            call.reject("Barkoder.setPreviewMirrored(): missing or invalid argument 'value'");
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> barkoderView.setPreviewMirrored(value));

        call.resolve();
    }

    @PluginMethod
    public void setShowDuplicatesLocations(PluginCall call) {
        if (!ready(call, "setShowDuplicatesLocations")) {
            return;
        }
        Boolean value = call.getBoolean("value");
        if (value == null) {
            call.reject("Barkoder.setShowDuplicatesLocations(): missing or invalid argument 'value'");
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            barkoderView.config.setShowDuplicatesLocations(value);
        });

        call.resolve();
    }

    @PluginMethod
    public void setARMode(PluginCall call) {
        if (!ready(call, "setARMode")) {
            return;
        }
      Integer index = call.getInt("value");
      if (index == null) {
          call.reject("Barkoder.setARMode(): missing or invalid argument 'value'");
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
        if (!ready(call, "setARResultDisappearanceDelayMs")) {
            return;
        }
      Integer value = call.getInt("value");
      if (value == null) {
          call.reject("Barkoder.setARResultDisappearanceDelayMs(): missing or invalid argument 'value'");
          return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setResultDisappearanceDelayMs(value);
      });

      call.resolve();
    }

    @PluginMethod
    public void setARLocationTransitionSpeed(PluginCall call) {
        if (!ready(call, "setARLocationTransitionSpeed")) {
            return;
        }
      Float value = call.getFloat("value");
      if (value == null) {
          call.reject("Barkoder.setARLocationTransitionSpeed(): missing or invalid argument 'value'");
          return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setLocationTransitionSpeed(value);
      });

      call.resolve();
    }

    @PluginMethod
    public void setAROverlayRefresh(PluginCall call) {
        if (!ready(call, "setAROverlayRefresh")) {
            return;
        }
      Integer index = call.getInt("value");
      if (index == null) {
          call.reject("Barkoder.setAROverlayRefresh(): missing or invalid argument 'value'");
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
        if (!ready(call, "setARSelectedLocationColor")) {
            return;
        }
      String hex = call.getString("value");
      if (hex == null) {
          call.reject("Barkoder.setARSelectedLocationColor(): missing or invalid argument 'value'");
          return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setSelectedLocationColor(BarkoderUtil.hexColorToIntColor(hex));
      });

      call.resolve();
    }

    @PluginMethod
    public void setARNonSelectedLocationColor(PluginCall call) {
        if (!ready(call, "setARNonSelectedLocationColor")) {
            return;
        }
      String hex = call.getString("value");
      if (hex == null) {
          call.reject("Barkoder.setARNonSelectedLocationColor(): missing or invalid argument 'value'");
          return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setNonSelectedLocationColor(BarkoderUtil.hexColorToIntColor(hex));
      });

      call.resolve();
    }

    @PluginMethod
    public void setARSelectedLocationLineWidth(PluginCall call) {
        if (!ready(call, "setARSelectedLocationLineWidth")) {
            return;
        }
      Float value = call.getFloat("value");
      if (value == null) {
          call.reject("Barkoder.setARSelectedLocationLineWidth(): missing or invalid argument 'value'");
          return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setSelectedLocationLineWidth(value);
      });

      call.resolve();
    }

    @PluginMethod
    public void setARNonSelectedLocationLineWidth(PluginCall call) {
        if (!ready(call, "setARNonSelectedLocationLineWidth")) {
            return;
        }
      Float value = call.getFloat("value");
      if (value == null) {
          call.reject("Barkoder.setARNonSelectedLocationLineWidth(): missing or invalid argument 'value'");
          return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setNonSelectedLocationLineWidth(value);
      });

      call.resolve();
    }

    @PluginMethod
    public void setARLocationType(PluginCall call) {
        if (!ready(call, "setARLocationType")) {
            return;
        }
      Integer index = call.getInt("value");
      if (index == null) {
          call.reject("Barkoder.setARLocationType(): missing or invalid argument 'value'");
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
        if (!ready(call, "setARDoubleTapToFreezeEnabled")) {
            return;
        }
      Boolean enabled = call.getBoolean("enabled");
      if (enabled == null) {
          call.reject("Barkoder.setARDoubleTapToFreezeEnabled(): missing or invalid argument 'enabled'");
          return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setDoubleTapToFreezeEnabled(enabled);
      });

      call.resolve();
    }

    @PluginMethod
    public void setARImageResultEnabled(PluginCall call) {
        if (!ready(call, "setARImageResultEnabled")) {
            return;
        }
        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            call.reject("Barkoder.setARImageResultEnabled(): missing or invalid argument 'enabled'");
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            barkoderView.config.getArConfig().setImageResultEnabled(enabled);
        });

        call.resolve();
    }

    @PluginMethod
    public void setARBarcodeThumbnailOnResultEnabled(PluginCall call) {
        if (!ready(call, "setARBarcodeThumbnailOnResultEnabled")) {
            return;
        }
        Boolean enabled = call.getBoolean("enabled");
        if (enabled == null) {
            call.reject("Barkoder.setARBarcodeThumbnailOnResultEnabled(): missing or invalid argument 'enabled'");
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            barkoderView.config.getArConfig().setBarcodeThumbnailOnResultEnabled(enabled);
        });

        call.resolve();
    }

    @PluginMethod
    public void setARResultLimit(PluginCall call) {
        if (!ready(call, "setARResultLimit")) {
            return;
        }
      Integer value = call.getInt("value");
      if (value == null) {
          call.reject("Barkoder.setARResultLimit(): missing or invalid argument 'value'");
          return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setResultLimit(value);
      });

      call.resolve();
    }

    @PluginMethod
    public void setARContinueScanningOnLimit(PluginCall call) {
        if (!ready(call, "setARContinueScanningOnLimit")) {
            return;
        }
      Boolean value = call.getBoolean("value");
      if (value == null) {
          call.reject("Barkoder.setARContinueScanningOnLimit(): missing or invalid argument 'value'");
          return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setContinueScanningOnLimit(value);
      });

      call.resolve();
    }

    @PluginMethod
    public void setAREmitResultsAtSessionEndOnly(PluginCall call) {
        if (!ready(call, "setAREmitResultsAtSessionEndOnly")) {
            return;
        }
      Boolean value = call.getBoolean("value");
      if (value == null) {
          call.reject("Barkoder.setAREmitResultsAtSessionEndOnly(): missing or invalid argument 'value'");
          return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setEmitResultsAtSessionEndOnly(value);
      });

      call.resolve();
    }

    @PluginMethod
    public void setARHeaderHeight(PluginCall call) {
        if (!ready(call, "setARHeaderHeight")) {
            return;
        }
      Float value = call.getFloat("value");
      if (value == null) {
          call.reject("Barkoder.setARHeaderHeight(): missing or invalid argument 'value'");
          return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setHeaderHeight(value);
      });

      call.resolve();
    }

    @PluginMethod
    public void setARHeaderShowMode(PluginCall call) {
        if (!ready(call, "setARHeaderShowMode")) {
            return;
        }
      Integer index = call.getInt("value");
      if (index == null) {
          call.reject("Barkoder.setARHeaderShowMode(): missing or invalid argument 'value'");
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
        if (!ready(call, "setARHeaderMaxTextHeight")) {
            return;
        }
      Float value = call.getFloat("value");
      if (value == null) {
          call.reject("Barkoder.setARHeaderMaxTextHeight(): missing or invalid argument 'value'");
          return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setHeaderMaxTextHeight(value);
      });

      call.resolve();
    }

    @PluginMethod
    public void setARHeaderMinTextHeight(PluginCall call) {
        if (!ready(call, "setARHeaderMinTextHeight")) {
            return;
        }
      Float value = call.getFloat("value");
      if (value == null) {
          call.reject("Barkoder.setARHeaderMinTextHeight(): missing or invalid argument 'value'");
          return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setHeaderMinTextHeight(value);
      });

      call.resolve();
    }

    @PluginMethod
    public void setARHeaderTextColorSelected(PluginCall call) {
        if (!ready(call, "setARHeaderTextColorSelected")) {
            return;
        }
      String hex = call.getString("value");
      if (hex == null) {
          call.reject("Barkoder.setARHeaderTextColorSelected(): missing or invalid argument 'value'");
          return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setHeaderTextColorSelected(BarkoderUtil.hexColorToIntColor(hex));
      });

      call.resolve();
    }

    @PluginMethod
    public void setARHeaderTextColorNonSelected(PluginCall call) {
        if (!ready(call, "setARHeaderTextColorNonSelected")) {
            return;
        }
      String hex = call.getString("value");
      if (hex == null) {
          call.reject("Barkoder.setARHeaderTextColorNonSelected(): missing or invalid argument 'value'");
          return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setHeaderTextColorNonSelected(BarkoderUtil.hexColorToIntColor(hex));
      });

      call.resolve();
    }

    @PluginMethod
    public void setARHeaderHorizontalTextMargin(PluginCall call) {
        if (!ready(call, "setARHeaderHorizontalTextMargin")) {
            return;
        }
      Float value = call.getFloat("value");
      if (value == null) {
          call.reject("Barkoder.setARHeaderHorizontalTextMargin(): missing or invalid argument 'value'");
          return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setHeaderHorizontalTextMargin(value);
      });

      call.resolve();
    }

    @PluginMethod
    public void setARHeaderVerticalTextMargin(PluginCall call) {
        if (!ready(call, "setARHeaderVerticalTextMargin")) {
            return;
        }
      Float value = call.getFloat("value");
      if (value == null) {
          call.reject("Barkoder.setARHeaderVerticalTextMargin(): missing or invalid argument 'value'");
          return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setHeaderVerticalTextMargin(value);
      });

      call.resolve();
    }

    @PluginMethod
    public void setARHeaderTextFormat(PluginCall call) {
        if (!ready(call, "setARHeaderTextFormat")) {
            return;
        }
      String value = call.getString("value");
      if (value == null) {
          call.reject("Barkoder.setARHeaderTextFormat(): missing or invalid argument 'value'");
          return;
      }

      getBridge().getActivity().runOnUiThread(() -> {
        barkoderView.config.getArConfig().setHeaderTextFormat(value);
      });

      call.resolve();
    }

    @PluginMethod
    public void setARReturnOnlyMatchedResults(PluginCall call) {
        if (!ready(call, "setARReturnOnlyMatchedResults")) {
            return;
        }
        Boolean value = call.getBoolean("value");
        if (value == null) {
            call.reject("Barkoder.setARReturnOnlyMatchedResults(): missing or invalid argument 'value'");
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            barkoderView.config.getArConfig().setReturnOnlyMatchedResults(value);
        });

        call.resolve();
    }

    @PluginMethod
    public void setARDisplayOnlyMatchedResults(PluginCall call) {
        if (!ready(call, "setARDisplayOnlyMatchedResults")) {
            return;
        }
        Boolean value = call.getBoolean("value");
        if (value == null) {
            call.reject("Barkoder.setARDisplayOnlyMatchedResults(): missing or invalid argument 'value'");
            return;
        }

        getBridge().getActivity().runOnUiThread(() -> {
            barkoderView.config.getArConfig().setDisplayOnlyMatchedResults(value);
        });

        call.resolve();
    }

    @PluginMethod
    public void configureCloseButton(PluginCall call) {
        if (!ready(call, "configureCloseButton")) {
            return;
        }
        try {
            final JSONObject data = call.getData();

            final boolean visible = data.getBoolean("visible");
            final float positionX = (float) data.getDouble("positionX");
            final float positionY = (float) data.getDouble("positionY");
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

        } catch (JSONException e) {
            call.reject("Barkoder.configureCloseButton(): missing or invalid argument (" + e.getMessage() + ")");
        }
    }

    @PluginMethod
    public void configureFlashButton(PluginCall call) {
        if (!ready(call, "configureFlashButton")) {
            return;
        }
        try {
            final JSONObject data = call.getData();

            final boolean visible = data.getBoolean("visible");
            final float positionX = (float) data.getDouble("positionX");
            final float positionY = (float) data.getDouble("positionY");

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
        } catch (JSONException e) {
            call.reject("Barkoder.configureFlashButton(): missing or invalid argument (" + e.getMessage() + ")");
        }
    }

    @PluginMethod
    public void configureZoomButton(PluginCall call) {
        if (!ready(call, "configureZoomButton")) {
            return;
        }
        try {
            final JSONObject data = call.getData();

            final boolean visible = data.getBoolean("visible");

            final float positionX = (float) data.getDouble("positionX");
            final float positionY = (float) data.getDouble("positionY");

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
        } catch (JSONException e) {
            call.reject("Barkoder.configureZoomButton(): missing or invalid argument (" + e.getMessage() + ")");
        }
    }

    @PluginMethod
    public void selectVisibleBarcodes(PluginCall call) {
        if (!ready(call, "selectVisibleBarcodes")) {
            return;
        }
        barkoderView.selectVisibleBarcodes();

        call.resolve();
    }

    @PluginMethod
    public void resetARCache(PluginCall call) {
        if (!ready(call, "resetARCache")) {
            return;
        }
        barkoderView.resetArCache();

        call.resolve();
    }

    @PluginMethod
    public void setPowerSavingMode(PluginCall call) {
        if (!ready(call, "setPowerSavingMode")) {
            return;
        }
        Integer value = call.getInt("value");
        if (value == null) {
            call.reject("Barkoder.setPowerSavingMode(): missing or invalid argument 'value'");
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
        if (!ready(call, "isFlashAvailable")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            barkoderView.isFlashAvailable(value -> call.resolve(toJSObjectBool("isFlashAvailable", value)));
        });
    }

    @PluginMethod
    public void isCloseSessionOnResultEnabled(PluginCall call) {
        if (!ready(call, "isCloseSessionOnResultEnabled")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isCloseSessionOnResultEnabled",
                    barkoderView.config.isCloseSessionOnResultEnabled()));
        });
    }

    @PluginMethod
    public void isImageResultEnabled(PluginCall call) {
        if (!ready(call, "isImageResultEnabled")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isImageResultEnabled", barkoderView.config.isImageResultEnabled()));
        });
    }

    @PluginMethod
    public void isLocationInImageResultEnabled(PluginCall call) {
        if (!ready(call, "isLocationInImageResultEnabled")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isLocationInImageResultEnabled",
                    barkoderView.config.isLocationInImageResultEnabled()));
        });
    }

    @PluginMethod
    public void isLocationInPreviewEnabled(PluginCall call) {
        if (!ready(call, "isLocationInPreviewEnabled")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(
                    toJSObjectBool("isLocationInPreviewEnabled", barkoderView.config.isLocationInPreviewEnabled()));
        });
    }

    @PluginMethod
    public void isPinchToZoomEnabled(PluginCall call) {
        if (!ready(call, "isPinchToZoomEnabled")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isPinchToZoomEnabled", barkoderView.config.isPinchToZoomEnabled()));
        });
    }

    @PluginMethod
    public void isPreviewMirrored(PluginCall call) {
        if (!ready(call, "isPreviewMirrored")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isPreviewMirrored", barkoderView.isPreviewMirrored()));
        });
    }

    @PluginMethod
    public void isRegionOfInterestVisible(PluginCall call) {
        if (!ready(call, "isRegionOfInterestVisible")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isRegionOfInterestVisible", barkoderView.config.isRegionOfInterestVisible()));
        });
    }

    @PluginMethod
    public void isBeepOnSuccessEnabled(PluginCall call) {
        if (!ready(call, "isBeepOnSuccessEnabled")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isBeepOnSuccessEnabled", barkoderView.config.isBeepOnSuccessEnabled()));
        });
    }

    @PluginMethod
    public void isVibrateOnSuccessEnabled(PluginCall call) {
        if (!ready(call, "isVibrateOnSuccessEnabled")) {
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
        if (!ready(call, "getLocationLineColorHex")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            String hexColor = String.format("#%08X", barkoderView.config.getLocationLineColor());
            call.resolve(toJSObjectString("locationLineColorHex", hexColor));
        });
    }

    @PluginMethod
    public void getRoiLineColorHex(PluginCall call) {
        if (!ready(call, "getRoiLineColorHex")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            String hexColor = String.format("#%08X", barkoderView.config.getRoiLineColor());
            call.resolve(toJSObjectString("roiLineColorHex", hexColor));
        });
    }

    @PluginMethod
    public void getRoiOverlayBackgroundColorHex(PluginCall call) {
        if (!ready(call, "getRoiOverlayBackgroundColorHex")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            String hexColor = String.format("#%08X", barkoderView.config.getRoiOverlayBackgroundColor());
            call.resolve(toJSObjectString("roiOverlayBackgroundColorHex", hexColor));
        });
    }

    @PluginMethod
    public void getRoiCenterMark(PluginCall call) {
        if (!ready(call, "getRoiCenterMark")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectInt("roiCenterMark", barkoderView.config.getRoiCenterMark().ordinal()));
        });
    }

    @PluginMethod
    public void getMaxZoomFactor(PluginCall call) {
        if (!ready(call, "getMaxZoomFactor")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            barkoderView.getMaxZoomFactor(value -> call.resolve(toJSObjectFloat("maxZoomFactor", value)));
        });
    }

    @PluginMethod
    public void getCurrentZoomFactor(PluginCall call) {
        if (!ready(call, "getCurrentZoomFactor")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectFloat("currentZoomFactor", barkoderView.getCurrentZoomFactor()));
        });
    }

    @PluginMethod
    public void getLocationLineWidth(PluginCall call) {
        if (!ready(call, "getLocationLineWidth")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectFloat("locationLineWidth", barkoderView.config.getLocationLineWidth()));
        });
    }

    @PluginMethod
    public void getRoiLineWidth(PluginCall call) {
        if (!ready(call, "getRoiLineWidth")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectFloat("roiLineWidth", barkoderView.config.getRoiLineWidth()));
        });
    }

    @PluginMethod
    public void getRegionOfInterest(PluginCall call) {
        if (!ready(call, "getRegionOfInterest")) {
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
        if (!ready(call, "getBarcodeTypeLengthRange")) {
            return;
        }
        try {
            JSONObject arguments = call.getData();
            Integer barcodeTypeOrdinal = arguments.getInt("type");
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
        } catch (JSONException e) {
            call.reject("Barkoder.getBarcodeTypeLengthRange(): missing or invalid argument (" + e.getMessage() + ")");
        }
    }

    @PluginMethod
    public void getMsiChecksumType(PluginCall call) {
        if (!ready(call, "getMsiChecksumType")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectInt("msiChecksumType",
                    barkoderView.config.getDecoderConfig().Msi.checksumType.ordinal()));
        });
    }

    @PluginMethod
    public void getCode39ChecksumType(PluginCall call) {
        if (!ready(call, "getCode39ChecksumType")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectInt("code39ChecksumType",
                    barkoderView.config.getDecoderConfig().Code39.checksumType.ordinal()));
        });
    }

    @PluginMethod
    public void getCode11ChecksumType(PluginCall call) {
        if (!ready(call, "getCode11ChecksumType")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectInt("code11ChecksumType",
                    barkoderView.config.getDecoderConfig().Code11.checksumType.ordinal()));
        });
    }

    @PluginMethod
    public void getEncodingCharacterSet(PluginCall call) {
        if (!ready(call, "getEncodingCharacterSet")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectString("encodingCharacterSet",
                    barkoderView.config.getDecoderConfig().encodingCharacterSet));
        });
    }

    @PluginMethod
    public void getDecodingSpeed(PluginCall call) {
        if (!ready(call, "getDecodingSpeed")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(
                    toJSObjectInt("decodingSpeed", barkoderView.config.getDecoderConfig().decodingSpeed.ordinal()));
        });
    }

    @PluginMethod
    public void getFormattingType(PluginCall call) {
        if (!ready(call, "getFormattingType")) {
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
        if (!ready(call, "getMaximumResultsCount")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectInt("maximumResultsCount",
                    barkoderView.config.getDecoderConfig().maximumResultsCount));
        });
    }

    @PluginMethod
    public void isBarcodeTypeEnabled(PluginCall call) {
        if (!ready(call, "isBarcodeTypeEnabled")) {
            return;
        }
        try {
            JSONObject arguments = call.getData();
            Integer barcodeTypeOrdinal = arguments.getInt("type");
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
        } catch (JSONException e) {
            call.reject("Barkoder.isBarcodeTypeEnabled(): missing or invalid argument (" + e.getMessage() + ")");
        }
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
        if (!ready(call, "isUpcEanDeblurEnabled")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isUpcEanDeblurEnabled", barkoderView.config.getDecoderConfig().upcEanDeblur));
        });
    }

    @PluginMethod
    public void isMisshaped1DEnabled(PluginCall call) {
        if (!ready(call, "isMisshaped1DEnabled")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(
                    toJSObjectBool("isMisshaped1DEnabled", barkoderView.config.getDecoderConfig().enableMisshaped1D));
        });
    }

    @PluginMethod
    public void isBarcodeThumbnailOnResultEnabled(PluginCall call) {
        if (!ready(call, "isBarcodeThumbnailOnResultEnabled")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isBarcodeThumbnailOnResultEnabled",
                    barkoderView.config.getThumbnailOnResulEnabled()));
        });
    }

    @PluginMethod
    public void getThresholdBetweenDuplicatesScans(PluginCall call) {
        if (!ready(call, "getThresholdBetweenDuplicatesScans")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectInt("thresholdBetweenDuplicatesScans",
                    barkoderView.config.getThresholdBetweenDuplicatesScans()));
        });
    }

    @PluginMethod
    public void isVINRestrictionsEnabled(PluginCall call) {
        if (!ready(call, "isVINRestrictionsEnabled")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isVINRestrictionsEnabled",
                    barkoderView.config.getDecoderConfig().enableVINRestrictions));
        });
    }

    @PluginMethod
    public void getBarkoderResolution(PluginCall call) {
        if (!ready(call, "getBarkoderResolution")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectInt("barkoderResolution", barkoderView.config.getBarkoderResolution().ordinal()));
        });
    }

    @PluginMethod
    public void isDatamatrixDpmModeEnabled(PluginCall call) {
        if (!ready(call, "isDatamatrixDpmModeEnabled")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isDatamatrixDpmModeEnabled",
                    barkoderView.config.getDecoderConfig().Datamatrix.dpmMode));
        });
    }

    @PluginMethod
    public void isQrDpmModeEnabled(PluginCall call) {
        if (!ready(call, "isQrDpmModeEnabled")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isQrDpmModeEnabled",
                    barkoderView.config.getDecoderConfig().QR.dpmMode));
        });
    }

    @PluginMethod
    public void isQrMultiPartMergeEnabled(PluginCall call) {
        if (!ready(call, "isQrMultiPartMergeEnabled")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isQrMultiPartMergeEnabled",
                    barkoderView.config.getDecoderConfig().QR.multiPartMerge));
        });
    }

    @PluginMethod
    public void isQrMicroDpmModeEnabled(PluginCall call) {
        if (!ready(call, "isQrMicroDpmModeEnabled")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isQrMicroDpmModeEnabled",
                    barkoderView.config.getDecoderConfig().QRMicro.dpmMode));
        });
    }

    @PluginMethod
    public void isIdDocumentMasterChecksumEnabled(PluginCall call) {
        if (!ready(call, "isIdDocumentMasterChecksumEnabled")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isIdDocumentMasterChecksumEnabled",
                    barkoderView.config.getDecoderConfig().IDDocument.masterChecksumType.ordinal() == 1));
        });
    }

    @PluginMethod
    public void getMatchFilter(PluginCall call) {
        if (!ready(call, "getMatchFilter")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectString("matchFilter", barkoderView.config.getDecoderConfig().matchFilter));
        });
    }

    @PluginMethod
    public void getReturnOnlyMatchedResults(PluginCall call) {
        if (!ready(call, "getReturnOnlyMatchedResults")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("returnOnlyMatchedResults", barkoderView.config.getDecoderConfig().returnOnlyMatchedResults));
        });
    }

    @PluginMethod
    public void getScanningIndicatorColorHex(PluginCall call) {
        if (!ready(call, "getScanningIndicatorColorHex")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            String hexColor = String.format("#%08X", barkoderView.config.getScanningIndicatorColor());
            call.resolve(toJSObjectString("scanningIndicatorColorHex", hexColor));
        });
    }

    @PluginMethod
    public void getScanningIndicatorWidth(PluginCall call) {
        if (!ready(call, "getScanningIndicatorWidth")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectFloat("scanningIndicatorWidth", barkoderView.config.getScanningIndicatorWidth()));
        });
    }

    @PluginMethod
    public void getScanningIndicatorAnimation(PluginCall call) {
        if (!ready(call, "getScanningIndicatorAnimation")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectInt("scanningIndicatorAnimation", barkoderView.config.getScanningIndicatorAnimation()));
        });
    }

    @PluginMethod
    public void isScanningIndicatorAlwaysVisible(PluginCall call) {
        if (!ready(call, "isScanningIndicatorAlwaysVisible")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isScanningIndicatorAlwaysVisible",
                    barkoderView.config.isScanningIndicatorAlwaysVisible()));
        });
    }

    @PluginMethod
    public void getShowDuplicatesLocations(PluginCall call) {
        if (!ready(call, "getShowDuplicatesLocations")) {
            return;
        }
      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectBool("showDuplicatesLocations", barkoderView.config.getShowDuplicatesLocations()));
      });
    }

    @PluginMethod
    public void getARMode(PluginCall call) {
        if (!ready(call, "getARMode")) {
            return;
        }
      getBridge().getActivity().runOnUiThread(() -> {
        int mode = barkoderView.config.getArConfig().getARMode().ordinal();
        call.resolve(toJSObjectInt("arMode", mode));
      });
    }

    @PluginMethod
    public void getARResultDisappearanceDelayMs(PluginCall call) {
        if (!ready(call, "getARResultDisappearanceDelayMs")) {
            return;
        }
      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectInt("arResultDisappearanceDelayMs", barkoderView.config.getArConfig().getResultDisappearanceDelayMs()));
      });
    }

    @PluginMethod
    public void getARLocationTransitionSpeed(PluginCall call) {
        if (!ready(call, "getARLocationTransitionSpeed")) {
            return;
        }
      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectFloat("arLocationTransitionSpeed", barkoderView.config.getArConfig().getLocationTransitionSpeed()));
      });
    }

    @PluginMethod
    public void getAROverlayRefresh(PluginCall call) {
        if (!ready(call, "getAROverlayRefresh")) {
            return;
        }
      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectInt("arOverlayRefresh", barkoderView.config.getArConfig().getOverlayRefresh().ordinal()));
      });
    }

    @PluginMethod
    public void getARSelectedLocationColor(PluginCall call) {
        if (!ready(call, "getARSelectedLocationColor")) {
            return;
        }
      getBridge().getActivity().runOnUiThread(() -> {
        String hexColor = String.format("#%08X", barkoderView.config.getArConfig().getSelectedLocationColor());
        call.resolve(toJSObjectString("arSelectedLocationColor", hexColor));
      });
    }

    @PluginMethod
    public void getARNonSelectedLocationColor(PluginCall call) {
        if (!ready(call, "getARNonSelectedLocationColor")) {
            return;
        }
      getBridge().getActivity().runOnUiThread(() -> {
        String hexColor = String.format("#%08X", barkoderView.config.getArConfig().getNonSelectedLocationColor());
        call.resolve(toJSObjectString("arNonSelectedLocationColor", hexColor));
      });
    }

    @PluginMethod
    public void getARSelectedLocationLineWidth(PluginCall call) {
        if (!ready(call, "getARSelectedLocationLineWidth")) {
            return;
        }
      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectFloat("arSelectedLocationLineWidth", barkoderView.config.getArConfig().getSelectedLocationLineWidth()));
      });
    }

    @PluginMethod
    public void getARNonSelectedLocationLineWidth(PluginCall call) {
        if (!ready(call, "getARNonSelectedLocationLineWidth")) {
            return;
        }
      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectFloat("arNonSelectedLocationLineWidth", barkoderView.config.getArConfig().getNonSelectedLocationLineWidth()));
      });
    }

    @PluginMethod
    public void getARLocationType(PluginCall call) {
        if (!ready(call, "getARLocationType")) {
            return;
        }
      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectInt("arLocationType", barkoderView.config.getArConfig().getLocationType().ordinal()));
      });
    }

    @PluginMethod
    public void isARDoubleTapToFreezeEnabled(PluginCall call) {
        if (!ready(call, "isARDoubleTapToFreezeEnabled")) {
            return;
        }
      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectBool("isARDoubleTapToFreezeEnabled", barkoderView.config.getArConfig().isDoubleTapToFreezeEnabled()));
      });
    }

    @PluginMethod
    public void isARImageResultEnabled(PluginCall call) {
        if (!ready(call, "isARImageResultEnabled")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isARImageResultEnabled", barkoderView.config.getArConfig().isImageResultEnabled()));
        });
    }

    @PluginMethod
    public void isARBarcodeThumbnailOnResultEnabled(PluginCall call) {
        if (!ready(call, "isARBarcodeThumbnailOnResultEnabled")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("isARBarcodeThumbnailOnResultEnabled", barkoderView.config.getArConfig().isBarcodeThumbnailOnResultEnabled()));
        });
    }

    @PluginMethod
    public void getARResultLimit(PluginCall call) {
        if (!ready(call, "getARResultLimit")) {
            return;
        }
      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectInt("arResultLimit", barkoderView.config.getArConfig().getResultLimit()));
      });
    }

    @PluginMethod
    public void getARContinueScanningOnLimit(PluginCall call) {
        if (!ready(call, "getARContinueScanningOnLimit")) {
            return;
        }
      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectBool("arContinueScanningOnLimit", barkoderView.config.getArConfig().getContinueScanningOnLimit()));
      });
    }

    @PluginMethod
    public void getAREmitResultsAtSessionEndOnly(PluginCall call) {
        if (!ready(call, "getAREmitResultsAtSessionEndOnly")) {
            return;
        }
      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectBool("arEmitResultsAtSessionEndOnly", barkoderView.config.getArConfig().getEmitResultsAtSessionEndOnly()));
      });
    }

    @PluginMethod
    public void getARHeaderHeight(PluginCall call) {
        if (!ready(call, "getARHeaderHeight")) {
            return;
        }
      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectFloat("arHeaderHeight", barkoderView.config.getArConfig().getHeaderHeight()));
      });
    }

    @PluginMethod
    public void getARHeaderShowMode(PluginCall call) {
        if (!ready(call, "getARHeaderShowMode")) {
            return;
        }
      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectInt("arHeaderShowMode", barkoderView.config.getArConfig().getHeaderShowMode().ordinal()));
      });
    }

    @PluginMethod
    public void getARHeaderMaxTextHeight(PluginCall call) {
        if (!ready(call, "getARHeaderMaxTextHeight")) {
            return;
        }
      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectFloat("arHeaderMaxTextHeight", barkoderView.config.getArConfig().getHeaderMaxTextHeight()));
      });
    }

    @PluginMethod
    public void getARHeaderMinTextHeight(PluginCall call) {
        if (!ready(call, "getARHeaderMinTextHeight")) {
            return;
        }
      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectFloat("arHeaderMinTextHeight", barkoderView.config.getArConfig().getHeaderMinTextHeight()));
      });
    }

    @PluginMethod
    public void getARHeaderTextColorSelected(PluginCall call) {
        if (!ready(call, "getARHeaderTextColorSelected")) {
            return;
        }
      getBridge().getActivity().runOnUiThread(() -> {
        String hexColor = String.format("#%08X", barkoderView.config.getArConfig().getHeaderTextColorSelected());
        call.resolve(toJSObjectString("arHeaderTextColorSelected", hexColor));
      });
    }

    @PluginMethod
    public void getARHeaderTextColorNonSelected(PluginCall call) {
        if (!ready(call, "getARHeaderTextColorNonSelected")) {
            return;
        }
      getBridge().getActivity().runOnUiThread(() -> {
        String hexColor = String.format("#%08X", barkoderView.config.getArConfig().getHeaderTextColorNonSelected());
        call.resolve(toJSObjectString("arHeaderTextColorNonSelected", hexColor));
      });
    }

    @PluginMethod
    public void getARHeaderHorizontalTextMargin(PluginCall call) {
        if (!ready(call, "getARHeaderHorizontalTextMargin")) {
            return;
        }
      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectFloat("arHeaderHorizontalTextMargin", barkoderView.config.getArConfig().getHeaderHorizontalTextMargin()));
      });
    }

    @PluginMethod
    public void getARHeaderVerticalTextMargin(PluginCall call) {
        if (!ready(call, "getARHeaderVerticalTextMargin")) {
            return;
        }
      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectFloat("arHeaderVerticalTextMargin", barkoderView.config.getArConfig().getHeaderVerticalTextMargin()));
      });
    }

    @PluginMethod
    public void getARHeaderTextFormat(PluginCall call) {
        if (!ready(call, "getARHeaderTextFormat")) {
            return;
        }
      getBridge().getActivity().runOnUiThread(() -> {
        call.resolve(toJSObjectString("arHeaderTextFormat", barkoderView.config.getArConfig().getHeaderTextFormat()));
      });
    }

    @PluginMethod
    public void getARReturnOnlyMatchedResults(PluginCall call) {
        if (!ready(call, "getARReturnOnlyMatchedResults")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("arReturnOnlyMatchedResults", barkoderView.config.getArConfig().getReturnOnlyMatchedResults()));
        });
    }

    @PluginMethod
    public void getARDisplayOnlyMatchedResults(PluginCall call) {
        if (!ready(call, "getARDisplayOnlyMatchedResults")) {
            return;
        }
        getBridge().getActivity().runOnUiThread(() -> {
            call.resolve(toJSObjectBool("arDisplayOnlyMatchedResults", barkoderView.config.getArConfig().getDisplayOnlyMatchedResults()));
        });
    }

    @PluginMethod
    public void getPowerSavingMode(PluginCall call) {
        if (!ready(call, "getPowerSavingMode")) {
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
        call.reject(error.getErrorCode(), error.getErrorMessage() + (message != null ? message : ""));
    }

    public int getScaledPixels(float pixels) {
        // Get the screen's density scale
        final float scale = getBridge().getActivity().getResources().getDisplayMetrics().density;
        // Convert the dps to pixels, based on density scale
        return (int) (pixels * scale + 0.5f);
    }

}
