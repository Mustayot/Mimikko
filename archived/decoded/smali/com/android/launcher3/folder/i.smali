.class public Lcom/android/launcher3/folder/i;
.super Ljava/lang/Object;
.source "StackFolderIconLayoutRule.java"

# interfaces
.implements Lcom/android/launcher3/folder/FolderIcon$a;


# static fields
.field static final XP:I = 0x3

.field private static final abG:F = 0.35f

.field private static final abH:F = 0.18f


# instance fields
.field private Ya:F

.field private abI:I

.field private abJ:I

.field private abK:F


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public J(II)F
    .locals 1

    rsub-int/lit8 p1, p1, 0x3

    add-int/lit8 p1, p1, -0x1

    int-to-float p1, p1

    const/high16 p2, 0x3f800000    # 1.0f

    mul-float p1, p1, p2

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p1, v0

    sub-float p1, p2, p1

    const v0, 0x3eb33333    # 0.35f

    mul-float p1, p1, v0

    sub-float/2addr p2, p1

    return p2
.end method

.method public a(IILcom/android/launcher3/folder/g;)Lcom/android/launcher3/folder/g;
    .locals 5

    .line 53
    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/folder/i;->J(II)F

    move-result p2

    rsub-int/lit8 p1, p1, 0x3

    add-int/lit8 p1, p1, -0x1

    int-to-float p1, p1

    const/high16 v0, 0x3f800000    # 1.0f

    mul-float p1, p1, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p1, v1

    sub-float p1, v0, p1

    .line 58
    iget v2, p0, Lcom/android/launcher3/folder/i;->abK:F

    mul-float v2, v2, p1

    .line 59
    iget v3, p0, Lcom/android/launcher3/folder/i;->abI:I

    int-to-float v3, v3

    mul-float v3, v3, p2

    sub-float/2addr v0, p2

    .line 60
    iget v4, p0, Lcom/android/launcher3/folder/i;->abI:I

    int-to-float v4, v4

    mul-float v0, v0, v4

    .line 64
    iget v4, p0, Lcom/android/launcher3/folder/i;->abJ:I

    int-to-float v4, v4

    add-float/2addr v2, v3

    add-float/2addr v2, v0

    sub-float/2addr v4, v2

    .line 65
    iget v0, p0, Lcom/android/launcher3/folder/i;->abJ:I

    int-to-float v0, v0

    sub-float/2addr v0, v3

    div-float/2addr v0, v1

    .line 66
    iget v1, p0, Lcom/android/launcher3/folder/i;->Ya:F

    mul-float v1, v1, p2

    const/high16 p2, 0x42a00000    # 80.0f

    mul-float p1, p1, p2

    const/high16 p2, 0x437f0000    # 255.0f

    div-float/2addr p1, p2

    if-nez p3, :cond_0

    .line 70
    new-instance p3, Lcom/android/launcher3/folder/g;

    invoke-direct {p3, v0, v4, v1, p1}, Lcom/android/launcher3/folder/g;-><init>(FFFF)V

    goto :goto_0

    .line 72
    :cond_0
    invoke-virtual {p3, v0, v4, v1}, Lcom/android/launcher3/folder/g;->d(FFF)V

    .line 73
    iput p1, p3, Lcom/android/launcher3/folder/g;->abn:F

    :goto_0
    return-object p3
.end method

.method public a(IFIIZ)V
    .locals 0

    .line 37
    iput p1, p0, Lcom/android/launcher3/folder/i;->abJ:I

    .line 40
    iget p1, p0, Lcom/android/launcher3/folder/i;->abJ:I

    div-int/lit8 p1, p1, 0x2

    int-to-float p1, p1

    const p3, 0x3fe66666    # 1.8f

    mul-float p1, p1, p3

    float-to-int p1, p1

    const p3, 0x3f970a3e    # 1.1800001f

    mul-float p3, p3, p2

    float-to-int p3, p3

    int-to-float p1, p1

    const/high16 p4, 0x3f800000    # 1.0f

    mul-float p1, p1, p4

    int-to-float p3, p3

    div-float/2addr p1, p3

    .line 44
    iput p1, p0, Lcom/android/launcher3/folder/i;->Ya:F

    .line 46
    iget p1, p0, Lcom/android/launcher3/folder/i;->Ya:F

    mul-float p2, p2, p1

    float-to-int p1, p2

    iput p1, p0, Lcom/android/launcher3/folder/i;->abI:I

    .line 47
    iget p1, p0, Lcom/android/launcher3/folder/i;->abI:I

    int-to-float p1, p1

    const p2, 0x3e3851ec    # 0.18f

    mul-float p1, p1, p2

    iput p1, p0, Lcom/android/launcher3/folder/i;->abK:F

    return-void
.end method

.method public pR()F
    .locals 1

    .line 85
    iget v0, p0, Lcom/android/launcher3/folder/i;->abI:I

    int-to-float v0, v0

    return v0
.end method

.method public pS()I
    .locals 1

    const/4 v0, 0x3

    return v0
.end method

.method public pT()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public pU()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public pV()I
    .locals 2

    .line 108
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "hasEnterExitIndices not supported"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public pW()I
    .locals 2

    .line 113
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "hasEnterExitIndices not supported"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
