.class Lcom/android/launcher3/y$1;
.super Ljava/lang/Object;
.source "InvariantDeviceProfile.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/y;->a(FFLjava/util/ArrayList;)Ljava/util/ArrayList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/android/launcher3/y;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic za:F

.field final synthetic zb:F

.field final synthetic zc:Lcom/android/launcher3/y;


# direct methods
.method constructor <init>(Lcom/android/launcher3/y;FF)V
    .locals 0

    .line 372
    iput-object p1, p0, Lcom/android/launcher3/y$1;->zc:Lcom/android/launcher3/y;

    iput p2, p0, Lcom/android/launcher3/y$1;->za:F

    iput p3, p0, Lcom/android/launcher3/y$1;->zb:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/y;Lcom/android/launcher3/y;)I
    .locals 4

    .line 374
    iget-object v0, p0, Lcom/android/launcher3/y$1;->zc:Lcom/android/launcher3/y;

    iget v1, p0, Lcom/android/launcher3/y$1;->za:F

    iget v2, p0, Lcom/android/launcher3/y$1;->zb:F

    iget v3, p1, Lcom/android/launcher3/y;->yM:F

    iget p1, p1, Lcom/android/launcher3/y;->yN:F

    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/android/launcher3/y;->dist(FFFF)F

    move-result p1

    iget-object v0, p0, Lcom/android/launcher3/y$1;->zc:Lcom/android/launcher3/y;

    iget v1, p0, Lcom/android/launcher3/y$1;->za:F

    iget v2, p0, Lcom/android/launcher3/y$1;->zb:F

    iget v3, p2, Lcom/android/launcher3/y;->yM:F

    iget p2, p2, Lcom/android/launcher3/y;->yN:F

    .line 375
    invoke-virtual {v0, v1, v2, v3, p2}, Lcom/android/launcher3/y;->dist(FFFF)F

    move-result p2

    .line 374
    invoke-static {p1, p2}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    return p1
.end method

.method public synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 372
    check-cast p1, Lcom/android/launcher3/y;

    check-cast p2, Lcom/android/launcher3/y;

    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/y$1;->a(Lcom/android/launcher3/y;Lcom/android/launcher3/y;)I

    move-result p1

    return p1
.end method
