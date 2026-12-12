.class Lcom/android/launcher3/util/f$1;
.super Ljava/lang/Object;
.source "FlingAnimation.java"

# interfaces
.implements Landroid/animation/TimeInterpolator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/util/f;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ame:J

.field final synthetic amf:I

.field final synthetic amg:Lcom/android/launcher3/util/f;

.field private mCount:I

.field private mOffset:F


# direct methods
.method constructor <init>(Lcom/android/launcher3/util/f;JI)V
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/android/launcher3/util/f$1;->amg:Lcom/android/launcher3/util/f;

    iput-wide p2, p0, Lcom/android/launcher3/util/f$1;->ame:J

    iput p4, p0, Lcom/android/launcher3/util/f$1;->amf:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, -0x1

    .line 79
    iput p1, p0, Lcom/android/launcher3/util/f$1;->mCount:I

    const/4 p1, 0x0

    .line 80
    iput p1, p0, Lcom/android/launcher3/util/f$1;->mOffset:F

    return-void
.end method


# virtual methods
.method public getInterpolation(F)F
    .locals 5

    .line 84
    iget v0, p0, Lcom/android/launcher3/util/f$1;->mCount:I

    if-gez v0, :cond_0

    .line 85
    iget v0, p0, Lcom/android/launcher3/util/f$1;->mCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/launcher3/util/f$1;->mCount:I

    goto :goto_0

    .line 86
    :cond_0
    iget v0, p0, Lcom/android/launcher3/util/f$1;->mCount:I

    if-nez v0, :cond_1

    const/high16 v0, 0x3f000000    # 0.5f

    .line 87
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/android/launcher3/util/f$1;->ame:J

    sub-long/2addr v1, v3

    long-to-float v1, v1

    iget v2, p0, Lcom/android/launcher3/util/f$1;->amf:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, p0, Lcom/android/launcher3/util/f$1;->mOffset:F

    .line 89
    iget v0, p0, Lcom/android/launcher3/util/f$1;->mCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/launcher3/util/f$1;->mCount:I

    :cond_1
    :goto_0
    const/high16 v0, 0x3f800000    # 1.0f

    .line 91
    iget v1, p0, Lcom/android/launcher3/util/f$1;->mOffset:F

    add-float/2addr v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    return p1
.end method
