.class public Ldef/axh;
.super Ldef/bis;
.source "LauncherSettingFragment.java"

# interfaces
.implements Ldef/bfg;


# static fields
.field private static final TAG:Ljava/lang/String; = "LauncherSettingFragment"

.field private static final cdi:Ljava/lang/String; = "/launcher_settings/about"

.field private static final cdj:Ljava/lang/String; = "\u7248\u672c "

.field public static final cdk:Z = true

.field public static final cdl:Z = true

.field public static final cdm:Z = true

.field public static final cdn:Z = true

.field public static final cdo:Z

.field public static final cdp:I = 0xc8


# instance fields
.field cav:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;",
            ">;"
        }
    .end annotation
.end field

.field private cdA:Landroid/view/ViewGroup;

.field private cdB:Landroid/view/View;

.field private cdC:Landroid/view/View;

.field private cdq:Ldef/bip;

.field private cdr:Ldef/bip;

.field private cds:Ldef/bip;

.field private cdt:Ldef/bip;

.field private cdu:Ldef/bip;

.field private cdv:Ldef/bip;

.field private cdw:Ldef/axi;

.field private cdx:Ldef/bfa;

.field private cdy:Lcom/mimikko/common/config/enums/Docks;

.field private cdz:Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;

.field private mDialog:Landroid/app/Dialog;

.field private mIDefaultHomeCallBack:Lcom/mimikko/mimikkoui/desktopresolver/c;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 82
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sput-boolean v0, Ldef/axh;->cdo:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 70
    invoke-direct {p0}, Ldef/bis;-><init>()V

    .line 96
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/axh;->cav:Ljava/util/List;

    .line 499
    new-instance v0, Ldef/-$$Lambda$axh$nTpHTncbv0ae7AxUAoNec9Fwrhg;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$axh$nTpHTncbv0ae7AxUAoNec9Fwrhg;-><init>(Ldef/axh;)V

    iput-object v0, p0, Ldef/axh;->mIDefaultHomeCallBack:Lcom/mimikko/mimikkoui/desktopresolver/c;

    return-void
.end method

.method private synthetic a(ILjava/util/List;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 1

    if-eq p5, p1, :cond_5

    if-gez p5, :cond_0

    goto/16 :goto_1

    :cond_0
    const/4 p1, 0x0

    if-lez p5, :cond_1

    .line 473
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ge p5, v0, :cond_1

    .line 474
    invoke-interface {p2, p5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 475
    new-instance p2, Ldef/bff;

    invoke-direct {p2}, Ldef/bff;-><init>()V

    const/4 v0, 0x2

    invoke-virtual {p2, v0}, Ldef/bff;->nI(I)Ldef/bff;

    move-result-object p2

    add-int/lit8 p5, p5, -0x1

    .line 476
    invoke-interface {p3, p5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ldef/bfh;

    iget-object p3, p3, Ldef/bfh;->pkg:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ldef/bff;->hV(Ljava/lang/String;)Ldef/bff;

    move-result-object p2

    .line 477
    invoke-virtual {p2, p1}, Ldef/bff;->hX(Ljava/lang/String;)Ldef/bff;

    move-result-object p2

    .line 478
    invoke-virtual {p2, p0}, Ldef/bff;->a(Ldef/bfg;)Ldef/bff;

    move-result-object p2

    .line 479
    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p3

    invoke-virtual {p2, p3}, Ldef/bff;->ab(Landroid/app/Activity;)Ldef/bfe;

    goto :goto_0

    :cond_1
    if-nez p5, :cond_2

    .line 481
    sget p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->icon_pack_default:I

    invoke-virtual {p0, p1}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 482
    new-instance p2, Ldef/bff;

    invoke-direct {p2}, Ldef/bff;-><init>()V

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Ldef/bff;->nI(I)Ldef/bff;

    move-result-object p2

    .line 483
    invoke-virtual {p2, p1}, Ldef/bff;->hX(Ljava/lang/String;)Ldef/bff;

    move-result-object p2

    .line 484
    invoke-virtual {p2, p0}, Ldef/bff;->a(Ldef/bfg;)Ldef/bff;

    move-result-object p2

    .line 485
    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p3

    invoke-virtual {p2, p3}, Ldef/bff;->ab(Landroid/app/Activity;)Ldef/bfe;

    goto :goto_0

    .line 486
    :cond_2
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    if-ne p5, p2, :cond_3

    .line 487
    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    invoke-static {p2}, Ldef/bfi;->fR(Landroid/content/Context;)V

    .line 489
    :cond_3
    :goto_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_4

    .line 490
    iget-object p2, p0, Ldef/axh;->cdq:Ldef/bip;

    invoke-virtual {p2, p1}, Ldef/bip;->setValue(Ljava/lang/String;)V

    .line 491
    iget-object p1, p0, Ldef/axh;->cdq:Ldef/bip;

    invoke-virtual {p0, p1}, Ldef/axh;->c(Ldef/bit;)V

    .line 493
    :cond_4
    invoke-interface {p4}, Landroid/content/DialogInterface;->dismiss()V

    return-void

    :cond_5
    :goto_1
    return-void
.end method

.method private synthetic a(Lcom/mimikko/common/config/enums/Docks;)V
    .locals 3

    .line 124
    iget-object v0, p0, Ldef/axh;->cdy:Lcom/mimikko/common/config/enums/Docks;

    .line 126
    invoke-virtual {v0}, Lcom/mimikko/common/config/enums/Docks;->getType()I

    move-result v0

    invoke-virtual {p1}, Lcom/mimikko/common/config/enums/Docks;->getType()I

    move-result v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 129
    :goto_0
    iget-object v1, p0, Ldef/axh;->cav:Ljava/util/List;

    new-instance v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;

    invoke-direct {v2, p1, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;-><init>(Lcom/mimikko/common/config/enums/Docks;Z)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private synthetic a(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 413
    iget-object p3, p0, Ldef/axh;->cav:Ljava/util/List;

    invoke-static {p3}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object p3

    new-instance v0, Ldef/-$$Lambda$axh$c6XKb9pB0m-KlHJHBACarngA1rk;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$axh$c6XKb9pB0m-KlHJHBACarngA1rk;-><init>(Ldef/axh;)V

    invoke-virtual {p3, v0}, Ldef/ib;->f(Ldef/ij;)V

    .line 419
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;->notifyDataSetChanged()V

    .line 420
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method private synthetic a(Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;)V
    .locals 2

    const/4 v0, 0x0

    .line 414
    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;->setSeleted(Z)V

    .line 415
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;->getType()I

    move-result v0

    iget-object v1, p0, Ldef/axh;->cdy:Lcom/mimikko/common/config/enums/Docks;

    invoke-virtual {v1}, Lcom/mimikko/common/config/enums/Docks;->getType()I

    move-result v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    .line 416
    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;->setSeleted(Z)V

    :cond_0
    return-void
.end method

.method private synthetic a(Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;I)V
    .locals 0

    .line 403
    iput-object p1, p0, Ldef/axh;->cdz:Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;

    return-void
.end method

.method private a(Ldef/biw;)V
    .locals 2

    .line 387
    invoke-virtual {p0, p1}, Ldef/axh;->c(Ldef/bit;)V

    .line 388
    iget-object v0, p0, Ldef/axh;->mContext:Landroid/content/Context;

    const-string v1, "settings_key_enable_lock_home_key"

    iget-boolean p1, p1, Ldef/biw;->checked:Z

    invoke-static {v0, v1, p1}, Lcom/mimikko/common/utils/h;->b(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method

.method private static synthetic afA()V
    .locals 2

    .line 349
    invoke-static {}, Ldef/bfq;->atz()Ldef/bfq;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Ldef/bfq;->jL(I)V

    return-void
.end method

.method private afl()V
    .locals 5

    .line 167
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->launcher_settings:I

    invoke-virtual {p0, v0}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldef/bit;->iz(Ljava/lang/String;)Ldef/bit;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axh;->b(Ldef/bit;)V

    .line 170
    iget-object v0, p0, Ldef/axh;->cdx:Ldef/bfa;

    iget v0, v0, Ldef/bfa;->themeType:I

    if-nez v0, :cond_0

    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->icon_pack_default:I

    .line 171
    invoke-virtual {p0, v0}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/axh;->cdx:Ldef/bfa;

    iget-object v0, v0, Ldef/bfa;->name:Ljava/lang/String;

    .line 172
    :goto_0
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_launcher_setting_icon_pack_28dp:I

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_icon_pack:I

    .line 173
    invoke-virtual {p0, v2}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_icon_pack_desc:I

    .line 174
    invoke-virtual {p0, v3}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 172
    invoke-static {v1, v2, v3, v0}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ldef/bip;

    move-result-object v0

    iput-object v0, p0, Ldef/axh;->cdq:Ldef/bip;

    .line 176
    iget-object v0, p0, Ldef/axh;->cdq:Ldef/bip;

    invoke-virtual {p0, v0}, Ldef/axh;->b(Ldef/bit;)V

    .line 179
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_launcher_setting_icon_cache_28dp:I

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_clear_icon_cache:I

    .line 180
    invoke-virtual {p0, v1}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_clear_icon_cache_desc:I

    .line 181
    invoke-virtual {p0, v2}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 179
    invoke-static {v0, v1, v2, v3}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ldef/bip;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axh;->b(Ldef/bit;)V

    .line 186
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_launcher_setting_icon_layout_28dp:I

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_title_desktop_setting:I

    .line 187
    invoke-virtual {p0, v1}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_title_desktop_setting_desc:I

    .line 188
    invoke-virtual {p0, v2}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v4, "/launcher_settings/desktop_setting"

    .line 186
    invoke-static {v0, v1, v2, v3, v4}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ldef/bip;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axh;->b(Ldef/bit;)V

    .line 193
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_launcher_setting_drawer_icon_28dp:I

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_title_dock:I

    .line 194
    invoke-virtual {p0, v1}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_title_dock_desc:I

    .line 195
    invoke-virtual {p0, v2}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 193
    invoke-static {v0, v1, v2, v3}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ldef/bip;

    move-result-object v0

    iput-object v0, p0, Ldef/axh;->cdv:Ldef/bip;

    .line 197
    iget-object v0, p0, Ldef/axh;->cdv:Ldef/bip;

    invoke-virtual {p0, v0}, Ldef/axh;->b(Ldef/bit;)V

    .line 201
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_launcher_setting_drawer_layout_28dp:I

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_launcher_drawer:I

    .line 202
    invoke-virtual {p0, v1}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_launcher_drawer_desc:I

    .line 203
    invoke-virtual {p0, v2}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v4, "/launcher_settings/drawer"

    .line 201
    invoke-static {v0, v1, v2, v3, v4}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ldef/bip;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axh;->b(Ldef/bit;)V

    .line 209
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_launcher_setting_slide_effect_28dp:I

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_transition_effect:I

    .line 210
    invoke-virtual {p0, v1}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_transition_effect_desc:I

    .line 211
    invoke-virtual {p0, v2}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v4, "/launcher_settings/scroll_setting"

    .line 209
    invoke-static {v0, v1, v2, v3, v4}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ldef/bip;

    move-result-object v0

    iput-object v0, p0, Ldef/axh;->cdu:Ldef/bip;

    .line 213
    iget-object v0, p0, Ldef/axh;->cdu:Ldef/bip;

    invoke-virtual {p0, v0}, Ldef/axh;->b(Ldef/bit;)V

    .line 218
    const-class v0, Lcom/mimikko/mimikkoui/providers/IFloatBallProvider;

    invoke-static {v0}, Ldef/ec;->k(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/providers/IFloatBallProvider;

    const-string v1, "LauncherSettingFragment"

    .line 219
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "updatePreferenceItems ballProvider="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_1

    .line 220
    invoke-interface {v0}, Lcom/mimikko/mimikkoui/providers/IFloatBallProvider;->isEnable()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 221
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_launcher_setting_float_ball_28dp:I

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_title_float_ball:I

    .line 223
    invoke-virtual {p0, v1}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_title_float_ball_desc:I

    .line 224
    invoke-virtual {p0, v2}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v4, "/launcher_settings/float_ball"

    .line 221
    invoke-static {v0, v1, v2, v3, v4}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ldef/bip;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axh;->b(Ldef/bit;)V

    .line 230
    :cond_1
    iget-object v0, p0, Ldef/axh;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/avq;->df(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 231
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_launcher_setting_debug_28dp:I

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_title_lock_home_key:I

    .line 233
    invoke-virtual {p0, v1}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_title_lock_home_key_desc:I

    .line 234
    invoke-virtual {p0, v2}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 231
    invoke-static {v0, v1, v2}, Ldef/bit;->b(ILjava/lang/String;Ljava/lang/String;)Ldef/biw;

    move-result-object v0

    .line 236
    iget-object v1, p0, Ldef/axh;->mContext:Landroid/content/Context;

    const-string v2, "settings_key_enable_lock_home_key"

    const/4 v4, 0x0

    invoke-static {v1, v2, v4}, Lcom/mimikko/common/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0, v1}, Ldef/biw;->setChecked(Z)V

    .line 238
    invoke-virtual {p0, v0}, Ldef/axh;->b(Ldef/bit;)V

    .line 241
    :cond_2
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_launcher_setting_quick_menu_28dp:I

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_title_quick_menu:I

    .line 242
    invoke-virtual {p0, v1}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_title_quick_menu_desc:I

    .line 243
    invoke-virtual {p0, v2}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v4, "/launcher_settings/quick_menu_setting"

    .line 241
    invoke-static {v0, v1, v2, v3, v4}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ldef/bip;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axh;->b(Ldef/bit;)V

    .line 246
    const-class v0, Lcom/mimikko/mimikkoui/providers/IEyeShieldProvider;

    invoke-static {v0}, Ldef/ec;->k(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/providers/IEyeShieldProvider;

    if-eqz v0, :cond_3

    .line 247
    invoke-interface {v0}, Lcom/mimikko/mimikkoui/providers/IEyeShieldProvider;->enable()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 248
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_launcher_setting_eye_shield_28dp:I

    iget-object v2, p0, Ldef/axh;->mContext:Landroid/content/Context;

    .line 250
    invoke-interface {v0, v2}, Lcom/mimikko/mimikkoui/providers/IEyeShieldProvider;->aG(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Ldef/axh;->mContext:Landroid/content/Context;

    .line 251
    invoke-interface {v0, v4}, Lcom/mimikko/mimikkoui/providers/IEyeShieldProvider;->dH(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    .line 253
    invoke-interface {v0}, Lcom/mimikko/mimikkoui/providers/IEyeShieldProvider;->abR()Ljava/lang/String;

    move-result-object v0

    .line 248
    invoke-static {v1, v2, v4, v3, v0}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ldef/bip;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axh;->b(Ldef/bit;)V

    :cond_3
    return-void
.end method

.method private afm()V
    .locals 5

    .line 259
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_title_system:I

    invoke-virtual {p0, v0}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldef/bit;->iz(Ljava/lang/String;)Ldef/bit;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axh;->b(Ldef/bit;)V

    .line 263
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_launcher_setting_default_desktop_28dp:I

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_default_launcher:I

    .line 264
    invoke-virtual {p0, v1}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_default_launcher_desc:I

    .line 265
    invoke-virtual {p0, v2}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 263
    invoke-static {v0, v1, v2, v3}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ldef/bip;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axh;->b(Ldef/bit;)V

    .line 269
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_launcher_setting_home_wifi_28dp:I

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_home_wifi:I

    .line 270
    invoke-virtual {p0, v1}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_home_wifi_desc:I

    .line 271
    invoke-virtual {p0, v2}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 269
    invoke-static {v0, v1, v2, v3}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ldef/bip;

    move-result-object v0

    iput-object v0, p0, Ldef/axh;->cdr:Ldef/bip;

    .line 273
    iget-object v0, p0, Ldef/axh;->cdr:Ldef/bip;

    invoke-virtual {p0, v0}, Ldef/axh;->b(Ldef/bit;)V

    .line 277
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_launcher_setting_backup_28dp:I

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_backup:I

    .line 278
    invoke-virtual {p0, v1}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_backup_desc:I

    .line 279
    invoke-virtual {p0, v2}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v4, "/launcher_settings/backup_list"

    .line 277
    invoke-static {v0, v1, v2, v3, v4}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ldef/bip;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axh;->b(Ldef/bit;)V

    .line 285
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_launcher_setting_test_28dp:I

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_title_launcher_lab:I

    .line 286
    invoke-virtual {p0, v1}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_launcher_test_desc:I

    .line 287
    invoke-virtual {p0, v2}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v4, "/launcher_settings/launcher_lab"

    .line 285
    invoke-static {v0, v1, v2, v3, v4}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ldef/bip;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axh;->b(Ldef/bit;)V

    .line 292
    sget-boolean v0, Ldef/axh;->cdo:Z

    if-eqz v0, :cond_0

    .line 293
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_launcher_setting_notice_permission_28dp:I

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_setting_inform:I

    .line 294
    invoke-virtual {p0, v1}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_setting_inform_desc:I

    .line 295
    invoke-virtual {p0, v2}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 293
    invoke-static {v0, v1, v2, v3}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ldef/bip;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axh;->b(Ldef/bit;)V

    .line 300
    :cond_0
    invoke-static {}, Ldef/bgp;->afV()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 301
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_launcher_setting_debug_28dp:I

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_debug:I

    .line 302
    invoke-virtual {p0, v1}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "/launcher_settings/develop"

    .line 301
    invoke-static {v0, v1, v3, v3, v2}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ldef/bip;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axh;->b(Ldef/bit;)V

    :cond_1
    return-void
.end method

.method private afn()V
    .locals 5

    .line 308
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->setting_title_launcher:I

    invoke-virtual {p0, v0}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldef/bit;->iz(Ljava/lang/String;)Ldef/bit;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axh;->b(Ldef/bit;)V

    .line 311
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_launcher_setting_application_info_28dp:I

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_mimikko_application:I

    .line 312
    invoke-virtual {p0, v1}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_mimikko_application_desc:I

    .line 313
    invoke-virtual {p0, v2}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 314
    invoke-direct {p0}, Ldef/axh;->afq()Landroid/content/Intent;

    move-result-object v3

    const/4 v4, 0x0

    .line 311
    invoke-static {v0, v1, v2, v4, v3}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)Ldef/bip;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axh;->b(Ldef/bit;)V

    .line 317
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_launcher_setting_about_28dp:I

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_about:I

    .line 318
    invoke-virtual {p0, v1}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_about_desc:I

    .line 319
    invoke-virtual {p0, v2}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "/launcher_settings/about"

    .line 317
    invoke-static {v0, v1, v2, v4, v3}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ldef/bip;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axh;->b(Ldef/bit;)V

    .line 323
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_launcher_setting_check_version_28dp:I

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_check_version:I

    .line 324
    invoke-virtual {p0, v1}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 323
    invoke-static {v0, v1, v4, v4}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ldef/bip;

    move-result-object v0

    iput-object v0, p0, Ldef/axh;->cdt:Ldef/bip;

    .line 326
    iget-object v0, p0, Ldef/axh;->cdt:Ldef/bip;

    invoke-virtual {p0, v0}, Ldef/axh;->b(Ldef/bit;)V

    .line 329
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_launcher_setting_version_code_28dp:I

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_current_version:I

    .line 330
    invoke-virtual {p0, v1}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u7248\u672c "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 331
    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    invoke-static {v3}, Ldef/bgp;->getAppVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 329
    invoke-static {v0, v1, v2, v4}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ldef/bip;

    move-result-object v0

    iput-object v0, p0, Ldef/axh;->cds:Ldef/bip;

    .line 332
    iget-object v0, p0, Ldef/axh;->cds:Ldef/bip;

    invoke-virtual {p0, v0}, Ldef/axh;->b(Ldef/bit;)V

    .line 334
    iget-object v0, p0, Ldef/axh;->cds:Ldef/bip;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldef/bip;->setEnable(Z)V

    return-void
.end method

.method private afo()V
    .locals 5

    .line 396
    invoke-virtual {p0}, Ldef/axh;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$l;->layout_recycleview:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 397
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->layout_recycler:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/support/v7/widget/RecyclerView;

    .line 398
    new-instance v2, Landroid/support/v7/widget/GridLayoutManager;

    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Landroid/support/v7/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v1, v2}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    const/4 v2, 0x1

    .line 399
    invoke-virtual {v1, v2}, Landroid/support/v7/widget/RecyclerView;->setHasFixedSize(Z)V

    const/4 v2, 0x0

    .line 400
    invoke-virtual {v1, v2}, Landroid/support/v7/widget/RecyclerView;->setNestedScrollingEnabled(Z)V

    .line 401
    new-instance v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;

    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    iget-object v4, p0, Ldef/axh;->cav:Ljava/util/List;

    invoke-direct {v2, v3, v4}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;-><init>(Landroid/content/Context;Ljava/util/List;)V

    .line 402
    invoke-virtual {v1, v2}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 403
    new-instance v1, Ldef/-$$Lambda$axh$F5WsVg_RHkFbylAAZKPPHgFlS7Y;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$axh$F5WsVg_RHkFbylAAZKPPHgFlS7Y;-><init>(Ldef/axh;)V

    invoke-virtual {v2, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$b;)V

    .line 404
    new-instance v1, Ldef/bfz$a;

    invoke-virtual {p0}, Ldef/axh;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 405
    sget v3, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_title_dock_dialog_title:I

    invoke-virtual {v1, v3}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v1

    .line 406
    invoke-virtual {v1, v0}, Ldef/bfz$a;->bW(Landroid/view/View;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->ok:I

    new-instance v3, Ldef/-$$Lambda$axh$tmyCXRdagy8ScTKc6KRv1w2Z4tc;

    invoke-direct {v3, p0}, Ldef/-$$Lambda$axh$tmyCXRdagy8ScTKc6KRv1w2Z4tc;-><init>(Ldef/axh;)V

    .line 407
    invoke-virtual {v0, v1, v3}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->cancel:I

    new-instance v3, Ldef/-$$Lambda$axh$LvW0F9fPjfP9W9Rvue3df6zlS_w;

    invoke-direct {v3, p0, v2}, Ldef/-$$Lambda$axh$LvW0F9fPjfP9W9Rvue3df6zlS_w;-><init>(Ldef/axh;Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;)V

    .line 412
    invoke-virtual {v0, v1, v3}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 422
    invoke-virtual {v0}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object v0

    .line 423
    invoke-virtual {v0}, Ldef/bfz;->show()V

    return-void
.end method

.method private afp()V
    .locals 2

    .line 427
    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/common/utils/e;->ct(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 428
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/launcher_settings/homewifi"

    .line 429
    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    .line 430
    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/att;->cn(Landroid/content/Context;)V

    goto :goto_0

    .line 432
    :cond_0
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/launcher_settings/locationpermission"

    .line 433
    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    .line 434
    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/att;->cn(Landroid/content/Context;)V

    :goto_0
    return-void
.end method

.method private afq()Landroid/content/Intent;
    .locals 4

    .line 439
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    .line 440
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "package"

    .line 441
    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/support/v4/app/FragmentActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v0

    const v1, 0x8000

    .line 442
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    .line 443
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    return-object v0
.end method

.method private afr()V
    .locals 8

    .line 448
    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Ldef/bfi;->fP(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v0

    .line 449
    iget-object v1, p0, Ldef/axh;->cdx:Ldef/bfa;

    .line 450
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 452
    sget v3, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->icon_pack_default:I

    invoke-virtual {p0, v3}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 454
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldef/bfh;

    .line 455
    iget-object v7, v6, Ldef/bfh;->name:Ljava/lang/String;

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    .line 457
    iget-object v6, v6, Ldef/bfh;->pkg:Ljava/lang/String;

    iget-object v7, v1, Ldef/bfa;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    move v5, v4

    goto :goto_0

    .line 461
    :cond_1
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->icon_pack_get_more:I

    invoke-virtual {p0, v1}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 465
    new-instance v1, Ldef/bfz$a;

    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    invoke-direct {v1, v3}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 466
    sget v3, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->icon_pack_dailog_title:I

    invoke-virtual {v1, v3}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v1

    sget v3, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->cancel:I

    const/4 v4, 0x0

    .line 467
    invoke-virtual {v1, v3, v4}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v1

    new-instance v3, Ldef/-$$Lambda$axh$7ETuoxr37DAddawFDdsS2KSom1M;

    invoke-direct {v3, p0, v5, v2, v0}, Ldef/-$$Lambda$axh$7ETuoxr37DAddawFDdsS2KSom1M;-><init>(Ldef/axh;ILjava/util/List;Ljava/util/List;)V

    .line 468
    invoke-virtual {v1, v2, v5, v3}, Ldef/bfz$a;->a(Ljava/util/List;ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 495
    invoke-virtual {v0}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object v0

    .line 496
    invoke-virtual {v0}, Ldef/bfz;->show()V

    return-void
.end method

.method private afs()V
    .locals 3

    .line 506
    invoke-virtual {p0}, Ldef/axh;->dismissDialog()V

    .line 507
    new-instance v0, Ldef/bfz$a;

    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 508
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_prompt_clean_100dp:I

    invoke-virtual {v0, v1}, Ldef/bfz$a;->nR(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->agree_clear_icon_cache:I

    .line 509
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nO(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->cancel:I

    const/4 v2, 0x0

    .line 510
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->ok:I

    new-instance v2, Ldef/-$$Lambda$axh$NqOXFivxwU1DWpOUapbRhlSvxl4;

    invoke-direct {v2, p0}, Ldef/-$$Lambda$axh$NqOXFivxwU1DWpOUapbRhlSvxl4;-><init>(Ldef/axh;)V

    .line 511
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 512
    invoke-virtual {v0}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bfz;->show()V

    return-void
.end method

.method private aft()V
    .locals 2

    .line 516
    new-instance v0, Ldef/bff;

    invoke-direct {v0}, Ldef/bff;-><init>()V

    iget-object v1, p0, Ldef/axh;->cdx:Ldef/bfa;

    iget v1, v1, Ldef/bfa;->themeType:I

    invoke-virtual {v0, v1}, Ldef/bff;->nI(I)Ldef/bff;

    move-result-object v0

    iget-object v1, p0, Ldef/axh;->cdx:Ldef/bfa;

    iget-object v1, v1, Ldef/bfa;->packageName:Ljava/lang/String;

    .line 517
    invoke-virtual {v0, v1}, Ldef/bff;->hV(Ljava/lang/String;)Ldef/bff;

    move-result-object v0

    iget-object v1, p0, Ldef/axh;->cdx:Ldef/bfa;

    iget-object v1, v1, Ldef/bfa;->name:Ljava/lang/String;

    .line 518
    invoke-virtual {v0, v1}, Ldef/bff;->hX(Ljava/lang/String;)Ldef/bff;

    move-result-object v0

    .line 519
    invoke-virtual {v0, p0}, Ldef/bff;->a(Ldef/bfg;)Ldef/bff;

    move-result-object v0

    .line 520
    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/bff;->ab(Landroid/app/Activity;)Ldef/bfe;

    return-void
.end method

.method private afw()V
    .locals 6

    .line 571
    iget-object v0, p0, Ldef/axh;->cdA:Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    return-void

    .line 574
    :cond_0
    iget-object v0, p0, Ldef/axh;->mContext:Landroid/content/Context;

    const-string v1, "settings_key_never_show_launcher_default"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/mimikko/common/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    .line 576
    invoke-static {}, Lcom/mimikko/mimikkoui/desktopresolver/b;->aal()Lcom/mimikko/mimikkoui/desktopresolver/b;

    move-result-object v0

    iget-object v1, p0, Ldef/axh;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/desktopresolver/b;->cD(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Ldef/axh;->mContext:Landroid/content/Context;

    .line 577
    invoke-static {v0}, Ldef/avq;->df(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 578
    :goto_0
    iget-object v1, p0, Ldef/axh;->cdB:Landroid/view/View;

    if-nez v1, :cond_3

    if-eqz v0, :cond_3

    .line 579
    iget-object v0, p0, Ldef/axh;->cdA:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->tip_launcher_default:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 580
    instance-of v1, v0, Landroid/view/ViewStub;

    if-nez v1, :cond_2

    return-void

    .line 583
    :cond_2
    check-cast v0, Landroid/view/ViewStub;

    invoke-virtual {v0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    move-result-object v0

    .line 584
    iput-object v0, p0, Ldef/axh;->cdB:Landroid/view/View;

    .line 585
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->icon:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 586
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->icon:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 587
    sget v3, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->title:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 588
    sget v4, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->summary:I

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 589
    sget v5, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->icon_frame:I

    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/view/View;->setVisibility(I)V

    .line 590
    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_launcher_setting_tip_28dp:I

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v2, -0x1

    .line 591
    invoke-static {v1, v2}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    .line 592
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->launcher_setting_tip_launcher_default_title:I

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(I)V

    .line 593
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->launcher_setting_tip_launcher_default_summary:I

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(I)V

    .line 594
    new-instance v1, Ldef/-$$Lambda$axh$6vZYIyE3henHmtO-LBqB2LlcW6E;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$axh$6vZYIyE3henHmtO-LBqB2LlcW6E;-><init>(Ldef/axh;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 596
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->delete:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$axh$RptuI-c_pgVs-yZz78kApwFOjKc;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$axh$RptuI-c_pgVs-yZz78kApwFOjKc;-><init>(Ldef/axh;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_2

    .line 602
    :cond_3
    iget-object v1, p0, Ldef/axh;->cdB:Landroid/view/View;

    if-eqz v1, :cond_5

    .line 603
    iget-object v1, p0, Ldef/axh;->cdB:Landroid/view/View;

    if-eqz v0, :cond_4

    goto :goto_1

    :cond_4
    const/16 v2, 0x8

    :goto_1
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_5
    :goto_2
    return-void
.end method

.method private afx()V
    .locals 6

    .line 609
    iget-object v0, p0, Ldef/axh;->cdA:Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    return-void

    .line 612
    :cond_0
    sget-boolean v0, Ldef/axh;->cdo:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/axh;->mContext:Landroid/content/Context;

    const-string v2, "settings_key_never_show_launcher_notification"

    invoke-static {v0, v2, v1}, Lcom/mimikko/common/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    .line 614
    invoke-direct {p0}, Ldef/axh;->afy()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 615
    :goto_0
    iget-object v2, p0, Ldef/axh;->cdC:Landroid/view/View;

    if-nez v2, :cond_3

    if-eqz v0, :cond_3

    .line 616
    iget-object v0, p0, Ldef/axh;->cdA:Landroid/view/ViewGroup;

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->tip_launcher_notification:I

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 617
    instance-of v2, v0, Landroid/view/ViewStub;

    if-nez v2, :cond_2

    return-void

    .line 620
    :cond_2
    check-cast v0, Landroid/view/ViewStub;

    invoke-virtual {v0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    move-result-object v0

    .line 621
    iput-object v0, p0, Ldef/axh;->cdC:Landroid/view/View;

    .line 622
    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->icon:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 623
    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->icon:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 624
    sget v3, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->title:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 625
    sget v4, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->summary:I

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 626
    sget v5, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->icon_frame:I

    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5, v1}, Landroid/view/View;->setVisibility(I)V

    .line 627
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_launcher_setting_tip_28dp:I

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v1, -0x1

    .line 628
    invoke-static {v2, v1}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    .line 629
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->launcher_setting_tip_launcher_notification_title:I

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(I)V

    .line 630
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->launcher_setting_tip_launcher_notification_summary:I

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(I)V

    .line 631
    new-instance v1, Ldef/-$$Lambda$axh$lGwDDySKwLPWLK07nmAILf_k36s;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$axh$lGwDDySKwLPWLK07nmAILf_k36s;-><init>(Ldef/axh;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 632
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->delete:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$axh$wGuSSYafCUBKilZvYlqZdpkpOQo;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$axh$wGuSSYafCUBKilZvYlqZdpkpOQo;-><init>(Ldef/axh;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_2

    .line 638
    :cond_3
    iget-object v2, p0, Ldef/axh;->cdC:Landroid/view/View;

    if-eqz v2, :cond_5

    .line 639
    iget-object v2, p0, Ldef/axh;->cdC:Landroid/view/View;

    if-eqz v0, :cond_4

    goto :goto_1

    :cond_4
    const/16 v1, 0x8

    :goto_1
    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_5
    :goto_2
    return-void
.end method

.method private afy()Z
    .locals 4

    .line 644
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/16 v2, 0x17

    if-lt v0, v2, :cond_1

    .line 646
    iget-object v0, p0, Ldef/axh;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/support/v4/app/NotificationManagerCompat;->getEnabledListenerPackages(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 647
    iget-object v3, p0, Ldef/axh;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v1, v2

    goto :goto_0

    :cond_0
    return v1

    :cond_1
    return v1
.end method

.method private afz()V
    .locals 2

    .line 655
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.ACTION_NOTIFICATION_LISTENER_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 656
    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/mimikko/common/utils/b;->g(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method

.method private synthetic b(Ldef/biw;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 369
    iget-boolean p2, p1, Ldef/biw;->checked:Z

    xor-int/lit8 p2, p2, 0x1

    invoke-virtual {p1, p2}, Ldef/biw;->setChecked(Z)V

    .line 370
    invoke-direct {p0, p1}, Ldef/axh;->a(Ldef/biw;)V

    return-void
.end method

.method private synthetic be(Landroid/view/View;)V
    .locals 2

    const-string p1, "LauncherSettingFragment"

    const-string v0, "tryShowLauncherNotificationTip: tryShowDefaultLauncherTip close tip"

    .line 633
    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 634
    iget-object p1, p0, Ldef/axh;->mContext:Landroid/content/Context;

    const-string v0, "settings_key_never_show_launcher_notification"

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lcom/mimikko/common/utils/h;->b(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 636
    iget-object p1, p0, Ldef/axh;->cdC:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private synthetic bf(Landroid/view/View;)V
    .locals 0

    .line 631
    invoke-direct {p0}, Ldef/axh;->afz()V

    return-void
.end method

.method private synthetic bg(Landroid/view/View;)V
    .locals 2

    const-string p1, "LauncherSettingFragment"

    const-string v0, "tryShowDefaultLauncherTip: tryShowDefaultLauncherTip close tip"

    .line 597
    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 598
    iget-object p1, p0, Ldef/axh;->mContext:Landroid/content/Context;

    const-string v0, "settings_key_never_show_launcher_default"

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lcom/mimikko/common/utils/h;->b(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 600
    iget-object p1, p0, Ldef/axh;->cdB:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private synthetic bh(Landroid/view/View;)V
    .locals 2

    .line 594
    invoke-static {}, Lcom/mimikko/mimikkoui/desktopresolver/b;->aal()Lcom/mimikko/mimikkoui/desktopresolver/b;

    move-result-object p1

    .line 595
    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Ldef/axh;->mIDefaultHomeCallBack:Lcom/mimikko/mimikkoui/desktopresolver/c;

    invoke-virtual {p1, v0, v1}, Lcom/mimikko/mimikkoui/desktopresolver/b;->a(Landroid/content/Context;Lcom/mimikko/mimikkoui/desktopresolver/c;)V

    return-void
.end method

.method private synthetic dh(Z)V
    .locals 1

    if-nez p1, :cond_0

    .line 501
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/launcher/set_default_guide"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {p1, v0}, Ldef/att;->cn(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method private synthetic g(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 511
    iget-object p1, p0, Ldef/axh;->cdw:Ldef/axi;

    invoke-virtual {p1}, Ldef/axi;->aft()V

    return-void
.end method

.method private synthetic h(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 408
    iget-object p2, p0, Ldef/axh;->cdz:Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;->getType()I

    move-result p2

    invoke-static {p2}, Lcom/mimikko/common/config/enums/Docks;->from(I)Lcom/mimikko/common/config/enums/Docks;

    move-result-object p2

    iput-object p2, p0, Ldef/axh;->cdy:Lcom/mimikko/common/config/enums/Docks;

    .line 409
    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;->agf()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;

    move-result-object p2

    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Ldef/axh;->cdy:Lcom/mimikko/common/config/enums/Docks;

    invoke-virtual {v1}, Lcom/mimikko/common/config/enums/Docks;->getType()I

    move-result v1

    invoke-virtual {p2, v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;->t(Landroid/content/Context;I)V

    .line 410
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method public static synthetic lambda$6vZYIyE3henHmtO-LBqB2LlcW6E(Ldef/axh;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/axh;->bh(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$7ETuoxr37DAddawFDdsS2KSom1M(Ldef/axh;ILjava/util/List;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Ldef/axh;->a(ILjava/util/List;Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$F5WsVg_RHkFbylAAZKPPHgFlS7Y(Ldef/axh;Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ldef/axh;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;I)V

    return-void
.end method

.method public static synthetic lambda$LvW0F9fPjfP9W9Rvue3df6zlS_w(Ldef/axh;Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Ldef/axh;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$NqOXFivxwU1DWpOUapbRhlSvxl4(Ldef/axh;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ldef/axh;->g(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$RptuI-c_pgVs-yZz78kApwFOjKc(Ldef/axh;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/axh;->bg(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$c6XKb9pB0m-KlHJHBACarngA1rk(Ldef/axh;Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/axh;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;)V

    return-void
.end method

.method public static synthetic lambda$lGwDDySKwLPWLK07nmAILf_k36s(Ldef/axh;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/axh;->bf(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$mGKw6DBy9V8TM1kxsBo7ghxSvPo(Ldef/axh;Lcom/mimikko/common/config/enums/Docks;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/axh;->a(Lcom/mimikko/common/config/enums/Docks;)V

    return-void
.end method

.method public static synthetic lambda$nTpHTncbv0ae7AxUAoNec9Fwrhg(Ldef/axh;Z)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/axh;->dh(Z)V

    return-void
.end method

.method public static synthetic lambda$tmyCXRdagy8ScTKc6KRv1w2Z4tc(Ldef/axh;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ldef/axh;->h(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$uE4hZ5S7QJyJRDBrWx7CFku6Z-I(Ldef/axh;Ldef/biw;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Ldef/axh;->b(Ldef/biw;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$uv0MevNPrdmOpS_DKjAN9zfT1gY()V
    .locals 0

    invoke-static {}, Ldef/axh;->afA()V

    return-void
.end method

.method public static synthetic lambda$wGuSSYafCUBKilZvYlqZdpkpOQo(Ldef/axh;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/axh;->be(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/ServiceConnection;)V
    .locals 1

    .line 524
    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/support/v4/app/FragmentActivity;->unbindService(Landroid/content/ServiceConnection;)V

    return-void
.end method

.method public a(Landroid/view/View;Ldef/bit;I)Z
    .locals 3
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/bit;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 341
    iget-object p3, p0, Ldef/axh;->cdr:Ldef/bip;

    const/4 v0, 0x1

    if-ne p2, p3, :cond_0

    .line 342
    invoke-direct {p0}, Ldef/axh;->afp()V

    return v0

    .line 344
    :cond_0
    iget-object p3, p2, Ldef/bit;->title:Ljava/lang/String;

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_default_launcher:I

    invoke-virtual {p0, v1}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 345
    invoke-static {}, Lcom/mimikko/mimikkoui/desktopresolver/b;->aal()Lcom/mimikko/mimikkoui/desktopresolver/b;

    move-result-object p1

    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    iget-object p3, p0, Ldef/axh;->mIDefaultHomeCallBack:Lcom/mimikko/mimikkoui/desktopresolver/c;

    invoke-virtual {p1, p2, p3}, Lcom/mimikko/mimikkoui/desktopresolver/b;->a(Landroid/content/Context;Lcom/mimikko/mimikkoui/desktopresolver/c;)V

    return v0

    .line 347
    :cond_1
    iget-object p3, p2, Ldef/bit;->title:Ljava/lang/String;

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_check_version:I

    invoke-virtual {p0, v1}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 348
    invoke-virtual {p0}, Ldef/axh;->acz()V

    .line 349
    sget-object p2, Ldef/-$$Lambda$axh$uv0MevNPrdmOpS_DKjAN9zfT1gY;->INSTANCE:Ldef/-$$Lambda$axh$uv0MevNPrdmOpS_DKjAN9zfT1gY;

    const-wide/16 v1, 0xc8

    invoke-virtual {p1, p2, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return v0

    .line 351
    :cond_2
    iget-object p1, p2, Ldef/bit;->title:Ljava/lang/String;

    sget p3, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_icon_pack:I

    invoke-virtual {p0, p3}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 352
    invoke-direct {p0}, Ldef/axh;->afr()V

    return v0

    .line 354
    :cond_3
    iget-object p1, p2, Ldef/bit;->title:Ljava/lang/String;

    sget p3, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_clear_icon_cache:I

    invoke-virtual {p0, p3}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 355
    invoke-direct {p0}, Ldef/axh;->afs()V

    return v0

    .line 357
    :cond_4
    iget-object p1, p2, Ldef/bit;->title:Ljava/lang/String;

    sget p3, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_title_dock:I

    invoke-virtual {p0, p3}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 p3, 0x0

    if-eqz p1, :cond_5

    .line 358
    invoke-direct {p0}, Ldef/axh;->afo()V

    goto :goto_1

    .line 359
    :cond_5
    iget-object p1, p2, Ldef/bit;->title:Ljava/lang/String;

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_setting_inform:I

    invoke-virtual {p0, v1}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 360
    invoke-direct {p0}, Ldef/axh;->afz()V

    goto :goto_1

    .line 361
    :cond_6
    iget-object p1, p2, Ldef/bit;->title:Ljava/lang/String;

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_title_lock_home_key:I

    invoke-virtual {p0, v1}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 362
    check-cast p2, Ldef/biw;

    .line 363
    iget-boolean p1, p2, Ldef/biw;->checked:Z

    if-nez p1, :cond_7

    .line 364
    new-instance p1, Ldef/bfz$a;

    iget-object p3, p0, Ldef/axh;->mContext:Landroid/content/Context;

    invoke-direct {p1, p3}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    const-string p3, "\u5f00\u542f\u987b\u77e5"

    .line 365
    invoke-virtual {p1, p3}, Ldef/bfz$a;->l(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object p1

    sget p3, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_open_lock_home_key_tip:I

    .line 366
    invoke-virtual {p1, p3}, Ldef/bfz$a;->nO(I)Ldef/bfz$a;

    move-result-object p1

    const p3, 0x800003

    .line 367
    invoke-virtual {p1, p3}, Ldef/bfz$a;->nP(I)Ldef/bfz$a;

    move-result-object p1

    const p3, 0x104000a

    new-instance v1, Ldef/-$$Lambda$axh$uE4hZ5S7QJyJRDBrWx7CFku6Z-I;

    invoke-direct {v1, p0, p2}, Ldef/-$$Lambda$axh$uE4hZ5S7QJyJRDBrWx7CFku6Z-I;-><init>(Ldef/axh;Ldef/biw;)V

    .line 368
    invoke-virtual {p1, p3, v1}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    const/high16 p2, 0x1040000

    const/4 p3, 0x0

    .line 371
    invoke-virtual {p1, p2, p3}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 372
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object p1

    iput-object p1, p0, Ldef/axh;->mDialog:Landroid/app/Dialog;

    goto :goto_0

    .line 374
    :cond_7
    invoke-virtual {p2, p3}, Ldef/biw;->setChecked(Z)V

    .line 375
    invoke-direct {p0, p2}, Ldef/axh;->a(Ldef/biw;)V

    :goto_0
    return v0

    .line 379
    :cond_8
    :goto_1
    iget-object p1, p2, Ldef/bit;->cXe:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_9

    .line 380
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    iget-object p2, p2, Ldef/bit;->cXe:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p1, p2}, Ldef/att;->cn(Landroid/content/Context;)V

    return v0

    :cond_9
    return p3
.end method

.method protected abU()V
    .locals 0

    .line 160
    invoke-direct {p0}, Ldef/axh;->afl()V

    .line 161
    invoke-direct {p0}, Ldef/axh;->afm()V

    .line 162
    invoke-direct {p0}, Ldef/axh;->afn()V

    return-void
.end method

.method public acz()V
    .locals 1

    .line 544
    invoke-virtual {p0}, Ldef/axh;->dismissDialog()V

    .line 545
    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Ldef/bfy;->fU(Landroid/content/Context;)Landroid/app/Dialog;

    move-result-object v0

    iput-object v0, p0, Ldef/axh;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method protected afc()V
    .locals 3

    .line 116
    new-instance v0, Ldef/axi;

    invoke-direct {v0, p0}, Ldef/axi;-><init>(Ldef/axh;)V

    iput-object v0, p0, Ldef/axh;->cdw:Ldef/axi;

    .line 117
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->getSkinThemeColor()I

    move-result v0

    invoke-virtual {p0, v0}, Ldef/axh;->setThemeColor(I)V

    .line 119
    invoke-static {}, Ldef/bfc;->atp()Ldef/bfc;

    move-result-object v0

    iget-object v1, p0, Ldef/axh;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ldef/bfc;->c(Landroid/content/Context;Ldef/bfa;)Ldef/bfa;

    move-result-object v0

    iput-object v0, p0, Ldef/axh;->cdx:Ldef/bfa;

    .line 120
    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;->agf()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;

    move-result-object v0

    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;->dL(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Lcom/mimikko/common/config/enums/Docks;->from(I)Lcom/mimikko/common/config/enums/Docks;

    move-result-object v0

    iput-object v0, p0, Ldef/axh;->cdy:Lcom/mimikko/common/config/enums/Docks;

    .line 121
    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;

    iget-object v1, p0, Ldef/axh;->cdy:Lcom/mimikko/common/config/enums/Docks;

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;-><init>(Lcom/mimikko/common/config/enums/Docks;Z)V

    iput-object v0, p0, Ldef/axh;->cdz:Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;

    .line 122
    invoke-static {}, Lcom/mimikko/common/config/enums/Docks;->values()[Lcom/mimikko/common/config/enums/Docks;

    move-result-object v0

    invoke-static {v0}, Ldef/ib;->b([Ljava/lang/Object;)Ldef/ib;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$axh$mGKw6DBy9V8TM1kxsBo7ghxSvPo;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$axh$mGKw6DBy9V8TM1kxsBo7ghxSvPo;-><init>(Ldef/axh;)V

    .line 123
    invoke-virtual {v0, v1}, Ldef/ib;->f(Ldef/ij;)V

    .line 131
    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 132
    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->include_launcher_setting_header:I

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Ldef/axh;->cdA:Landroid/view/ViewGroup;

    :cond_0
    return-void
.end method

.method public afu()V
    .locals 0

    .line 529
    invoke-virtual {p0}, Ldef/axh;->acz()V

    return-void
.end method

.method public afv()V
    .locals 2

    .line 534
    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 537
    :cond_0
    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->icon_pack_change_finish:I

    invoke-static {v0, v1}, Ldef/bht;->K(Landroid/content/Context;I)V

    .line 538
    invoke-virtual {p0}, Ldef/axh;->dismissDialog()V

    .line 539
    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/common/utils/b;->cq(Landroid/content/Context;)V

    .line 540
    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->finish()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public c(ZIZ)V
    .locals 0
    .param p2    # I
        .annotation build Landroid/support/annotation/StringRes;
        .end annotation
    .end param

    .line 144
    invoke-virtual {p0}, Ldef/axh;->dismissDialog()V

    .line 146
    iget-object p1, p0, Ldef/axh;->cdt:Ldef/bip;

    invoke-virtual {p0, p2}, Ldef/axh;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ldef/bip;->setSummary(Ljava/lang/String;)V

    if-eqz p3, :cond_0

    .line 148
    iget-object p1, p0, Ldef/axh;->cdt:Ldef/bip;

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p2

    invoke-virtual {p2}, Ldef/bja;->getSkinThemeColor()I

    move-result p2

    invoke-virtual {p1, p2}, Ldef/bip;->setTintColor(I)V

    .line 150
    :cond_0
    iget-object p1, p0, Ldef/axh;->cdt:Ldef/bip;

    invoke-virtual {p0, p1}, Ldef/axh;->c(Ldef/bit;)V

    return-void
.end method

.method protected dismissDialog()V
    .locals 1

    .line 549
    iget-object v0, p0, Ldef/axh;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 550
    iget-object v0, p0, Ldef/axh;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 551
    iput-object v0, p0, Ldef/axh;->mDialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method public fH(Ljava/lang/String;)V
    .locals 1

    .line 154
    iget-object v0, p0, Ldef/axh;->cdr:Ldef/bip;

    invoke-virtual {v0, p1}, Ldef/bip;->setValue(Ljava/lang/String;)V

    .line 155
    iget-object p1, p0, Ldef/axh;->cdr:Ldef/bip;

    invoke-virtual {p0, p1}, Ldef/axh;->c(Ldef/bit;)V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 564
    invoke-virtual {p0}, Ldef/axh;->dismissDialog()V

    .line 565
    iget-object v0, p0, Ldef/axh;->cdw:Ldef/axi;

    invoke-virtual {v0}, Ldef/axi;->onDestroy()V

    .line 566
    invoke-super {p0}, Ldef/bis;->onDestroy()V

    return-void
.end method

.method public onFinish()V
    .locals 1

    .line 556
    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 557
    invoke-virtual {p0}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->finish()V

    :cond_0
    return-void
.end method

.method public onResume()V
    .locals 1

    .line 108
    invoke-super {p0}, Ldef/bis;->onResume()V

    .line 109
    iget-object v0, p0, Ldef/axh;->cdw:Ldef/axi;

    invoke-virtual {v0}, Ldef/axi;->onResume()V

    .line 110
    invoke-direct {p0}, Ldef/axh;->afw()V

    .line 111
    invoke-direct {p0}, Ldef/axh;->afx()V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    .line 139
    invoke-super {p0, p1, p2}, Ldef/bis;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 140
    iget-object p1, p0, Ldef/axh;->cdw:Ldef/axi;

    invoke-virtual {p1}, Ldef/axi;->afB()V

    return-void
.end method
