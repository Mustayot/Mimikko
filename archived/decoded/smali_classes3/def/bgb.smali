.class public final Ldef/bgb;
.super Ljava/lang/Object;
.source "PromptDialogParams.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bgb$a;
    }
.end annotation


# instance fields
.field public cSA:I

.field public cSB:Landroid/graphics/drawable/Drawable;

.field public cSC:Z

.field public cSD:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public cSE:Z

.field public cSF:Ldef/bgb$a;

.field public cSG:Z

.field public cSt:Z

.field public cSz:Ljava/lang/CharSequence;

.field public mAdapter:Landroid/widget/ListAdapter;

.field public mCancelable:Z

.field public mCheckedItem:I

.field public mCheckedItems:[Z

.field public final mContext:Landroid/content/Context;

.field public mCursor:Landroid/database/Cursor;

.field public mIsCheckedColumn:Ljava/lang/String;

.field public mIsMultiChoice:Z

.field public mIsSingleChoice:Z

.field public mItems:[Ljava/lang/CharSequence;

.field public mLabelColumn:Ljava/lang/String;

.field public mMaxHeight:I

.field public mMessage:Ljava/lang/CharSequence;

.field public mNegativeButtonListener:Landroid/content/DialogInterface$OnClickListener;

.field public mNegativeButtonText:Ljava/lang/CharSequence;

.field public mNeutralButtonListener:Landroid/content/DialogInterface$OnClickListener;

.field public mNeutralButtonText:Ljava/lang/CharSequence;

.field public mOnCancelListener:Landroid/content/DialogInterface$OnCancelListener;

.field public mOnCheckboxClickListener:Landroid/content/DialogInterface$OnMultiChoiceClickListener;

.field public mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

.field public mOnDismissListener:Landroid/content/DialogInterface$OnDismissListener;

.field public mOnItemSelectedListener:Landroid/widget/AdapterView$OnItemSelectedListener;

.field public mOnKeyListener:Landroid/content/DialogInterface$OnKeyListener;

.field public mPositiveButtonListener:Landroid/content/DialogInterface$OnClickListener;

.field public mPositiveButtonText:Ljava/lang/CharSequence;

.field public mTitle:Ljava/lang/CharSequence;

.field public mView:Landroid/view/View;

.field public mViewLayoutResId:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x11

    .line 34
    iput v0, p0, Ldef/bgb;->cSA:I

    const/4 v0, -0x1

    .line 47
    iput v0, p0, Ldef/bgb;->mCheckedItem:I

    const/4 v1, 0x1

    .line 53
    iput-boolean v1, p0, Ldef/bgb;->cSG:Z

    .line 54
    iput v0, p0, Ldef/bgb;->mMaxHeight:I

    .line 55
    iput-boolean v1, p0, Ldef/bgb;->cSt:Z

    .line 58
    iput-object p1, p0, Ldef/bgb;->mContext:Landroid/content/Context;

    .line 59
    iput-boolean v1, p0, Ldef/bgb;->mCancelable:Z

    return-void
.end method


# virtual methods
.method public l(Ldef/bga;)V
    .locals 4

    .line 63
    iget-boolean v0, p0, Ldef/bgb;->cSt:Z

    invoke-virtual {p1, v0}, Ldef/bga;->eM(Z)V

    .line 64
    iget v0, p0, Ldef/bgb;->mMaxHeight:I

    invoke-virtual {p1, v0}, Ldef/bga;->setMaxHeight(I)V

    .line 65
    iget-object v0, p0, Ldef/bgb;->mTitle:Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Ldef/bga;->o(Ljava/lang/CharSequence;)V

    .line 66
    iget-object v0, p0, Ldef/bgb;->mMessage:Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Ldef/bga;->p(Ljava/lang/CharSequence;)V

    .line 67
    iget v0, p0, Ldef/bgb;->cSA:I

    invoke-virtual {p1, v0}, Ldef/bga;->nT(I)V

    .line 68
    iget v0, p0, Ldef/bgb;->mViewLayoutResId:I

    iget-object v1, p0, Ldef/bgb;->mView:Landroid/view/View;

    invoke-virtual {p1, v0, v1}, Ldef/bga;->f(ILandroid/view/View;)V

    .line 69
    iget-object v0, p0, Ldef/bgb;->mPositiveButtonText:Ljava/lang/CharSequence;

    iget-object v1, p0, Ldef/bgb;->mPositiveButtonListener:Landroid/content/DialogInterface$OnClickListener;

    const/4 v2, 0x0

    const/4 v3, -0x1

    invoke-virtual {p1, v3, v0, v1, v2}, Ldef/bga;->a(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;Landroid/os/Message;)V

    .line 71
    iget-object v0, p0, Ldef/bgb;->mNegativeButtonText:Ljava/lang/CharSequence;

    iget-object v1, p0, Ldef/bgb;->mNegativeButtonListener:Landroid/content/DialogInterface$OnClickListener;

    const/4 v3, -0x2

    invoke-virtual {p1, v3, v0, v1, v2}, Ldef/bga;->a(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;Landroid/os/Message;)V

    .line 73
    iget-object v0, p0, Ldef/bgb;->mNeutralButtonText:Ljava/lang/CharSequence;

    iget-object v1, p0, Ldef/bgb;->mNeutralButtonListener:Landroid/content/DialogInterface$OnClickListener;

    const/4 v3, -0x3

    invoke-virtual {p1, v3, v0, v1, v2}, Ldef/bga;->a(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;Landroid/os/Message;)V

    .line 75
    iget-boolean v0, p0, Ldef/bgb;->cSG:Z

    invoke-virtual {p1, v0}, Ldef/bga;->eK(Z)V

    .line 76
    iget-boolean v0, p0, Ldef/bgb;->cSC:Z

    if-eqz v0, :cond_0

    .line 77
    invoke-virtual {p1}, Ldef/bga;->atO()V

    .line 79
    :cond_0
    iget-boolean v0, p0, Ldef/bgb;->cSE:Z

    if-eqz v0, :cond_1

    .line 80
    iget-object v0, p0, Ldef/bgb;->cSB:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Ldef/bga;->C(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_0

    .line 81
    :cond_1
    iget-boolean v0, p0, Ldef/bgb;->mIsMultiChoice:Z

    if-eqz v0, :cond_3

    .line 82
    iget-object v0, p0, Ldef/bgb;->mItems:[Ljava/lang/CharSequence;

    if-eqz v0, :cond_2

    .line 83
    iget-object v0, p0, Ldef/bgb;->mItems:[Ljava/lang/CharSequence;

    iget-object v1, p0, Ldef/bgb;->mCheckedItems:[Z

    iget-object v2, p0, Ldef/bgb;->mOnCheckboxClickListener:Landroid/content/DialogInterface$OnMultiChoiceClickListener;

    invoke-virtual {p1, v0, v1, v2}, Ldef/bga;->b([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)V

    goto/16 :goto_0

    .line 84
    :cond_2
    iget-object v0, p0, Ldef/bgb;->mCursor:Landroid/database/Cursor;

    if-eqz v0, :cond_a

    .line 85
    iget-object v0, p0, Ldef/bgb;->mCursor:Landroid/database/Cursor;

    iget-object v1, p0, Ldef/bgb;->mLabelColumn:Ljava/lang/String;

    iget-object v2, p0, Ldef/bgb;->mIsCheckedColumn:Ljava/lang/String;

    iget-object v3, p0, Ldef/bgb;->mOnCheckboxClickListener:Landroid/content/DialogInterface$OnMultiChoiceClickListener;

    invoke-virtual {p1, v0, v1, v2, v3}, Ldef/bga;->b(Landroid/database/Cursor;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnMultiChoiceClickListener;)V

    goto :goto_0

    .line 88
    :cond_3
    iget-boolean v0, p0, Ldef/bgb;->mIsSingleChoice:Z

    if-eqz v0, :cond_7

    .line 89
    iget-object v0, p0, Ldef/bgb;->mItems:[Ljava/lang/CharSequence;

    if-eqz v0, :cond_5

    .line 90
    iget-object v0, p0, Ldef/bgb;->cSD:Ljava/util/List;

    if-eqz v0, :cond_4

    .line 91
    iget-object v0, p0, Ldef/bgb;->mItems:[Ljava/lang/CharSequence;

    iget-object v1, p0, Ldef/bgb;->cSD:Ljava/util/List;

    iget-object v2, p0, Ldef/bgb;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {p1, v0, v1, v2}, Ldef/bga;->a([Ljava/lang/CharSequence;Ljava/util/List;Landroid/content/DialogInterface$OnClickListener;)V

    goto :goto_0

    .line 93
    :cond_4
    iget-object v0, p0, Ldef/bgb;->mItems:[Ljava/lang/CharSequence;

    iget-object v1, p0, Ldef/bgb;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {p1, v0, v1}, Ldef/bga;->c([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    goto :goto_0

    .line 95
    :cond_5
    iget-object v0, p0, Ldef/bgb;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz v0, :cond_6

    .line 96
    iget-object v0, p0, Ldef/bgb;->mAdapter:Landroid/widget/ListAdapter;

    iget-object v1, p0, Ldef/bgb;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {p1, v0, v1}, Ldef/bga;->c(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)V

    goto :goto_0

    .line 97
    :cond_6
    iget-object v0, p0, Ldef/bgb;->mCursor:Landroid/database/Cursor;

    if-eqz v0, :cond_a

    .line 98
    iget-object v0, p0, Ldef/bgb;->mCursor:Landroid/database/Cursor;

    iget-object v1, p0, Ldef/bgb;->mLabelColumn:Ljava/lang/String;

    iget-object v2, p0, Ldef/bgb;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {p1, v0, v1, v2}, Ldef/bga;->b(Landroid/database/Cursor;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    goto :goto_0

    .line 101
    :cond_7
    iget-object v0, p0, Ldef/bgb;->mItems:[Ljava/lang/CharSequence;

    if-eqz v0, :cond_8

    .line 102
    iget-object v0, p0, Ldef/bgb;->mItems:[Ljava/lang/CharSequence;

    iget-object v1, p0, Ldef/bgb;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {p1, v0, v1}, Ldef/bga;->b([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    goto :goto_0

    .line 103
    :cond_8
    iget-object v0, p0, Ldef/bgb;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz v0, :cond_9

    .line 104
    iget-object v0, p0, Ldef/bgb;->mAdapter:Landroid/widget/ListAdapter;

    iget-object v1, p0, Ldef/bgb;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {p1, v0, v1}, Ldef/bga;->b(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)V

    goto :goto_0

    .line 105
    :cond_9
    iget-object v0, p0, Ldef/bgb;->mCursor:Landroid/database/Cursor;

    if-eqz v0, :cond_a

    .line 106
    iget-object v0, p0, Ldef/bgb;->mCursor:Landroid/database/Cursor;

    iget-object v1, p0, Ldef/bgb;->mLabelColumn:Ljava/lang/String;

    iget-object v2, p0, Ldef/bgb;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {p1, v0, v1, v2}, Ldef/bga;->a(Landroid/database/Cursor;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    .line 109
    :cond_a
    :goto_0
    iget-object v0, p0, Ldef/bgb;->cSF:Ldef/bgb$a;

    if-eqz v0, :cond_b

    .line 110
    iget-object v0, p0, Ldef/bgb;->cSF:Ldef/bgb$a;

    invoke-virtual {p1, v0}, Ldef/bga;->a(Ldef/bgb$a;)V

    .line 112
    :cond_b
    iget-boolean v0, p0, Ldef/bgb;->mIsSingleChoice:Z

    if-eqz v0, :cond_c

    .line 113
    iget v0, p0, Ldef/bgb;->mCheckedItem:I

    invoke-virtual {p1, v0}, Ldef/bga;->setCheckedItem(I)V

    :cond_c
    return-void
.end method
