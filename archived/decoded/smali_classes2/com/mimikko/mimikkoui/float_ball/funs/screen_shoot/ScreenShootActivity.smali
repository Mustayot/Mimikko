.class public Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;
.super Landroid/app/Activity;
.source "ScreenShootActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ScreenShootActivity"

.field public static final cgK:I = 0x7531

.field public static cgL:Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b$a;


# instance fields
.field private cgM:Z

.field private mDialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private aha()V
    .locals 2
    .annotation build Landroid/support/annotation/RequiresApi;
        api = 0x15
    .end annotation

    const-string v0, "media_projection"

    .line 57
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/projection/MediaProjectionManager;

    .line 58
    invoke-virtual {v0}, Landroid/media/projection/MediaProjectionManager;->createScreenCaptureIntent()Landroid/content/Intent;

    move-result-object v0

    const/16 v1, 0x7531

    .line 59
    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private ahb()V
    .locals 3

    const/4 v0, 0x1

    .line 99
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->cgM:Z

    .line 100
    new-instance v0, Ldef/bfz$a;

    invoke-direct {v0, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    const-string v1, "\u63d0\u793a"

    .line 101
    invoke-virtual {v0, v1}, Ldef/bfz$a;->l(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    const-string v1, "\u7cfb\u7edf\u7248\u672c\u8fc7\u4f4e\uff0c\u65e0\u6cd5\u622a\u56fe"

    .line 102
    invoke-virtual {v0, v1}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/-$$Lambda$ScreenShootActivity$pZTuUR6zexicqJUyIBh3jSrjZx0;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/-$$Lambda$ScreenShootActivity$pZTuUR6zexicqJUyIBh3jSrjZx0;-><init>(Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;)V

    const/high16 v2, 0x1040000

    .line 103
    invoke-virtual {v0, v2, v1}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 104
    invoke-virtual {v0}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method private synthetic i(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 103
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->finish()V

    return-void
.end method

.method public static synthetic lambda$pZTuUR6zexicqJUyIBh3jSrjZx0(Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->i(Landroid/content/DialogInterface;I)V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 109
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x7531

    if-ne p1, v0, :cond_2

    const/4 p1, -0x1

    const/4 v0, 0x1

    if-ne p2, p1, :cond_1

    if-eqz p3, :cond_1

    .line 112
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt p1, v1, :cond_0

    .line 113
    new-instance p1, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;

    invoke-direct {p1, p0, p2, p3}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;-><init>(Landroid/content/Context;ILandroid/content/Intent;)V

    .line 114
    new-instance p2, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity$a;

    invoke-direct {p2, p0}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity$a;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->a(Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b$a;)V

    goto :goto_0

    .line 116
    :cond_0
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->cgM:Z

    .line 118
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->finish()V

    goto :goto_1

    .line 120
    :cond_1
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->cgM:Z

    const-string p1, "\u622a\u5c4f\u5931\u8d25\uff0c\u8bf7\u7ed9\u4e88\u6743\u9650\uff01"

    .line 121
    invoke-static {p0, p1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    .line 122
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->finish()V

    :cond_2
    :goto_1
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 40
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 41
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->requestWindowFeature(I)Z

    .line 42
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 43
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/Window;->setDimAmount(F)V

    .line 46
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x15

    if-ge p1, v0, :cond_0

    .line 47
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->ahb()V

    goto :goto_0

    :cond_0
    const/16 p1, 0x7d1

    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 48
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0}, Ldef/bhf;->a(Landroid/app/Activity;I[Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 51
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->aha()V

    :cond_1
    :goto_0
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 88
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 89
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 91
    :cond_0
    sget-object v0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->cgL:Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b$a;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->cgM:Z

    if-eqz v0, :cond_1

    .line 92
    sget-object v0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->cgL:Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b$a;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b$a;->ga(Ljava/lang/String;)V

    .line 94
    :cond_1
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 76
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    const-string v0, "ScreenShootActivity"

    const-string v1, "onPause"

    .line 77
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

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

    .line 129
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0x7d1

    if-ne p1, p2, :cond_1

    .line 131
    invoke-static {p3}, Ldef/bhf;->o([I)Z

    move-result p1

    if-eqz p1, :cond_0

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x15

    if-lt p1, p2, :cond_0

    .line 133
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->aha()V

    goto :goto_0

    .line 135
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->finish()V

    const/4 p1, 0x1

    .line 136
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->cgM:Z

    :cond_1
    :goto_0
    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 70
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    const-string v0, "ScreenShootActivity"

    const-string v1, "onResume"

    .line 71
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 64
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    const-string v0, "ScreenShootActivity"

    const-string v1, "onStart"

    .line 65
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onStop()V
    .locals 2

    .line 82
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    const-string v0, "ScreenShootActivity"

    const-string v1, "onStop"

    .line 83
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
