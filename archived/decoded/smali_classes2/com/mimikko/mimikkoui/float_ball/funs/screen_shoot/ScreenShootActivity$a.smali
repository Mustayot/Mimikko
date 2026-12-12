.class Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity$a;
.super Ljava/lang/Object;
.source "ScreenShootActivity.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field public context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 145
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 146
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity$a;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public ga(Ljava/lang/String;)V
    .locals 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 158
    invoke-static {p1}, Ldef/bgw;->ih(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 159
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity$a;->context:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u622a\u5c4f\u6210\u529f\uff0c\u56fe\u7247\u5df2\u4fdd\u5b58\u5230"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 161
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity$a;->context:Landroid/content/Context;

    const-string v1, "\u622a\u5c4f\u5931\u8d25"

    invoke-static {v0, v1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    .line 163
    :goto_0
    sget-object v0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->cgL:Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b$a;

    if-eqz v0, :cond_1

    .line 164
    sget-object v0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->cgL:Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b$a;

    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b$a;->ga(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public onStart()V
    .locals 1

    .line 151
    sget-object v0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->cgL:Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b$a;

    if-eqz v0, :cond_0

    .line 152
    sget-object v0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/ScreenShootActivity;->cgL:Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b$a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b$a;->onStart()V

    :cond_0
    return-void
.end method
