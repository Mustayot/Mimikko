.class public Lcom/android/launcher3/folder/h;
.super Ljava/lang/Object;
.source "PreviewItemManager.java"


# static fields
.field static final abA:I = 0x15e

.field private static final abB:I = 0xc8

.field private static final abC:I = 0x64

.field private static final abD:I = 0x12c

.field private static final abE:I = 0xc8


# instance fields
.field private abr:Lcom/android/launcher3/folder/FolderIcon;

.field private abs:F

.field private abt:I

.field private abu:I

.field private abv:Landroid/graphics/drawable/Drawable;

.field private abw:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/folder/g;",
            ">;"
        }
    .end annotation
.end field

.field private abx:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/folder/g;",
            ">;"
        }
    .end annotation
.end field

.field private aby:F

.field private abz:Z


# direct methods
.method public constructor <init>(Lcom/android/launcher3/folder/FolderIcon;)V
    .locals 1

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, -0x40800000    # -1.0f

    .line 48
    iput v0, p0, Lcom/android/launcher3/folder/h;->abs:F

    const/4 v0, -0x1

    .line 49
    iput v0, p0, Lcom/android/launcher3/folder/h;->abt:I

    .line 50
    iput v0, p0, Lcom/android/launcher3/folder/h;->abu:I

    const/4 v0, 0x0

    .line 51
    iput-object v0, p0, Lcom/android/launcher3/folder/h;->abv:Landroid/graphics/drawable/Drawable;

    .line 54
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/folder/h;->abw:Ljava/util/ArrayList;

    .line 56
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/folder/h;->abx:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 58
    iput v0, p0, Lcom/android/launcher3/folder/h;->aby:F

    .line 69
    iput-object p1, p0, Lcom/android/launcher3/folder/h;->abr:Lcom/android/launcher3/folder/FolderIcon;

    return-void
.end method

.method private N(II)V
    .locals 6

    .line 101
    iget v0, p0, Lcom/android/launcher3/folder/h;->abs:F

    int-to-float p1, p1

    cmpl-float v0, v0, p1

    if-nez v0, :cond_0

    iget v0, p0, Lcom/android/launcher3/folder/h;->abt:I

    if-ne v0, p2, :cond_0

    iget v0, p0, Lcom/android/launcher3/folder/h;->abu:I

    iget-object v1, p0, Lcom/android/launcher3/folder/h;->abr:Lcom/android/launcher3/folder/FolderIcon;

    .line 102
    invoke-virtual {v1}, Lcom/android/launcher3/folder/FolderIcon;->getPaddingTop()I

    move-result v1

    if-eq v0, v1, :cond_1

    .line 103
    :cond_0
    iput p1, p0, Lcom/android/launcher3/folder/h;->abs:F

    .line 104
    iput p2, p0, Lcom/android/launcher3/folder/h;->abt:I

    .line 105
    iget-object p1, p0, Lcom/android/launcher3/folder/h;->abr:Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {p1}, Lcom/android/launcher3/folder/FolderIcon;->getPaddingTop()I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/folder/h;->abu:I

    .line 107
    iget-object p1, p0, Lcom/android/launcher3/folder/h;->abr:Lcom/android/launcher3/folder/FolderIcon;

    iget-object p1, p1, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    iget-object p2, p0, Lcom/android/launcher3/folder/h;->abr:Lcom/android/launcher3/folder/FolderIcon;

    iget-object p2, p2, Lcom/android/launcher3/folder/FolderIcon;->pD:Lcom/android/launcher3/Launcher;

    iget-object v0, p0, Lcom/android/launcher3/folder/h;->abr:Lcom/android/launcher3/folder/FolderIcon;

    iget v1, p0, Lcom/android/launcher3/folder/h;->abt:I

    iget-object v2, p0, Lcom/android/launcher3/folder/h;->abr:Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {v2}, Lcom/android/launcher3/folder/FolderIcon;->getPaddingTop()I

    move-result v2

    invoke-virtual {p1, p2, v0, v1, v2}, Lcom/android/launcher3/folder/f;->a(Lcom/android/launcher3/Launcher;Landroid/view/View;II)V

    .line 108
    iget-object p1, p0, Lcom/android/launcher3/folder/h;->abr:Lcom/android/launcher3/folder/FolderIcon;

    iget-object v0, p1, Lcom/android/launcher3/folder/FolderIcon;->ZC:Lcom/android/launcher3/folder/FolderIcon$a;

    iget-object p1, p0, Lcom/android/launcher3/folder/h;->abr:Lcom/android/launcher3/folder/FolderIcon;

    iget-object p1, p1, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    iget v1, p1, Lcom/android/launcher3/folder/f;->aaH:I

    iget v2, p0, Lcom/android/launcher3/folder/h;->abs:F

    iget-object p1, p0, Lcom/android/launcher3/folder/h;->abr:Lcom/android/launcher3/folder/FolderIcon;

    iget-object p1, p1, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    iget v3, p1, Lcom/android/launcher3/folder/f;->previewPadding:I

    iget-object p1, p0, Lcom/android/launcher3/folder/h;->abr:Lcom/android/launcher3/folder/FolderIcon;

    iget-object p1, p1, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    iget v4, p1, Lcom/android/launcher3/folder/f;->aaI:I

    iget-object p1, p0, Lcom/android/launcher3/folder/h;->abr:Lcom/android/launcher3/folder/FolderIcon;

    .line 110
    invoke-virtual {p1}, Lcom/android/launcher3/folder/FolderIcon;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-static {p1}, Lcom/android/launcher3/bf;->b(Landroid/content/res/Resources;)Z

    move-result v5

    .line 108
    invoke-interface/range {v0 .. v5}, Lcom/android/launcher3/folder/FolderIcon$a;->a(IFIIZ)V

    const/4 p1, 0x0

    .line 112
    invoke-virtual {p0, p1}, Lcom/android/launcher3/folder/h;->aL(Z)V

    :cond_1
    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/folder/h;F)F
    .locals 0

    .line 42
    iput p1, p0, Lcom/android/launcher3/folder/h;->aby:F

    return p1
.end method

.method private a(Lcom/android/launcher3/folder/g;)Lcom/android/launcher3/folder/g;
    .locals 3

    .line 127
    iget-object v0, p0, Lcom/android/launcher3/folder/h;->abr:Lcom/android/launcher3/folder/FolderIcon;

    iget-object v0, v0, Lcom/android/launcher3/folder/FolderIcon;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    iget v0, v0, Lcom/android/launcher3/k;->vy:I

    int-to-float v0, v0

    .line 129
    iget-object v1, p0, Lcom/android/launcher3/folder/h;->abv:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    int-to-float v1, v1

    div-float v1, v0, v1

    .line 130
    iget-object v2, p0, Lcom/android/launcher3/folder/h;->abr:Lcom/android/launcher3/folder/FolderIcon;

    iget-object v2, v2, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    iget v2, v2, Lcom/android/launcher3/folder/f;->aaH:I

    int-to-float v2, v2

    sub-float/2addr v2, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v2, v0

    .line 132
    invoke-virtual {p1, v2, v2, v1}, Lcom/android/launcher3/folder/g;->d(FFF)V

    return-object p1
.end method

.method static synthetic a(Lcom/android/launcher3/folder/h;)Ljava/util/ArrayList;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/android/launcher3/folder/h;->abx:Ljava/util/ArrayList;

    return-object p0
.end method

.method private a(Landroid/graphics/Canvas;Lcom/android/launcher3/folder/g;)V
    .locals 3

    .line 171
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 172
    iget v0, p2, Lcom/android/launcher3/folder/g;->abl:F

    iget v1, p2, Lcom/android/launcher3/folder/g;->abm:F

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 173
    iget v0, p2, Lcom/android/launcher3/folder/g;->scale:F

    iget v1, p2, Lcom/android/launcher3/folder/g;->scale:F

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 174
    iget-object p2, p2, Lcom/android/launcher3/folder/g;->abq:Landroid/graphics/drawable/Drawable;

    if-eqz p2, :cond_0

    .line 177
    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 178
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 179
    iget v1, v0, Landroid/graphics/Rect;->left:I

    neg-int v1, v1

    int-to-float v1, v1

    iget v2, v0, Landroid/graphics/Rect;->top:I

    neg-int v2, v2

    int-to-float v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 180
    iget v1, p0, Lcom/android/launcher3/folder/h;->abs:F

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    iget v2, p0, Lcom/android/launcher3/folder/h;->abs:F

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v2, v0

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->scale(FF)V

    .line 181
    invoke-virtual {p2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 182
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 184
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private a(Lcom/android/launcher3/folder/g;Lcom/android/launcher3/BubbleTextView;II)V
    .locals 10

    .line 346
    invoke-virtual {p2}, Lcom/android/launcher3/BubbleTextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object p2

    const/4 v0, 0x1

    aget-object p2, p2, v0

    iput-object p2, p1, Lcom/android/launcher3/folder/g;->abq:Landroid/graphics/drawable/Drawable;

    .line 347
    iget-object p2, p0, Lcom/android/launcher3/folder/h;->abr:Lcom/android/launcher3/folder/FolderIcon;

    iget-object p2, p2, Lcom/android/launcher3/folder/FolderIcon;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {p2}, Lcom/android/launcher3/folder/Folder;->isOpen()Z

    move-result p2

    if-nez p2, :cond_0

    .line 350
    iget-object p2, p1, Lcom/android/launcher3/folder/g;->abq:Landroid/graphics/drawable/Drawable;

    iget-object v0, p0, Lcom/android/launcher3/folder/h;->abr:Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {p2, v0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 353
    :cond_0
    new-instance p2, Lcom/android/launcher3/folder/d;

    const/16 v5, 0x9

    const/16 v7, 0x9

    const/16 v8, 0x190

    const/4 v9, 0x0

    move-object v1, p2

    move-object v2, p0

    move-object v3, p1

    move v4, p3

    move v6, p4

    invoke-direct/range {v1 .. v9}, Lcom/android/launcher3/folder/d;-><init>(Lcom/android/launcher3/folder/h;Lcom/android/launcher3/folder/g;IIIIILjava/lang/Runnable;)V

    .line 356
    iget-object p3, p1, Lcom/android/launcher3/folder/g;->abo:Lcom/android/launcher3/folder/d;

    if-eqz p3, :cond_1

    iget-object p3, p1, Lcom/android/launcher3/folder/g;->abo:Lcom/android/launcher3/folder/d;

    invoke-virtual {p3, p2}, Lcom/android/launcher3/folder/d;->a(Lcom/android/launcher3/folder/d;)Z

    move-result p3

    if-nez p3, :cond_1

    .line 357
    iget-object p3, p1, Lcom/android/launcher3/folder/g;->abo:Lcom/android/launcher3/folder/d;

    invoke-virtual {p3}, Lcom/android/launcher3/folder/d;->cancel()V

    .line 359
    :cond_1
    iput-object p2, p1, Lcom/android/launcher3/folder/g;->abo:Lcom/android/launcher3/folder/d;

    return-void
.end method


# virtual methods
.method J(Landroid/view/View;)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 86
    move-object v0, p1

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v1, 0x1

    aget-object v0, v0, v1

    .line 87
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    .line 88
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    .line 87
    invoke-direct {p0, v1, p1}, Lcom/android/launcher3/folder/h;->N(II)V

    .line 89
    iput-object v0, p0, Lcom/android/launcher3/folder/h;->abv:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method a(IILcom/android/launcher3/folder/g;)Lcom/android/launcher3/folder/g;
    .locals 1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    .line 121
    invoke-direct {p0, p3}, Lcom/android/launcher3/folder/h;->a(Lcom/android/launcher3/folder/g;)Lcom/android/launcher3/folder/g;

    move-result-object p1

    return-object p1

    .line 123
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/folder/h;->abr:Lcom/android/launcher3/folder/FolderIcon;

    iget-object v0, v0, Lcom/android/launcher3/folder/FolderIcon;->ZC:Lcom/android/launcher3/folder/FolderIcon$a;

    invoke-interface {v0, p1, p2, p3}, Lcom/android/launcher3/folder/FolderIcon$a;->a(IILcom/android/launcher3/folder/g;)Lcom/android/launcher3/folder/g;

    move-result-object p1

    return-object p1
.end method

.method a(ILjava/util/ArrayList;Z)V
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/folder/g;",
            ">;Z)V"
        }
    .end annotation

    move-object/from16 v9, p0

    move/from16 v0, p1

    move-object/from16 v10, p2

    .line 196
    iget-object v1, v9, Lcom/android/launcher3/folder/h;->abr:Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {v1, v0}, Lcom/android/launcher3/folder/FolderIcon;->bg(I)Ljava/util/List;

    move-result-object v11

    .line 197
    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->size()I

    move-result v12

    .line 200
    :goto_0
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v13, 0x1

    if-ge v1, v2, :cond_0

    .line 201
    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v13

    invoke-virtual {v10, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_0

    .line 203
    :cond_0
    :goto_1
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-le v1, v2, :cond_1

    .line 204
    new-instance v1, Lcom/android/launcher3/folder/g;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2, v2, v2}, Lcom/android/launcher3/folder/g;-><init>(FFFF)V

    invoke-virtual {v10, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    if-nez v0, :cond_2

    .line 207
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v0

    move v14, v0

    goto :goto_2

    :cond_2
    const/16 v0, 0x9

    const/16 v14, 0x9

    :goto_2
    const/4 v0, 0x0

    const/4 v15, 0x0

    .line 208
    :goto_3
    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v15, v0, :cond_8

    .line 209
    invoke-virtual {v10, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/android/launcher3/folder/g;

    .line 210
    invoke-interface {v11, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {v0}, Lcom/android/launcher3/BubbleTextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v0

    aget-object v0, v0, v13

    iput-object v0, v8, Lcom/android/launcher3/folder/g;->abq:Landroid/graphics/drawable/Drawable;

    .line 212
    iget-object v0, v8, Lcom/android/launcher3/folder/g;->abq:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_3

    iget-object v0, v9, Lcom/android/launcher3/folder/h;->abr:Lcom/android/launcher3/folder/FolderIcon;

    iget-object v0, v0, Lcom/android/launcher3/folder/FolderIcon;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/Folder;->isOpen()Z

    move-result v0

    if-nez v0, :cond_3

    .line 215
    iget-object v0, v8, Lcom/android/launcher3/folder/g;->abq:Landroid/graphics/drawable/Drawable;

    iget-object v1, v9, Lcom/android/launcher3/folder/h;->abr:Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    :cond_3
    if-eqz p3, :cond_6

    .line 224
    new-instance v7, Lcom/android/launcher3/folder/d;

    const/16 v16, 0x190

    const/16 v17, 0x0

    move-object v0, v7

    move-object/from16 v1, p0

    move-object v2, v8

    move v3, v15

    move v4, v12

    move v5, v15

    move v6, v14

    move-object v13, v7

    move/from16 v7, v16

    move-object v10, v8

    move-object/from16 v8, v17

    invoke-direct/range {v0 .. v8}, Lcom/android/launcher3/folder/d;-><init>(Lcom/android/launcher3/folder/h;Lcom/android/launcher3/folder/g;IIIIILjava/lang/Runnable;)V

    .line 227
    iget-object v0, v10, Lcom/android/launcher3/folder/g;->abo:Lcom/android/launcher3/folder/d;

    if-eqz v0, :cond_5

    .line 228
    iget-object v0, v10, Lcom/android/launcher3/folder/g;->abo:Lcom/android/launcher3/folder/d;

    invoke-virtual {v0, v13}, Lcom/android/launcher3/folder/d;->a(Lcom/android/launcher3/folder/d;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_4

    .line 232
    :cond_4
    iget-object v0, v10, Lcom/android/launcher3/folder/g;->abo:Lcom/android/launcher3/folder/d;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/d;->cancel()V

    .line 234
    :cond_5
    iput-object v13, v10, Lcom/android/launcher3/folder/g;->abo:Lcom/android/launcher3/folder/d;

    .line 235
    iget-object v0, v10, Lcom/android/launcher3/folder/g;->abo:Lcom/android/launcher3/folder/d;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/d;->start()V

    goto :goto_4

    :cond_6
    move-object v10, v8

    .line 219
    invoke-virtual {v9, v15, v14, v10}, Lcom/android/launcher3/folder/h;->a(IILcom/android/launcher3/folder/g;)Lcom/android/launcher3/folder/g;

    .line 220
    iget-object v0, v9, Lcom/android/launcher3/folder/h;->abv:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_7

    .line 221
    iget-object v0, v10, Lcom/android/launcher3/folder/g;->abq:Landroid/graphics/drawable/Drawable;

    iput-object v0, v9, Lcom/android/launcher3/folder/h;->abv:Landroid/graphics/drawable/Drawable;

    :cond_7
    :goto_4
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v10, p2

    const/4 v13, 0x1

    goto :goto_3

    :cond_8
    return-void
.end method

.method public a(Landroid/graphics/Canvas;Ljava/util/ArrayList;F)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/folder/g;",
            ">;F)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 138
    invoke-virtual {p1, p3, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 140
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_1

    .line 141
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/folder/g;

    .line 142
    iget-boolean v3, v2, Lcom/android/launcher3/folder/g;->abp:Z

    if-nez v3, :cond_0

    .line 143
    invoke-direct {p0, p1, v2}, Lcom/android/launcher3/folder/h;->a(Landroid/graphics/Canvas;Lcom/android/launcher3/folder/g;)V

    :cond_0
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_1
    neg-float p2, p3

    .line 146
    invoke-virtual {p1, p2, v0}, Landroid/graphics/Canvas;->translate(FF)V

    return-void
.end method

.method public a(Ljava/util/List;Ljava/util/List;Lcom/android/launcher3/bb;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/BubbleTextView;",
            ">;",
            "Ljava/util/List<",
            "Lcom/android/launcher3/BubbleTextView;",
            ">;",
            "Lcom/android/launcher3/bb;",
            ")V"
        }
    .end annotation

    .line 298
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    .line 299
    iget-object v1, p0, Lcom/android/launcher3/folder/h;->abw:Ljava/util/ArrayList;

    const/4 v2, 0x0

    .line 300
    invoke-virtual {p0, v2, v1, v2}, Lcom/android/launcher3/folder/h;->a(ILjava/util/ArrayList;Z)V

    .line 303
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 304
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/BubbleTextView;

    .line 305
    invoke-interface {p1, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    invoke-virtual {v5}, Lcom/android/launcher3/BubbleTextView;->getTag()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 306
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const/4 p3, 0x0

    .line 309
    :goto_1
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-ge p3, v4, :cond_2

    .line 310
    invoke-interface {v3, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {p2, v4}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v4

    .line 311
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/folder/g;

    .line 312
    invoke-virtual {p0, v4, v0, v5}, Lcom/android/launcher3/folder/h;->a(IILcom/android/launcher3/folder/g;)Lcom/android/launcher3/folder/g;

    .line 313
    invoke-interface {v3, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/BubbleTextView;

    iget-object v6, p0, Lcom/android/launcher3/folder/h;->abr:Lcom/android/launcher3/folder/FolderIcon;

    iget-object v6, v6, Lcom/android/launcher3/folder/FolderIcon;->ZC:Lcom/android/launcher3/folder/FolderIcon$a;

    invoke-interface {v6}, Lcom/android/launcher3/folder/FolderIcon$a;->pW()I

    move-result v6

    .line 314
    invoke-interface {v3, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-interface {p2, v7}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v7

    .line 313
    invoke-direct {p0, v5, v4, v6, v7}, Lcom/android/launcher3/folder/h;->a(Lcom/android/launcher3/folder/g;Lcom/android/launcher3/BubbleTextView;II)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    :cond_2
    const/4 p3, 0x0

    .line 318
    :goto_2
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    if-ge p3, v3, :cond_4

    .line 319
    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v3

    if-ltz v3, :cond_3

    if-eq p3, v3, :cond_3

    .line 321
    invoke-virtual {v1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/folder/g;

    .line 322
    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/BubbleTextView;

    invoke-direct {p0, v4, v5, v3, p3}, Lcom/android/launcher3/folder/h;->a(Lcom/android/launcher3/folder/g;Lcom/android/launcher3/BubbleTextView;II)V

    :cond_3
    add-int/lit8 p3, p3, 0x1

    goto :goto_2

    .line 327
    :cond_4
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 328
    invoke-interface {p3, p2}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    const/4 p2, 0x0

    .line 329
    :goto_3
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v3

    if-ge p2, v3, :cond_5

    .line 330
    invoke-interface {p3, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/BubbleTextView;

    .line 331
    invoke-interface {p1, v3}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v4

    const/4 v5, 0x0

    .line 332
    invoke-virtual {p0, v4, v0, v5}, Lcom/android/launcher3/folder/h;->a(IILcom/android/launcher3/folder/g;)Lcom/android/launcher3/folder/g;

    move-result-object v5

    .line 333
    iget-object v6, p0, Lcom/android/launcher3/folder/h;->abr:Lcom/android/launcher3/folder/FolderIcon;

    iget-object v6, v6, Lcom/android/launcher3/folder/FolderIcon;->ZC:Lcom/android/launcher3/folder/FolderIcon$a;

    invoke-interface {v6}, Lcom/android/launcher3/folder/FolderIcon$a;->pV()I

    move-result v6

    invoke-direct {p0, v5, v3, v4, v6}, Lcom/android/launcher3/folder/h;->a(Lcom/android/launcher3/folder/g;Lcom/android/launcher3/BubbleTextView;II)V

    .line 334
    invoke-virtual {v1, v2, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_3

    .line 337
    :cond_5
    :goto_4
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge v2, p1, :cond_7

    .line 338
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/folder/g;

    iget-object p1, p1, Lcom/android/launcher3/folder/g;->abo:Lcom/android/launcher3/folder/d;

    if-eqz p1, :cond_6

    .line 339
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/folder/g;

    iget-object p1, p1, Lcom/android/launcher3/folder/g;->abo:Lcom/android/launcher3/folder/d;

    invoke-virtual {p1}, Lcom/android/launcher3/folder/d;->start()V

    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_7
    return-void
.end method

.method aL(Z)V
    .locals 2

    .line 270
    iget-object v0, p0, Lcom/android/launcher3/folder/h;->abw:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0, p1}, Lcom/android/launcher3/folder/h;->a(ILjava/util/ArrayList;Z)V

    return-void
.end method

.method public b(ZLjava/lang/Runnable;)Lcom/android/launcher3/folder/d;
    .locals 10

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 78
    new-instance v9, Lcom/android/launcher3/folder/d;

    iget-object v1, p0, Lcom/android/launcher3/folder/h;->abw:Ljava/util/ArrayList;

    .line 79
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/android/launcher3/folder/g;

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, -0x1

    const/4 v6, -0x1

    const/16 v7, 0xc8

    move-object v0, v9

    move-object v1, p0

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lcom/android/launcher3/folder/d;-><init>(Lcom/android/launcher3/folder/h;Lcom/android/launcher3/folder/g;IIIIILjava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    new-instance v9, Lcom/android/launcher3/folder/d;

    iget-object v1, p0, Lcom/android/launcher3/folder/h;->abw:Ljava/util/ArrayList;

    .line 81
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/android/launcher3/folder/g;

    const/4 v3, -0x1

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/16 v7, 0x15e

    move-object v0, v9

    move-object v1, p0

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lcom/android/launcher3/folder/d;-><init>(Lcom/android/launcher3/folder/h;Lcom/android/launcher3/folder/g;IIIIILjava/lang/Runnable;)V

    :goto_0
    return-object v9
.end method

.method public b(IZ)V
    .locals 1

    .line 188
    iget-object v0, p0, Lcom/android/launcher3/folder/h;->abw:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/folder/h;->abw:Ljava/util/ArrayList;

    .line 189
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/folder/g;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    .line 191
    iput-boolean p2, p1, Lcom/android/launcher3/folder/g;->abp:Z

    :cond_1
    return-void
.end method

.method bh(I)V
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 243
    :goto_0
    iput-boolean v1, p0, Lcom/android/launcher3/folder/h;->abz:Z

    .line 244
    iget-boolean v1, p0, Lcom/android/launcher3/folder/h;->abz:Z

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 245
    iput v1, p0, Lcom/android/launcher3/folder/h;->aby:F

    .line 246
    iget-object v1, p0, Lcom/android/launcher3/folder/h;->abx:Ljava/util/ArrayList;

    invoke-virtual {p0, p1, v1, v0}, Lcom/android/launcher3/folder/h;->a(ILjava/util/ArrayList;Z)V

    .line 247
    invoke-virtual {p0}, Lcom/android/launcher3/folder/h;->qR()V

    const/4 p1, 0x2

    .line 249
    new-array p1, p1, [F

    fill-array-data p1, :array_0

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 250
    new-instance v0, Lcom/android/launcher3/folder/h$1;

    invoke-direct {v0, p0}, Lcom/android/launcher3/folder/h$1;-><init>(Lcom/android/launcher3/folder/h;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 257
    new-instance v0, Lcom/android/launcher3/folder/h$2;

    invoke-direct {v0, p0}, Lcom/android/launcher3/folder/h$2;-><init>(Lcom/android/launcher3/folder/h;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    const-wide/16 v0, 0x64

    .line 263
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    const-wide/16 v0, 0x12c

    .line 264
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 265
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    :cond_1
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x43480000    # 200.0f
    .end array-data
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 151
    iget-object v0, p0, Lcom/android/launcher3/folder/h;->abr:Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/FolderIcon;->getFolderBackground()Lcom/android/launcher3/folder/f;

    move-result-object v0

    .line 152
    invoke-virtual {v0}, Lcom/android/launcher3/folder/f;->qA()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Lcom/android/launcher3/folder/f;->qB()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 155
    iget-boolean v1, p0, Lcom/android/launcher3/folder/h;->abz:Z

    if-eqz v1, :cond_0

    .line 156
    iget-object v1, p0, Lcom/android/launcher3/folder/h;->abx:Ljava/util/ArrayList;

    iget v2, p0, Lcom/android/launcher3/folder/h;->aby:F

    invoke-virtual {p0, p1, v1, v2}, Lcom/android/launcher3/folder/h;->a(Landroid/graphics/Canvas;Ljava/util/ArrayList;F)V

    const/high16 v1, -0x3cb80000    # -200.0f

    .line 158
    iget v2, p0, Lcom/android/launcher3/folder/h;->aby:F

    add-float/2addr v2, v1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 161
    :goto_0
    iget-object v1, p0, Lcom/android/launcher3/folder/h;->abw:Ljava/util/ArrayList;

    invoke-virtual {p0, p1, v1, v2}, Lcom/android/launcher3/folder/h;->a(Landroid/graphics/Canvas;Ljava/util/ArrayList;F)V

    .line 162
    invoke-virtual {v0}, Lcom/android/launcher3/folder/f;->qA()I

    move-result v1

    neg-int v1, v1

    int-to-float v1, v1

    invoke-virtual {v0}, Lcom/android/launcher3/folder/f;->qB()I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->translate(FF)V

    return-void
.end method

.method public qQ()V
    .locals 2

    .line 94
    iget-object v0, p0, Lcom/android/launcher3/folder/h;->abv:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    .line 95
    iget-object v0, p0, Lcom/android/launcher3/folder/h;->abv:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    iget-object v1, p0, Lcom/android/launcher3/folder/h;->abr:Lcom/android/launcher3/folder/FolderIcon;

    .line 96
    invoke-virtual {v1}, Lcom/android/launcher3/folder/FolderIcon;->getMeasuredWidth()I

    move-result v1

    .line 95
    invoke-direct {p0, v0, v1}, Lcom/android/launcher3/folder/h;->N(II)V

    :cond_0
    return-void
.end method

.method public qR()V
    .locals 1

    .line 166
    iget-object v0, p0, Lcom/android/launcher3/folder/h;->abr:Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/FolderIcon;->invalidate()V

    return-void
.end method

.method qS()F
    .locals 1

    .line 283
    iget v0, p0, Lcom/android/launcher3/folder/h;->abs:F

    return v0
.end method

.method verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
    .locals 3
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 274
    :goto_0
    iget-object v2, p0, Lcom/android/launcher3/folder/h;->abw:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 275
    iget-object v2, p0, Lcom/android/launcher3/folder/h;->abw:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/folder/g;

    iget-object v2, v2, Lcom/android/launcher3/folder/g;->abq:Landroid/graphics/drawable/Drawable;

    if-ne v2, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method
