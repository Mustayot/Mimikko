.class public Ldef/bly;
.super Landroid/support/v7/widget/RecyclerView$ItemDecoration;
.source "UserDecoration.java"


# static fields
.field public static final dvw:I = 0x0

.field public static final dvx:I = 0x1

.field public static final dvy:I = 0x2

.field public static final dvz:I = 0x3


# instance fields
.field private dvA:I

.field private dvB:Landroid/graphics/drawable/Drawable;

.field private orientation:I


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .locals 2
    .param p3    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 35
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$ItemDecoration;-><init>()V

    const/4 v0, -0x1

    .line 29
    iput v0, p0, Ldef/bly;->orientation:I

    const/4 v0, 0x0

    .line 31
    iput v0, p0, Ldef/bly;->dvA:I

    const/4 v1, 0x0

    .line 33
    iput-object v1, p0, Ldef/bly;->dvB:Landroid/graphics/drawable/Drawable;

    .line 39
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-static {p1, p3, v1}, Landroid/support/v4/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Ldef/bly;->dvB:Landroid/graphics/drawable/Drawable;

    const/4 p1, 0x1

    if-nez p2, :cond_0

    .line 42
    iput p1, p0, Ldef/bly;->orientation:I

    goto :goto_0

    :cond_0
    if-ne p2, p1, :cond_1

    .line 44
    iput v0, p0, Ldef/bly;->orientation:I

    :cond_1
    :goto_0
    return-void
.end method

.method private a(Landroid/graphics/Canvas;Landroid/support/v7/widget/RecyclerView;)V
    .locals 8

    .line 68
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    .line 70
    invoke-virtual {p2, v1}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 72
    iget-object v2, p0, Ldef/bly;->dvB:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    .line 74
    iget v3, p0, Ldef/bly;->orientation:I

    const/4 v4, 0x1

    if-nez v3, :cond_0

    .line 75
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getLeft()I

    move-result v3

    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getPaddingLeft()I

    move-result v5

    add-int/2addr v3, v5

    .line 76
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getRight()I

    move-result v5

    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getPaddingRight()I

    move-result v6

    sub-int/2addr v5, v6

    :goto_0
    if-ge v4, v0, :cond_1

    .line 78
    invoke-virtual {v1}, Landroid/view/View;->getBottom()I

    move-result v6

    div-int/lit8 v7, v2, 0x2

    sub-int/2addr v6, v7

    .line 79
    invoke-virtual {v1}, Landroid/view/View;->getBottom()I

    move-result v1

    add-int/2addr v1, v7

    .line 80
    iget-object v7, p0, Ldef/bly;->dvB:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v7, v3, v6, v5, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 81
    iget-object v1, p0, Ldef/bly;->dvB:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 82
    invoke-virtual {p2, v4}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 85
    :cond_0
    iget v3, p0, Ldef/bly;->orientation:I

    if-ne v3, v4, :cond_1

    .line 86
    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v3

    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getPaddingTop()I

    move-result v5

    add-int/2addr v3, v5

    .line 87
    invoke-virtual {v1}, Landroid/view/View;->getBottom()I

    move-result v5

    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getPaddingBottom()I

    move-result v6

    sub-int/2addr v5, v6

    :goto_1
    if-ge v4, v0, :cond_1

    .line 89
    invoke-virtual {v1}, Landroid/view/View;->getRight()I

    move-result v6

    div-int/lit8 v7, v2, 0x2

    sub-int/2addr v6, v7

    .line 90
    invoke-virtual {v1}, Landroid/view/View;->getRight()I

    move-result v1

    add-int/2addr v1, v7

    .line 91
    iget-object v7, p0, Ldef/bly;->dvB:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v7, v6, v3, v1, v5}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 92
    iget-object v1, p0, Ldef/bly;->dvB:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 93
    invoke-virtual {p2, v4}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method private b(Landroid/graphics/Canvas;Landroid/support/v7/widget/RecyclerView;)V
    .locals 11

    .line 103
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getChildCount()I

    move-result v0

    .line 104
    iget v1, p0, Ldef/bly;->dvA:I

    div-int v1, v0, v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    .line 105
    iget v3, p0, Ldef/bly;->dvA:I

    rem-int/2addr v0, v3

    const/4 v3, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    add-int/2addr v1, v0

    .line 107
    iget-object v0, p0, Ldef/bly;->dvB:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    .line 109
    invoke-virtual {p2, v3}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    .line 112
    iget v4, p0, Ldef/bly;->orientation:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_2

    .line 113
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getLeft()I

    move-result v4

    .line 114
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getRight()I

    move-result v6

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v1, :cond_1

    .line 116
    iget v8, p0, Ldef/bly;->dvA:I

    mul-int v8, v8, v7

    invoke-virtual {p2, v8}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 117
    invoke-virtual {v8}, Landroid/view/View;->getBottom()I

    move-result v9

    div-int/lit8 v10, v0, 0x2

    sub-int/2addr v9, v10

    .line 118
    invoke-virtual {v8}, Landroid/view/View;->getBottom()I

    move-result v8

    add-int/2addr v8, v10

    .line 119
    iget-object v10, p0, Ldef/bly;->dvB:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v10, v4, v9, v6, v8}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 120
    iget-object v8, p0, Ldef/bly;->dvB:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v8, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 122
    :cond_1
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getTop()I

    move-result v1

    .line 123
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getBottom()I

    move-result v4

    .line 124
    :goto_2
    iget v6, p0, Ldef/bly;->dvA:I

    sub-int/2addr v6, v2

    if-ge v3, v6, :cond_4

    .line 125
    invoke-virtual {p2, v3}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 126
    invoke-virtual {v6}, Landroid/view/View;->getRight()I

    move-result v7

    div-int/lit8 v8, v0, 0x2

    sub-int/2addr v7, v8

    .line 127
    invoke-virtual {v6}, Landroid/view/View;->getRight()I

    move-result v6

    add-int/2addr v6, v8

    .line 128
    iget-object v8, p0, Ldef/bly;->dvB:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v8, v7, v1, v6, v4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 129
    iget-object v6, p0, Ldef/bly;->dvB:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v6, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 132
    :cond_2
    iget v2, p0, Ldef/bly;->orientation:I

    const/4 v4, 0x3

    if-ne v2, v4, :cond_4

    .line 133
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getTop()I

    move-result v2

    .line 134
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getBottom()I

    move-result v4

    const/4 v6, 0x0

    :goto_3
    if-gt v6, v1, :cond_3

    .line 136
    iget v7, p0, Ldef/bly;->dvA:I

    mul-int v7, v7, v6

    invoke-virtual {p2, v7}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    .line 137
    invoke-virtual {v7}, Landroid/view/View;->getRight()I

    move-result v8

    div-int/lit8 v9, v0, 0x2

    sub-int/2addr v8, v9

    .line 138
    invoke-virtual {v7}, Landroid/view/View;->getRight()I

    move-result v7

    add-int/2addr v7, v9

    .line 139
    iget-object v9, p0, Ldef/bly;->dvB:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v9, v8, v2, v7, v4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 140
    iget-object v7, p0, Ldef/bly;->dvB:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v7, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 142
    :cond_3
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getLeft()I

    move-result v1

    .line 143
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getRight()I

    move-result v2

    .line 144
    :goto_4
    iget v4, p0, Ldef/bly;->dvA:I

    if-ge v3, v4, :cond_4

    .line 145
    invoke-virtual {p2, v3}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 146
    invoke-virtual {v4}, Landroid/view/View;->getBottom()I

    move-result v6

    div-int/lit8 v7, v0, 0x2

    sub-int/2addr v6, v7

    .line 147
    invoke-virtual {v4}, Landroid/view/View;->getBottom()I

    move-result v4

    add-int/2addr v4, v7

    .line 148
    iget-object v7, p0, Ldef/bly;->dvB:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v7, v1, v6, v2, v4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 149
    iget-object v4, p0, Ldef/bly;->dvB:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v4, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_4
    return-void
.end method


# virtual methods
.method public onDraw(Landroid/graphics/Canvas;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V
    .locals 1

    .line 53
    invoke-super {p0, p1, p2, p3}, Landroid/support/v7/widget/RecyclerView$ItemDecoration;->onDraw(Landroid/graphics/Canvas;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V

    .line 54
    iget p3, p0, Ldef/bly;->orientation:I

    const/4 v0, 0x1

    if-eq p3, v0, :cond_2

    iget p3, p0, Ldef/bly;->orientation:I

    if-nez p3, :cond_0

    goto :goto_0

    .line 57
    :cond_0
    iget p3, p0, Ldef/bly;->orientation:I

    const/4 v0, 0x3

    if-eq p3, v0, :cond_1

    iget p3, p0, Ldef/bly;->orientation:I

    const/4 v0, 0x2

    if-ne p3, v0, :cond_3

    .line 59
    :cond_1
    invoke-direct {p0, p1, p2}, Ldef/bly;->b(Landroid/graphics/Canvas;Landroid/support/v7/widget/RecyclerView;)V

    goto :goto_1

    .line 56
    :cond_2
    :goto_0
    invoke-direct {p0, p1, p2}, Ldef/bly;->a(Landroid/graphics/Canvas;Landroid/support/v7/widget/RecyclerView;)V

    :cond_3
    :goto_1
    return-void
.end method
