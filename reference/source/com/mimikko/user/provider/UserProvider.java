package com.mimikko.user.provider;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.graphics.Color;
import android.net.Uri;
import android.os.Bundle;
import android.os.Parcelable;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import com.mimikko.common.b;
import com.mimikko.common.bean.SkinInfo;
import com.mimikko.common.bean.e;
import com.mimikko.mimikkoui.task.TaskEvent;
import com.mimikko.mimikkoui.task.TaskType;
import com.mimikko.mimikkoui.task.g;
import com.mimikko.mimikkoui.user_library.models.SignRecordInfo;
import com.mimikko.user.beans.UserInformation;
import com.mimikko.user.beans.models.SignRecordEntity;
import com.mimikko.user.enums.ThemeType;
import com.mimikko.user.theme.ThemeInfo;
import com.mimikko.user.theme.a;
import def.atf;
import def.bgl;
import def.bgs;
import def.bjv;
import def.bjw;
import def.bma;
import def.brc;
import io.requery.meta.n;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.Iterator;
import java.util.List;
import java.util.TimeZone;

/* loaded from: classes2.dex */
public class UserProvider extends ContentProvider {
    public static final String EZ = "value";
    private static final String TAG = "UserProvider";
    private static final String bHA = "method_logout";
    private static final String bHB = "get_token";
    private static final String bHC = "get_skin_info";
    private static final String bHD = "is_login";
    private static final String bHw = "get_request_vip_status_time";
    private static final String bHx = "set_request_vip_status_time";
    private static final String bHy = "get_vip_status";
    private static final String bHz = "set_vip_status";
    private static final String cZq = "get_user_avatar";
    private static final String cZr = "get_title_list";
    private static final int dvd = 200;
    private static final int dve = 76;
    private static final int dvf = Color.parseColor("#f7657c");
    private TimeZone cjr = TimeZone.getTimeZone("Asia/Shanghai");

    @Override // android.content.ContentProvider
    public int delete(@NonNull Uri uri, @Nullable String str, @Nullable String[] strArr) {
        return 0;
    }

    @Override // android.content.ContentProvider
    @Nullable
    public String getType(@NonNull Uri uri) {
        return null;
    }

    @Override // android.content.ContentProvider
    @Nullable
    public Uri insert(@NonNull Uri uri, @Nullable ContentValues contentValues) {
        return null;
    }

    @Override // android.content.ContentProvider
    @Nullable
    public Cursor query(@NonNull Uri uri, @Nullable String[] strArr, @Nullable String str, @Nullable String[] strArr2, @Nullable String str2) {
        return null;
    }

    @Override // android.content.ContentProvider
    public int update(@NonNull Uri uri, @Nullable ContentValues contentValues, @Nullable String str, @Nullable String[] strArr) {
        return 0;
    }

    @Override // android.content.ContentProvider
    public boolean onCreate() {
        bma.aCU().init(getContext());
        bjw.init(getContext());
        a.hk(getContext());
        return false;
    }

    private Cursor bj(Object obj) {
        MatrixCursor matrixCursor = new MatrixCursor(new String[]{"value"});
        matrixCursor.newRow().add("value", obj);
        return matrixCursor;
    }

    private String cR(long j) {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat(bgs.cSX);
        simpleDateFormat.setTimeZone(this.cjr);
        return simpleDateFormat.format(new Date(j));
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.content.ContentProvider
    @Nullable
    public Bundle call(@NonNull String str, @Nullable String str2, @Nullable Bundle bundle) {
        char c;
        switch (str.hashCode()) {
            case -2143485377:
                if (str.equals(bHw)) {
                    c = '\t';
                    break;
                }
                c = 65535;
                break;
            case -1979665752:
                if (str.equals(bHA)) {
                    c = 1;
                    break;
                }
                c = 65535;
                break;
            case -1772256687:
                if (str.equals(bHz)) {
                    c = '\f';
                    break;
                }
                c = 65535;
                break;
            case -1743063929:
                if (str.equals(bHC)) {
                    c = 7;
                    break;
                }
                c = 65535;
                break;
            case -1308550584:
                if (str.equals(g.cPy)) {
                    c = '\r';
                    break;
                }
                c = 65535;
                break;
            case -1046264333:
                if (str.equals(g.cPz)) {
                    c = 16;
                    break;
                }
                c = 65535;
                break;
            case -70619610:
                if (str.equals(bjw.cZn)) {
                    c = 5;
                    break;
                }
                c = 65535;
                break;
            case -520483:
                if (str.equals(bHy)) {
                    c = 11;
                    break;
                }
                c = 65535;
                break;
            case 7363101:
                if (str.equals(g.cPB)) {
                    c = 18;
                    break;
                }
                c = 65535;
                break;
            case 118118420:
                if (str.equals(bHD)) {
                    c = 0;
                    break;
                }
                c = 65535;
                break;
            case 176137444:
                if (str.equals("get_user_avatar")) {
                    c = 3;
                    break;
                }
                c = 65535;
                break;
            case 665727393:
                if (str.equals(bjw.cZo)) {
                    c = 14;
                    break;
                }
                c = 65535;
                break;
            case 805948235:
                if (str.equals(bHx)) {
                    c = '\n';
                    break;
                }
                c = 65535;
                break;
            case 854181078:
                if (str.equals(bjw.cZm)) {
                    c = 4;
                    break;
                }
                c = 65535;
                break;
            case 1091559918:
                if (str.equals(b.bHE)) {
                    c = '\b';
                    break;
                }
                c = 65535;
                break;
            case 1138011320:
                if (str.equals(g.cPA)) {
                    c = 17;
                    break;
                }
                c = 65535;
                break;
            case 1147491280:
                if (str.equals(bHB)) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            case 1301541550:
                if (str.equals("get_title_list")) {
                    c = 6;
                    break;
                }
                c = 65535;
                break;
            case 2132995403:
                if (str.equals(bjw.cZp)) {
                    c = 15;
                    break;
                }
                c = 65535;
                break;
            default:
                c = 65535;
                break;
        }
        switch (c) {
            case 0:
                Bundle bundle2 = new Bundle();
                bundle2.putBoolean("value", bma.aCU().Xq());
                return bundle2;
            case 1:
                bgl.d(TAG, "UserProvider call METHOD_LOGOUT");
                com.mimikko.common.utils.eventbus.a.XT().h(atf.bHY, (Object) true);
                return null;
            case 2:
                Bundle bundle3 = new Bundle();
                bundle3.putString("value", bma.aCU().getToken());
                return bundle3;
            case 3:
                Bundle bundle4 = new Bundle();
                bundle4.putString("value", bma.aCU().avA());
                return bundle4;
            case 4:
                Bundle bundle5 = new Bundle();
                bundle5.putString("value", bma.aCU().getUserName());
                return bundle5;
            case 5:
                Bundle bundle6 = new Bundle();
                bundle6.putString("value", bma.aCU().getUserId());
                return bundle6;
            case 6:
                Bundle bundle7 = new Bundle();
                UserInformation aCX = bma.aCU().aCX();
                if (aCX != null && aCX.getTitleList() != null) {
                    ArrayList<String> arrayList = new ArrayList<>();
                    Iterator<e> it = aCX.getTitleList().iterator();
                    while (it.hasNext()) {
                        arrayList.add(it.next().getValue());
                    }
                    bundle7.putStringArrayList("value", arrayList);
                }
                return bundle7;
            case 7:
                ThemeInfo aCZ = bma.aCU().aCZ();
                SkinInfo skinInfo = new SkinInfo();
                skinInfo.setSkinType(ThemeType.fromId(aCZ.aCM()).themeType);
                skinInfo.setSkinAlpha(aCZ.getAlpha());
                skinInfo.setSkinFuzzy(aCZ.aCN());
                skinInfo.setSkinImgUrl(aCZ.getImageUrl());
                skinInfo.setSkinThemeColor(aCZ.getPrimaryColor());
                Bundle bundle8 = new Bundle();
                bundle8.putParcelable("value", skinInfo);
                return bundle8;
            case '\b':
                if (bundle == null) {
                    return null;
                }
                bundle.setClassLoader(SkinInfo.class.getClassLoader());
                SkinInfo skinInfo2 = (SkinInfo) bundle.getParcelable("value");
                if (skinInfo2 == null) {
                    return null;
                }
                bgl.d(TAG, "call: METHOD_SAVE_SKIN_INFO, " + skinInfo2);
                ThemeType fromType = ThemeType.fromType(skinInfo2.getSkinType());
                if (fromType == null) {
                    bgl.d(TAG, "call: METHOD_SAVE_SKIN_INFO, themeType is null");
                }
                boolean a = bma.aCU().a(new ThemeInfo(fromType.id, skinInfo2.getSkinFuzzy(), skinInfo2.getSkinAlpha(), skinInfo2.getSkinImgUrl(), skinInfo2.getSkinThemeColor()));
                Bundle bundle9 = new Bundle();
                bundle9.putBoolean("value", a);
                return bundle9;
            case '\t':
                Bundle bundle10 = new Bundle();
                bundle10.putLong("value", bjv.getPrefs(getContext()).getLong("user_key_request_vip_last_date", 0L));
                return bundle10;
            case '\n':
                if (bundle != null) {
                    bjv.getPrefs(getContext()).edit().putLong("user_key_request_vip_last_date", bundle.getLong("value")).apply();
                }
                return null;
            case 11:
                Bundle bundle11 = new Bundle();
                bundle11.putBoolean("value", bma.aCU().isVip());
                return bundle11;
            case '\f':
                if (bundle != null) {
                    bma.aCU().fC(bundle.getBoolean("value"));
                }
                return null;
            case '\r':
                if (bundle == null) {
                    return null;
                }
                int i = bundle.getInt("value");
                Bundle bundle12 = new Bundle();
                bundle12.putParcelable("value", com.mimikko.mimikkoui.task.b.asG().c(TaskType.fromId(i)));
                return bundle12;
            case 14:
                String userId = bma.aCU().getUserId();
                if (userId == null || bundle == null) {
                    bgl.e(TAG, "call: METHOD_RECORD_SIGN_TIME, userId=" + userId + ", extras=" + bundle);
                    return null;
                }
                bundle.setClassLoader(SignRecordInfo.class.getClassLoader());
                SignRecordInfo signRecordInfo = (SignRecordInfo) bundle.getParcelable("value");
                if (signRecordInfo == null) {
                    return null;
                }
                bgl.d(TAG, "record time, serverTime=" + cR(signRecordInfo.avy()) + ", localTime=" + cR(signRecordInfo.avz()));
                SignRecordEntity signRecordEntity = new SignRecordEntity();
                signRecordEntity.setUserId(userId);
                signRecordEntity.setServerTime(signRecordInfo.avy());
                signRecordEntity.setLocalTime(signRecordInfo.avz());
                SignRecordEntity signRecordEntity2 = (SignRecordEntity) bma.aCU().axp().bo(signRecordEntity).blockingGet();
                Bundle bundle13 = new Bundle();
                bundle13.putBoolean("value", signRecordEntity2 != null);
                return bundle13;
            case 15:
                String userId2 = bma.aCU().getUserId();
                if (userId2 == null || bundle == null) {
                    bgl.e(TAG, "call: METHOD_GET_RECORD_SIGN_INFO, userId=" + userId2 + ", extras=" + bundle);
                    return null;
                }
                bundle.setClassLoader(SignRecordInfo.class.getClassLoader());
                SignRecordInfo signRecordInfo2 = (SignRecordInfo) bundle.getParcelable("value");
                if (signRecordInfo2 == null) {
                    bgl.e(TAG, "call: METHOD_GET_RECORD_SIGN_INFO SignRecordInfo is null");
                    return null;
                }
                List<E> ve = ((brc) bma.aCU().axp().a(SignRecordEntity.class, new n[0]).g(SignRecordEntity.USER_ID.bY(userId2)).a(SignRecordEntity.SERVER_TIME.bX(Long.valueOf(Math.min(signRecordInfo2.avy(), signRecordInfo2.avz())))).a(SignRecordEntity.SERVER_TIME.bW(Long.valueOf(Math.max(signRecordInfo2.avy(), signRecordInfo2.avz())))).get()).ve();
                Bundle bundle14 = new Bundle();
                ArrayList<? extends Parcelable> arrayList2 = new ArrayList<>(ve.size());
                for (E e : ve) {
                    arrayList2.add(new SignRecordInfo(e.getServerTime(), e.getLocalTime()));
                }
                bundle14.putParcelableArrayList("value", arrayList2);
                return bundle14;
            case 16:
                if (bundle != null) {
                    int i2 = bundle.getInt("value");
                    int i3 = bundle.getInt("index");
                    Bundle bundle15 = new Bundle();
                    bundle15.putBoolean("value", com.mimikko.mimikkoui.task.b.asG().a(com.mimikko.mimikkoui.task.b.asG().c(TaskType.fromId(i2)), i3));
                    return bundle15;
                }
            case 17:
                if (bundle != null) {
                    bundle.setClassLoader(TaskEvent.class.getClassLoader());
                    TaskEvent taskEvent = (TaskEvent) bundle.getParcelable("value");
                    Bundle bundle16 = new Bundle();
                    if (taskEvent != null) {
                        bundle16.putBoolean("value", com.mimikko.mimikkoui.task.b.asG().b(taskEvent));
                    }
                    return bundle16;
                }
            case 18:
                if (bundle != null) {
                    bundle.setClassLoader(TaskEvent.class.getClassLoader());
                    TaskEvent taskEvent2 = (TaskEvent) bundle.getParcelable("value");
                    Bundle bundle17 = new Bundle();
                    if (taskEvent2 != null) {
                        bundle17.putBoolean("value", com.mimikko.mimikkoui.task.b.asG().d(taskEvent2));
                    }
                    return bundle17;
                }
            default:
                return null;
        }
    }
}
