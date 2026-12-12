.class public Lcom/mimikko/servant/activity/SDCardPermissionActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "SDCardPermissionActivity.java"


# annotations
.annotation build Ldef/ff;
    path = "/servant/sdcard"
.end annotation


# static fields
.field private static final bRL:I = 0x32


# instance fields
.field private cbA:Landroid/widget/TextView;

.field private cbB:[Ljava/lang/String;

.field private dfK:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field title:Ljava/lang/String;
    .annotation build Ldef/fc;
    .end annotation
.end field

.field url:Ljava/lang/String;
    .annotation build Ldef/fc;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 30
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    .line 40
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->cbB:[Ljava/lang/String;

    return-void
.end method

.method private adk()V
    .locals 2

    .line 128
    iget-object v0, p0, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->dfK:Ldef/yt;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Ldef/yt;->set(Ljava/lang/Object;)V

    .line 129
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    .line 130
    invoke-virtual {p0}, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->finish()V

    return-void
.end method

.method private aex()Z
    .locals 3

    .line 102
    invoke-static {p0}, Lcom/mimikko/common/utils/e;->cu(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    .line 105
    :goto_0
    iget-object v2, p0, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->cbB:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_2

    .line 106
    iget-object v2, p0, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->cbB:[Ljava/lang/String;

    aget-object v2, v2, v0

    invoke-static {p0, v2}, Landroid/support/v4/app/ActivityCompat;->shouldShowRequestPermissionRationale(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method private aey()V
    .locals 4

    .line 135
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    .line 136
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "package"

    .line 137
    invoke-virtual {p0}, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v0

    const v1, 0x8000

    .line 138
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    .line 139
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 140
    invoke-virtual {p0, v0}, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 142
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private synthetic ay(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 73
    iget-object p1, p0, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->dfK:Ldef/yt;

    invoke-interface {p1}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 74
    invoke-direct {p0}, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->aey()V

    goto :goto_0

    .line 76
    :cond_0
    iget-object p1, p0, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->cbB:[Ljava/lang/String;

    const/16 v0, 0x32

    invoke-static {p0, p1, v0}, Landroid/support/v4/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    :goto_0
    return-void
.end method

.method private static synthetic ks(I)Z
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static synthetic lambda$QrbFh2hQcPqQKOu0SA6XNd7noQQ(I)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->ks(I)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$UkhwrEUbnM6v-5_hOD8mzqIHhxk(Lcom/mimikko/servant/activity/SDCardPermissionActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->ay(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public abY()V
    .locals 1

    .line 49
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/atr;->inject(Ljava/lang/Object;)V

    .line 51
    sget v0, Lcom/mimikko/servant/b$i;->tv_desc:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->cbA:Landroid/widget/TextView;

    const/4 v0, 0x1

    .line 53
    invoke-virtual {p0, v0}, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->eP(Z)V

    .line 55
    iget-object v0, p0, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->title:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->setTitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public aca()V
    .locals 3

    .line 61
    invoke-static {p0}, Ldef/bjo;->gH(Landroid/content/Context;)Ldef/yw;

    move-result-object v0

    const-string v1, "key_permission_sdcard"

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ldef/yw;->a(Ljava/lang/String;Ljava/lang/Boolean;)Ldef/yt;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->dfK:Ldef/yt;

    .line 62
    iget-object v0, p0, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->dfK:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 63
    iget-object v0, p0, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->cbA:Landroid/widget/TextView;

    sget v1, Lcom/mimikko/servant/b$n;->text_sdcard_request_premission_again:I

    invoke-virtual {p0, v1}, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 65
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->cbA:Landroid/widget/TextView;

    sget v1, Lcom/mimikko/servant/b$n;->text_sdcard_request_premission:I

    invoke-virtual {p0, v1}, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method public acf()V
    .locals 2

    .line 72
    sget v0, Lcom/mimikko/servant/b$i;->btn_open:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->kg(I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/activity/-$$Lambda$SDCardPermissionActivity$UkhwrEUbnM6v-5_hOD8mzqIHhxk;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/activity/-$$Lambda$SDCardPermissionActivity$UkhwrEUbnM6v-5_hOD8mzqIHhxk;-><init>(Lcom/mimikko/servant/activity/SDCardPermissionActivity;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 93
    sget v0, Lcom/mimikko/servant/b$l;->activity_request_premission:I

    return v0
.end method

.method protected o(IIII)V
    .locals 0

    .line 98
    sget p2, Lcom/mimikko/servant/b$i;->btn_open:I

    invoke-virtual {p0, p2}, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->kf(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p2, p1, p3}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0
    .param p2    # [Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # [I
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 115
    invoke-super {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0x32

    if-ne p1, p2, :cond_0

    .line 116
    array-length p1, p3

    if-lez p1, :cond_0

    .line 117
    invoke-static {p3}, Ldef/hs;->e([I)Ldef/hs;

    move-result-object p1

    sget-object p2, Lcom/mimikko/servant/activity/-$$Lambda$SDCardPermissionActivity$QrbFh2hQcPqQKOu0SA6XNd7noQQ;->INSTANCE:Lcom/mimikko/servant/activity/-$$Lambda$SDCardPermissionActivity$QrbFh2hQcPqQKOu0SA6XNd7noQQ;

    invoke-virtual {p1, p2}, Ldef/hs;->g(Ldef/jb;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 118
    invoke-direct {p0}, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->adk()V

    goto :goto_0

    .line 120
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->aex()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 121
    iget-object p1, p0, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->dfK:Ldef/yt;

    const/4 p2, 0x1

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-interface {p1, p2}, Ldef/yt;->set(Ljava/lang/Object;)V

    .line 122
    iget-object p1, p0, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->cbA:Landroid/widget/TextView;

    sget p2, Lcom/mimikko/servant/b$n;->text_sdcard_request_premission_again:I

    invoke-virtual {p0, p2}, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 85
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onResume()V

    .line 86
    invoke-static {p0}, Lcom/mimikko/common/utils/e;->cu(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 87
    invoke-direct {p0}, Lcom/mimikko/servant/activity/SDCardPermissionActivity;->adk()V

    :cond_0
    return-void
.end method
