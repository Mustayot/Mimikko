.class public Ldef/bfz$a;
.super Ljava/lang/Object;
.source "PromptDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bfz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private final cSc:Ldef/bgb;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 90
    invoke-direct {p0, p1, v0}, Ldef/bfz$a;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 2

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    new-instance v0, Ldef/bgb;

    new-instance v1, Landroid/view/ContextThemeWrapper;

    .line 95
    invoke-static {p2}, Ldef/bfz;->nL(I)I

    move-result p2

    invoke-direct {v1, p1, p2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    invoke-direct {v0, v1}, Ldef/bgb;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    return-void
.end method


# virtual methods
.method public B(Landroid/graphics/drawable/Drawable;)Ldef/bfz$a;
    .locals 1
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 138
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p1, v0, Ldef/bgb;->cSB:Landroid/graphics/drawable/Drawable;

    .line 139
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, v0, Ldef/bgb;->cSE:Z

    return-object p0
.end method

.method public a(IILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/ArrayRes;
        .end annotation
    .end param

    .line 287
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-object v1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-object v1, v1, Ldef/bgb;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getTextArray(I)[Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, v0, Ldef/bgb;->mItems:[Ljava/lang/CharSequence;

    .line 288
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput p2, p1, Ldef/bgb;->mCheckedItem:I

    .line 289
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p3, p1, Ldef/bgb;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    .line 290
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    const/4 p2, 0x1

    iput-boolean p2, p1, Ldef/bgb;->mIsSingleChoice:Z

    return-object p0
.end method

.method public a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/StringRes;
        .end annotation
    .end param

    .line 163
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-object v1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-object v1, v1, Ldef/bgb;->mContext:Landroid/content/Context;

    invoke-virtual {v1, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, v0, Ldef/bgb;->mPositiveButtonText:Ljava/lang/CharSequence;

    .line 164
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p2, p1, Ldef/bgb;->mPositiveButtonListener:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public a(I[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Ldef/bfz$a;
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/ArrayRes;
        .end annotation
    .end param

    .line 250
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-object v1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-object v1, v1, Ldef/bgb;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getTextArray(I)[Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, v0, Ldef/bgb;->mItems:[Ljava/lang/CharSequence;

    .line 251
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p2, p1, Ldef/bgb;->mCheckedItems:[Z

    .line 252
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p3, p1, Ldef/bgb;->mOnCheckboxClickListener:Landroid/content/DialogInterface$OnMultiChoiceClickListener;

    .line 253
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    const/4 p2, 0x1

    iput-boolean p2, p1, Ldef/bgb;->mIsMultiChoice:Z

    return-object p0
.end method

.method public a(Landroid/content/DialogInterface$OnCancelListener;)Ldef/bfz$a;
    .locals 1

    .line 204
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p1, v0, Ldef/bgb;->mOnCancelListener:Landroid/content/DialogInterface$OnCancelListener;

    return-object p0
.end method

.method public a(Landroid/content/DialogInterface$OnDismissListener;)Ldef/bfz$a;
    .locals 1

    .line 209
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p1, v0, Ldef/bgb;->mOnDismissListener:Landroid/content/DialogInterface$OnDismissListener;

    return-object p0
.end method

.method public a(Landroid/content/DialogInterface$OnKeyListener;)Ldef/bfz$a;
    .locals 1

    .line 214
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p1, v0, Ldef/bgb;->mOnKeyListener:Landroid/content/DialogInterface$OnKeyListener;

    return-object p0
.end method

.method public a(Landroid/database/Cursor;ILjava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;
    .locals 1

    .line 296
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p1, v0, Ldef/bgb;->mCursor:Landroid/database/Cursor;

    .line 297
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput p2, p1, Ldef/bgb;->mCheckedItem:I

    .line 298
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p3, p1, Ldef/bgb;->mLabelColumn:Ljava/lang/String;

    .line 299
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p4, p1, Ldef/bgb;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    .line 300
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    const/4 p2, 0x1

    iput-boolean p2, p1, Ldef/bgb;->mIsSingleChoice:Z

    return-object p0
.end method

.method public a(Landroid/database/Cursor;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/String;)Ldef/bfz$a;
    .locals 1

    .line 242
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p1, v0, Ldef/bgb;->mCursor:Landroid/database/Cursor;

    .line 243
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p3, p1, Ldef/bgb;->mLabelColumn:Ljava/lang/String;

    .line 244
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p2, p1, Ldef/bgb;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public a(Landroid/database/Cursor;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnMultiChoiceClickListener;)Ldef/bfz$a;
    .locals 1

    .line 277
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p1, v0, Ldef/bgb;->mCursor:Landroid/database/Cursor;

    .line 278
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p2, p1, Ldef/bgb;->mIsCheckedColumn:Ljava/lang/String;

    .line 279
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p3, p1, Ldef/bgb;->mLabelColumn:Ljava/lang/String;

    .line 280
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p4, p1, Ldef/bgb;->mOnCheckboxClickListener:Landroid/content/DialogInterface$OnMultiChoiceClickListener;

    .line 281
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    const/4 p2, 0x1

    iput-boolean p2, p1, Ldef/bgb;->mIsMultiChoice:Z

    return-object p0
.end method

.method public a(Landroid/widget/AdapterView$OnItemSelectedListener;)Ldef/bfz$a;
    .locals 1

    .line 343
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p1, v0, Ldef/bgb;->mOnItemSelectedListener:Landroid/widget/AdapterView$OnItemSelectedListener;

    return-object p0
.end method

.method public a(Landroid/widget/ListAdapter;ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;
    .locals 1

    .line 334
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p1, v0, Ldef/bgb;->mAdapter:Landroid/widget/ListAdapter;

    .line 335
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput p2, p1, Ldef/bgb;->mCheckedItem:I

    .line 336
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p3, p1, Ldef/bgb;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    .line 337
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    const/4 p2, 0x1

    iput-boolean p2, p1, Ldef/bgb;->mIsSingleChoice:Z

    return-object p0
.end method

.method public a(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;
    .locals 1

    .line 235
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p1, v0, Ldef/bgb;->mAdapter:Landroid/widget/ListAdapter;

    .line 236
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p2, p1, Ldef/bgb;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public a(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;
    .locals 1

    .line 169
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p1, v0, Ldef/bgb;->mPositiveButtonText:Ljava/lang/CharSequence;

    .line 170
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p2, p1, Ldef/bgb;->mPositiveButtonListener:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public a(Ljava/util/List;ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I",
            "Landroid/content/DialogInterface$OnClickListener;",
            ")",
            "Ldef/bfz$a;"
        }
    .end annotation

    .line 316
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/CharSequence;

    invoke-interface {p1, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/CharSequence;

    iput-object p1, v0, Ldef/bgb;->mItems:[Ljava/lang/CharSequence;

    .line 317
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput p2, p1, Ldef/bgb;->mCheckedItem:I

    .line 318
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p3, p1, Ldef/bgb;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    .line 319
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    const/4 p2, 0x1

    iput-boolean p2, p1, Ldef/bgb;->mIsSingleChoice:Z

    return-object p0
.end method

.method public a(Ljava/util/List;Landroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Ljava/lang/CharSequence;",
            ">;",
            "Landroid/content/DialogInterface$OnClickListener;",
            ")",
            "Ldef/bfz$a;"
        }
    .end annotation

    .line 231
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/CharSequence;

    invoke-interface {p1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/CharSequence;

    invoke-virtual {p0, p1, p2}, Ldef/bfz$a;->a([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/util/List;Ljava/util/List;ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;I",
            "Landroid/content/DialogInterface$OnClickListener;",
            ")",
            "Ldef/bfz$a;"
        }
    .end annotation

    .line 324
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p2, v0, Ldef/bgb;->cSD:Ljava/util/List;

    .line 325
    iget-object p2, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/CharSequence;

    invoke-interface {p1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/CharSequence;

    iput-object p1, p2, Ldef/bgb;->mItems:[Ljava/lang/CharSequence;

    .line 326
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput p3, p1, Ldef/bgb;->mCheckedItem:I

    .line 327
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p4, p1, Ldef/bgb;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    .line 328
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    const/4 p2, 0x1

    iput-boolean p2, p1, Ldef/bgb;->mIsSingleChoice:Z

    return-object p0
.end method

.method public a(Ljava/util/List;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Ldef/bfz$a;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;[Z",
            "Landroid/content/DialogInterface$OnMultiChoiceClickListener;",
            ")",
            "Ldef/bfz$a;"
        }
    .end annotation

    .line 268
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {p1, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/CharSequence;

    iput-object p1, v0, Ldef/bgb;->mItems:[Ljava/lang/CharSequence;

    .line 269
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p2, p1, Ldef/bgb;->mCheckedItems:[Z

    .line 270
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p3, p1, Ldef/bgb;->mOnCheckboxClickListener:Landroid/content/DialogInterface$OnMultiChoiceClickListener;

    .line 271
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    const/4 p2, 0x1

    iput-boolean p2, p1, Ldef/bgb;->mIsMultiChoice:Z

    return-object p0
.end method

.method public a([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;
    .locals 1

    .line 306
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p1, v0, Ldef/bgb;->mItems:[Ljava/lang/CharSequence;

    .line 307
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput p2, p1, Ldef/bgb;->mCheckedItem:I

    .line 308
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p3, p1, Ldef/bgb;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    .line 309
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    const/4 p2, 0x1

    iput-boolean p2, p1, Ldef/bgb;->mIsSingleChoice:Z

    return-object p0
.end method

.method public a([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;
    .locals 1

    .line 225
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p1, v0, Ldef/bgb;->mItems:[Ljava/lang/CharSequence;

    .line 226
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p2, p1, Ldef/bgb;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public a([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Ldef/bfz$a;
    .locals 1

    .line 259
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p1, v0, Ldef/bgb;->mItems:[Ljava/lang/CharSequence;

    .line 260
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p2, p1, Ldef/bgb;->mCheckedItems:[Z

    .line 261
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p3, p1, Ldef/bgb;->mOnCheckboxClickListener:Landroid/content/DialogInterface$OnMultiChoiceClickListener;

    .line 262
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    const/4 p2, 0x1

    iput-boolean p2, p1, Ldef/bgb;->mIsMultiChoice:Z

    return-object p0
.end method

.method public atL()Ldef/bfz$a;
    .locals 2

    .line 149
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    const/4 v1, 0x1

    iput-boolean v1, v0, Ldef/bgb;->cSC:Z

    return-object p0
.end method

.method public atM()Ldef/bfz;
    .locals 3

    .line 361
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-boolean v0, v0, Ldef/bgb;->cSC:Z

    if-eqz v0, :cond_0

    .line 362
    new-instance v0, Ldef/bfz;

    iget-object v1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-object v1, v1, Ldef/bgb;->mContext:Landroid/content/Context;

    sget v2, Ldef/bfp$l;->OsFullscreenPrompt:I

    invoke-direct {v0, v1, v2}, Ldef/bfz;-><init>(Landroid/content/Context;I)V

    goto :goto_0

    .line 364
    :cond_0
    new-instance v0, Ldef/bfz;

    iget-object v1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-object v1, v1, Ldef/bgb;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Ldef/bfz;-><init>(Landroid/content/Context;)V

    .line 365
    iget-object v1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-boolean v1, v1, Ldef/bgb;->mCancelable:Z

    invoke-virtual {v0, v1}, Ldef/bfz;->setCanceledOnTouchOutside(Z)V

    .line 367
    :goto_0
    iget-object v1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-object v1, v1, Ldef/bgb;->mOnCancelListener:Landroid/content/DialogInterface$OnCancelListener;

    invoke-virtual {v0, v1}, Ldef/bfz;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 368
    iget-object v1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-boolean v1, v1, Ldef/bgb;->mCancelable:Z

    invoke-virtual {v0, v1}, Ldef/bfz;->setCancelable(Z)V

    .line 369
    iget-object v1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    invoke-static {v0}, Ldef/bfz;->c(Ldef/bfz;)Ldef/bga;

    move-result-object v2

    invoke-virtual {v1, v2}, Ldef/bgb;->l(Ldef/bga;)V

    .line 370
    iget-object v1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-object v1, v1, Ldef/bgb;->mOnDismissListener:Landroid/content/DialogInterface$OnDismissListener;

    invoke-virtual {v0, v1}, Ldef/bfz;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 371
    iget-object v1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-object v1, v1, Ldef/bgb;->mOnKeyListener:Landroid/content/DialogInterface$OnKeyListener;

    if-eqz v1, :cond_1

    .line 372
    iget-object v1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-object v1, v1, Ldef/bgb;->mOnKeyListener:Landroid/content/DialogInterface$OnKeyListener;

    invoke-virtual {v0, v1}, Ldef/bfz;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    :cond_1
    return-object v0
.end method

.method public atN()Ldef/bfz;
    .locals 1

    .line 378
    invoke-virtual {p0}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object v0

    .line 379
    invoke-virtual {v0}, Ldef/bfz;->show()V

    return-object v0
.end method

.method public b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/StringRes;
        .end annotation
    .end param

    .line 175
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-object v1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-object v1, v1, Ldef/bgb;->mContext:Landroid/content/Context;

    invoke-virtual {v1, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, v0, Ldef/bgb;->mNegativeButtonText:Ljava/lang/CharSequence;

    .line 176
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p2, p1, Ldef/bgb;->mNegativeButtonListener:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public b(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;
    .locals 1

    .line 181
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p1, v0, Ldef/bgb;->mNegativeButtonText:Ljava/lang/CharSequence;

    .line 182
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p2, p1, Ldef/bgb;->mNegativeButtonListener:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public bW(Landroid/view/View;)Ldef/bfz$a;
    .locals 1

    .line 354
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p1, v0, Ldef/bgb;->mView:Landroid/view/View;

    .line 355
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    const/4 v0, 0x0

    iput v0, p1, Ldef/bgb;->mViewLayoutResId:I

    return-object p0
.end method

.method public c(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/StringRes;
        .end annotation
    .end param

    .line 187
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-object v1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-object v1, v1, Ldef/bgb;->mContext:Landroid/content/Context;

    invoke-virtual {v1, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, v0, Ldef/bgb;->mNeutralButtonText:Ljava/lang/CharSequence;

    .line 188
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p2, p1, Ldef/bgb;->mNeutralButtonListener:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public c(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;
    .locals 1

    .line 193
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p1, v0, Ldef/bgb;->mNeutralButtonText:Ljava/lang/CharSequence;

    .line 194
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p2, p1, Ldef/bgb;->mNeutralButtonListener:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public d(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/ArrayRes;
        .end annotation
    .end param

    .line 219
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-object v1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-object v1, v1, Ldef/bgb;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getTextArray(I)[Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, v0, Ldef/bgb;->mItems:[Ljava/lang/CharSequence;

    .line 220
    iget-object p1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p2, p1, Ldef/bgb;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public eI(Z)Ldef/bfz$a;
    .locals 1

    .line 158
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-boolean p1, v0, Ldef/bgb;->cSt:Z

    return-object p0
.end method

.method public eJ(Z)Ldef/bfz$a;
    .locals 1

    .line 199
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-boolean p1, v0, Ldef/bgb;->mCancelable:Z

    return-object p0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 99
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-object v0, v0, Ldef/bgb;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public l(Ljava/lang/CharSequence;)Ldef/bfz$a;
    .locals 1

    .line 108
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p1, v0, Ldef/bgb;->mTitle:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public m(Ljava/lang/CharSequence;)Ldef/bfz$a;
    .locals 1

    .line 118
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p1, v0, Ldef/bgb;->cSz:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public n(Ljava/lang/CharSequence;)Ldef/bfz$a;
    .locals 1

    .line 128
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput-object p1, v0, Ldef/bgb;->mMessage:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public nM(I)Ldef/bfz$a;
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/StringRes;
        .end annotation
    .end param

    .line 103
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-object v1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-object v1, v1, Ldef/bgb;->mContext:Landroid/content/Context;

    invoke-virtual {v1, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, v0, Ldef/bgb;->mTitle:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public nN(I)Ldef/bfz$a;
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/StringRes;
        .end annotation
    .end param

    .line 113
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-object v1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-object v1, v1, Ldef/bgb;->mContext:Landroid/content/Context;

    invoke-virtual {v1, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, v0, Ldef/bgb;->cSz:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public nO(I)Ldef/bfz$a;
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/StringRes;
        .end annotation
    .end param

    .line 123
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-object v1, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-object v1, v1, Ldef/bgb;->mContext:Landroid/content/Context;

    invoke-virtual {v1, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, v0, Ldef/bgb;->mMessage:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public nP(I)Ldef/bfz$a;
    .locals 1

    .line 133
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput p1, v0, Ldef/bgb;->cSA:I

    return-object p0
.end method

.method public nQ(I)Ldef/bfz$a;
    .locals 1

    .line 144
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput p1, v0, Ldef/bgb;->mMaxHeight:I

    return-object p0
.end method

.method public nR(I)Ldef/bfz$a;
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 154
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iget-object v0, v0, Ldef/bgb;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Landroid/support/v7/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/bfz$a;->B(Landroid/graphics/drawable/Drawable;)Ldef/bfz$a;

    move-result-object p1

    return-object p1
.end method

.method public nS(I)Ldef/bfz$a;
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/LayoutRes;
        .end annotation
    .end param

    .line 348
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    const/4 v1, 0x0

    iput-object v1, v0, Ldef/bgb;->mView:Landroid/view/View;

    .line 349
    iget-object v0, p0, Ldef/bfz$a;->cSc:Ldef/bgb;

    iput p1, v0, Ldef/bgb;->mViewLayoutResId:I

    return-object p0
.end method
