/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bma
 * 原始类名 : UserUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/bma.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.annotation.SuppressLint;
import android.content.Context;
import android.support.annotation.NonNull;
import android.text.TextUtils;
import com.mimikko.common.utils.eventbus.EventThread;
import com.mimikko.user.beans.UserInformation;
import com.mimikko.user.beans.UserVipInfo;
import com.mimikko.user.beans.models.Models;
import com.mimikko.user.beans.models.ThemeInfoEntity;
import com.mimikko.user.beans.models.User;
import com.mimikko.user.beans.models.UserEntity;
import com.mimikko.user.theme.ThemeInfo;
import DoubleSupplier.reactivex.Single;
import DoubleSupplier.reactivex.android.schedulers.AndroidSchedulers;
import DoubleSupplier.reactivex.functions.Consumer;
import DoubleSupplier.reactivex.functions.Function;
import DoubleSupplier.reactivex.schedulers.Schedulers;
import java.util.Objects;

/* compiled from: UserUtils.java */
/* loaded from: classes.dex */
public class UserUtils {
    private static final String TAG = "UserUtils";
    private static final String dvI = "mimikko_user.db";
    private static final int dvJ = 5;
    private static volatile bma dvK;
    private bra<io.requery.v> diP;
    private UserEntity dsY = null;
    private Context mContext;

    private bma() {
    }

    public static bma aCU() {
        if (dvK == null) {
            synchronized (bma.class) {
                if (dvK == null) {
                    dvK = new UserUtils();
                    com.mimikko.common.utils.eventbus.a.XT().ap(dvK);
                }
            }
        }
        return dvK;
    }

    public void init(Context context) {
        this.mContext = context;
    }

    public bra<io.requery.v> axp() {
        if (this.diP == null) {
            this.diP = bre.a(new DoubleSupplier.requery.sql.t(new UserDatabaseSource(this.mContext, Models.DEFAULT, dvI, 5).getConfiguration()));
        }
        return this.diP;
    }

    private void aCV() {
        if (this.dsY == null) {
            synchronized (this) {
                String string = bjv.getPrefs(this.mContext).getString("key_user_id", null);
                if (!TextUtils.isEmpty(string)) {
                    this.dsY = (UserEntity) axp().j(UserEntity.class, (Class) string).blockingGet();
                }
            }
        }
    }

    public UserEntity aCW() {
        aCV();
        return this.dsY;
    }

    public synchronized String getToken() {
        aCV();
        return this.dsY != null ? this.dsY.getToken() : null;
    }

    public synchronized boolean lA(String str) {
        aCV();
        if (this.dsY == null) {
            return false;
        }
        this.dsY.setToken(str);
        return axp().bp(this.dsY).blockingGet() != null;
    }

    public synchronized boolean isVip() {
        boolean z;
        aCV();
        if (this.dsY != null) {
            z = this.dsY.isVip();
        }
        return z;
    }

    public synchronized boolean fC(boolean z) {
        aCV();
        if (this.dsY == null || this.dsY.isVip() == z) {
            return false;
        }
        bgl.d(TAG, "updateVipStatus: isVip=" + z);
        this.dsY.setVip(z);
        axp().bp(this.dsY).blockingGet();
        com.mimikko.common.utils.eventbus.a.XT().h(atf.bId, (Object) true);
        return true;
    }

    /* JADX WARN: Removed duplicated region for block: B:11:0x001f A[Catch: all -> 0x0035, TRY_LEAVE, TryCatch #0 {, blocks: (B:3:0x0001, B:5:0x0009, B:9:0x0019, B:11:0x001f), top: B:2:0x0001 }] */
    /* JADX WARN: Removed duplicated region for block: B:16:0x0032  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public synchronized boolean a(User user) {
        boolean z;
        boolean z2;
        if (user.getQqOpenid() != null && !user.getQqOpenid().equals("")) {
            z = false;
            if (user.getWxOpenid() != null) {
                if (!user.getWxOpenid().equals("")) {
                    z2 = false;
                }
            }
            z2 = true;
        }
        z = true;
        if (user.getWxOpenid() != null) {
        }
        z2 = true;
        return (z2 && z) ? false : true;
    }

    public synchronized boolean Xq() {
        return aCW() != null;
    }

    public synchronized Single<UserEntity> g(UserEntity userEntity) {
        aCV();
        b(userEntity);
        return axp().bq(this.dsY).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).doOnError($$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY.INSTANCE).map(new Function() { // from class: def.-$$Lambda$bma$B-uKvAiNRQLohxChy_VfltgZPnM
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                UserEntity k;
                k = bma.this.k((UserEntity) obj);
                return k;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ UserEntity k(UserEntity userEntity) throws Exception {
        bjv.getPrefs(this.mContext).edit().putString("key_user_id", userEntity.getUserid()).apply();
        return userEntity;
    }

    public synchronized String getUserId() {
        UserEntity aCW = aCW();
        if (aCW == null) {
            return null;
        }
        return aCW.getUserid();
    }

    public String avA() {
        if (this.dsY != null) {
            return this.dsY.getAvatar();
        }
        return null;
    }

    public synchronized boolean lB(String str) {
        aCV();
        if (this.dsY == null) {
            return false;
        }
        this.dsY.setAvatar(str);
        return axp().bp(this.dsY).blockingGet() != null;
    }

    public String getUserName() {
        aCV();
        if (this.dsY != null) {
            return this.dsY.getId();
        }
        return null;
    }

    public synchronized boolean lC(String str) {
        aCV();
        if (this.dsY == null) {
            return false;
        }
        this.dsY.setId(str);
        return axp().bp(this.dsY).blockingGet() != null;
    }

    public synchronized boolean fD(boolean z) {
        aCV();
        if (this.dsY == null) {
            return false;
        }
        this.dsY.setModifyUserName(z);
        return axp().bp(this.dsY).blockingGet() != null;
    }

    public synchronized boolean lD(String str) {
        aCV();
        if (this.dsY == null) {
            return false;
        }
        this.dsY.setWxOpenid(str);
        return axp().bp(this.dsY).blockingGet() != null;
    }

    public synchronized boolean lE(String str) {
        if (this.dsY == null) {
            return false;
        }
        this.dsY.setQqOpenid(str);
        return axp().bp(this.dsY).blockingGet() != null;
    }

    public synchronized boolean lF(String str) {
        aCV();
        if (this.dsY == null) {
            return false;
        }
        this.dsY.setEmail(str);
        return axp().bp(this.dsY).blockingGet() != null;
    }

    public synchronized boolean lG(String str) {
        aCV();
        if (this.dsY == null) {
            return false;
        }
        this.dsY.setPhonenum(str);
        return axp().bp(this.dsY).blockingGet() != null;
    }

    public UserInformation aCX() {
        aCV();
        if (this.dsY != null) {
            return this.dsY.getExtraInfo();
        }
        return null;
    }

    @SuppressLint({"CheckResult"})
    public synchronized void f(UserInformation userInformation) {
        aCV();
        if (this.dsY != null) {
            bgl.d(TAG, "updateUserExtraInfo: userInfo=" + userInformation);
            this.dsY.setExtraInfo(userInformation);
            g(userInformation);
            axp().bp(this.dsY).blockingGet();
        }
    }

    public UserVipInfo getVipInfo() {
        aCV();
        if (this.dsY != null) {
            return this.dsY.getVipInfo();
        }
        return null;
    }

    @SuppressLint({"CheckResult"})
    public boolean a(final UserVipInfo userVipInfo) {
        aCV();
        if (this.dsY == null) {
            return false;
        }
        bgl.d(TAG, "updateUserVipInfo: userVipInfo=" + userVipInfo);
        this.dsY.setVipInfo(userVipInfo);
        axp().bp(this.dsY).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).doOnError(new Consumer() { // from class: def.-$$Lambda$bma$As5yo2RhEm80rtrjszSA_mVEP7w
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                bma.a(UserVipInfo.this, (Throwable) obj);
            }
        }).subscribe(new Consumer() { // from class: def.-$$Lambda$bma$i67A9tlBxuJTWa_6xjhXz8F_kgg
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                bgl.d(bma.TAG, "updateUserVipInfo: success");
            }
        });
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(UserVipInfo userVipInfo, Throwable th) throws Exception {
        bgl.e(TAG, "updateUserVipInfo error" + userVipInfo);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Deprecated
    public ThemeInfoEntity aCY() {
        return (ThemeInfoEntity) ((brc) axp().a(ThemeInfoEntity.class, new DoubleSupplier.requery.meta.n[0]).get()).aHI();
    }

    public ThemeInfo aCZ() {
        ThemeInfo themeInfo = (ThemeInfo) com.mimikko.common.utils.g.e(com.mimikko.user.theme.a.hj(this.mContext), ThemeInfo.class);
        return themeInfo == null ? com.mimikko.user.theme.a.hl(this.mContext) : themeInfo;
    }

    public boolean a(@NonNull ThemeInfo themeInfo) {
        return com.mimikko.user.theme.a.ap(this.mContext, com.mimikko.common.utils.g.W(themeInfo));
    }

    public synchronized Single<UserEntity> h(UserEntity userEntity) {
        aCV();
        b(userEntity);
        bgl.d(TAG, "saveLoginInfo: mUser=" + this.dsY);
        return axp().bq(this.dsY).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).doOnError($$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY.INSTANCE).map(new Function() { // from class: def.-$$Lambda$bma$kUaZNB4yCU-gVyy3jwUj8HasM9A
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                UserEntity i;
                i = bma.this.i((UserEntity) obj);
                return i;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ UserEntity i(UserEntity userEntity) throws Exception {
        bjv.getPrefs(this.mContext).edit().putString("key_user_id", userEntity.getUserid()).apply();
        return userEntity;
    }

    public synchronized void logout() {
        bgl.d(TAG, "logout");
        bjv.getPrefs(this.mContext).edit().remove("key_user_id").remove("user_key_request_vip_last_date").apply();
        this.dsY = null;
        aDa();
        blz.aCQ().aCS();
        com.mimikko.common.utils.eventbus.a.XT().h(atf.bIa, (Object) true);
        com.mimikko.common.utils.eventbus.a.XT().h(atf.bId, (Object) true);
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bHY, XW = EventThread.MAIN_THREAD)
    public void fE(boolean z) {
        logout();
        bjl.avl().avm();
    }

    public void b(User user) {
        if (this.dsY == null) {
            this.dsY = new UserEntity();
        }
        this.dsY.setUserid(user.getUserid());
        this.dsY.setId(user.getId());
        this.dsY.setEmail(user.getEmail());
        this.dsY.setPhonenum(user.getPhonenum());
        this.dsY.setToken(user.getToken());
        this.dsY.setAvatar(user.getAvatar());
        this.dsY.setSignintime(user.getSignintime());
        this.dsY.setModifyUserName(user.isModifyUserName());
        this.dsY.setQqOpenid(user.getQqOpenid());
        this.dsY.setWxOpenid(user.getWxOpenid());
        this.dsY.setWbOpenid(user.getWbOpenid());
        this.dsY.setEnable(user.isEnable());
        this.dsY.setSigned(user.isSigned());
        this.dsY.setVip(user.isVip());
        this.dsY.setExtraInfo(user.getExtraInfo());
        this.dsY.setVipInfo(user.getVipInfo());
    }

    public void aDa() {
        com.mimikko.common.utils.eventbus.a.XT().h(atf.bHX, (Object) true);
    }

    public UserInformation hn(Context context) {
        UserInformation aCR = blz.aCQ().aCR();
        UserInformation aCX = aCX();
        if (aCR != null) {
            blz.aCQ().aCS();
        } else {
            aCR = aCX == null ? ho(context) : aCX;
        }
        if (TextUtils.isEmpty(aCR.getBirthday())) {
            UserInformation ho = ho(context);
            aCR = aCR.m203clone();
            aCR.setUIName(ho.getUIName());
            aCR.setIdentity(ho.getIdentity());
            aCR.setBirthday(ho.getBirthday());
        }
        if (!Objects.equals(aCR, aCX())) {
            f(aCR);
        }
        return aCR;
    }

    private UserInformation ho(Context context) {
        return blz.aCQ().hm(context);
    }

    private void g(UserInformation userInformation) {
        blz.aCQ().e(userInformation);
    }
}
