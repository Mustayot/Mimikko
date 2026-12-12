.class Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$a;
.super Landroid/text/style/ClickableSpan;
.source "ReSignActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic bWR:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;


# direct methods
.method private constructor <init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;)V
    .locals 0

    .line 252
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$a;->bWR:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;

    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$1;)V
    .locals 0

    .line 252
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$a;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 257
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$a;->bWR:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->d(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;)V

    return-void
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .locals 1
    .param p1    # Landroid/text/TextPaint;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 262
    invoke-super {p0, p1}, Landroid/text/style/ClickableSpan;->updateDrawState(Landroid/text/TextPaint;)V

    .line 263
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->getSkinThemeColor()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setColor(I)V

    const/4 v0, 0x1

    .line 264
    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setUnderlineText(Z)V

    .line 265
    invoke-virtual {p1}, Landroid/text/TextPaint;->clearShadowLayer()V

    return-void
.end method
