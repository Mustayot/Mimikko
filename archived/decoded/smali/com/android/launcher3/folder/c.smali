.class public Lcom/android/launcher3/folder/c;
.super Ljava/lang/Object;
.source "FolderIconPreviewVerifier.java"


# instance fields
.field private final ZL:I

.field private final ZM:I

.field private final ZN:I

.field private final ZO:[I

.field private ZP:I

.field private ZQ:Z


# direct methods
.method public constructor <init>(Lcom/android/launcher3/y;)V
    .locals 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    .line 31
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/android/launcher3/folder/c;->ZO:[I

    const/4 v0, 0x0

    .line 34
    iput-boolean v0, p0, Lcom/android/launcher3/folder/c;->ZQ:Z

    .line 37
    iget v0, p1, Lcom/android/launcher3/y;->numFolderColumns:I

    iput v0, p0, Lcom/android/launcher3/folder/c;->ZL:I

    .line 38
    iget p1, p1, Lcom/android/launcher3/y;->numFolderRows:I

    iput p1, p0, Lcom/android/launcher3/folder/c;->ZM:I

    .line 39
    iget p1, p0, Lcom/android/launcher3/folder/c;->ZL:I

    iget v0, p0, Lcom/android/launcher3/folder/c;->ZM:I

    mul-int p1, p1, v0

    iput p1, p0, Lcom/android/launcher3/folder/c;->ZN:I

    return-void
.end method


# virtual methods
.method public K(II)Z
    .locals 0

    const/16 p1, 0x9

    if-ge p2, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public b(Lcom/android/launcher3/q;)V
    .locals 7

    .line 43
    iget-object p1, p1, Lcom/android/launcher3/q;->wW:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    .line 44
    iget v3, p0, Lcom/android/launcher3/folder/c;->ZL:I

    iget v4, p0, Lcom/android/launcher3/folder/c;->ZM:I

    iget v5, p0, Lcom/android/launcher3/folder/c;->ZN:I

    iget-object v6, p0, Lcom/android/launcher3/folder/c;->ZO:[I

    const/4 v1, 0x0

    const/4 v2, 0x0

    move v0, p1

    invoke-static/range {v0 .. v6}, Lcom/android/launcher3/folder/FolderPagedView;->a(IIIIII[I)V

    .line 46
    iget-object v0, p0, Lcom/android/launcher3/folder/c;->ZO:[I

    aget v0, v0, v1

    iput v0, p0, Lcom/android/launcher3/folder/c;->ZP:I

    const/16 v0, 0x9

    if-le p1, v0, :cond_0

    const/4 v1, 0x1

    .line 48
    :cond_0
    iput-boolean v1, p0, Lcom/android/launcher3/folder/c;->ZQ:Z

    return-void
.end method

.method public bi(I)Z
    .locals 1

    const/4 v0, 0x0

    .line 57
    invoke-virtual {p0, v0, p1}, Lcom/android/launcher3/folder/c;->K(II)Z

    move-result p1

    return p1
.end method
