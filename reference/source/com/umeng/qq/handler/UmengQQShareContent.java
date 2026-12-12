package com.umeng.qq.handler;

import android.os.Bundle;
import android.text.TextUtils;
import com.umeng.socialize.ShareContent;
import com.umeng.socialize.media.SimpleShareContent;
import com.umeng.socialize.media.UMImage;
import com.umeng.socialize.media.UMVideo;
import com.umeng.socialize.media.UMWeb;
import com.umeng.socialize.media.UMusic;
import com.umeng.socialize.utils.UmengText;

/* loaded from: classes2.dex */
public class UmengQQShareContent extends SimpleShareContent {
    public UmengQQShareContent(ShareContent shareContent) {
        super(shareContent);
    }

    public Bundle getBundle(boolean z, String str) {
        Bundle buildImageBundle;
        if (getmStyle() == 2 || getmStyle() == 3) {
            buildImageBundle = buildImageBundle();
        } else if (getmStyle() == 4) {
            buildImageBundle = buildMusicBundle();
        } else if (getmStyle() == 16) {
            buildImageBundle = buildWebBundle();
        } else if (getmStyle() == 8) {
            buildImageBundle = buildVideoBundle();
        } else {
            buildImageBundle = buildTextBundle();
            buildImageBundle.putString("error", UmengText.supportStyle(false, "text"));
        }
        if (z) {
            buildImageBundle.putInt(QQConstant.SHARE_TO_QQ_EXT_INT, 2);
        } else {
            buildImageBundle.putInt(QQConstant.SHARE_TO_QQ_EXT_INT, 1);
        }
        if (!TextUtils.isEmpty(str)) {
            buildImageBundle.putString(QQConstant.SHARE_TO_QQ_APP_NAME, str);
        }
        return buildImageBundle;
    }

    private Bundle buildTextBundle() {
        Bundle bundle = new Bundle();
        bundle.putString("summary", getText());
        bundle.putInt(QQConstant.SHARE_TO_QQ_KEY_TYPE, 1);
        return bundle;
    }

    private Bundle buildVideoBundle() {
        String str;
        UMVideo video = getVideo();
        if (video.getThumbImage() == null) {
            str = null;
        } else if (video.getThumbImage().asFileImage() != null) {
            String str2 = getUMImageScale(video.getThumbImage()) <= 0 ? UmengText.IMAGE.SHARECONTENT_THUMB_ERROR : null;
            r2 = video.getThumbImage().asFileImage().toString();
            str = str2;
        } else {
            str = UmengText.QQ.QQ_PERMISSION;
        }
        Bundle bundle = new Bundle();
        bundle.putString("title", subString(objectSetTitle(video), 45));
        bundle.putString("summary", subString(objectSetDescription(video), 60));
        bundle.putString("imageUrl", "");
        bundle.putString(QQConstant.SHARE_TO_QQ_IMAGE_LOCAL_URL, r2);
        bundle.putInt(QQConstant.SHARE_TO_QQ_KEY_TYPE, 1);
        bundle.putString(QQConstant.SHARE_TO_QQ_TARGET_URL, video.toUrl());
        if (!TextUtils.isEmpty(str)) {
            bundle.putString("error", str);
        }
        return bundle;
    }

    private Bundle buildWebBundle() {
        String str;
        UMWeb umWeb = getUmWeb();
        Bundle bundle = new Bundle();
        if (umWeb.getThumbImage() != null) {
            UMImage thumbImage = umWeb.getThumbImage();
            if (thumbImage.isUrlMedia()) {
                bundle.putString("imageUrl", thumbImage.toUrl());
            } else {
                if (umWeb.getThumbImage().asFileImage() != null) {
                    r3 = getUMImageScale(umWeb.getThumbImage()) <= 0 ? UmengText.IMAGE.SHARECONTENT_THUMB_ERROR : null;
                    str = umWeb.getThumbImage().asFileImage().toString();
                } else {
                    r3 = UmengText.QQ.QQ_PERMISSION;
                    str = null;
                }
                bundle.putString(QQConstant.SHARE_TO_QQ_IMAGE_LOCAL_URL, str);
            }
        }
        bundle.putString("title", subString(objectSetTitle(umWeb), 45));
        bundle.putString("summary", subString(objectSetDescription(umWeb), 60));
        bundle.putInt(QQConstant.SHARE_TO_QQ_KEY_TYPE, 1);
        bundle.putString(QQConstant.SHARE_TO_QQ_TARGET_URL, umWeb.toUrl());
        if (TextUtils.isEmpty(getUmWeb().toUrl())) {
            bundle.putString("error", UmengText.SHARE.EMPTY_WEB_URL);
        }
        if (!TextUtils.isEmpty(r3)) {
            bundle.putString("error", r3);
        }
        return bundle;
    }

    private Bundle buildMusicBundle() {
        String str;
        UMusic music = getMusic();
        if (music.getThumbImage() == null) {
            str = null;
        } else if (music.getThumbImage().asFileImage() != null) {
            String str2 = getUMImageScale(music.getThumbImage()) <= 0 ? UmengText.IMAGE.SHARECONTENT_THUMB_ERROR : null;
            r2 = music.getThumbImage().asFileImage().toString();
            str = str2;
        } else {
            str = UmengText.QQ.QQ_PERMISSION;
        }
        Bundle bundle = new Bundle();
        bundle.putString("title", subString(objectSetTitle(music), 45));
        bundle.putString("summary", subString(objectSetDescription(music), 60));
        bundle.putString("imageUrl", "");
        bundle.putString(QQConstant.SHARE_TO_QQ_IMAGE_LOCAL_URL, r2);
        bundle.putInt(QQConstant.SHARE_TO_QQ_KEY_TYPE, 2);
        bundle.putString(QQConstant.SHARE_TO_QQ_TARGET_URL, music.getmTargetUrl());
        bundle.putString(QQConstant.SHARE_TO_QQ_AUDIO_URL, music.toUrl());
        if (!TextUtils.isEmpty(str)) {
            bundle.putString("error", str);
        }
        return bundle;
    }

    private Bundle buildImageBundle() {
        String str;
        String str2;
        Bundle bundle = new Bundle();
        if (getImage() != null && getImage().asFileImage() != null) {
            str = getUMImageScale(getImage()) <= 0 ? UmengText.IMAGE.SHARECONTENT_IMAGE_ERROR : null;
            str2 = getImage().asFileImage().toString();
        } else {
            str = UmengText.QQ.QQ_PERMISSION;
            str2 = null;
        }
        bundle.putString("summary", getText());
        bundle.putString(QQConstant.SHARE_TO_QQ_IMAGE_LOCAL_URL, str2);
        bundle.putInt(QQConstant.SHARE_TO_QQ_KEY_TYPE, 5);
        if (!TextUtils.isEmpty(str)) {
            bundle.putString("error", str);
        }
        return bundle;
    }
}
