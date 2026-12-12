.class public Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView$a;
.super Landroid/text/style/CharacterStyle;
.source "FadeTextView.java"

# interfaces
.implements Landroid/text/style/UpdateAppearance;
.implements Ldef/bjj;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private mAlpha:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 124
    invoke-direct {p0}, Landroid/text/style/CharacterStyle;-><init>()V

    const/4 v0, 0x0

    .line 126
    iput v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView$a;->mAlpha:F

    return-void
.end method


# virtual methods
.method public setAlpha(F)V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    .line 130
    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView$a;->mAlpha:F

    return-void
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .locals 3

    .line 135
    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView$a;->mAlpha:F

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float v0, v0, v1

    float-to-int v0, v0

    shl-int/lit8 v0, v0, 0x18

    invoke-virtual {p1}, Landroid/text/TextPaint;->getColor()I

    move-result v1

    const v2, 0xffffff

    and-int/2addr v1, v2

    or-int/2addr v0, v1

    .line 136
    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setColor(I)V

    return-void
.end method
