.class Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$a;
.super Landroid/text/style/ClickableSpan;
.source "EyeShieldSettingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic bVz:Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity;)V
    .locals 0

    .line 106
    iput-object p1, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$a;->bVz:Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity;

    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 112
    invoke-static {}, Ldef/ee;->ey()Ldef/ee;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/ee;->v(Landroid/content/Context;)Z

    return-void
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .locals 1
    .param p1    # Landroid/text/TextPaint;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 117
    invoke-super {p0, p1}, Landroid/text/style/ClickableSpan;->updateDrawState(Landroid/text/TextPaint;)V

    .line 118
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->getSkinThemeColor()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setColor(I)V

    const/4 v0, 0x1

    .line 119
    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setUnderlineText(Z)V

    .line 120
    invoke-virtual {p1}, Landroid/text/TextPaint;->clearShadowLayer()V

    return-void
.end method
