.class final Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret$2;
.super Landroid/util/Property;
.source "PageIndicatorLineCaret.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/Property<",
        "Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;",
        "Ljava/lang/Float;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/Class;Ljava/lang/String;)V
    .locals 0

    .line 81
    invoke-direct {p0, p1, p2}, Landroid/util/Property;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;Ljava/lang/Float;)V
    .locals 0

    .line 89
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    invoke-static {p1, p2}, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->a(Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;F)F

    .line 90
    invoke-virtual {p1}, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->invalidate()V

    return-void
.end method

.method public f(Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;)Ljava/lang/Float;
    .locals 0

    .line 84
    invoke-static {p1}, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->b(Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    return-object p1
.end method

.method public synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 81
    check-cast p1, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret$2;->f(Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;)Ljava/lang/Float;

    move-result-object p1

    return-object p1
.end method

.method public synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 81
    check-cast p1, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;

    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret$2;->a(Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;Ljava/lang/Float;)V

    return-void
.end method
