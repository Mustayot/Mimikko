.class Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity$a;
.super Landroid/text/style/ClickableSpan;
.source "ReplenishSignActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic bWD:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;

.field url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;)V
    .locals 0

    .line 87
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity$a;->bWD:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;

    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string p1, "ReplenishSignActivity"

    .line 93
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onClick url="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity$a;->url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity$a;->bWD:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/ReplenishSignActivity;)V

    return-void
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .locals 1
    .param p1    # Landroid/text/TextPaint;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 99
    invoke-super {p0, p1}, Landroid/text/style/ClickableSpan;->updateDrawState(Landroid/text/TextPaint;)V

    .line 100
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->getSkinThemeColor()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setColor(I)V

    const/4 v0, 0x1

    .line 101
    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setUnderlineText(Z)V

    .line 102
    invoke-virtual {p1}, Landroid/text/TextPaint;->clearShadowLayer()V

    return-void
.end method
