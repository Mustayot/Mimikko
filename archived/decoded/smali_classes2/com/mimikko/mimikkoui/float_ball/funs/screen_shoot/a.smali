.class public Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/a;
.super Ldef/axt;
.source "ScreenShootProxy.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b$a;


# static fields
.field private static final TAG:Ljava/lang/String; = "ScreenShootProxy"


# instance fields
.field private cgN:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 27
    invoke-direct {p0, p1}, Ldef/axt;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public agT()V
    .locals 0

    .line 57
    sput-object p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->cgL:Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b$a;

    return-void
.end method

.method public agU()V
    .locals 1

    const/4 v0, 0x0

    .line 62
    sput-object v0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->cgL:Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b$a;

    return-void
.end method

.method public ga(Ljava/lang/String;)V
    .locals 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const-string v0, "ScreenShootProxy"

    .line 72
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ScreenShoot file="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 73
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/a;->cgN:Z

    .line 74
    invoke-static {}, Lcom/mimikko/mimikkoui/float_ball/d;->agP()Lcom/mimikko/mimikkoui/float_ball/d;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/float_ball/d;->dp(Z)V

    return-void
.end method

.method public getType()I
    .locals 1

    const/4 v0, 0x3

    return v0
.end method

.method public i(Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 50
    new-instance v0, Landroid/support/v7/widget/AppCompatImageView;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/support/v7/widget/AppCompatImageView;-><init>(Landroid/content/Context;)V

    .line 51
    sget p1, Lcom/mimikko/mimikkoui/float_ball/f$h;->ic_float_ball_screenshot_38dp:I

    invoke-virtual {v0, p1}, Landroid/support/v7/widget/AppCompatImageView;->setImageResource(I)V

    return-object v0
.end method

.method public onClick()V
    .locals 3

    const-string v0, "ScreenShootProxy"

    .line 32
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onClick...mHasPerformClick="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/a;->cgN:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/a;->cgN:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 36
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/a;->cgN:Z

    .line 37
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/a;->mContext:Landroid/content/Context;

    const-class v2, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x10000000

    .line 38
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 39
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/a;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 67
    invoke-static {}, Lcom/mimikko/mimikkoui/float_ball/d;->agP()Lcom/mimikko/mimikkoui/float_ball/d;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/float_ball/d;->dp(Z)V

    return-void
.end method
