.class public Lcom/android/launcher3/folder/e;
.super Ljava/lang/Object;
.source "GridFolderIconLayoutRule.java"

# interfaces
.implements Lcom/android/launcher3/folder/FolderIcon$a;


# static fields
.field static final XP:I = 0x9

.field static final aao:I = 0x3

.field static final aap:I = 0x3


# instance fields
.field private XY:F

.field private XZ:F

.field private aaq:I

.field private aar:I

.field private aas:F

.field private mIconScale:F

.field private mIsRtl:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public J(II)F
    .locals 0

    .line 53
    iget p1, p0, Lcom/android/launcher3/folder/e;->mIconScale:F

    return p1
.end method

.method public a(IILcom/android/launcher3/folder/g;)Lcom/android/launcher3/folder/g;
    .locals 5

    .line 36
    iget v0, p0, Lcom/android/launcher3/folder/e;->aaq:I

    int-to-float v0, v0

    rem-int/lit8 v1, p1, 0x3

    int-to-float v1, v1

    iget v2, p0, Lcom/android/launcher3/folder/e;->aas:F

    iget v3, p0, Lcom/android/launcher3/folder/e;->aar:I

    int-to-float v3, v3

    add-float/2addr v2, v3

    mul-float v1, v1, v2

    add-float/2addr v0, v1

    .line 37
    iget v1, p0, Lcom/android/launcher3/folder/e;->aaq:I

    int-to-float v1, v1

    div-int/lit8 v2, p1, 0x3

    int-to-float v2, v2

    iget v3, p0, Lcom/android/launcher3/folder/e;->aas:F

    iget v4, p0, Lcom/android/launcher3/folder/e;->aar:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    mul-float v2, v2, v3

    add-float/2addr v1, v2

    .line 39
    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/folder/e;->J(II)F

    move-result p1

    if-nez p3, :cond_0

    .line 42
    new-instance p3, Lcom/android/launcher3/folder/g;

    const/4 p2, 0x0

    invoke-direct {p3, v0, v1, p1, p2}, Lcom/android/launcher3/folder/g;-><init>(FFFF)V

    goto :goto_0

    .line 44
    :cond_0
    invoke-virtual {p3, v0, v1, p1}, Lcom/android/launcher3/folder/g;->d(FFF)V

    :goto_0
    return-object p3
.end method

.method public a(IFIIZ)V
    .locals 1

    mul-int/lit8 v0, p3, 0x2

    sub-int/2addr p1, v0

    int-to-float p1, p1

    .line 24
    iput p1, p0, Lcom/android/launcher3/folder/e;->XY:F

    .line 25
    iput p2, p0, Lcom/android/launcher3/folder/e;->XZ:F

    .line 26
    iput-boolean p5, p0, Lcom/android/launcher3/folder/e;->mIsRtl:Z

    .line 27
    iput p3, p0, Lcom/android/launcher3/folder/e;->aaq:I

    .line 28
    iput p4, p0, Lcom/android/launcher3/folder/e;->aar:I

    .line 29
    iget p1, p0, Lcom/android/launcher3/folder/e;->XY:F

    mul-int/lit8 p4, p4, 0x2

    int-to-float p3, p4

    sub-float/2addr p1, p3

    const/high16 p3, 0x3f800000    # 1.0f

    mul-float p1, p1, p3

    const/high16 p3, 0x40400000    # 3.0f

    div-float/2addr p1, p3

    iput p1, p0, Lcom/android/launcher3/folder/e;->aas:F

    .line 31
    iget p1, p0, Lcom/android/launcher3/folder/e;->aas:F

    div-float/2addr p1, p2

    iput p1, p0, Lcom/android/launcher3/folder/e;->mIconScale:F

    return-void
.end method

.method public pR()F
    .locals 1

    .line 58
    iget v0, p0, Lcom/android/launcher3/folder/e;->XZ:F

    return v0
.end method

.method public pS()I
    .locals 1

    const/16 v0, 0x9

    return v0
.end method

.method public pT()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public pU()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public pV()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public pW()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
