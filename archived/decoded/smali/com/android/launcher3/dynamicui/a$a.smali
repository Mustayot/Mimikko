.class Lcom/android/launcher3/dynamicui/a$a;
.super Ljava/lang/Object;
.source "ColorExtractionAlgorithm.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/dynamicui/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field private Xk:Ldef/bai;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bai<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private Xl:Ldef/bai;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bai<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private Xm:Ldef/bai;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bai<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ldef/bai;Ldef/bai;Ldef/bai;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bai<",
            "Ljava/lang/Float;",
            ">;",
            "Ldef/bai<",
            "Ljava/lang/Float;",
            ">;",
            "Ldef/bai<",
            "Ljava/lang/Float;",
            ">;)V"
        }
    .end annotation

    .line 758
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 759
    iput-object p1, p0, Lcom/android/launcher3/dynamicui/a$a;->Xk:Ldef/bai;

    .line 760
    iput-object p2, p0, Lcom/android/launcher3/dynamicui/a$a;->Xl:Ldef/bai;

    .line 761
    iput-object p3, p0, Lcom/android/launcher3/dynamicui/a$a;->Xm:Ldef/bai;

    return-void
.end method


# virtual methods
.method c(FFF)Z
    .locals 1

    .line 765
    iget-object v0, p0, Lcom/android/launcher3/dynamicui/a$a;->Xk:Ldef/bai;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/bai;->contains(Ljava/lang/Comparable;)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 767
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/dynamicui/a$a;->Xl:Ldef/bai;

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-virtual {p1, p2}, Ldef/bai;->contains(Ljava/lang/Comparable;)Z

    move-result p1

    if-nez p1, :cond_1

    return v0

    .line 769
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/dynamicui/a$a;->Xm:Ldef/bai;

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-virtual {p1, p2}, Ldef/bai;->contains(Ljava/lang/Comparable;)Z

    move-result p1

    if-nez p1, :cond_2

    return v0

    :cond_2
    const/4 p1, 0x1

    return p1
.end method

.method pI()[F
    .locals 5

    const/4 v0, 0x3

    .line 776
    new-array v0, v0, [F

    iget-object v1, p0, Lcom/android/launcher3/dynamicui/a$a;->Xk:Ldef/bai;

    .line 777
    invoke-virtual {v1}, Ldef/bai;->getLower()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    iget-object v2, p0, Lcom/android/launcher3/dynamicui/a$a;->Xk:Ldef/bai;

    invoke-virtual {v2}, Ldef/bai;->getUpper()Ljava/lang/Comparable;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    iget-object v3, p0, Lcom/android/launcher3/dynamicui/a$a;->Xk:Ldef/bai;

    invoke-virtual {v3}, Ldef/bai;->getLower()Ljava/lang/Comparable;

    move-result-object v3

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    sub-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    const/4 v2, 0x0

    aput v1, v0, v2

    iget-object v1, p0, Lcom/android/launcher3/dynamicui/a$a;->Xl:Ldef/bai;

    .line 778
    invoke-virtual {v1}, Ldef/bai;->getLower()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    iget-object v2, p0, Lcom/android/launcher3/dynamicui/a$a;->Xl:Ldef/bai;

    invoke-virtual {v2}, Ldef/bai;->getUpper()Ljava/lang/Comparable;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    iget-object v4, p0, Lcom/android/launcher3/dynamicui/a$a;->Xl:Ldef/bai;

    invoke-virtual {v4}, Ldef/bai;->getLower()Ljava/lang/Comparable;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    sub-float/2addr v2, v4

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    const/4 v2, 0x1

    aput v1, v0, v2

    iget-object v1, p0, Lcom/android/launcher3/dynamicui/a$a;->Xm:Ldef/bai;

    .line 779
    invoke-virtual {v1}, Ldef/bai;->getLower()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    iget-object v2, p0, Lcom/android/launcher3/dynamicui/a$a;->Xm:Ldef/bai;

    invoke-virtual {v2}, Ldef/bai;->getUpper()Ljava/lang/Comparable;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    iget-object v4, p0, Lcom/android/launcher3/dynamicui/a$a;->Xm:Ldef/bai;

    invoke-virtual {v4}, Ldef/bai;->getLower()Ljava/lang/Comparable;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    sub-float/2addr v2, v4

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    const/4 v2, 0x2

    aput v1, v0, v2

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    const-string v0, "H: %s, S: %s, L %s"

    const/4 v1, 0x3

    .line 785
    new-array v1, v1, [Ljava/lang/Object;

    iget-object v2, p0, Lcom/android/launcher3/dynamicui/a$a;->Xk:Ldef/bai;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/android/launcher3/dynamicui/a$a;->Xl:Ldef/bai;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/android/launcher3/dynamicui/a$a;->Xm:Ldef/bai;

    const/4 v3, 0x2

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
