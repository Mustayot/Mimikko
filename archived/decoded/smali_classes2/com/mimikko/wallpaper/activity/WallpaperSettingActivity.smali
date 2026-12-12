.class public Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "WallpaperSettingActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity$a;
    }
.end annotation

.annotation build Ldef/ff;
    path = "/wallpaper/setting"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "WallpaperSettingActivity"

.field public static dxn:Z = false

.field private static final dxo:J = 0xc8L


# instance fields
.field private dxA:Landroid/widget/ImageView;

.field private dxB:Lio/reactivex/disposables/Disposable;

.field private dxC:Landroid/widget/RelativeLayout;

.field private dxD:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

.field private dxE:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

.field private dxp:[Ljava/lang/String;

.field private dxq:Lcom/mimikko/wallpaper/adapters/WallpaperSettingWeeklyAdapter;

.field private dxr:Lcom/mimikko/wallpaper/adapters/WallpaperSettingRandomAdapter;

.field private dxs:Landroid/widget/TextView;

.field private dxt:Landroid/widget/TextView;

.field private dxu:Landroid/widget/TextView;

.field private dxv:Landroid/widget/LinearLayout;

.field private dxw:Landroid/widget/LinearLayout;

.field private dxx:Landroid/support/v7/widget/RecyclerView;

.field private dxy:Landroid/support/v7/widget/RecyclerView;

.field private dxz:Landroid/widget/ImageView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 61
    sget-boolean v0, Ldef/bmo;->dxn:Z

    sput-boolean v0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxn:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 7

    .line 57
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    const-string v0, "\u5468\u4e00"

    const-string v1, "\u5468\u4e8c"

    const-string v2, "\u5468\u4e09"

    const-string v3, "\u5468\u56db"

    const-string v4, "\u5468\u4e94"

    const-string v5, "\u5468\u516d"

    const-string v6, "\u5468\u65e5"

    .line 64
    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxp:[Ljava/lang/String;

    return-void
.end method

.method private static synthetic K(Ljava/lang/Throwable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "WallpaperSettingActivity"

    .line 383
    invoke-static {v0, p0}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 384
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method private synthetic a(ZIZLjava/lang/String;)Lcom/mimikko/wallpaper/beans/PositionWallpaper;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 353
    invoke-static {p0}, Ldef/bmo;->hC(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 355
    invoke-static {p0, p2, p4}, Ldef/bmo;->c(Landroid/content/Context;ILjava/lang/String;)V

    .line 357
    invoke-static {p0, p1}, Ldef/bmo;->at(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_0

    .line 358
    invoke-static {p1}, Ldef/bgw;->deleteFile(Ljava/lang/String;)Z

    .line 360
    :cond_0
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxp:[Ljava/lang/String;

    aget-object p1, p1, p2

    goto :goto_0

    :cond_1
    if-eqz p3, :cond_3

    .line 363
    invoke-static {p0}, Ldef/bmo;->hD(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 365
    invoke-static {p0, p2, p4}, Ldef/bmo;->d(Landroid/content/Context;ILjava/lang/String;)V

    .line 367
    invoke-static {p0, p1}, Ldef/bmo;->at(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_2

    .line 368
    invoke-static {p1}, Ldef/bgw;->deleteFile(Ljava/lang/String;)Z

    .line 370
    :cond_2
    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    .line 372
    :goto_0
    new-instance p2, Lcom/mimikko/wallpaper/beans/PositionWallpaper;

    invoke-direct {p2, p1, p4}, Lcom/mimikko/wallpaper/beans/PositionWallpaper;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p2
.end method

.method private synthetic a(ZIZLcom/mimikko/wallpaper/beans/PositionWallpaper;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 378
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxq:Lcom/mimikko/wallpaper/adapters/WallpaperSettingWeeklyAdapter;

    invoke-virtual {p1, p2, p4}, Lcom/mimikko/wallpaper/adapters/WallpaperSettingWeeklyAdapter;->setData(ILjava/lang/Object;)V

    goto :goto_0

    :cond_0
    if-eqz p3, :cond_1

    .line 380
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxr:Lcom/mimikko/wallpaper/adapters/WallpaperSettingRandomAdapter;

    invoke-virtual {p1, p2, p4}, Lcom/mimikko/wallpaper/adapters/WallpaperSettingRandomAdapter;->setData(ILjava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private aDm()V
    .locals 6

    .line 151
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 152
    invoke-static {p0}, Ldef/bmo;->hC(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x7

    if-ge v2, v3, :cond_0

    .line 154
    new-instance v3, Lcom/mimikko/wallpaper/beans/PositionWallpaper;

    iget-object v4, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxp:[Ljava/lang/String;

    aget-object v4, v4, v2

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-direct {v3, v4, v5}, Lcom/mimikko/wallpaper/beans/PositionWallpaper;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 157
    :cond_0
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxq:Lcom/mimikko/wallpaper/adapters/WallpaperSettingWeeklyAdapter;

    invoke-virtual {v1, v0}, Lcom/mimikko/wallpaper/adapters/WallpaperSettingWeeklyAdapter;->addData(Ljava/util/Collection;)V

    return-void
.end method

.method private aDn()V
    .locals 6

    .line 162
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 163
    invoke-static {p0}, Ldef/bmo;->hD(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x7

    if-ge v2, v3, :cond_0

    .line 165
    new-instance v3, Lcom/mimikko/wallpaper/beans/PositionWallpaper;

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-direct {v3, v4, v5}, Lcom/mimikko/wallpaper/beans/PositionWallpaper;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 168
    :cond_0
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxr:Lcom/mimikko/wallpaper/adapters/WallpaperSettingRandomAdapter;

    invoke-virtual {v1, v0}, Lcom/mimikko/wallpaper/adapters/WallpaperSettingRandomAdapter;->addData(Ljava/util/Collection;)V

    return-void
.end method

.method private synthetic aK(Landroid/view/View;)V
    .locals 0

    .line 136
    sget p1, Ldef/bmh$p;->scroll_wallpaper_not_enable_tip:I

    invoke-virtual {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->lM(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic aO(Landroid/view/View;)V
    .locals 0

    .line 263
    sget p1, Ldef/bmh$p;->wallpaper_random_tip:I

    invoke-virtual {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->lM(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic aP(Landroid/view/View;)V
    .locals 0

    .line 262
    sget p1, Ldef/bmh$p;->wallpaper_weekly_tip:I

    invoke-virtual {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->lM(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic aU(Landroid/view/View;)V
    .locals 4

    .line 174
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.MAIN"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "android.intent.category.APP_GALLERY"

    .line 175
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 177
    :try_start_0
    invoke-virtual {p0}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    .line 178
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-gt v2, v3, :cond_0

    .line 179
    invoke-virtual {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 183
    :cond_0
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/pm/ResolveInfo;

    iget-object p1, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object p1, p1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 184
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.LAUNCHER"

    .line 185
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 186
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 187
    invoke-virtual {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "WallpaperSettingActivity"

    const-string v1, "startActivityThrowable"

    .line 190
    invoke-static {v0, v1, p1}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 192
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "image/*"

    .line 193
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 194
    invoke-virtual {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->startActivity(Landroid/content/Intent;)V

    :goto_0
    return-void
.end method

.method private synthetic acb()V
    .locals 0

    .line 140
    invoke-static {p0}, Ldef/bmm;->av(Landroid/app/Activity;)Z

    return-void
.end method

.method private b(Landroid/support/v7/widget/SwitchCompat;I)V
    .locals 1

    .line 389
    invoke-static {p2}, Ldef/bim;->hz(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    .line 390
    invoke-static {p2}, Ldef/bim;->hA(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    .line 391
    invoke-virtual {p1, v0}, Landroid/support/v7/widget/SwitchCompat;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 392
    invoke-virtual {p1, p2}, Landroid/support/v7/widget/SwitchCompat;->setTrackTintList(Landroid/content/res/ColorStateList;)V

    return-void
.end method

.method private synthetic b(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;Z)V
    .locals 0

    .line 221
    sget-boolean p1, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxn:Z

    if-eqz p1, :cond_0

    .line 222
    invoke-direct {p0, p2}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->fH(Z)V

    :cond_0
    return-void
.end method

.method private synthetic c(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;Z)V
    .locals 1

    .line 203
    sget-boolean p1, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxn:Z

    if-eqz p1, :cond_0

    .line 204
    invoke-direct {p0, p2}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->fG(Z)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    if-eqz p2, :cond_1

    .line 207
    iget-object p2, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxx:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {p2, p1}, Landroid/support/v7/widget/RecyclerView;->setVisibility(I)V

    const/4 p1, 0x1

    .line 208
    invoke-static {p0, p1}, Ldef/bmo;->r(Landroid/content/Context;Z)V

    goto :goto_0

    .line 210
    :cond_1
    iget-object p2, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxx:Landroid/support/v7/widget/RecyclerView;

    const/16 v0, 0x8

    invoke-virtual {p2, v0}, Landroid/support/v7/widget/RecyclerView;->setVisibility(I)V

    .line 211
    invoke-static {p0, p1}, Ldef/bmo;->r(Landroid/content/Context;Z)V

    :goto_0
    return-void
.end method

.method private fG(Z)V
    .locals 4

    .line 290
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxx:Landroid/support/v7/widget/RecyclerView;

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    const/16 v3, 0x8

    :goto_0
    invoke-virtual {v0, v3}, Landroid/support/v7/widget/RecyclerView;->setVisibility(I)V

    .line 291
    invoke-static {p0, p1}, Ldef/bmo;->r(Landroid/content/Context;Z)V

    if-eqz p1, :cond_2

    .line 292
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxD:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 293
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxD:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-virtual {v0, v2}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->setChecked(Z)V

    .line 294
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxy:Landroid/support/v7/widget/RecyclerView;

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setVisibility(I)V

    .line 295
    invoke-static {p0, v2}, Ldef/bmo;->s(Landroid/content/Context;Z)V

    :cond_2
    return-void
.end method

.method private fH(Z)V
    .locals 4

    .line 300
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxy:Landroid/support/v7/widget/RecyclerView;

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    const/16 v3, 0x8

    :goto_0
    invoke-virtual {v0, v3}, Landroid/support/v7/widget/RecyclerView;->setVisibility(I)V

    .line 301
    invoke-static {p0, p1}, Ldef/bmo;->s(Landroid/content/Context;Z)V

    if-eqz p1, :cond_2

    .line 302
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxE:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 303
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxE:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    xor-int/lit8 v3, p1, 0x1

    invoke-virtual {v0, v3}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->setChecked(Z)V

    .line 304
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxx:Landroid/support/v7/widget/RecyclerView;

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setVisibility(I)V

    xor-int/lit8 p1, p1, 0x1

    .line 305
    invoke-static {p0, p1}, Ldef/bmo;->r(Landroid/content/Context;Z)V

    :cond_2
    return-void
.end method

.method private lM(Ljava/lang/String;)V
    .locals 2

    .line 272
    new-instance v0, Ldef/bfz$a;

    invoke-direct {v0, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 273
    sget v1, Ldef/bmh$p;->wallpaper_tip:I

    invoke-virtual {v0, v1}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v0

    .line 274
    invoke-virtual {v0, p1}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object p1

    sget v0, Ldef/bmh$p;->wallpaper_i_see:I

    const/4 v1, 0x0

    .line 275
    invoke-virtual {p1, v0, v1}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 276
    invoke-virtual {p1}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object p1

    .line 277
    invoke-virtual {p1}, Ldef/bfz;->show()V

    return-void
.end method

.method private static synthetic lN(Ljava/lang/String;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 348
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static synthetic lO(Ljava/lang/String;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 335
    invoke-static {p0}, Ldef/bgw;->ih(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$CzBICrIuctXd0EauL1T6gGXzPfQ(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->aK(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$NQSqapGUaGl4Cs04ccWo6ZIpYEI(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->aU(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$NhlrdkgLHVZkj46Ea8EbRfXRN30(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->aO(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$ShEUJQXuRDJoLbcZD34eqIcOhd0(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->b(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;Z)V

    return-void
.end method

.method public static synthetic lambda$VVvUxMsFXRqD90uzNRX5EDbKIK8(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->K(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$WG0znp86GSfGpHqoLDcTEObrn8A(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->lO(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$c_s1Jx6ejq_L-mDxKSmGjLlU5io(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;ZIZLjava/lang/String;)Lcom/mimikko/wallpaper/beans/PositionWallpaper;
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->a(ZIZLjava/lang/String;)Lcom/mimikko/wallpaper/beans/PositionWallpaper;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$ckT4Z8YJFnb6ovX9tOnYAfLxUio(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;ZIZLcom/mimikko/wallpaper/beans/PositionWallpaper;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->a(ZIZLcom/mimikko/wallpaper/beans/PositionWallpaper;)V

    return-void
.end method

.method public static synthetic lambda$fZjncZ1ZNABn2V64iwHyvfuHyoo(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->c(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;Z)V

    return-void
.end method

.method public static synthetic lambda$kJnZsMnKwj-35se_G59mbQTYjxs(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->aP(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$m9qWDCfq6oVJXE-9dfc9SWtipBw(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->lN(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$oJ2IdVf7lWCJs5zjYPgI0ZIwENU(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->t(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$oVKVCKKeN3TXuO0uYsyuUCXvEIs(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->acb()V

    return-void
.end method

.method public static synthetic lambda$oojqw06VDWgAw3jbHiRF26ayYug(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->n(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$t08xrUI5a5ra73o7icZcyl4LrR0(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->n(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic n(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 337
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p3}, Ldef/bgw;->getName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Ldef/bgw;->hw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ".webp"

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 338
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 339
    invoke-static {v0}, Ldef/bgw;->ii(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 340
    invoke-static {p0}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v0

    .line 341
    invoke-static {p0}, Ldef/bhk;->gm(Landroid/content/Context;)I

    move-result v1

    .line 342
    invoke-static {p2}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    invoke-static {p2, v0, v1}, Ldef/bgq;->b(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 343
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->WEBP:Landroid/graphics/Bitmap$CompressFormat;

    invoke-static {p2, p1, p3, v0}, Ldef/bgw;->a(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap$CompressFormat;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    return-object v0
.end method

.method private synthetic n(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 2

    .line 226
    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result p1

    sget p2, Ldef/bmh$i;->weekclear:I

    if-ne p1, p2, :cond_1

    .line 228
    invoke-static {p0}, Ldef/bmo;->hC(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 230
    invoke-static {p0, p3}, Ldef/bmo;->W(Landroid/content/Context;I)V

    .line 231
    invoke-static {p0, p1}, Ldef/bmo;->at(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 232
    invoke-static {p1}, Ldef/bgw;->deleteFile(Ljava/lang/String;)Z

    .line 234
    :cond_0
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxq:Lcom/mimikko/wallpaper/adapters/WallpaperSettingWeeklyAdapter;

    new-instance p2, Lcom/mimikko/wallpaper/beans/PositionWallpaper;

    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxp:[Ljava/lang/String;

    aget-object v0, v0, p3

    const-string v1, ""

    invoke-direct {p2, v0, v1}, Lcom/mimikko/wallpaper/beans/PositionWallpaper;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, p3, p2}, Lcom/mimikko/wallpaper/adapters/WallpaperSettingWeeklyAdapter;->setData(ILjava/lang/Object;)V

    goto :goto_0

    :cond_1
    add-int/lit16 p3, p3, 0x3016

    .line 236
    invoke-direct {p0, p3}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->px(I)V

    :goto_0
    return-void
.end method

.method private px(I)V
    .locals 2

    .line 281
    invoke-static {p0}, Lcom/mimikko/mimikkoui/photo_process/album/b;->O(Landroid/app/Activity;)Ldef/bca;

    move-result-object v0

    .line 282
    invoke-interface {v0}, Ldef/bca;->aqk()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bbt;

    const/4 v1, 0x1

    .line 283
    invoke-virtual {v0, v1}, Ldef/bbt;->ep(Z)Ldef/bbn;

    move-result-object v0

    check-cast v0, Ldef/bbt;

    const-string v1, "\u9009\u62e9\u58c1\u7eb8"

    .line 284
    invoke-virtual {v0, v1}, Ldef/bbt;->hp(Ljava/lang/String;)Ldef/bbj;

    move-result-object v0

    check-cast v0, Ldef/bbt;

    .line 285
    invoke-virtual {v0, p1}, Ldef/bbt;->my(I)Ldef/bbj;

    move-result-object p1

    check-cast p1, Ldef/bbt;

    .line 286
    invoke-virtual {p1}, Ldef/bbt;->start()V

    return-void
.end method

.method private synthetic t(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 2

    .line 244
    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result p1

    sget p2, Ldef/bmh$i;->weekclear:I

    if-ne p1, p2, :cond_1

    .line 246
    invoke-static {p0}, Ldef/bmo;->hD(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 248
    invoke-static {p0, p3}, Ldef/bmo;->X(Landroid/content/Context;I)V

    .line 249
    invoke-static {p0, p1}, Ldef/bmo;->at(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 250
    invoke-static {p1}, Ldef/bgw;->deleteFile(Ljava/lang/String;)Z

    .line 252
    :cond_0
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxr:Lcom/mimikko/wallpaper/adapters/WallpaperSettingRandomAdapter;

    new-instance p2, Lcom/mimikko/wallpaper/beans/PositionWallpaper;

    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxp:[Ljava/lang/String;

    aget-object v0, v0, p3

    const-string v1, ""

    invoke-direct {p2, v0, v1}, Lcom/mimikko/wallpaper/beans/PositionWallpaper;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, p3, p2}, Lcom/mimikko/wallpaper/adapters/WallpaperSettingRandomAdapter;->setData(ILjava/lang/Object;)V

    goto :goto_0

    :cond_1
    add-int/lit16 p3, p3, 0x5726

    .line 254
    invoke-direct {p0, p3}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->px(I)V

    :goto_0
    return-void
.end method


# virtual methods
.method public abY()V
    .locals 6

    const/4 v0, 0x1

    .line 97
    invoke-virtual {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->eP(Z)V

    .line 98
    sget v1, Ldef/bmh$i;->localwall:I

    invoke-virtual {p0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    sget v2, Ldef/bmh$i;->label:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxs:Landroid/widget/TextView;

    .line 99
    sget v1, Ldef/bmh$i;->open_weekly_tip:I

    invoke-virtual {p0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxt:Landroid/widget/TextView;

    .line 100
    sget v1, Ldef/bmh$i;->open_random_tip:I

    invoke-virtual {p0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxu:Landroid/widget/TextView;

    .line 101
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxs:Landroid/widget/TextView;

    sget v2, Ldef/bmh$f;->textColorBlackTint:I

    invoke-static {p0, v2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 102
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxt:Landroid/widget/TextView;

    sget v2, Ldef/bmh$f;->textColorBlackTint:I

    invoke-static {p0, v2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 103
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxu:Landroid/widget/TextView;

    sget v2, Ldef/bmh$f;->textColorBlackTint:I

    invoke-static {p0, v2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 104
    sget v1, Ldef/bmh$i;->my_wallpaper_pannel:I

    invoke-virtual {p0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxv:Landroid/widget/LinearLayout;

    .line 105
    sget v1, Ldef/bmh$i;->wallpaper_setting_open:I

    invoke-virtual {p0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxw:Landroid/widget/LinearLayout;

    .line 106
    sget v1, Ldef/bmh$i;->random_wallswitch:I

    invoke-virtual {p0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxD:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    .line 107
    sget v1, Ldef/bmh$i;->weekly_wallswitch:I

    invoke-virtual {p0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxE:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    .line 108
    sget v1, Ldef/bmh$i;->weekly_recyclerview:I

    invoke-virtual {p0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/support/v7/widget/RecyclerView;

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxx:Landroid/support/v7/widget/RecyclerView;

    .line 109
    sget v1, Ldef/bmh$i;->random_recyclerview:I

    invoke-virtual {p0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/support/v7/widget/RecyclerView;

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxy:Landroid/support/v7/widget/RecyclerView;

    .line 110
    invoke-static {p0}, Lcom/mimikko/common/utils/e;->k(Landroid/app/Activity;)V

    .line 111
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxx:Landroid/support/v7/widget/RecyclerView;

    new-instance v2, Landroid/support/v7/widget/LinearLayoutManager;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3, v3}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    invoke-virtual {v1, v2}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 112
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxy:Landroid/support/v7/widget/RecyclerView;

    new-instance v2, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-direct {v2, p0, v3, v3}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    invoke-virtual {v1, v2}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 113
    new-instance v1, Lcom/mimikko/wallpaper/adapters/WallpaperSettingWeeklyAdapter;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/adapters/WallpaperSettingWeeklyAdapter;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxq:Lcom/mimikko/wallpaper/adapters/WallpaperSettingWeeklyAdapter;

    .line 114
    new-instance v1, Lcom/mimikko/wallpaper/adapters/WallpaperSettingRandomAdapter;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/adapters/WallpaperSettingRandomAdapter;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxr:Lcom/mimikko/wallpaper/adapters/WallpaperSettingRandomAdapter;

    .line 115
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxx:Landroid/support/v7/widget/RecyclerView;

    iget-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxq:Lcom/mimikko/wallpaper/adapters/WallpaperSettingWeeklyAdapter;

    invoke-virtual {v1, v2}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 116
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxy:Landroid/support/v7/widget/RecyclerView;

    iget-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxr:Lcom/mimikko/wallpaper/adapters/WallpaperSettingRandomAdapter;

    invoke-virtual {v1, v2}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 117
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxx:Landroid/support/v7/widget/RecyclerView;

    new-instance v2, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity$a;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v2, p0, v5}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity$a;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;I)V

    invoke-virtual {v1, v2}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 118
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxy:Landroid/support/v7/widget/RecyclerView;

    new-instance v2, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity$a;

    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v2, p0, v4}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity$a;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;I)V

    invoke-virtual {v1, v2}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 119
    sget v1, Ldef/bmh$i;->image_weekly_tip:I

    invoke-virtual {p0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxz:Landroid/widget/ImageView;

    .line 120
    sget v1, Ldef/bmh$i;->image_random_tip:I

    invoke-virtual {p0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxA:Landroid/widget/ImageView;

    .line 122
    sget v1, Ldef/bmh$i;->random_switcharea:I

    invoke-virtual {p0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxC:Landroid/widget/RelativeLayout;

    .line 124
    invoke-static {p0}, Ldef/bmo;->hA(Landroid/content/Context;)Z

    move-result v1

    .line 125
    iget-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxE:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-virtual {v2, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->setChecked(Z)V

    .line 126
    iget-object v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxx:Landroid/support/v7/widget/RecyclerView;

    const/16 v4, 0x8

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v2, v1}, Landroid/support/v7/widget/RecyclerView;->setVisibility(I)V

    .line 128
    sget-boolean v1, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxn:Z

    if-eqz v1, :cond_1

    invoke-static {p0}, Ldef/bmo;->hB(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 129
    :goto_1
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxD:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-virtual {v1, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->setChecked(Z)V

    .line 130
    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxy:Landroid/support/v7/widget/RecyclerView;

    if-eqz v0, :cond_2

    const/4 v4, 0x0

    :cond_2
    invoke-virtual {v1, v4}, Landroid/support/v7/widget/RecyclerView;->setVisibility(I)V

    .line 133
    sget-boolean v0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxn:Z

    if-nez v0, :cond_3

    .line 134
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxA:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setEnabled(Z)V

    .line 135
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxD:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-virtual {v0, v3}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->setEnabled(Z)V

    .line 136
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxC:Landroid/widget/RelativeLayout;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$CzBICrIuctXd0EauL1T6gGXzPfQ;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$CzBICrIuctXd0EauL1T6gGXzPfQ;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 139
    :cond_3
    invoke-virtual {p0}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$oVKVCKKeN3TXuO0uYsyuUCXvEIs;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$oVKVCKKeN3TXuO0uYsyuUCXvEIs;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public aca()V
    .locals 0

    .line 146
    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->aDm()V

    .line 147
    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->aDn()V

    return-void
.end method

.method public acf()V
    .locals 2

    .line 173
    sget v0, Ldef/bmh$i;->localwall:I

    invoke-virtual {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$NQSqapGUaGl4Cs04ccWo6ZIpYEI;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$NQSqapGUaGl4Cs04ccWo6ZIpYEI;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 197
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxE:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$fZjncZ1ZNABn2V64iwHyvfuHyoo;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$fZjncZ1ZNABn2V64iwHyvfuHyoo;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->setOnCheckedChangeListener(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$a;)V

    .line 215
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxD:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$ShEUJQXuRDJoLbcZD34eqIcOhd0;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$ShEUJQXuRDJoLbcZD34eqIcOhd0;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->setOnCheckedChangeListener(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$a;)V

    .line 225
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxq:Lcom/mimikko/wallpaper/adapters/WallpaperSettingWeeklyAdapter;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$oojqw06VDWgAw3jbHiRF26ayYug;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$oojqw06VDWgAw3jbHiRF26ayYug;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperSettingWeeklyAdapter;->setOnItemChildClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemChildClickListener;)V

    .line 243
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxr:Lcom/mimikko/wallpaper/adapters/WallpaperSettingRandomAdapter;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$oJ2IdVf7lWCJs5zjYPgI0ZIwENU;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$oJ2IdVf7lWCJs5zjYPgI0ZIwENU;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperSettingRandomAdapter;->setOnItemChildClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemChildClickListener;)V

    .line 262
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxz:Landroid/widget/ImageView;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$kJnZsMnKwj-35se_G59mbQTYjxs;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$kJnZsMnKwj-35se_G59mbQTYjxs;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 263
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxA:Landroid/widget/ImageView;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$NhlrdkgLHVZkj46Ea8EbRfXRN30;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$NhlrdkgLHVZkj46Ea8EbRfXRN30;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 78
    sget v0, Ldef/bmh$l;->activity_wallpaper_setting:I

    return v0
.end method

.method protected o(IIII)V
    .locals 0

    .line 83
    iget-object p2, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxs:Landroid/widget/TextView;

    sget p3, Ldef/bmh$f;->textColorWhite_custom:I

    invoke-static {p0, p3}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 84
    iget-object p2, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxt:Landroid/widget/TextView;

    sget p3, Ldef/bmh$f;->textColorWhite_custom:I

    invoke-static {p0, p3}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 85
    iget-object p2, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxu:Landroid/widget/TextView;

    sget p3, Ldef/bmh$f;->textColorWhite_custom:I

    invoke-static {p0, p3}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 86
    iget-object p2, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxv:Landroid/widget/LinearLayout;

    sget p3, Ldef/bmh$f;->contentBackgroundWhite_custom:I

    invoke-static {p0, p3}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 87
    iget-object p2, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxw:Landroid/widget/LinearLayout;

    sget p3, Ldef/bmh$f;->contentBackgroundWhite_custom:I

    invoke-static {p0, p3}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 91
    iget-object p2, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxD:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    const/4 p3, 0x0

    invoke-static {p2, p1, p3}, Ldef/bhs;->a(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;IZ)V

    .line 92
    iget-object p2, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxE:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-static {p2, p1, p3}, Ldef/bhs;->a(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;IZ)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 4

    if-nez p3, :cond_0

    return-void

    .line 322
    :cond_0
    invoke-static {p3}, Lcom/mimikko/mimikkoui/photo_process/album/b;->k(Landroid/content/Intent;)Ljava/util/ArrayList;

    move-result-object p2

    if-eqz p2, :cond_5

    .line 323
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p3

    if-gtz p3, :cond_1

    goto/16 :goto_2

    .line 326
    :cond_1
    div-int/lit8 p3, p1, 0xa

    const/16 v0, 0x4cf

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p3, v0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    const/16 v3, 0x8b7

    if-ne p3, v3, :cond_3

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    :goto_1
    if-nez v0, :cond_4

    if-nez v1, :cond_4

    return-void

    .line 331
    :cond_4
    rem-int/lit8 p1, p1, 0xa

    .line 332
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->getPath()Ljava/lang/String;

    move-result-object p2

    .line 333
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ldef/bgw;->ga(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "wallpapers"

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 334
    invoke-static {p2}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object v2

    sget-object v3, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$WG0znp86GSfGpHqoLDcTEObrn8A;->INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$WG0znp86GSfGpHqoLDcTEObrn8A;

    .line 335
    invoke-virtual {v2, v3}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object v2

    new-instance v3, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$t08xrUI5a5ra73o7icZcyl4LrR0;

    invoke-direct {v3, p0, p3, p2}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$t08xrUI5a5ra73o7icZcyl4LrR0;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 336
    invoke-virtual {v2, v3}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p2

    sget-object p3, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$m9qWDCfq6oVJXE-9dfc9SWtipBw;->INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$m9qWDCfq6oVJXE-9dfc9SWtipBw;

    .line 348
    invoke-virtual {p2, p3}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object p2

    new-instance p3, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$c_s1Jx6ejq_L-mDxKSmGjLlU5io;

    invoke-direct {p3, p0, v0, p1, v1}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$c_s1Jx6ejq_L-mDxKSmGjLlU5io;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;ZIZ)V

    .line 349
    invoke-virtual {p2, p3}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p2

    .line 374
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object p3

    invoke-virtual {p2, p3}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p2

    .line 375
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object p3

    invoke-virtual {p2, p3}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p2

    new-instance p3, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$ckT4Z8YJFnb6ovX9tOnYAfLxUio;

    invoke-direct {p3, p0, v0, p1, v1}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$ckT4Z8YJFnb6ovX9tOnYAfLxUio;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;ZIZ)V

    sget-object p1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$VVvUxMsFXRqD90uzNRX5EDbKIK8;->INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperSettingActivity$VVvUxMsFXRqD90uzNRX5EDbKIK8;

    .line 376
    invoke-virtual {p2, p3, p1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxB:Lio/reactivex/disposables/Disposable;

    return-void

    :cond_5
    :goto_2
    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 311
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/task/b;->fJ(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 314
    :cond_0
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onBackPressed()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 397
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxB:Lio/reactivex/disposables/Disposable;

    if-eqz v0, :cond_0

    .line 398
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperSettingActivity;->dxB:Lio/reactivex/disposables/Disposable;

    invoke-interface {v0}, Lio/reactivex/disposables/Disposable;->dispose()V

    .line 400
    :cond_0
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onDestroy()V

    return-void
.end method

.method protected onStart()V
    .locals 0

    .line 268
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onStart()V

    return-void
.end method
