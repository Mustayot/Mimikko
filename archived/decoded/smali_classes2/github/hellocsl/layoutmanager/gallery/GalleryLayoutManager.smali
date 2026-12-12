.class public Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;
.super Landroid/support/v7/widget/RecyclerView$LayoutManager;
.source "GalleryLayoutManager.java"

# interfaces
.implements Landroid/support/v7/widget/RecyclerView$SmoothScroller$ScrollVectorProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$a;,
        Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;,
        Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$d;,
        Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$c;,
        Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$LayoutParams;,
        Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;
    }
.end annotation


# static fields
.field public static final HORIZONTAL:I = 0x0

.field static final LAYOUT_END:I = 0x1

.field static final LAYOUT_START:I = -0x1

.field private static final TAG:Ljava/lang/String; = "GalleryLayoutManager"

.field public static final VERTICAL:I = 0x1


# instance fields
.field private dCC:I

.field private dCD:I

.field private dCE:I

.field dCF:I

.field dCG:Landroid/view/View;

.field private dCH:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

.field private dCI:Landroid/support/v7/widget/LinearSnapHelper;

.field private dCJ:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;

.field private dCK:Z

.field private dCL:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$c;

.field private dCM:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$d;

.field private mHorizontalHelper:Landroid/support/v7/widget/OrientationHelper;

.field private mOrientation:I

.field mRecyclerView:Landroid/support/v7/widget/RecyclerView;

.field private mVerticalHelper:Landroid/support/v7/widget/OrientationHelper;


# direct methods
.method public constructor <init>(I)V
    .locals 3

    .line 59
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$LayoutManager;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCC:I

    .line 34
    iput v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCD:I

    .line 35
    iput v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCE:I

    const/4 v1, -0x1

    .line 37
    iput v1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCF:I

    .line 45
    new-instance v1, Landroid/support/v7/widget/LinearSnapHelper;

    invoke-direct {v1}, Landroid/support/v7/widget/LinearSnapHelper;-><init>()V

    iput-object v1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCI:Landroid/support/v7/widget/LinearSnapHelper;

    .line 47
    new-instance v1, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;-><init>(Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$1;)V

    iput-object v1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCJ:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;

    .line 49
    iput-boolean v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCK:Z

    .line 54
    iput v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->mOrientation:I

    .line 60
    iput p1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->mOrientation:I

    return-void
.end method

.method static synthetic a(Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;)Landroid/support/v7/widget/LinearSnapHelper;
    .locals 0

    .line 23
    iget-object p0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCI:Landroid/support/v7/widget/LinearSnapHelper;

    return-object p0
.end method

.method private a(Landroid/support/v7/widget/RecyclerView$Recycler;III)V
    .locals 8

    .line 270
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 271
    invoke-direct {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFA()I

    move-result v1

    :goto_0
    if-ltz p2, :cond_1

    if-le p3, p4, :cond_1

    .line 273
    invoke-virtual {p1, p2}, Landroid/support/v7/widget/RecyclerView$Recycler;->getViewForPosition(I)Landroid/view/View;

    move-result-object v3

    const/4 v2, 0x0

    .line 274
    invoke-virtual {p0, v3, v2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->addView(Landroid/view/View;I)V

    .line 275
    invoke-virtual {p0, v3, v2, v2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->measureChildWithMargins(Landroid/view/View;II)V

    .line 276
    invoke-virtual {p0, v3}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedMeasuredWidth(Landroid/view/View;)I

    move-result v2

    .line 277
    invoke-virtual {p0, v3}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedMeasuredHeight(Landroid/view/View;)I

    move-result v4

    .line 278
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getPaddingTop()I

    move-result v5

    int-to-float v5, v5

    sub-int v6, v1, v4

    int-to-float v6, v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    add-float/2addr v5, v6

    float-to-int v5, v5

    sub-int v2, p3, v2

    add-int/2addr v4, v5

    .line 279
    invoke-virtual {v0, v2, v5, p3, v4}, Landroid/graphics/Rect;->set(IIII)V

    .line 280
    iget v4, v0, Landroid/graphics/Rect;->left:I

    iget v5, v0, Landroid/graphics/Rect;->top:I

    iget v6, v0, Landroid/graphics/Rect;->right:I

    iget v7, v0, Landroid/graphics/Rect;->bottom:I

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->layoutDecorated(Landroid/view/View;IIII)V

    .line 281
    iget p3, v0, Landroid/graphics/Rect;->left:I

    .line 282
    iput p2, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCC:I

    .line 283
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    move-result-object v2

    iget-object v2, v2, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCP:Landroid/util/SparseArray;

    invoke-virtual {v2, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    .line 284
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    move-result-object v2

    iget-object v2, v2, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCP:Landroid/util/SparseArray;

    invoke-virtual {v2, p2, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_1

    .line 286
    :cond_0
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    move-result-object v2

    iget-object v2, v2, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCP:Landroid/util/SparseArray;

    invoke-virtual {v2, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Rect;

    invoke-virtual {v2, v0}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    :goto_1
    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private a(Landroid/support/v7/widget/RecyclerView$Recycler;Landroid/support/v7/widget/RecyclerView$State;)V
    .locals 11

    .line 182
    invoke-virtual {p0, p1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->detachAndScrapAttachedViews(Landroid/support/v7/widget/RecyclerView$Recycler;)V

    .line 183
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFC()Landroid/support/v7/widget/OrientationHelper;

    move-result-object p2

    invoke-virtual {p2}, Landroid/support/v7/widget/OrientationHelper;->getStartAfterPadding()I

    move-result p2

    .line 184
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFC()Landroid/support/v7/widget/OrientationHelper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v7/widget/OrientationHelper;->getEndAfterPadding()I

    move-result v0

    .line 185
    iget v1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCE:I

    .line 187
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 188
    invoke-direct {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFA()I

    move-result v3

    .line 191
    iget v4, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCE:I

    invoke-virtual {p1, v4}, Landroid/support/v7/widget/RecyclerView$Recycler;->getViewForPosition(I)Landroid/view/View;

    move-result-object v4

    const/4 v5, 0x0

    .line 192
    invoke-virtual {p0, v4, v5}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->addView(Landroid/view/View;I)V

    .line 193
    invoke-virtual {p0, v4, v5, v5}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->measureChildWithMargins(Landroid/view/View;II)V

    .line 194
    invoke-virtual {p0, v4}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedMeasuredWidth(Landroid/view/View;)I

    move-result v5

    .line 195
    invoke-virtual {p0, v4}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedMeasuredHeight(Landroid/view/View;)I

    move-result v6

    .line 196
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getPaddingTop()I

    move-result v7

    int-to-float v7, v7

    sub-int/2addr v3, v6

    int-to-float v3, v3

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v3, v8

    add-float/2addr v7, v3

    float-to-int v3, v7

    .line 197
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getPaddingLeft()I

    move-result v7

    int-to-float v7, v7

    invoke-direct {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFz()I

    move-result v9

    sub-int/2addr v9, v5

    int-to-float v9, v9

    div-float/2addr v9, v8

    add-float/2addr v7, v9

    float-to-int v7, v7

    add-int/2addr v5, v7

    add-int/2addr v6, v3

    .line 198
    invoke-virtual {v2, v7, v3, v5, v6}, Landroid/graphics/Rect;->set(IIII)V

    .line 199
    iget v7, v2, Landroid/graphics/Rect;->left:I

    iget v8, v2, Landroid/graphics/Rect;->top:I

    iget v9, v2, Landroid/graphics/Rect;->right:I

    iget v10, v2, Landroid/graphics/Rect;->bottom:I

    move-object v5, p0

    move-object v6, v4

    invoke-virtual/range {v5 .. v10}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->layoutDecorated(Landroid/view/View;IIII)V

    .line 200
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    move-result-object v3

    iget-object v3, v3, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCP:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_0

    .line 201
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    move-result-object v3

    iget-object v3, v3, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCP:Landroid/util/SparseArray;

    invoke-virtual {v3, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_0

    .line 203
    :cond_0
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    move-result-object v3

    iget-object v3, v3, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCP:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Rect;

    invoke-virtual {v3, v2}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 205
    :goto_0
    iput v1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCD:I

    iput v1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCC:I

    .line 206
    invoke-virtual {p0, v4}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedLeft(Landroid/view/View;)I

    move-result v1

    .line 207
    invoke-virtual {p0, v4}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedRight(Landroid/view/View;)I

    move-result v2

    .line 209
    iget v3, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCE:I

    add-int/lit8 v3, v3, -0x1

    invoke-direct {p0, p1, v3, v1, p2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->a(Landroid/support/v7/widget/RecyclerView$Recycler;III)V

    .line 211
    iget p2, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCE:I

    add-int/lit8 p2, p2, 0x1

    invoke-direct {p0, p1, p2, v2, v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->b(Landroid/support/v7/widget/RecyclerView$Recycler;III)V

    return-void
.end method

.method private a(Landroid/support/v7/widget/RecyclerView$Recycler;Landroid/support/v7/widget/RecyclerView$State;I)V
    .locals 3

    .line 155
    iget v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->mOrientation:I

    if-nez v0, :cond_0

    .line 156
    invoke-direct {p0, p1, p2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->a(Landroid/support/v7/widget/RecyclerView$Recycler;Landroid/support/v7/widget/RecyclerView$State;)V

    goto :goto_0

    .line 158
    :cond_0
    invoke-direct {p0, p1, p2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->b(Landroid/support/v7/widget/RecyclerView$Recycler;Landroid/support/v7/widget/RecyclerView$State;)V

    .line 165
    :goto_0
    iget-object p1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCL:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$c;

    const/4 p2, 0x0

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    .line 167
    :goto_1
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildCount()I

    move-result v0

    if-ge p1, v0, :cond_1

    .line 168
    invoke-virtual {p0, p1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 169
    iget-object v1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCL:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$c;

    int-to-float v2, p3

    invoke-direct {p0, v0, v2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->g(Landroid/view/View;F)F

    move-result v2

    invoke-interface {v1, p0, v0, v2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$c;->a(Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;Landroid/view/View;F)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 172
    :cond_1
    iget-object p1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCJ:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;

    iget-object p3, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {p1, p3, p2, p2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->onScrolled(Landroid/support/v7/widget/RecyclerView;II)V

    return-void
.end method

.method private aFA()I
    .locals 2

    .line 679
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getPaddingTop()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method private aFz()I
    .locals 2

    .line 675
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method private b(Landroid/support/v7/widget/RecyclerView$Recycler;III)V
    .locals 9

    .line 303
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 304
    invoke-direct {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFA()I

    move-result v1

    .line 305
    :goto_0
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getItemCount()I

    move-result v2

    if-ge p2, v2, :cond_1

    if-ge p3, p4, :cond_1

    .line 306
    invoke-virtual {p1, p2}, Landroid/support/v7/widget/RecyclerView$Recycler;->getViewForPosition(I)Landroid/view/View;

    move-result-object v4

    .line 307
    invoke-virtual {p0, v4}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->addView(Landroid/view/View;)V

    const/4 v2, 0x0

    .line 308
    invoke-virtual {p0, v4, v2, v2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->measureChildWithMargins(Landroid/view/View;II)V

    .line 309
    invoke-virtual {p0, v4}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedMeasuredWidth(Landroid/view/View;)I

    move-result v2

    .line 310
    invoke-virtual {p0, v4}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedMeasuredHeight(Landroid/view/View;)I

    move-result v3

    .line 311
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getPaddingTop()I

    move-result v5

    int-to-float v5, v5

    sub-int v6, v1, v3

    int-to-float v6, v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    add-float/2addr v5, v6

    float-to-int v5, v5

    add-int/2addr v2, p3

    add-int/2addr v3, v5

    .line 312
    invoke-virtual {v0, p3, v5, v2, v3}, Landroid/graphics/Rect;->set(IIII)V

    .line 313
    iget v5, v0, Landroid/graphics/Rect;->left:I

    iget v6, v0, Landroid/graphics/Rect;->top:I

    iget v7, v0, Landroid/graphics/Rect;->right:I

    iget v8, v0, Landroid/graphics/Rect;->bottom:I

    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->layoutDecorated(Landroid/view/View;IIII)V

    .line 314
    iget p3, v0, Landroid/graphics/Rect;->right:I

    .line 315
    iput p2, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCD:I

    .line 316
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    move-result-object v2

    iget-object v2, v2, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCP:Landroid/util/SparseArray;

    invoke-virtual {v2, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    .line 317
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    move-result-object v2

    iget-object v2, v2, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCP:Landroid/util/SparseArray;

    invoke-virtual {v2, p2, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_1

    .line 319
    :cond_0
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    move-result-object v2

    iget-object v2, v2, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCP:Landroid/util/SparseArray;

    invoke-virtual {v2, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Rect;

    invoke-virtual {v2, v0}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    :goto_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private b(Landroid/support/v7/widget/RecyclerView$Recycler;Landroid/support/v7/widget/RecyclerView$State;)V
    .locals 11

    .line 226
    invoke-virtual {p0, p1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->detachAndScrapAttachedViews(Landroid/support/v7/widget/RecyclerView$Recycler;)V

    .line 227
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFC()Landroid/support/v7/widget/OrientationHelper;

    move-result-object p2

    invoke-virtual {p2}, Landroid/support/v7/widget/OrientationHelper;->getStartAfterPadding()I

    move-result p2

    .line 228
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFC()Landroid/support/v7/widget/OrientationHelper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v7/widget/OrientationHelper;->getEndAfterPadding()I

    move-result v0

    .line 229
    iget v1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCE:I

    .line 231
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 232
    invoke-direct {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFz()I

    move-result v3

    .line 235
    iget v4, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCE:I

    invoke-virtual {p1, v4}, Landroid/support/v7/widget/RecyclerView$Recycler;->getViewForPosition(I)Landroid/view/View;

    move-result-object v4

    const/4 v5, 0x0

    .line 236
    invoke-virtual {p0, v4, v5}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->addView(Landroid/view/View;I)V

    .line 237
    invoke-virtual {p0, v4, v5, v5}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->measureChildWithMargins(Landroid/view/View;II)V

    .line 238
    invoke-virtual {p0, v4}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedMeasuredWidth(Landroid/view/View;)I

    move-result v5

    .line 239
    invoke-virtual {p0, v4}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedMeasuredHeight(Landroid/view/View;)I

    move-result v6

    .line 240
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getPaddingLeft()I

    move-result v7

    int-to-float v7, v7

    sub-int/2addr v3, v5

    int-to-float v3, v3

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v3, v8

    add-float/2addr v7, v3

    float-to-int v3, v7

    .line 241
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getPaddingTop()I

    move-result v7

    int-to-float v7, v7

    invoke-direct {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFA()I

    move-result v9

    sub-int/2addr v9, v6

    int-to-float v9, v9

    div-float/2addr v9, v8

    add-float/2addr v7, v9

    float-to-int v7, v7

    add-int/2addr v5, v3

    add-int/2addr v6, v7

    .line 242
    invoke-virtual {v2, v3, v7, v5, v6}, Landroid/graphics/Rect;->set(IIII)V

    .line 243
    iget v7, v2, Landroid/graphics/Rect;->left:I

    iget v8, v2, Landroid/graphics/Rect;->top:I

    iget v9, v2, Landroid/graphics/Rect;->right:I

    iget v10, v2, Landroid/graphics/Rect;->bottom:I

    move-object v5, p0

    move-object v6, v4

    invoke-virtual/range {v5 .. v10}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->layoutDecorated(Landroid/view/View;IIII)V

    .line 244
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    move-result-object v3

    iget-object v3, v3, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCP:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_0

    .line 245
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    move-result-object v3

    iget-object v3, v3, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCP:Landroid/util/SparseArray;

    invoke-virtual {v3, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_0

    .line 247
    :cond_0
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    move-result-object v3

    iget-object v3, v3, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCP:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Rect;

    invoke-virtual {v3, v2}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 249
    :goto_0
    iput v1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCD:I

    iput v1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCC:I

    .line 250
    invoke-virtual {p0, v4}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v1

    .line 251
    invoke-virtual {p0, v4}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedBottom(Landroid/view/View;)I

    move-result v2

    .line 253
    iget v3, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCE:I

    add-int/lit8 v3, v3, -0x1

    invoke-direct {p0, p1, v3, v1, p2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->c(Landroid/support/v7/widget/RecyclerView$Recycler;III)V

    .line 255
    iget p2, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCE:I

    add-int/lit8 p2, p2, 0x1

    invoke-direct {p0, p1, p2, v2, v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->d(Landroid/support/v7/widget/RecyclerView$Recycler;III)V

    return-void
.end method

.method private b(Landroid/support/v7/widget/RecyclerView$Recycler;Landroid/support/v7/widget/RecyclerView$State;I)V
    .locals 2

    .line 392
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getItemCount()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 396
    :cond_0
    iget v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->mOrientation:I

    if-nez v0, :cond_1

    .line 397
    invoke-direct {p0, p1, p2, p3}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->d(Landroid/support/v7/widget/RecyclerView$Recycler;Landroid/support/v7/widget/RecyclerView$State;I)V

    goto :goto_0

    .line 399
    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->c(Landroid/support/v7/widget/RecyclerView$Recycler;Landroid/support/v7/widget/RecyclerView$State;I)V

    .line 403
    :goto_0
    iget-object p1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCL:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$c;

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    .line 405
    :goto_1
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildCount()I

    move-result p2

    if-ge p1, p2, :cond_2

    .line 406
    invoke-virtual {p0, p1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    .line 407
    iget-object v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCL:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$c;

    int-to-float v1, p3

    invoke-direct {p0, p2, v1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->g(Landroid/view/View;F)F

    move-result v1

    invoke-interface {v0, p0, p2, v1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$c;->a(Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;Landroid/view/View;F)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method static synthetic b(Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;)Z
    .locals 0

    .line 23
    iget-boolean p0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCK:Z

    return p0
.end method

.method static synthetic c(Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;)Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$d;
    .locals 0

    .line 23
    iget-object p0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCM:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$d;

    return-object p0
.end method

.method private c(Landroid/support/v7/widget/RecyclerView$Recycler;III)V
    .locals 8

    .line 336
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 337
    invoke-direct {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFz()I

    move-result v1

    :goto_0
    if-ltz p2, :cond_1

    if-le p3, p4, :cond_1

    .line 339
    invoke-virtual {p1, p2}, Landroid/support/v7/widget/RecyclerView$Recycler;->getViewForPosition(I)Landroid/view/View;

    move-result-object v3

    const/4 v2, 0x0

    .line 340
    invoke-virtual {p0, v3, v2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->addView(Landroid/view/View;I)V

    .line 341
    invoke-virtual {p0, v3, v2, v2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->measureChildWithMargins(Landroid/view/View;II)V

    .line 342
    invoke-virtual {p0, v3}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedMeasuredWidth(Landroid/view/View;)I

    move-result v2

    .line 343
    invoke-virtual {p0, v3}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedMeasuredHeight(Landroid/view/View;)I

    move-result v4

    .line 344
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getPaddingLeft()I

    move-result v5

    int-to-float v5, v5

    sub-int v6, v1, v2

    int-to-float v6, v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    add-float/2addr v5, v6

    float-to-int v5, v5

    sub-int v4, p3, v4

    add-int/2addr v2, v5

    .line 345
    invoke-virtual {v0, v5, v4, v2, p3}, Landroid/graphics/Rect;->set(IIII)V

    .line 346
    iget v4, v0, Landroid/graphics/Rect;->left:I

    iget v5, v0, Landroid/graphics/Rect;->top:I

    iget v6, v0, Landroid/graphics/Rect;->right:I

    iget v7, v0, Landroid/graphics/Rect;->bottom:I

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->layoutDecorated(Landroid/view/View;IIII)V

    .line 347
    iget p3, v0, Landroid/graphics/Rect;->top:I

    .line 348
    iput p2, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCC:I

    .line 349
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    move-result-object v2

    iget-object v2, v2, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCP:Landroid/util/SparseArray;

    invoke-virtual {v2, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    .line 350
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    move-result-object v2

    iget-object v2, v2, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCP:Landroid/util/SparseArray;

    invoke-virtual {v2, p2, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_1

    .line 352
    :cond_0
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    move-result-object v2

    iget-object v2, v2, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCP:Landroid/util/SparseArray;

    invoke-virtual {v2, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Rect;

    invoke-virtual {v2, v0}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    :goto_1
    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private c(Landroid/support/v7/widget/RecyclerView$Recycler;Landroid/support/v7/widget/RecyclerView$State;I)V
    .locals 16

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    .line 447
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFC()Landroid/support/v7/widget/OrientationHelper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v7/widget/OrientationHelper;->getStartAfterPadding()I

    move-result v8

    .line 448
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFC()Landroid/support/v7/widget/OrientationHelper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v7/widget/OrientationHelper;->getEndAfterPadding()I

    move-result v9

    .line 452
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildCount()I

    move-result v0

    const/4 v10, 0x0

    if-lez v0, :cond_1

    if-ltz p3, :cond_0

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 456
    :goto_0
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_1

    add-int v2, v0, v1

    .line 457
    invoke-virtual {v6, v2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 458
    invoke-virtual {v6, v2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedBottom(Landroid/view/View;)I

    move-result v3

    sub-int v3, v3, p3

    if-ge v3, v8, :cond_1

    .line 462
    invoke-virtual {v6, v2, v7}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->removeAndRecycleView(Landroid/view/View;Landroid/support/v7/widget/RecyclerView$Recycler;)V

    .line 463
    iget v2, v6, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCC:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v6, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCC:I

    add-int/lit8 v1, v1, -0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 474
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_1
    if-ltz v0, :cond_1

    .line 475
    invoke-virtual {v6, v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 476
    invoke-virtual {v6, v1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v2

    sub-int v2, v2, p3

    if-le v2, v9, :cond_1

    .line 480
    invoke-virtual {v6, v1, v7}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->removeAndRecycleView(Landroid/view/View;Landroid/support/v7/widget/RecyclerView$Recycler;)V

    .line 481
    iget v1, v6, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCD:I

    add-int/lit8 v1, v1, -0x1

    iput v1, v6, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCD:I

    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    .line 489
    :cond_1
    iget v0, v6, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCC:I

    .line 493
    invoke-direct/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFz()I

    move-result v11

    const/high16 v12, 0x40000000    # 2.0f

    const/4 v13, -0x1

    if-ltz p3, :cond_5

    .line 498
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildCount()I

    move-result v1

    if-eqz v1, :cond_2

    .line 499
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v6, v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 500
    invoke-virtual {v6, v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    .line 501
    invoke-virtual {v6, v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedBottom(Landroid/view/View;)I

    move-result v0

    move v8, v1

    goto :goto_2

    :cond_2
    move v8, v0

    const/4 v0, -0x1

    :goto_2
    move v14, v8

    .line 503
    :goto_3
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getItemCount()I

    move-result v1

    if-ge v14, v1, :cond_8

    add-int v1, v9, p3

    if-ge v0, v1, :cond_8

    .line 504
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    move-result-object v1

    iget-object v1, v1, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCP:Landroid/util/SparseArray;

    invoke-virtual {v1, v14}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Rect;

    .line 505
    invoke-virtual {v7, v14}, Landroid/support/v7/widget/RecyclerView$Recycler;->getViewForPosition(I)Landroid/view/View;

    move-result-object v2

    .line 506
    invoke-virtual {v6, v2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->addView(Landroid/view/View;)V

    if-nez v1, :cond_3

    .line 508
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 509
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    move-result-object v3

    iget-object v3, v3, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCP:Landroid/util/SparseArray;

    invoke-virtual {v3, v14, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_3
    move-object v5, v1

    .line 511
    invoke-virtual {v6, v2, v10, v10}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->measureChildWithMargins(Landroid/view/View;II)V

    .line 512
    invoke-virtual {v6, v2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedMeasuredWidth(Landroid/view/View;)I

    move-result v1

    .line 513
    invoke-virtual {v6, v2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedMeasuredHeight(Landroid/view/View;)I

    move-result v3

    .line 514
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getPaddingLeft()I

    move-result v4

    int-to-float v4, v4

    sub-int v10, v11, v1

    int-to-float v10, v10

    div-float/2addr v10, v12

    add-float/2addr v4, v10

    float-to-int v4, v4

    if-ne v0, v13, :cond_4

    if-nez v8, :cond_4

    .line 517
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getPaddingTop()I

    move-result v0

    int-to-float v0, v0

    invoke-direct/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFA()I

    move-result v10

    sub-int/2addr v10, v3

    int-to-float v10, v10

    div-float/2addr v10, v12

    add-float/2addr v0, v10

    float-to-int v0, v0

    add-int/2addr v1, v4

    add-int/2addr v3, v0

    .line 518
    invoke-virtual {v5, v4, v0, v1, v3}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_4

    :cond_4
    add-int/2addr v1, v4

    add-int/2addr v3, v0

    .line 520
    invoke-virtual {v5, v4, v0, v1, v3}, Landroid/graphics/Rect;->set(IIII)V

    .line 522
    :goto_4
    iget v3, v5, Landroid/graphics/Rect;->left:I

    iget v4, v5, Landroid/graphics/Rect;->top:I

    iget v10, v5, Landroid/graphics/Rect;->right:I

    iget v1, v5, Landroid/graphics/Rect;->bottom:I

    move-object/from16 v0, p0

    move v15, v1

    move-object v1, v2

    move v2, v3

    move v3, v4

    move v4, v10

    move-object v10, v5

    move v5, v15

    invoke-virtual/range {v0 .. v5}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->layoutDecorated(Landroid/view/View;IIII)V

    .line 523
    iget v0, v10, Landroid/graphics/Rect;->bottom:I

    .line 524
    iput v14, v6, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCD:I

    add-int/lit8 v14, v14, 0x1

    const/4 v10, 0x0

    goto :goto_3

    .line 531
    :cond_5
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildCount()I

    move-result v1

    if-lez v1, :cond_6

    const/4 v1, 0x0

    .line 532
    invoke-virtual {v6, v1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 533
    invoke-virtual {v6, v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .line 534
    invoke-virtual {v6, v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v13

    move v0, v1

    :cond_6
    move v9, v0

    :goto_5
    if-ltz v9, :cond_8

    add-int v0, v8, p3

    if-le v13, v0, :cond_8

    .line 537
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    move-result-object v0

    iget-object v0, v0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCP:Landroid/util/SparseArray;

    invoke-virtual {v0, v9}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Rect;

    .line 538
    invoke-virtual {v7, v9}, Landroid/support/v7/widget/RecyclerView$Recycler;->getViewForPosition(I)Landroid/view/View;

    move-result-object v1

    const/4 v10, 0x0

    .line 539
    invoke-virtual {v6, v1, v10}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->addView(Landroid/view/View;I)V

    if-nez v0, :cond_7

    .line 541
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 542
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    move-result-object v2

    iget-object v2, v2, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCP:Landroid/util/SparseArray;

    invoke-virtual {v2, v9, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_7
    move-object v14, v0

    .line 544
    invoke-virtual {v6, v1, v10, v10}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->measureChildWithMargins(Landroid/view/View;II)V

    .line 545
    invoke-virtual {v6, v1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedMeasuredWidth(Landroid/view/View;)I

    move-result v0

    .line 546
    invoke-virtual {v6, v1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedMeasuredHeight(Landroid/view/View;)I

    move-result v2

    .line 547
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getPaddingLeft()I

    move-result v3

    int-to-float v3, v3

    sub-int v4, v11, v0

    int-to-float v4, v4

    div-float/2addr v4, v12

    add-float/2addr v3, v4

    float-to-int v3, v3

    sub-int v2, v13, v2

    add-int/2addr v0, v3

    .line 548
    invoke-virtual {v14, v3, v2, v0, v13}, Landroid/graphics/Rect;->set(IIII)V

    .line 549
    iget v2, v14, Landroid/graphics/Rect;->left:I

    iget v3, v14, Landroid/graphics/Rect;->top:I

    iget v4, v14, Landroid/graphics/Rect;->right:I

    iget v5, v14, Landroid/graphics/Rect;->bottom:I

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->layoutDecorated(Landroid/view/View;IIII)V

    .line 550
    iget v13, v14, Landroid/graphics/Rect;->top:I

    .line 551
    iput v9, v6, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCC:I

    add-int/lit8 v9, v9, -0x1

    goto :goto_5

    :cond_8
    return-void
.end method

.method private calculateScrollDirectionForPosition(I)I
    .locals 2

    .line 690
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildCount()I

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    .line 693
    :cond_0
    iget v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCC:I

    if-ge p1, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    :goto_0
    return v1
.end method

.method private d(Landroid/support/v7/widget/RecyclerView$Recycler;III)V
    .locals 9

    .line 369
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 370
    invoke-direct {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFz()I

    move-result v1

    .line 371
    :goto_0
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getItemCount()I

    move-result v2

    if-ge p2, v2, :cond_1

    if-ge p3, p4, :cond_1

    .line 372
    invoke-virtual {p1, p2}, Landroid/support/v7/widget/RecyclerView$Recycler;->getViewForPosition(I)Landroid/view/View;

    move-result-object v4

    .line 373
    invoke-virtual {p0, v4}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->addView(Landroid/view/View;)V

    const/4 v2, 0x0

    .line 374
    invoke-virtual {p0, v4, v2, v2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->measureChildWithMargins(Landroid/view/View;II)V

    .line 375
    invoke-virtual {p0, v4}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedMeasuredWidth(Landroid/view/View;)I

    move-result v2

    .line 376
    invoke-virtual {p0, v4}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedMeasuredHeight(Landroid/view/View;)I

    move-result v3

    .line 377
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getPaddingLeft()I

    move-result v5

    int-to-float v5, v5

    sub-int v6, v1, v2

    int-to-float v6, v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    add-float/2addr v5, v6

    float-to-int v5, v5

    add-int/2addr v2, v5

    add-int/2addr v3, p3

    .line 378
    invoke-virtual {v0, v5, p3, v2, v3}, Landroid/graphics/Rect;->set(IIII)V

    .line 379
    iget v5, v0, Landroid/graphics/Rect;->left:I

    iget v6, v0, Landroid/graphics/Rect;->top:I

    iget v7, v0, Landroid/graphics/Rect;->right:I

    iget v8, v0, Landroid/graphics/Rect;->bottom:I

    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->layoutDecorated(Landroid/view/View;IIII)V

    .line 380
    iget p3, v0, Landroid/graphics/Rect;->bottom:I

    .line 381
    iput p2, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCD:I

    .line 382
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    move-result-object v2

    iget-object v2, v2, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCP:Landroid/util/SparseArray;

    invoke-virtual {v2, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    .line 383
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    move-result-object v2

    iget-object v2, v2, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCP:Landroid/util/SparseArray;

    invoke-virtual {v2, p2, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_1

    .line 385
    :cond_0
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    move-result-object v2

    iget-object v2, v2, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCP:Landroid/util/SparseArray;

    invoke-virtual {v2, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Rect;

    invoke-virtual {v2, v0}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    :goto_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private d(Landroid/support/v7/widget/RecyclerView$Recycler;Landroid/support/v7/widget/RecyclerView$State;I)V
    .locals 16

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    .line 562
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFC()Landroid/support/v7/widget/OrientationHelper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v7/widget/OrientationHelper;->getStartAfterPadding()I

    move-result v8

    .line 563
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFC()Landroid/support/v7/widget/OrientationHelper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v7/widget/OrientationHelper;->getEndAfterPadding()I

    move-result v9

    .line 569
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildCount()I

    move-result v0

    const/4 v10, 0x0

    if-lez v0, :cond_2

    if-ltz p3, :cond_0

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 573
    :goto_0
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_2

    add-int v2, v0, v1

    .line 574
    invoke-virtual {v6, v2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 575
    invoke-virtual {v6, v2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedRight(Landroid/view/View;)I

    move-result v3

    sub-int v3, v3, p3

    if-ge v3, v8, :cond_2

    .line 576
    invoke-virtual {v6, v2, v7}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->removeAndRecycleView(Landroid/view/View;Landroid/support/v7/widget/RecyclerView$Recycler;)V

    .line 577
    iget v2, v6, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCC:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v6, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCC:I

    add-int/lit8 v1, v1, -0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 588
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_1
    if-ltz v0, :cond_2

    .line 589
    invoke-virtual {v6, v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 590
    invoke-virtual {v6, v1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedLeft(Landroid/view/View;)I

    move-result v2

    sub-int v2, v2, p3

    if-le v2, v9, :cond_1

    .line 591
    invoke-virtual {v6, v1, v7}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->removeAndRecycleView(Landroid/view/View;Landroid/support/v7/widget/RecyclerView$Recycler;)V

    .line 592
    iget v1, v6, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCD:I

    add-int/lit8 v1, v1, -0x1

    iput v1, v6, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCD:I

    :cond_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    .line 602
    :cond_2
    iget v0, v6, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCC:I

    .line 606
    invoke-direct/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFA()I

    move-result v11

    const/high16 v12, 0x40000000    # 2.0f

    const/4 v13, -0x1

    if-ltz p3, :cond_6

    .line 610
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildCount()I

    move-result v1

    if-eqz v1, :cond_3

    .line 611
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v6, v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 612
    invoke-virtual {v6, v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    .line 613
    invoke-virtual {v6, v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedRight(Landroid/view/View;)I

    move-result v0

    move v8, v1

    goto :goto_2

    :cond_3
    move v8, v0

    const/4 v0, -0x1

    :goto_2
    move v14, v8

    .line 618
    :goto_3
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getItemCount()I

    move-result v1

    if-ge v14, v1, :cond_9

    add-int v1, v9, p3

    if-ge v0, v1, :cond_9

    .line 619
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    move-result-object v1

    iget-object v1, v1, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCP:Landroid/util/SparseArray;

    invoke-virtual {v1, v14}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Rect;

    .line 620
    invoke-virtual {v7, v14}, Landroid/support/v7/widget/RecyclerView$Recycler;->getViewForPosition(I)Landroid/view/View;

    move-result-object v2

    .line 621
    invoke-virtual {v6, v2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->addView(Landroid/view/View;)V

    if-nez v1, :cond_4

    .line 623
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 624
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    move-result-object v3

    iget-object v3, v3, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCP:Landroid/util/SparseArray;

    invoke-virtual {v3, v14, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_4
    move-object v5, v1

    .line 626
    invoke-virtual {v6, v2, v10, v10}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->measureChildWithMargins(Landroid/view/View;II)V

    .line 627
    invoke-virtual {v6, v2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedMeasuredWidth(Landroid/view/View;)I

    move-result v1

    .line 628
    invoke-virtual {v6, v2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedMeasuredHeight(Landroid/view/View;)I

    move-result v3

    .line 629
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getPaddingTop()I

    move-result v4

    int-to-float v4, v4

    sub-int v10, v11, v3

    int-to-float v10, v10

    div-float/2addr v10, v12

    add-float/2addr v4, v10

    float-to-int v4, v4

    if-ne v0, v13, :cond_5

    if-nez v8, :cond_5

    .line 632
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getPaddingLeft()I

    move-result v0

    int-to-float v0, v0

    invoke-direct/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFz()I

    move-result v10

    sub-int/2addr v10, v1

    int-to-float v10, v10

    div-float/2addr v10, v12

    add-float/2addr v0, v10

    float-to-int v0, v0

    add-int/2addr v1, v0

    add-int/2addr v3, v4

    .line 633
    invoke-virtual {v5, v0, v4, v1, v3}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_4

    :cond_5
    add-int/2addr v1, v0

    add-int/2addr v3, v4

    .line 635
    invoke-virtual {v5, v0, v4, v1, v3}, Landroid/graphics/Rect;->set(IIII)V

    .line 637
    :goto_4
    iget v3, v5, Landroid/graphics/Rect;->left:I

    iget v4, v5, Landroid/graphics/Rect;->top:I

    iget v10, v5, Landroid/graphics/Rect;->right:I

    iget v1, v5, Landroid/graphics/Rect;->bottom:I

    move-object/from16 v0, p0

    move v15, v1

    move-object v1, v2

    move v2, v3

    move v3, v4

    move v4, v10

    move-object v10, v5

    move v5, v15

    invoke-virtual/range {v0 .. v5}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->layoutDecorated(Landroid/view/View;IIII)V

    .line 638
    iget v0, v10, Landroid/graphics/Rect;->right:I

    .line 639
    iput v14, v6, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCD:I

    add-int/lit8 v14, v14, 0x1

    const/4 v10, 0x0

    goto :goto_3

    .line 646
    :cond_6
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildCount()I

    move-result v1

    if-lez v1, :cond_7

    const/4 v1, 0x0

    .line 647
    invoke-virtual {v6, v1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 648
    invoke-virtual {v6, v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .line 649
    invoke-virtual {v6, v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedLeft(Landroid/view/View;)I

    move-result v13

    move v0, v1

    :cond_7
    move v9, v0

    :goto_5
    if-ltz v9, :cond_9

    add-int v0, v8, p3

    if-le v13, v0, :cond_9

    .line 655
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    move-result-object v0

    iget-object v0, v0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCP:Landroid/util/SparseArray;

    invoke-virtual {v0, v9}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Rect;

    .line 656
    invoke-virtual {v7, v9}, Landroid/support/v7/widget/RecyclerView$Recycler;->getViewForPosition(I)Landroid/view/View;

    move-result-object v1

    const/4 v10, 0x0

    .line 657
    invoke-virtual {v6, v1, v10}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->addView(Landroid/view/View;I)V

    if-nez v0, :cond_8

    .line 659
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 660
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    move-result-object v2

    iget-object v2, v2, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCP:Landroid/util/SparseArray;

    invoke-virtual {v2, v9, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_8
    move-object v14, v0

    .line 662
    invoke-virtual {v6, v1, v10, v10}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->measureChildWithMargins(Landroid/view/View;II)V

    .line 663
    invoke-virtual {v6, v1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedMeasuredWidth(Landroid/view/View;)I

    move-result v0

    .line 664
    invoke-virtual {v6, v1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedMeasuredHeight(Landroid/view/View;)I

    move-result v2

    .line 665
    invoke-virtual/range {p0 .. p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getPaddingTop()I

    move-result v3

    int-to-float v3, v3

    sub-int v4, v11, v2

    int-to-float v4, v4

    div-float/2addr v4, v12

    add-float/2addr v3, v4

    float-to-int v3, v3

    sub-int v0, v13, v0

    add-int/2addr v2, v3

    .line 666
    invoke-virtual {v14, v0, v3, v13, v2}, Landroid/graphics/Rect;->set(IIII)V

    .line 667
    iget v2, v14, Landroid/graphics/Rect;->left:I

    iget v3, v14, Landroid/graphics/Rect;->top:I

    iget v4, v14, Landroid/graphics/Rect;->right:I

    iget v5, v14, Landroid/graphics/Rect;->bottom:I

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->layoutDecorated(Landroid/view/View;IIII)V

    .line 668
    iget v13, v14, Landroid/graphics/Rect;->left:I

    .line 669
    iput v9, v6, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCC:I

    add-int/lit8 v9, v9, -0x1

    goto :goto_5

    :cond_9
    return-void
.end method

.method private g(Landroid/view/View;F)F
    .locals 2

    .line 413
    invoke-direct {p0, p1, p2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->h(Landroid/view/View;F)I

    move-result p2

    .line 414
    iget v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->mOrientation:I

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    :goto_0
    const/high16 v0, -0x40800000    # -1.0f

    int-to-float p2, p2

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float p2, p2, v1

    int-to-float p1, p1

    div-float/2addr p2, p1

    .line 419
    invoke-static {v1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    return p1
.end method

.method private h(Landroid/view/View;F)I
    .locals 3

    .line 428
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFC()Landroid/support/v7/widget/OrientationHelper;

    move-result-object v0

    .line 429
    invoke-virtual {v0}, Landroid/support/v7/widget/OrientationHelper;->getEndAfterPadding()I

    move-result v1

    invoke-virtual {v0}, Landroid/support/v7/widget/OrientationHelper;->getStartAfterPadding()I

    move-result v2

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v0}, Landroid/support/v7/widget/OrientationHelper;->getStartAfterPadding()I

    move-result v0

    add-int/2addr v1, v0

    .line 430
    iget v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->mOrientation:I

    if-nez v0, :cond_0

    .line 431
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    sub-float/2addr v0, p2

    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result p1

    int-to-float p1, p1

    add-float/2addr v0, p1

    int-to-float p1, v1

    sub-float/2addr v0, p1

    float-to-int p1, v0

    return p1

    .line 433
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    sub-float/2addr v0, p2

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    int-to-float p1, p1

    add-float/2addr v0, p1

    int-to-float p1, v1

    sub-float/2addr v0, p1

    float-to-int p1, v0

    return p1
.end method

.method private reset()V
    .locals 4

    .line 136
    iget-object v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCH:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    if-eqz v0, :cond_0

    .line 137
    iget-object v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCH:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    iget-object v0, v0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCP:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 140
    :cond_0
    iget v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCF:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 141
    iget v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCF:I

    iput v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCE:I

    .line 143
    :cond_1
    iget v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCE:I

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getItemCount()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCE:I

    .line 144
    iget v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCE:I

    iput v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCC:I

    .line 145
    iget v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCE:I

    iput v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCD:I

    .line 146
    iput v1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCF:I

    .line 147
    iget-object v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCG:Landroid/view/View;

    if-eqz v0, :cond_2

    .line 148
    iget-object v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCG:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setSelected(Z)V

    const/4 v0, 0x0

    .line 149
    iput-object v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCG:Landroid/view/View;

    :cond_2
    return-void
.end method


# virtual methods
.method public a(Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$c;)V
    .locals 0

    .line 853
    iput-object p1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCL:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$c;

    return-void
.end method

.method public a(Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$d;)V
    .locals 0

    .line 892
    iput-object p1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCM:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$d;

    return-void
.end method

.method public aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;
    .locals 1

    .line 683
    iget-object v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCH:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    if-nez v0, :cond_0

    .line 684
    new-instance v0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    invoke-direct {v0, p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;-><init>(Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;)V

    iput-object v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCH:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    .line 686
    :cond_0
    iget-object v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCH:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    return-object v0
.end method

.method public aFC()Landroid/support/v7/widget/OrientationHelper;
    .locals 1

    .line 809
    iget v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->mOrientation:I

    if-nez v0, :cond_1

    .line 810
    iget-object v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->mHorizontalHelper:Landroid/support/v7/widget/OrientationHelper;

    if-nez v0, :cond_0

    .line 811
    invoke-static {p0}, Landroid/support/v7/widget/OrientationHelper;->createHorizontalHelper(Landroid/support/v7/widget/RecyclerView$LayoutManager;)Landroid/support/v7/widget/OrientationHelper;

    move-result-object v0

    iput-object v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->mHorizontalHelper:Landroid/support/v7/widget/OrientationHelper;

    .line 813
    :cond_0
    iget-object v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->mHorizontalHelper:Landroid/support/v7/widget/OrientationHelper;

    return-object v0

    .line 815
    :cond_1
    iget-object v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->mVerticalHelper:Landroid/support/v7/widget/OrientationHelper;

    if-nez v0, :cond_2

    .line 816
    invoke-static {p0}, Landroid/support/v7/widget/OrientationHelper;->createVerticalHelper(Landroid/support/v7/widget/RecyclerView$LayoutManager;)Landroid/support/v7/widget/OrientationHelper;

    move-result-object v0

    iput-object v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->mVerticalHelper:Landroid/support/v7/widget/OrientationHelper;

    .line 818
    :cond_2
    iget-object v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->mVerticalHelper:Landroid/support/v7/widget/OrientationHelper;

    return-object v0
.end method

.method public aFy()I
    .locals 1

    .line 68
    iget v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCF:I

    return v0
.end method

.method public b(Landroid/support/v7/widget/RecyclerView;I)V
    .locals 1

    if-eqz p1, :cond_0

    .line 907
    iput-object p1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    const/4 v0, 0x0

    .line 908
    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCE:I

    .line 909
    invoke-virtual {p1, p0}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 910
    iget-object p2, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCI:Landroid/support/v7/widget/LinearSnapHelper;

    invoke-virtual {p2, p1}, Landroid/support/v7/widget/LinearSnapHelper;->attachToRecyclerView(Landroid/support/v7/widget/RecyclerView;)V

    .line 911
    iget-object p2, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCJ:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/RecyclerView;->addOnScrollListener(Landroid/support/v7/widget/RecyclerView$OnScrollListener;)V

    return-void

    .line 905
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "The attach RecycleView must not null!!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public c(Landroid/support/v7/widget/RecyclerView;)V
    .locals 1

    const/4 v0, -0x1

    .line 896
    invoke-virtual {p0, p1, v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->b(Landroid/support/v7/widget/RecyclerView;I)V

    return-void
.end method

.method public canScrollHorizontally()Z
    .locals 1

    .line 737
    iget v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->mOrientation:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public canScrollVertically()Z
    .locals 2

    .line 743
    iget v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->mOrientation:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public checkLayoutParams(Landroid/support/v7/widget/RecyclerView$LayoutParams;)Z
    .locals 0

    .line 100
    instance-of p1, p1, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$LayoutParams;

    return p1
.end method

.method public computeScrollVectorForPosition(I)Landroid/graphics/PointF;
    .locals 3

    .line 699
    invoke-direct {p0, p1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->calculateScrollDirectionForPosition(I)I

    move-result p1

    .line 700
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 704
    :cond_0
    iget v1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->mOrientation:I

    const/4 v2, 0x0

    if-nez v1, :cond_1

    int-to-float p1, p1

    .line 705
    iput p1, v0, Landroid/graphics/PointF;->x:F

    .line 706
    iput v2, v0, Landroid/graphics/PointF;->y:F

    goto :goto_0

    .line 708
    :cond_1
    iput v2, v0, Landroid/graphics/PointF;->x:F

    int-to-float p1, p1

    .line 709
    iput p1, v0, Landroid/graphics/PointF;->y:F

    :goto_0
    return-object v0
.end method

.method public fX(Z)V
    .locals 0

    .line 918
    iput-boolean p1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCK:Z

    return-void
.end method

.method public generateDefaultLayoutParams()Landroid/support/v7/widget/RecyclerView$LayoutParams;
    .locals 4

    .line 73
    iget v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->mOrientation:I

    const/4 v1, -0x2

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-ne v0, v3, :cond_0

    .line 74
    new-instance v0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$LayoutParams;

    invoke-direct {v0, v2, v1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$LayoutParams;-><init>(II)V

    return-object v0

    .line 78
    :cond_0
    new-instance v0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$LayoutParams;

    invoke-direct {v0, v1, v2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method public generateLayoutParams(Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/support/v7/widget/RecyclerView$LayoutParams;
    .locals 1

    .line 86
    new-instance v0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$LayoutParams;

    invoke-direct {v0, p1, p2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object v0
.end method

.method public generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/support/v7/widget/RecyclerView$LayoutParams;
    .locals 1

    .line 91
    instance-of v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v0, :cond_0

    .line 92
    new-instance v0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$LayoutParams;

    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-direct {v0, p1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$LayoutParams;-><init>(Landroid/view/ViewGroup$MarginLayoutParams;)V

    return-object v0

    .line 94
    :cond_0
    new-instance v0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$LayoutParams;

    invoke-direct {v0, p1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public getOrientation()I
    .locals 1

    .line 64
    iget v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->mOrientation:I

    return v0
.end method

.method public onItemsRemoved(Landroid/support/v7/widget/RecyclerView;II)V
    .locals 0

    .line 216
    invoke-super {p0, p1, p2, p3}, Landroid/support/v7/widget/RecyclerView$LayoutManager;->onItemsRemoved(Landroid/support/v7/widget/RecyclerView;II)V

    return-void
.end method

.method public onLayoutChildren(Landroid/support/v7/widget/RecyclerView$Recycler;Landroid/support/v7/widget/RecyclerView$State;)V
    .locals 3

    .line 109
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getItemCount()I

    move-result v0

    if-nez v0, :cond_0

    .line 110
    invoke-direct {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->reset()V

    .line 111
    invoke-virtual {p0, p1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->detachAndScrapAttachedViews(Landroid/support/v7/widget/RecyclerView$Recycler;)V

    return-void

    .line 114
    :cond_0
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView$State;->isPreLayout()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 117
    :cond_1
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView$State;->getItemCount()I

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView$State;->didStructureChange()Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    .line 123
    :cond_2
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildCount()I

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView$State;->didStructureChange()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 124
    :cond_3
    invoke-direct {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->reset()V

    .line 126
    :cond_4
    iget v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCE:I

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getItemCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCE:I

    .line 127
    invoke-virtual {p0, p1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->detachAndScrapAttachedViews(Landroid/support/v7/widget/RecyclerView$Recycler;)V

    .line 128
    invoke-direct {p0, p1, p2, v1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->a(Landroid/support/v7/widget/RecyclerView$Recycler;Landroid/support/v7/widget/RecyclerView$State;I)V

    return-void
.end method

.method public scrollHorizontallyBy(ILandroid/support/v7/widget/RecyclerView$Recycler;Landroid/support/v7/widget/RecyclerView$State;)I
    .locals 5

    .line 750
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    if-nez p1, :cond_0

    goto/16 :goto_1

    :cond_0
    neg-int v0, p1

    .line 754
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFC()Landroid/support/v7/widget/OrientationHelper;

    move-result-object v2

    invoke-virtual {v2}, Landroid/support/v7/widget/OrientationHelper;->getEndAfterPadding()I

    move-result v2

    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFC()Landroid/support/v7/widget/OrientationHelper;

    move-result-object v3

    invoke-virtual {v3}, Landroid/support/v7/widget/OrientationHelper;->getStartAfterPadding()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFC()Landroid/support/v7/widget/OrientationHelper;

    move-result-object v3

    invoke-virtual {v3}, Landroid/support/v7/widget/OrientationHelper;->getStartAfterPadding()I

    move-result v3

    add-int/2addr v2, v3

    if-lez p1, :cond_1

    .line 758
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildCount()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {p0, v3}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {p0, v3}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v3

    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getItemCount()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-ne v3, v4, :cond_2

    .line 759
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 760
    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v3

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v4

    sub-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    add-int/2addr v3, v0

    sub-int/2addr v3, v2

    invoke-static {p1, v3}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    neg-int v0, p1

    goto :goto_0

    .line 764
    :cond_1
    iget v3, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCC:I

    if-nez v3, :cond_2

    .line 765
    invoke-virtual {p0, v1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 766
    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v3

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v4

    sub-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    add-int/2addr v3, v0

    sub-int/2addr v3, v2

    invoke-static {p1, v3}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    neg-int v0, p1

    .line 772
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    move-result-object p1

    neg-int v1, v0

    iput v1, p1, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCQ:I

    .line 773
    invoke-direct {p0, p2, p3, v1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->b(Landroid/support/v7/widget/RecyclerView$Recycler;Landroid/support/v7/widget/RecyclerView$State;I)V

    .line 774
    invoke-virtual {p0, v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->offsetChildrenHorizontal(I)V

    return v1

    :cond_3
    :goto_1
    return v1
.end method

.method public scrollVerticallyBy(ILandroid/support/v7/widget/RecyclerView$Recycler;Landroid/support/v7/widget/RecyclerView$State;)I
    .locals 5

    .line 780
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    if-nez p1, :cond_0

    goto/16 :goto_1

    :cond_0
    neg-int v0, p1

    .line 784
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFC()Landroid/support/v7/widget/OrientationHelper;

    move-result-object v2

    invoke-virtual {v2}, Landroid/support/v7/widget/OrientationHelper;->getEndAfterPadding()I

    move-result v2

    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFC()Landroid/support/v7/widget/OrientationHelper;

    move-result-object v3

    invoke-virtual {v3}, Landroid/support/v7/widget/OrientationHelper;->getStartAfterPadding()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFC()Landroid/support/v7/widget/OrientationHelper;

    move-result-object v3

    invoke-virtual {v3}, Landroid/support/v7/widget/OrientationHelper;->getStartAfterPadding()I

    move-result v3

    add-int/2addr v2, v3

    if-lez p1, :cond_1

    .line 788
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildCount()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {p0, v3}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {p0, v3}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v3

    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getItemCount()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-ne v3, v4, :cond_2

    .line 789
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 790
    invoke-virtual {p0, v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedBottom(Landroid/view/View;)I

    move-result v3

    invoke-virtual {p0, v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v4

    sub-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    invoke-virtual {p0, v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v0

    add-int/2addr v3, v0

    sub-int/2addr v3, v2

    invoke-static {p1, v3}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    neg-int v0, p1

    goto :goto_0

    .line 794
    :cond_1
    iget v3, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCC:I

    if-nez v3, :cond_2

    .line 795
    invoke-virtual {p0, v1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 796
    invoke-virtual {p0, v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedBottom(Landroid/view/View;)I

    move-result v3

    invoke-virtual {p0, v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v4

    sub-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    invoke-virtual {p0, v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v0

    add-int/2addr v3, v0

    sub-int/2addr v3, v2

    invoke-static {p1, v3}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    neg-int v0, p1

    .line 802
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->aFB()Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;

    move-result-object p1

    neg-int v1, v0

    iput v1, p1, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCQ:I

    .line 803
    invoke-direct {p0, p2, p3, v1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->b(Landroid/support/v7/widget/RecyclerView$Recycler;Landroid/support/v7/widget/RecyclerView$State;I)V

    .line 804
    invoke-virtual {p0, v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->offsetChildrenVertical(I)V

    return v1

    :cond_3
    :goto_1
    return v1
.end method

.method public smoothScrollToPosition(Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;I)V
    .locals 0

    .line 995
    new-instance p2, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$a;

    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p2, p0, p1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$a;-><init>(Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;Landroid/content/Context;)V

    .line 996
    invoke-virtual {p2, p3}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$a;->setTargetPosition(I)V

    .line 997
    invoke-virtual {p0, p2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->startSmoothScroll(Landroid/support/v7/widget/RecyclerView$SmoothScroller;)V

    return-void
.end method
