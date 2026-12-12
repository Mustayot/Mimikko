.class Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$TextAppearanceSpan;
.super Landroid/text/style/AbsoluteSizeSpan;
.source "ReSignActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TextAppearanceSpan"
.end annotation


# instance fields
.field final synthetic bWR:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;

.field private mTextColor:I


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;II)V
    .locals 0

    .line 240
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$TextAppearanceSpan;->bWR:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;

    .line 241
    invoke-direct {p0, p3}, Landroid/text/style/AbsoluteSizeSpan;-><init>(I)V

    .line 242
    iput p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$TextAppearanceSpan;->mTextColor:I

    return-void
.end method


# virtual methods
.method public updateDrawState(Landroid/text/TextPaint;)V
    .locals 1
    .param p1    # Landroid/text/TextPaint;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 247
    invoke-super {p0, p1}, Landroid/text/style/AbsoluteSizeSpan;->updateDrawState(Landroid/text/TextPaint;)V

    .line 248
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$TextAppearanceSpan;->mTextColor:I

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setColor(I)V

    return-void
.end method
