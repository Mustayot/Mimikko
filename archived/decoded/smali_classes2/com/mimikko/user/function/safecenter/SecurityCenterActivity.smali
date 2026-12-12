.class public Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;
.source "SecurityCenterActivity.java"

# interfaces
.implements Lcom/mimikko/user/function/safecenter/a$b;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity<",
        "Lcom/mimikko/user/function/safecenter/b;",
        ">;",
        "Lcom/mimikko/user/function/safecenter/a$b;"
    }
.end annotation

.annotation build Ldef/ff;
    path = "/user/securitycenter"
.end annotation


# instance fields
.field private dpY:Landroid/widget/ImageView;

.field private dsB:Lcom/mimikko/common/ui/settinglist/ListItem;

.field private dsC:Lcom/mimikko/common/ui/settinglist/ListItem;

.field private dsD:Lcom/mimikko/common/ui/settinglist/ListItem;

.field private dsE:Lcom/mimikko/common/ui/settinglist/ListItem;

.field private dsF:Lcom/mimikko/common/ui/settinglist/ListItem;

.field private dsG:Landroid/widget/ImageView;

.field private dsH:Landroid/widget/ImageView;

.field private dsI:Landroid/widget/ImageView;

.field private dsJ:Landroid/widget/ImageView;

.field private dsK:Landroid/widget/TextView;

.field private dsL:Landroid/widget/TextView;

.field private dsM:Landroid/widget/TextView;

.field private dsN:Landroid/widget/TextView;

.field private dsO:Landroid/widget/TextView;

.field private dsP:Landroid/widget/TextView;

.field private dsQ:Landroid/widget/TextView;

.field private dsR:Landroid/widget/TextView;

.field private dsS:Landroid/widget/TextView;

.field private dsT:Landroid/widget/TextView;

.field private dsU:Landroid/widget/TextView;

.field private dsV:Landroid/widget/TextView;

.field private dsW:Landroid/widget/TextView;

.field private dsX:Landroid/app/Dialog;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;-><init>()V

    return-void
.end method

.method private a(Lcom/mimikko/common/ui/settinglist/ListItem;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/mimikko/user/beans/LoginMode;)V
    .locals 2

    .line 313
    invoke-direct {p0, p1, p6}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->a(Lcom/mimikko/common/ui/settinglist/ListItem;Lcom/mimikko/user/beans/LoginMode;)V

    const/16 p1, 0x8

    .line 315
    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 316
    invoke-virtual {p5, p1}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz p2, :cond_0

    .line 318
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    if-eqz p3, :cond_1

    .line 321
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 323
    :cond_1
    invoke-virtual {p6}, Lcom/mimikko/user/beans/LoginMode;->getType()Ljava/lang/String;

    move-result-object p1

    .line 325
    sget-object v0, Lcom/mimikko/common/config/enums/LoginType;->ACCOUNT:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v0}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 327
    sget p2, Lcom/mimikko/user/b$q;->app_change_password:I

    invoke-virtual {p0, p2}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 328
    invoke-virtual {p4, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 329
    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 333
    :cond_2
    invoke-virtual {p6}, Lcom/mimikko/user/beans/LoginMode;->isBind()Z

    move-result p6

    if-eqz p6, :cond_4

    .line 334
    sget p4, Lcom/mimikko/user/b$q;->app_unbind:I

    invoke-virtual {p0, p4}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->getString(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p5, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 335
    invoke-virtual {p5, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 336
    invoke-virtual {p5, p1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    if-eqz p2, :cond_5

    .line 338
    sget-object p4, Lcom/mimikko/common/config/enums/LoginType;->EMAIL:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {p4}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_3

    sget-object p4, Lcom/mimikko/common/config/enums/LoginType;->MOBILE_PHONE:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {p4}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_5

    .line 339
    :cond_3
    sget p4, Lcom/mimikko/user/b$q;->app_change_password:I

    invoke-virtual {p0, p4}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->getString(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 340
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 341
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 343
    sget p2, Lcom/mimikko/user/b$q;->text_change_bind:I

    invoke-virtual {p0, p2}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 344
    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 345
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 348
    :cond_4
    sget p2, Lcom/mimikko/user/b$q;->app_bind:I

    invoke-virtual {p0, p2}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 349
    invoke-virtual {p4, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 350
    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    :cond_5
    :goto_0
    return-void
.end method

.method private a(Lcom/mimikko/common/ui/settinglist/ListItem;Lcom/mimikko/user/beans/LoginMode;)V
    .locals 1

    .line 363
    invoke-virtual {p2}, Lcom/mimikko/user/beans/LoginMode;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/common/ui/settinglist/ListItem;->setIcon(Landroid/graphics/drawable/Drawable;)V

    .line 364
    invoke-virtual {p2}, Lcom/mimikko/user/beans/LoginMode;->getLabel()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/common/ui/settinglist/ListItem;->setLabel(Ljava/lang/String;)V

    .line 365
    invoke-virtual {p2}, Lcom/mimikko/user/beans/LoginMode;->getType()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/mimikko/common/ui/settinglist/ListItem;->setTag(Ljava/lang/Object;)V

    return-void
.end method

.method private aBJ()V
    .locals 3

    .line 380
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsX:Landroid/app/Dialog;

    if-nez v0, :cond_0

    .line 381
    new-instance v0, Ldef/bfz$a;

    invoke-direct {v0, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 382
    sget v1, Lcom/mimikko/user/b$q;->text_security_title:I

    invoke-virtual {v0, v1}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->msg_security_question_tip:I

    .line 383
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nO(I)Ldef/bfz$a;

    move-result-object v0

    const v1, 0x800003

    .line 384
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nP(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->know:I

    const/4 v2, 0x0

    .line 385
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 386
    invoke-virtual {v0}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsX:Landroid/app/Dialog;

    .line 388
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsX:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private kV(Ljava/lang/String;)V
    .locals 2

    .line 231
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/user/changebind"

    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const-string v1, "type"

    .line 232
    invoke-virtual {v0, v1, p1}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 233
    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private kW(Ljava/lang/String;)V
    .locals 1

    .line 242
    sget-object v0, Lcom/mimikko/common/config/enums/LoginType;->QQ:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v0}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 244
    iget-object p1, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->cYO:Ldef/bih;

    check-cast p1, Lcom/mimikko/user/function/safecenter/b;

    sget-object v0, Lcom/mimikko/user/enums/AuthType;->QQ:Lcom/mimikko/user/enums/AuthType;

    invoke-virtual {v0}, Lcom/mimikko/user/enums/AuthType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/user/function/safecenter/b;->kW(Ljava/lang/String;)V

    goto :goto_0

    .line 245
    :cond_0
    sget-object v0, Lcom/mimikko/common/config/enums/LoginType;->WEIXIN:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v0}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 247
    iget-object p1, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->cYO:Ldef/bih;

    check-cast p1, Lcom/mimikko/user/function/safecenter/b;

    sget-object v0, Lcom/mimikko/user/enums/AuthType;->WEIXIN:Lcom/mimikko/user/enums/AuthType;

    invoke-virtual {v0}, Lcom/mimikko/user/enums/AuthType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/user/function/safecenter/b;->kW(Ljava/lang/String;)V

    goto :goto_0

    .line 248
    :cond_1
    sget-object v0, Lcom/mimikko/common/config/enums/LoginType;->MOBILE_PHONE:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v0}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 250
    iget-object p1, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->cYO:Ldef/bih;

    check-cast p1, Lcom/mimikko/user/function/safecenter/b;

    sget-object v0, Lcom/mimikko/user/enums/VerifyType;->PHONE:Lcom/mimikko/user/enums/VerifyType;

    invoke-virtual {v0}, Lcom/mimikko/user/enums/VerifyType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/user/function/safecenter/b;->kW(Ljava/lang/String;)V

    goto :goto_0

    .line 251
    :cond_2
    sget-object v0, Lcom/mimikko/common/config/enums/LoginType;->EMAIL:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v0}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 253
    iget-object p1, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->cYO:Ldef/bih;

    check-cast p1, Lcom/mimikko/user/function/safecenter/b;

    sget-object v0, Lcom/mimikko/user/enums/VerifyType;->EMAIL:Lcom/mimikko/user/enums/VerifyType;

    invoke-virtual {v0}, Lcom/mimikko/user/enums/VerifyType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/user/function/safecenter/b;->kW(Ljava/lang/String;)V

    goto :goto_0

    .line 254
    :cond_3
    sget-object v0, Lcom/mimikko/common/config/enums/LoginType;->ACCOUNT:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v0}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 257
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kY(Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method

.method private kX(Ljava/lang/String;)V
    .locals 1

    .line 267
    sget-object v0, Lcom/mimikko/common/config/enums/LoginType;->QQ:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v0}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 269
    iget-object p1, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->cYO:Ldef/bih;

    check-cast p1, Lcom/mimikko/user/function/safecenter/b;

    sget-object v0, Lcom/umeng/socialize/bean/SHARE_MEDIA;->QQ:Lcom/umeng/socialize/bean/SHARE_MEDIA;

    invoke-virtual {p1, v0}, Lcom/mimikko/user/function/safecenter/b;->d(Lcom/umeng/socialize/bean/SHARE_MEDIA;)V

    goto :goto_0

    .line 270
    :cond_0
    sget-object v0, Lcom/mimikko/common/config/enums/LoginType;->WEIXIN:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v0}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 272
    iget-object p1, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->cYO:Ldef/bih;

    check-cast p1, Lcom/mimikko/user/function/safecenter/b;

    sget-object v0, Lcom/umeng/socialize/bean/SHARE_MEDIA;->WEIXIN:Lcom/umeng/socialize/bean/SHARE_MEDIA;

    invoke-virtual {p1, v0}, Lcom/mimikko/user/function/safecenter/b;->d(Lcom/umeng/socialize/bean/SHARE_MEDIA;)V

    goto :goto_0

    .line 273
    :cond_1
    sget-object v0, Lcom/mimikko/common/config/enums/LoginType;->MOBILE_PHONE:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v0}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 275
    invoke-virtual {p0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->aBG()V

    goto :goto_0

    .line 276
    :cond_2
    sget-object v0, Lcom/mimikko/common/config/enums/LoginType;->EMAIL:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v0}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 278
    invoke-virtual {p0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->aBF()V

    goto :goto_0

    .line 279
    :cond_3
    sget-object v0, Lcom/mimikko/common/config/enums/LoginType;->ACCOUNT:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v0}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 281
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kY(Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method

.method private kY(Ljava/lang/String;)V
    .locals 1

    .line 290
    sget-object v0, Lcom/mimikko/common/config/enums/LoginType;->ACCOUNT:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v0}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 292
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/user/changepassword"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    goto :goto_0

    .line 293
    :cond_0
    sget-object v0, Lcom/mimikko/common/config/enums/LoginType;->MOBILE_PHONE:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v0}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 295
    invoke-virtual {p0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->aBH()V

    goto :goto_0

    .line 296
    :cond_1
    sget-object v0, Lcom/mimikko/common/config/enums/LoginType;->EMAIL:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v0}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 298
    invoke-virtual {p0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->aBI()V

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/user/beans/LoginMode;)V
    .locals 2

    .line 138
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsB:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-direct {p0, v0, p1}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->a(Lcom/mimikko/common/ui/settinglist/ListItem;Lcom/mimikko/user/beans/LoginMode;)V

    .line 139
    invoke-virtual {p1}, Lcom/mimikko/user/beans/LoginMode;->getType()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/mimikko/common/config/enums/LoginType;->ACCOUNT:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v1}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/mimikko/user/beans/LoginMode;->getType()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/mimikko/common/config/enums/LoginType;->EMAIL:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v1}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/mimikko/user/beans/LoginMode;->getType()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/mimikko/common/config/enums/LoginType;->MOBILE_PHONE:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v1}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 140
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsK:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 142
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsK:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/LoginMode;->getType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    return-void
.end method

.method public aBE()Lcom/mimikko/user/function/safecenter/b;
    .locals 1

    .line 50
    new-instance v0, Lcom/mimikko/user/function/safecenter/b;

    invoke-direct {v0}, Lcom/mimikko/user/function/safecenter/b;-><init>()V

    return-object v0
.end method

.method public aBF()V
    .locals 2

    .line 186
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/user/bind/email"

    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const/16 v1, 0x4bc

    invoke-virtual {v0, p0, v1}, Ldef/att;->o(Landroid/content/Context;I)V

    return-void
.end method

.method public aBG()V
    .locals 2

    .line 191
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/user/bind/phone"

    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const/16 v1, 0x4bc

    invoke-virtual {v0, p0, v1}, Ldef/att;->o(Landroid/content/Context;I)V

    return-void
.end method

.method public aBH()V
    .locals 2

    .line 196
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/user/findpassword/phone"

    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method public aBI()V
    .locals 2

    .line 201
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/user/findpassword/email"

    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method public abY()V
    .locals 2

    .line 69
    sget v0, Lcom/mimikko/user/b$i;->item_login_mode:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/common/ui/settinglist/ListItem;

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsB:Lcom/mimikko/common/ui/settinglist/ListItem;

    .line 70
    sget v0, Lcom/mimikko/user/b$i;->item_other_login_mode_one:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/common/ui/settinglist/ListItem;

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsC:Lcom/mimikko/common/ui/settinglist/ListItem;

    .line 71
    sget v0, Lcom/mimikko/user/b$i;->item_other_login_mode_two:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/common/ui/settinglist/ListItem;

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsD:Lcom/mimikko/common/ui/settinglist/ListItem;

    .line 72
    sget v0, Lcom/mimikko/user/b$i;->item_other_login_mode_three:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/common/ui/settinglist/ListItem;

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsE:Lcom/mimikko/common/ui/settinglist/ListItem;

    .line 73
    sget v0, Lcom/mimikko/user/b$i;->item_other_login_mode_four:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/common/ui/settinglist/ListItem;

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsF:Lcom/mimikko/common/ui/settinglist/ListItem;

    .line 75
    sget v0, Lcom/mimikko/user/b$i;->btn_login_change_pswd:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsK:Landroid/widget/TextView;

    .line 77
    sget v0, Lcom/mimikko/user/b$i;->btn_one_line_change_pswd:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsL:Landroid/widget/TextView;

    .line 78
    sget v0, Lcom/mimikko/user/b$i;->btn_one_line_change_bind:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsM:Landroid/widget/TextView;

    .line 79
    sget v0, Lcom/mimikko/user/b$i;->btn_one_line_bind:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsN:Landroid/widget/TextView;

    .line 80
    sget v0, Lcom/mimikko/user/b$i;->btn_one_line_unbind:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsO:Landroid/widget/TextView;

    .line 82
    sget v0, Lcom/mimikko/user/b$i;->btn_two_line_change_pswd:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsP:Landroid/widget/TextView;

    .line 83
    sget v0, Lcom/mimikko/user/b$i;->btn_two_line_change_bind:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsQ:Landroid/widget/TextView;

    .line 84
    sget v0, Lcom/mimikko/user/b$i;->btn_two_line_bind:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsR:Landroid/widget/TextView;

    .line 85
    sget v0, Lcom/mimikko/user/b$i;->btn_two_line_unbind:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsS:Landroid/widget/TextView;

    .line 87
    sget v0, Lcom/mimikko/user/b$i;->btn_three_line_bind:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsT:Landroid/widget/TextView;

    .line 88
    sget v0, Lcom/mimikko/user/b$i;->btn_three_line_unbind:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsU:Landroid/widget/TextView;

    .line 90
    sget v0, Lcom/mimikko/user/b$i;->btn_four_line_bind:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsV:Landroid/widget/TextView;

    .line 91
    sget v0, Lcom/mimikko/user/b$i;->btn_four_line_unbind:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsW:Landroid/widget/TextView;

    .line 93
    sget v0, Lcom/mimikko/user/b$i;->item_login_mode:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$i;->icon:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsG:Landroid/widget/ImageView;

    .line 94
    sget v0, Lcom/mimikko/user/b$i;->item_other_login_mode_one:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$i;->icon:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsH:Landroid/widget/ImageView;

    .line 95
    sget v0, Lcom/mimikko/user/b$i;->item_other_login_mode_two:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$i;->icon:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsI:Landroid/widget/ImageView;

    .line 96
    sget v0, Lcom/mimikko/user/b$i;->item_other_login_mode_three:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$i;->icon:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsJ:Landroid/widget/ImageView;

    .line 97
    sget v0, Lcom/mimikko/user/b$i;->item_other_login_mode_four:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$i;->icon:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dpY:Landroid/widget/ImageView;

    const/4 v0, 0x1

    .line 99
    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->eP(Z)V

    return-void
.end method

.method public aca()V
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->cYO:Ldef/bih;

    check-cast v0, Lcom/mimikko/user/function/safecenter/b;

    invoke-virtual {v0}, Lcom/mimikko/user/function/safecenter/b;->ZQ()V

    return-void
.end method

.method public acf()V
    .locals 1

    .line 112
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsK:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->cg(Landroid/view/View;)Z

    .line 113
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsL:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->cg(Landroid/view/View;)Z

    .line 114
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsP:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->cg(Landroid/view/View;)Z

    .line 116
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsM:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->cg(Landroid/view/View;)Z

    .line 117
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsQ:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->cg(Landroid/view/View;)Z

    .line 119
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsN:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->cg(Landroid/view/View;)Z

    .line 120
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsR:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->cg(Landroid/view/View;)Z

    .line 121
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsT:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->cg(Landroid/view/View;)Z

    .line 122
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsV:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->cg(Landroid/view/View;)Z

    .line 124
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsO:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->cg(Landroid/view/View;)Z

    .line 125
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsS:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->cg(Landroid/view/View;)Z

    .line 126
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsU:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->cg(Landroid/view/View;)Z

    .line 127
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsW:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->cg(Landroid/view/View;)Z

    return-void
.end method

.method public synthetic acj()Ldef/bih;
    .locals 1

    .line 34
    invoke-virtual {p0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->aBE()Lcom/mimikko/user/function/safecenter/b;

    move-result-object v0

    return-object v0
.end method

.method public b(Lcom/mimikko/user/beans/LoginMode;)V
    .locals 7

    .line 147
    iget-object v1, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsC:Lcom/mimikko/common/ui/settinglist/ListItem;

    iget-object v2, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsL:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsM:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsN:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsO:Landroid/widget/TextView;

    move-object v0, p0

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->a(Lcom/mimikko/common/ui/settinglist/ListItem;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/mimikko/user/beans/LoginMode;)V

    return-void
.end method

.method public c(Lcom/mimikko/user/beans/LoginMode;)V
    .locals 7

    .line 152
    iget-object v1, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsD:Lcom/mimikko/common/ui/settinglist/ListItem;

    iget-object v2, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsP:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsQ:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsR:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsS:Landroid/widget/TextView;

    move-object v0, p0

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->a(Lcom/mimikko/common/ui/settinglist/ListItem;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/mimikko/user/beans/LoginMode;)V

    return-void
.end method

.method public d(Lcom/mimikko/user/beans/LoginMode;)V
    .locals 7

    .line 157
    iget-object v1, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsE:Lcom/mimikko/common/ui/settinglist/ListItem;

    iget-object v4, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsT:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsU:Landroid/widget/TextView;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->a(Lcom/mimikko/common/ui/settinglist/ListItem;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/mimikko/user/beans/LoginMode;)V

    return-void
.end method

.method public e(Lcom/mimikko/user/beans/LoginMode;)V
    .locals 7

    .line 162
    iget-object v1, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsF:Lcom/mimikko/common/ui/settinglist/ListItem;

    iget-object v4, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsV:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsW:Landroid/widget/TextView;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->a(Lcom/mimikko/common/ui/settinglist/ListItem;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/mimikko/user/beans/LoginMode;)V

    return-void
.end method

.method public getContext()Landroid/content/Context;
    .locals 0

    return-object p0
.end method

.method protected getLayoutId()I
    .locals 1

    .line 55
    sget v0, Lcom/mimikko/user/b$l;->activity_security_center:I

    return v0
.end method

.method public kS(Ljava/lang/String;)V
    .locals 0

    .line 167
    invoke-static {p0, p1}, Ldef/bht;->ad(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public kT(Ljava/lang/String;)V
    .locals 2

    .line 172
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/user/unbind/email"

    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const-string v1, "type"

    .line 173
    invoke-virtual {v0, v1, p1}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const/16 v0, 0x4bc

    .line 174
    invoke-virtual {p1, p0, v0}, Ldef/att;->o(Landroid/content/Context;I)V

    return-void
.end method

.method public kU(Ljava/lang/String;)V
    .locals 2

    .line 179
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/user/unbind/phone"

    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const-string v1, "type"

    .line 180
    invoke-virtual {v0, v1, p1}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const/16 v0, 0x4bc

    .line 181
    invoke-virtual {p1, p0, v0}, Ldef/att;->o(Landroid/content/Context;I)V

    return-void
.end method

.method protected o(IIII)V
    .locals 0

    .line 60
    iget-object p2, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsG:Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 61
    iget-object p2, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsH:Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 62
    iget-object p2, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsI:Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 63
    iget-object p2, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsJ:Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 64
    iget-object p2, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dpY:Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setColorFilter(I)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 371
    invoke-super {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 372
    invoke-static {p0}, Lcom/umeng/socialize/UMShareAPI;->get(Landroid/content/Context;)Lcom/umeng/socialize/UMShareAPI;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/umeng/socialize/UMShareAPI;->onActivityResult(IILandroid/content/Intent;)V

    const/16 p3, 0x4bc

    if-ne p1, p3, :cond_0

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    .line 374
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bma;->aCW()Lcom/mimikko/user/beans/models/UserEntity;

    move-result-object p1

    .line 375
    iget-object p2, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->cYO:Ldef/bih;

    check-cast p2, Lcom/mimikko/user/function/safecenter/b;

    invoke-virtual {p2, p1}, Lcom/mimikko/user/function/safecenter/b;->c(Lcom/mimikko/user/beans/models/UserEntity;)V

    :cond_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 206
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 207
    iget-object v1, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsK:Landroid/widget/TextView;

    if-eq p1, v1, :cond_6

    iget-object v1, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsL:Landroid/widget/TextView;

    if-eq p1, v1, :cond_6

    iget-object v1, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsP:Landroid/widget/TextView;

    if-ne p1, v1, :cond_0

    goto :goto_2

    .line 209
    :cond_0
    iget-object v1, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsN:Landroid/widget/TextView;

    if-eq p1, v1, :cond_5

    iget-object v1, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsR:Landroid/widget/TextView;

    if-eq p1, v1, :cond_5

    iget-object v1, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsT:Landroid/widget/TextView;

    if-eq p1, v1, :cond_5

    iget-object v1, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsV:Landroid/widget/TextView;

    if-ne p1, v1, :cond_1

    goto :goto_1

    .line 211
    :cond_1
    iget-object v1, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsO:Landroid/widget/TextView;

    if-eq p1, v1, :cond_4

    iget-object v1, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsS:Landroid/widget/TextView;

    if-eq p1, v1, :cond_4

    iget-object v1, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsU:Landroid/widget/TextView;

    if-eq p1, v1, :cond_4

    iget-object v1, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsW:Landroid/widget/TextView;

    if-ne p1, v1, :cond_2

    goto :goto_0

    .line 213
    :cond_2
    iget-object v1, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsM:Landroid/widget/TextView;

    if-eq p1, v1, :cond_3

    iget-object v1, p0, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->dsQ:Landroid/widget/TextView;

    if-ne p1, v1, :cond_7

    .line 214
    :cond_3
    invoke-direct {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kV(Ljava/lang/String;)V

    goto :goto_3

    .line 212
    :cond_4
    :goto_0
    invoke-direct {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kW(Ljava/lang/String;)V

    goto :goto_3

    .line 210
    :cond_5
    :goto_1
    invoke-direct {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kX(Ljava/lang/String;)V

    goto :goto_3

    .line 208
    :cond_6
    :goto_2
    invoke-direct {p0, v0}, Lcom/mimikko/user/function/safecenter/SecurityCenterActivity;->kY(Ljava/lang/String;)V

    :cond_7
    :goto_3
    return-void
.end method
