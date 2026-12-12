.class public Lcom/android/launcher3/util/ai;
.super Ljava/lang/Object;
.source "WallpaperOffsetInterpolator.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# static fields
.field private static final ANIMATION_DURATION:I = 0xfa

.field private static final TAG:Ljava/lang/String; = "WPOffsetInterpolator"

.field private static final anO:I = 0x4


# instance fields
.field private final Io:Landroid/app/WallpaperManager;

.field private UR:Landroid/os/IBinder;

.field private anP:Z

.field private anQ:F

.field private anR:F

.field private anS:F

.field private anT:Z

.field private anU:Z

.field private anV:J

.field private anW:F

.field anX:I

.field anY:I

.field private mAnimating:Z

.field private final mChoreographer:Landroid/view/Choreographer;

.field private final mInterpolator:Landroid/view/animation/Interpolator;

.field private final mIsRtl:Z

.field private final zQ:Lcom/android/launcher3/Workspace;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/Workspace;)V
    .locals 2

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 31
    iput v0, p0, Lcom/android/launcher3/util/ai;->anQ:F

    .line 33
    iput v0, p0, Lcom/android/launcher3/util/ai;->anR:F

    const/high16 v0, 0x3f000000    # 0.5f

    .line 34
    iput v0, p0, Lcom/android/launcher3/util/ai;->anS:F

    .line 45
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/util/ai;->mChoreographer:Landroid/view/Choreographer;

    .line 46
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    iput-object v0, p0, Lcom/android/launcher3/util/ai;->mInterpolator:Landroid/view/animation/Interpolator;

    .line 48
    iput-object p1, p0, Lcom/android/launcher3/util/ai;->zQ:Lcom/android/launcher3/Workspace;

    .line 49
    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/app/WallpaperManager;->getInstance(Landroid/content/Context;)Landroid/app/WallpaperManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/util/ai;->Io:Landroid/app/WallpaperManager;

    .line 50
    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-static {p1}, Lcom/android/launcher3/bf;->b(Landroid/content/res/Resources;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/launcher3/util/ai;->mIsRtl:Z

    return-void
.end method

.method private aQ(Z)V
    .locals 3

    .line 59
    iget-boolean v0, p0, Lcom/android/launcher3/util/ai;->anT:Z

    if-nez v0, :cond_0

    if-eqz p1, :cond_1

    :cond_0
    const/4 p1, 0x0

    .line 60
    iput-boolean p1, p0, Lcom/android/launcher3/util/ai;->anT:Z

    .line 61
    invoke-virtual {p0}, Lcom/android/launcher3/util/ai;->computeScrollOffset()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/android/launcher3/util/ai;->UR:Landroid/os/IBinder;

    if-eqz p1, :cond_1

    .line 63
    :try_start_0
    iget-object p1, p0, Lcom/android/launcher3/util/ai;->Io:Landroid/app/WallpaperManager;

    iget-object v0, p0, Lcom/android/launcher3/util/ai;->UR:Landroid/os/IBinder;

    invoke-virtual {p0}, Lcom/android/launcher3/util/ai;->tn()F

    move-result v1

    const/high16 v2, 0x3f000000    # 0.5f

    invoke-virtual {p1, v0, v1, v2}, Landroid/app/WallpaperManager;->setWallpaperOffsets(Landroid/os/IBinder;FF)V

    .line 64
    invoke-direct {p0}, Lcom/android/launcher3/util/ai;->tr()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "WPOffsetInterpolator"

    .line 66
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Error updating wallpaper offset: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method

.method private tj()F
    .locals 1

    .line 162
    iget-object v0, p0, Lcom/android/launcher3/util/ai;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getScrollX()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/launcher3/util/ai;->bJ(I)F

    move-result v0

    return v0
.end method

.method private tk()I
    .locals 2

    .line 166
    iget-object v0, p0, Lcom/android/launcher3/util/ai;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v0

    iget-object v1, p0, Lcom/android/launcher3/util/ai;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v1}, Lcom/android/launcher3/Workspace;->nj()I

    move-result v1

    sub-int/2addr v0, v1

    const/4 v1, 0x4

    if-lt v0, v1, :cond_0

    .line 167
    iget-object v0, p0, Lcom/android/launcher3/util/ai;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->mR()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private tl()I
    .locals 2

    .line 175
    iget-object v0, p0, Lcom/android/launcher3/util/ai;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v0

    invoke-direct {p0}, Lcom/android/launcher3/util/ai;->tk()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/android/launcher3/util/ai;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v1}, Lcom/android/launcher3/Workspace;->nj()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method private tq()V
    .locals 2

    const/4 v0, 0x1

    .line 193
    iput-boolean v0, p0, Lcom/android/launcher3/util/ai;->mAnimating:Z

    .line 194
    iget v0, p0, Lcom/android/launcher3/util/ai;->anS:F

    iput v0, p0, Lcom/android/launcher3/util/ai;->anW:F

    .line 195
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/launcher3/util/ai;->anV:J

    return-void
.end method

.method private tr()V
    .locals 3

    .line 200
    iget v0, p0, Lcom/android/launcher3/util/ai;->anY:I

    add-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    div-float v0, v1, v0

    .line 201
    iget v2, p0, Lcom/android/launcher3/util/ai;->anQ:F

    cmpl-float v2, v0, v2

    if-eqz v2, :cond_0

    .line 202
    iget-object v2, p0, Lcom/android/launcher3/util/ai;->Io:Landroid/app/WallpaperManager;

    invoke-virtual {v2, v0, v1}, Landroid/app/WallpaperManager;->setWallpaperOffsetSteps(FF)V

    .line 203
    iput v0, p0, Lcom/android/launcher3/util/ai;->anQ:F

    :cond_0
    return-void
.end method

.method private ts()V
    .locals 1

    .line 221
    iget-boolean v0, p0, Lcom/android/launcher3/util/ai;->anT:Z

    if-nez v0, :cond_0

    .line 222
    iget-object v0, p0, Lcom/android/launcher3/util/ai;->mChoreographer:Landroid/view/Choreographer;

    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    const/4 v0, 0x1

    .line 223
    iput-boolean v0, p0, Lcom/android/launcher3/util/ai;->anT:Z

    :cond_0
    return-void
.end method


# virtual methods
.method public a(Landroid/os/IBinder;)V
    .locals 0

    .line 239
    iput-object p1, p0, Lcom/android/launcher3/util/ai;->UR:Landroid/os/IBinder;

    return-void
.end method

.method public aR(Z)V
    .locals 0

    .line 76
    iput-boolean p1, p0, Lcom/android/launcher3/util/ai;->anU:Z

    return-void
.end method

.method public aa(F)V
    .locals 1

    .line 208
    invoke-direct {p0}, Lcom/android/launcher3/util/ai;->ts()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 209
    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/android/launcher3/util/ai;->anR:F

    .line 210
    invoke-direct {p0}, Lcom/android/launcher3/util/ai;->tl()I

    move-result p1

    iget v0, p0, Lcom/android/launcher3/util/ai;->anX:I

    if-eq p1, v0, :cond_1

    .line 211
    iget p1, p0, Lcom/android/launcher3/util/ai;->anX:I

    if-lez p1, :cond_0

    iget p1, p0, Lcom/android/launcher3/util/ai;->anS:F

    iget v0, p0, Lcom/android/launcher3/util/ai;->anR:F

    invoke-static {p1, v0}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    if-eqz p1, :cond_0

    .line 214
    invoke-direct {p0}, Lcom/android/launcher3/util/ai;->tq()V

    .line 216
    :cond_0
    invoke-direct {p0}, Lcom/android/launcher3/util/ai;->tl()I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/util/ai;->anX:I

    :cond_1
    return-void
.end method

.method public bJ(I)F
    .locals 7

    .line 111
    invoke-direct {p0}, Lcom/android/launcher3/util/ai;->tl()I

    move-result v0

    .line 112
    iget-boolean v1, p0, Lcom/android/launcher3/util/ai;->anU:Z

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    if-nez v1, :cond_5

    const/4 v1, 0x1

    if-gt v0, v1, :cond_0

    goto :goto_2

    .line 118
    :cond_0
    iget-boolean v4, p0, Lcom/android/launcher3/util/ai;->anP:Z

    if-eqz v4, :cond_1

    .line 119
    iput v0, p0, Lcom/android/launcher3/util/ai;->anY:I

    goto :goto_0

    :cond_1
    const/4 v4, 0x4

    .line 121
    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, p0, Lcom/android/launcher3/util/ai;->anY:I

    .line 127
    :goto_0
    iget-boolean v4, p0, Lcom/android/launcher3/util/ai;->mIsRtl:Z

    if-eqz v4, :cond_2

    .line 128
    iget-object v4, p0, Lcom/android/launcher3/util/ai;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v4}, Lcom/android/launcher3/Workspace;->nj()I

    move-result v4

    add-int v5, v4, v0

    sub-int/2addr v5, v1

    goto :goto_1

    .line 131
    :cond_2
    iget-object v4, p0, Lcom/android/launcher3/util/ai;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v4}, Lcom/android/launcher3/Workspace;->nj()I

    move-result v5

    add-int v4, v5, v0

    sub-int/2addr v4, v1

    .line 136
    :goto_1
    iget-object v6, p0, Lcom/android/launcher3/util/ai;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v6, v5}, Lcom/android/launcher3/Workspace;->am(I)I

    move-result v5

    .line 137
    iget-object v6, p0, Lcom/android/launcher3/util/ai;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v6, v4}, Lcom/android/launcher3/Workspace;->am(I)I

    move-result v4

    sub-int/2addr v4, v5

    if-nez v4, :cond_3

    return v3

    :cond_3
    sub-int/2addr p1, v5

    .line 145
    iget-object v5, p0, Lcom/android/launcher3/util/ai;->zQ:Lcom/android/launcher3/Workspace;

    const/4 v6, 0x0

    .line 146
    invoke-virtual {v5, v6}, Lcom/android/launcher3/Workspace;->an(I)I

    move-result v5

    sub-int/2addr p1, v5

    int-to-float p1, p1

    int-to-float v4, v4

    div-float/2addr p1, v4

    .line 147
    invoke-static {p1, v3, v2}, Lcom/android/launcher3/bf;->b(FFF)F

    move-result p1

    .line 152
    iget-boolean v2, p0, Lcom/android/launcher3/util/ai;->mIsRtl:Z

    if-eqz v2, :cond_4

    .line 154
    iget v2, p0, Lcom/android/launcher3/util/ai;->anY:I

    sub-int/2addr v2, v1

    add-int/lit8 v3, v0, -0x1

    sub-int/2addr v2, v3

    int-to-float v2, v2

    iget v3, p0, Lcom/android/launcher3/util/ai;->anY:I

    sub-int/2addr v3, v1

    int-to-float v3, v3

    div-float v3, v2, v3

    :cond_4
    sub-int/2addr v0, v1

    int-to-float v0, v0

    .line 157
    iget v2, p0, Lcom/android/launcher3/util/ai;->anY:I

    sub-int/2addr v2, v1

    int-to-float v1, v2

    div-float/2addr v0, v1

    mul-float p1, p1, v0

    add-float/2addr v3, p1

    return v3

    .line 113
    :cond_5
    :goto_2
    iget-boolean p1, p0, Lcom/android/launcher3/util/ai;->mIsRtl:Z

    if-eqz p1, :cond_6

    goto :goto_3

    :cond_6
    const/4 v2, 0x0

    :goto_3
    return v2
.end method

.method public computeScrollOffset()Z
    .locals 9

    .line 84
    iget v0, p0, Lcom/android/launcher3/util/ai;->anS:F

    .line 85
    iget-boolean v1, p0, Lcom/android/launcher3/util/ai;->mAnimating:Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    .line 86
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/android/launcher3/util/ai;->anV:J

    sub-long/2addr v4, v6

    long-to-float v1, v4

    const/high16 v6, 0x437a0000    # 250.0f

    div-float/2addr v1, v6

    .line 88
    iget-object v6, p0, Lcom/android/launcher3/util/ai;->mInterpolator:Landroid/view/animation/Interpolator;

    invoke-interface {v6, v1}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v1

    .line 89
    iget v6, p0, Lcom/android/launcher3/util/ai;->anW:F

    iget v7, p0, Lcom/android/launcher3/util/ai;->anR:F

    iget v8, p0, Lcom/android/launcher3/util/ai;->anW:F

    sub-float/2addr v7, v8

    mul-float v7, v7, v1

    add-float/2addr v6, v7

    iput v6, p0, Lcom/android/launcher3/util/ai;->anS:F

    const-wide/16 v6, 0xfa

    cmp-long v1, v4, v6

    if-gez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 91
    :goto_0
    iput-boolean v1, p0, Lcom/android/launcher3/util/ai;->mAnimating:Z

    goto :goto_1

    .line 93
    :cond_1
    iget v1, p0, Lcom/android/launcher3/util/ai;->anR:F

    iput v1, p0, Lcom/android/launcher3/util/ai;->anS:F

    .line 96
    :goto_1
    iget v1, p0, Lcom/android/launcher3/util/ai;->anS:F

    iget v4, p0, Lcom/android/launcher3/util/ai;->anR:F

    sub-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v4, 0x33d6bf95    # 1.0E-7f

    cmpl-float v1, v1, v4

    if-lez v1, :cond_2

    .line 97
    invoke-direct {p0}, Lcom/android/launcher3/util/ai;->ts()V

    .line 99
    :cond_2
    iget v1, p0, Lcom/android/launcher3/util/ai;->anS:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v4

    if-lez v0, :cond_3

    return v3

    :cond_3
    return v2
.end method

.method public doFrame(J)V
    .locals 0

    const/4 p1, 0x0

    .line 55
    invoke-direct {p0, p1}, Lcom/android/launcher3/util/ai;->aQ(Z)V

    return-void
.end method

.method public onResume()V
    .locals 1

    .line 232
    iget-object v0, p0, Lcom/android/launcher3/util/ai;->Io:Landroid/app/WallpaperManager;

    invoke-virtual {v0}, Landroid/app/WallpaperManager;->getWallpaperInfo()Landroid/app/WallpaperInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/android/launcher3/util/ai;->anP:Z

    const/4 v0, 0x0

    .line 235
    iput v0, p0, Lcom/android/launcher3/util/ai;->anQ:F

    return-void
.end method

.method public ti()Z
    .locals 1

    .line 80
    iget-boolean v0, p0, Lcom/android/launcher3/util/ai;->anU:Z

    return v0
.end method

.method public tm()V
    .locals 1

    .line 179
    invoke-direct {p0}, Lcom/android/launcher3/util/ai;->tj()F

    move-result v0

    .line 180
    invoke-virtual {p0, v0}, Lcom/android/launcher3/util/ai;->aa(F)V

    const/4 v0, 0x1

    .line 181
    invoke-direct {p0, v0}, Lcom/android/launcher3/util/ai;->aQ(Z)V

    return-void
.end method

.method public tn()F
    .locals 1

    .line 185
    iget v0, p0, Lcom/android/launcher3/util/ai;->anS:F

    return v0
.end method

.method public tp()F
    .locals 1

    .line 189
    iget v0, p0, Lcom/android/launcher3/util/ai;->anR:F

    return v0
.end method

.method public tt()V
    .locals 1

    .line 228
    iget v0, p0, Lcom/android/launcher3/util/ai;->anR:F

    iput v0, p0, Lcom/android/launcher3/util/ai;->anS:F

    return-void
.end method
