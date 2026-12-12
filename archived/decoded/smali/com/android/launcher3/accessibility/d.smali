.class public Lcom/android/launcher3/accessibility/d;
.super Lcom/android/launcher3/accessibility/b;
.source "FolderAccessibilityHelper.java"


# instance fields
.field private final Ng:Lcom/android/launcher3/folder/FolderPagedView;

.field private final mStartPosition:I


# direct methods
.method public constructor <init>(Lcom/android/launcher3/CellLayout;)V
    .locals 2

    .line 36
    invoke-direct {p0, p1}, Lcom/android/launcher3/accessibility/b;-><init>(Lcom/android/launcher3/CellLayout;)V

    .line 37
    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/folder/FolderPagedView;

    iput-object v0, p0, Lcom/android/launcher3/accessibility/d;->Ng:Lcom/android/launcher3/folder/FolderPagedView;

    .line 39
    iget-object v0, p0, Lcom/android/launcher3/accessibility/d;->Ng:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/folder/FolderPagedView;->indexOfChild(Landroid/view/View;)I

    move-result v0

    .line 40
    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->getCountX()I

    move-result v1

    mul-int v0, v0, v1

    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->getCountY()I

    move-result p1

    mul-int v0, v0, p1

    iput v0, p0, Lcom/android/launcher3/accessibility/d;->mStartPosition:I

    return-void
.end method


# virtual methods
.method protected aC(I)I
    .locals 2

    .line 44
    iget-object v0, p0, Lcom/android/launcher3/accessibility/d;->Ng:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/FolderPagedView;->getAllocatedContentSize()I

    move-result v0

    iget v1, p0, Lcom/android/launcher3/accessibility/d;->mStartPosition:I

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1
.end method

.method protected aD(I)Ljava/lang/String;
    .locals 5

    .line 49
    iget-object v0, p0, Lcom/android/launcher3/accessibility/d;->mContext:Landroid/content/Context;

    sget v1, Lcom/android/launcher3/ba$q;->move_to_position:I

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    iget v4, p0, Lcom/android/launcher3/accessibility/d;->mStartPosition:I

    add-int/2addr p1, v4

    add-int/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v3, v2

    invoke-virtual {v0, v1, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected aE(I)Ljava/lang/String;
    .locals 1

    .line 54
    iget-object p1, p0, Lcom/android/launcher3/accessibility/d;->mContext:Landroid/content/Context;

    sget v0, Lcom/android/launcher3/ba$q;->item_moved:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
