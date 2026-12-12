.class public final Ldef/bga;
.super Ljava/lang/Object;
.source "PromptDialogController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bga$b;,
        Ldef/bga$a;
    }
.end annotation


# static fields
.field private static final cSd:I

.field private static final cSe:I

.field private static final cSf:I

.field private static final cSg:I

.field private static final cSh:I


# instance fields
.field private final cSi:Landroid/content/DialogInterface;

.field private cSj:Landroid/widget/LinearLayout;

.field private cSk:Lcom/mimikko/mimikkoui/toolkit/widget/MaxScrollView;

.field private cSl:Landroid/widget/FrameLayout;

.field private cSm:Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

.field private cSn:I

.field private cSo:Z

.field private cSp:Z

.field private cSq:Z

.field private cSr:Z

.field private cSs:Ldef/bgc;

.field private cSt:Z

.field private final cSu:Landroid/view/View$OnClickListener;

.field private mButtonNegative:Landroid/widget/Button;

.field private mButtonNegativeMessage:Landroid/os/Message;

.field private mButtonNegativeText:Ljava/lang/CharSequence;

.field private mButtonNeutral:Landroid/widget/Button;

.field private mButtonNeutralMessage:Landroid/os/Message;

.field private mButtonNeutralText:Ljava/lang/CharSequence;

.field private mButtonPositive:Landroid/widget/Button;

.field private mButtonPositiveMessage:Landroid/os/Message;

.field private mButtonPositiveText:Ljava/lang/CharSequence;

.field public mCheckedItem:I

.field public mCheckedItems:[Z

.field private mContext:Landroid/content/Context;

.field private mHandler:Landroid/os/Handler;

.field private mImageView:Landroid/widget/ImageView;

.field private final mInflater:Landroid/view/LayoutInflater;

.field private mMaxHeight:I

.field private mMessageView:Landroid/widget/TextView;

.field private mTitleView:Landroid/widget/TextView;

.field private mView:Landroid/view/View;

.field private final mWindow:Landroid/view/Window;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 50
    sget v0, Ldef/bfp$j;->prompt_dialog_item_text:I

    sput v0, Ldef/bga;->cSd:I

    .line 52
    sget v0, Ldef/bfp$h;->list_item:I

    sput v0, Ldef/bga;->cSe:I

    .line 54
    sget v0, Ldef/bfp$j;->prompt_dialog_single_choice:I

    sput v0, Ldef/bga;->cSf:I

    .line 56
    sget v0, Ldef/bfp$j;->prompt_dialog_muti_choice:I

    sput v0, Ldef/bga;->cSg:I

    .line 57
    sget v0, Ldef/bfp$h;->dialog_checked_textview:I

    sput v0, Ldef/bga;->cSh:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/content/DialogInterface;Landroid/view/Window;)V
    .locals 2

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 73
    iput v0, p0, Ldef/bga;->mCheckedItem:I

    const/4 v1, 0x0

    .line 77
    iput-boolean v1, p0, Ldef/bga;->cSo:Z

    .line 94
    iput v0, p0, Ldef/bga;->mMaxHeight:I

    .line 97
    new-instance v0, Ldef/bga$1;

    invoke-direct {v0, p0}, Ldef/bga$1;-><init>(Ldef/bga;)V

    iput-object v0, p0, Ldef/bga;->cSu:Landroid/view/View$OnClickListener;

    .line 123
    iput-object p1, p0, Ldef/bga;->mContext:Landroid/content/Context;

    .line 124
    iput-object p2, p0, Ldef/bga;->cSi:Landroid/content/DialogInterface;

    .line 125
    iput-object p3, p0, Ldef/bga;->mWindow:Landroid/view/Window;

    .line 126
    new-instance v0, Ldef/bga$a;

    invoke-direct {v0, p2}, Ldef/bga$a;-><init>(Landroid/content/DialogInterface;)V

    iput-object v0, p0, Ldef/bga;->mHandler:Landroid/os/Handler;

    .line 127
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Ldef/bga;->mInflater:Landroid/view/LayoutInflater;

    const/4 p1, 0x1

    .line 128
    invoke-virtual {p3, p1}, Landroid/view/Window;->requestFeature(I)Z

    .line 130
    iget-object p1, p0, Ldef/bga;->mInflater:Landroid/view/LayoutInflater;

    sget p2, Ldef/bfp$j;->prompt_dialog_container:I

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Ldef/bga;->mView:Landroid/view/View;

    .line 131
    iget-object p1, p0, Ldef/bga;->mView:Landroid/view/View;

    sget p2, Ldef/bfp$h;->container:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Ldef/bga;->cSj:Landroid/widget/LinearLayout;

    return-void
.end method

.method static synthetic a(Ldef/bga;)Landroid/widget/Button;
    .locals 0

    .line 47
    iget-object p0, p0, Ldef/bga;->mButtonPositive:Landroid/widget/Button;

    return-object p0
.end method

.method private a(Landroid/widget/ListAdapter;Landroid/widget/AdapterView$OnItemClickListener;)Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;
    .locals 4

    .line 381
    iget-object v0, p0, Ldef/bga;->mInflater:Landroid/view/LayoutInflater;

    sget v1, Ldef/bfp$j;->prompt_dialog_list:I

    iget-object v2, p0, Ldef/bga;->cSj:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    .line 382
    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    .line 383
    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 384
    invoke-virtual {v0, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-object v0
.end method

.method private synthetic a(Landroid/content/DialogInterface$OnClickListener;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    if-eqz p1, :cond_0

    .line 278
    iget-object p2, p0, Ldef/bga;->cSi:Landroid/content/DialogInterface;

    invoke-interface {p1, p2, p4}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    :cond_0
    return-void
.end method

.method private synthetic a(Landroid/content/DialogInterface$OnMultiChoiceClickListener;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    if-eqz p1, :cond_1

    .line 369
    iget-object p2, p0, Ldef/bga;->cSm:Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    if-eqz p2, :cond_1

    .line 370
    iget-object p2, p0, Ldef/bga;->mCheckedItems:[Z

    if-eqz p2, :cond_0

    .line 371
    iget-object p2, p0, Ldef/bga;->mCheckedItems:[Z

    iget-object p3, p0, Ldef/bga;->cSm:Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    invoke-virtual {p3, p4}, Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;->isItemChecked(I)Z

    move-result p3

    aput-boolean p3, p2, p4

    .line 373
    :cond_0
    iget-object p2, p0, Ldef/bga;->cSi:Landroid/content/DialogInterface;

    iget-object p3, p0, Ldef/bga;->cSm:Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    .line 374
    invoke-virtual {p3, p4}, Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;->isItemChecked(I)Z

    move-result p3

    .line 373
    invoke-interface {p1, p2, p4, p3}, Landroid/content/DialogInterface$OnMultiChoiceClickListener;->onClick(Landroid/content/DialogInterface;IZ)V

    :cond_1
    return-void
.end method

.method private a(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnMultiChoiceClickListener;)V
    .locals 1

    .line 368
    new-instance v0, Ldef/-$$Lambda$bga$XXRgzp-VrZPcKFNa9e25HRtyavU;

    invoke-direct {v0, p0, p2}, Ldef/-$$Lambda$bga$XXRgzp-VrZPcKFNa9e25HRtyavU;-><init>(Ldef/bga;Landroid/content/DialogInterface$OnMultiChoiceClickListener;)V

    invoke-direct {p0, p1, v0}, Ldef/bga;->a(Landroid/widget/ListAdapter;Landroid/widget/AdapterView$OnItemClickListener;)Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    move-result-object p1

    iput-object p1, p0, Ldef/bga;->cSm:Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    .line 377
    iget-object p1, p0, Ldef/bga;->cSm:Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;->setChoiceMode(I)V

    return-void
.end method

.method private a([Ljava/lang/CharSequence;[Z)V
    .locals 4

    if-nez p2, :cond_0

    return-void

    .line 325
    :cond_0
    array-length v0, p1

    array-length v1, p2

    if-ne v0, v1, :cond_1

    .line 326
    iput-object p2, p0, Ldef/bga;->mCheckedItems:[Z

    goto :goto_2

    .line 328
    :cond_1
    array-length v0, p1

    new-array v0, v0, [Z

    iput-object v0, p0, Ldef/bga;->mCheckedItems:[Z

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 329
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_3

    .line 330
    iget-object v2, p0, Ldef/bga;->mCheckedItems:[Z

    array-length v3, p2

    if-ge v1, v3, :cond_2

    aget-boolean v3, p2, v1

    if-eqz v3, :cond_2

    const/4 v3, 0x1

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    aput-boolean v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    :goto_2
    return-void
.end method

.method private atP()V
    .locals 1

    .line 557
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    return-void
.end method

.method private atQ()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 562
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method static synthetic atR()I
    .locals 1

    .line 47
    sget v0, Ldef/bga;->cSh:I

    return v0
.end method

.method static synthetic atS()I
    .locals 1

    .line 47
    sget v0, Ldef/bga;->cSg:I

    return v0
.end method

.method static synthetic b(Ldef/bga;)Landroid/os/Message;
    .locals 0

    .line 47
    iget-object p0, p0, Ldef/bga;->mButtonPositiveMessage:Landroid/os/Message;

    return-object p0
.end method

.method private synthetic b(Landroid/content/DialogInterface$OnClickListener;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    if-eqz p1, :cond_0

    .line 241
    iget-object p2, p0, Ldef/bga;->cSi:Landroid/content/DialogInterface;

    invoke-interface {p1, p2, p4}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    .line 242
    iget-object p1, p0, Ldef/bga;->cSi:Landroid/content/DialogInterface;

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    :cond_0
    return-void
.end method

.method static synthetic c(Ldef/bga;)Landroid/widget/Button;
    .locals 0

    .line 47
    iget-object p0, p0, Ldef/bga;->mButtonNegative:Landroid/widget/Button;

    return-object p0
.end method

.method static canTextInput(Landroid/view/View;)Z
    .locals 4

    .line 505
    invoke-virtual {p0}, Landroid/view/View;->onCheckIsTextEditor()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 509
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    return v2

    .line 513
    :cond_1
    check-cast p0, Landroid/view/ViewGroup;

    .line 514
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    :cond_2
    if-lez v0, :cond_3

    add-int/lit8 v0, v0, -0x1

    .line 517
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 518
    invoke-static {v3}, Ldef/bga;->canTextInput(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_2

    return v1

    :cond_3
    return v2
.end method

.method static synthetic d(Ldef/bga;)Landroid/os/Message;
    .locals 0

    .line 47
    iget-object p0, p0, Ldef/bga;->mButtonNegativeMessage:Landroid/os/Message;

    return-object p0
.end method

.method static synthetic e(Ldef/bga;)Landroid/widget/Button;
    .locals 0

    .line 47
    iget-object p0, p0, Ldef/bga;->mButtonNeutral:Landroid/widget/Button;

    return-object p0
.end method

.method private eL(Z)V
    .locals 3

    .line 457
    iget-boolean v0, p0, Ldef/bga;->cSp:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Ldef/bga;->cSq:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Ldef/bga;->cSr:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 461
    iget-object p1, p0, Ldef/bga;->cSl:Landroid/widget/FrameLayout;

    invoke-static {p1}, Ldef/bga;->canTextInput(Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 462
    iput-boolean v0, p0, Ldef/bga;->cSo:Z

    goto :goto_0

    .line 464
    :cond_1
    iget-object p1, p0, Ldef/bga;->mWindow:Landroid/view/Window;

    const/high16 v1, 0x20000

    invoke-virtual {p1, v1, v1}, Landroid/view/Window;->setFlags(II)V

    .line 468
    :goto_0
    iget-object p1, p0, Ldef/bga;->mInflater:Landroid/view/LayoutInflater;

    iget v1, p0, Ldef/bga;->cSn:I

    if-eqz v1, :cond_2

    iget v1, p0, Ldef/bga;->cSn:I

    goto :goto_1

    :cond_2
    iget-boolean v1, p0, Ldef/bga;->cSo:Z

    sget v1, Ldef/bfp$j;->prompt_dialog_buttons_horizontal:I

    :goto_1
    iget-object v2, p0, Ldef/bga;->cSj:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1, v2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 474
    sget v0, Ldef/bfp$h;->btn_positive:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Ldef/bga;->mButtonPositive:Landroid/widget/Button;

    .line 475
    iget-boolean v0, p0, Ldef/bga;->cSp:Z

    const/16 v1, 0x8

    if-eqz v0, :cond_3

    .line 476
    iget-object v0, p0, Ldef/bga;->mButtonPositive:Landroid/widget/Button;

    iget-object v2, p0, Ldef/bga;->mButtonPositiveText:Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 477
    iget-object v0, p0, Ldef/bga;->mButtonPositive:Landroid/widget/Button;

    iget-object v2, p0, Ldef/bga;->cSu:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 478
    iget-object v0, p0, Ldef/bga;->cSs:Ldef/bgc;

    if-eqz v0, :cond_4

    .line 479
    iget-object v0, p0, Ldef/bga;->mButtonPositive:Landroid/widget/Button;

    iget-object v2, p0, Ldef/bga;->cSs:Ldef/bgc;

    iget v2, v2, Ldef/bgc;->themeColor:I

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextColor(I)V

    goto :goto_2

    .line 482
    :cond_3
    iget-object v0, p0, Ldef/bga;->mButtonPositive:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 485
    :cond_4
    :goto_2
    sget v0, Ldef/bfp$h;->btn_negative:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Ldef/bga;->mButtonNegative:Landroid/widget/Button;

    .line 486
    iget-boolean v0, p0, Ldef/bga;->cSq:Z

    if-eqz v0, :cond_5

    .line 487
    iget-object v0, p0, Ldef/bga;->mButtonNegative:Landroid/widget/Button;

    iget-object v2, p0, Ldef/bga;->mButtonNegativeText:Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 488
    iget-object v0, p0, Ldef/bga;->mButtonNegative:Landroid/widget/Button;

    iget-object v2, p0, Ldef/bga;->cSu:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_3

    .line 490
    :cond_5
    iget-object v0, p0, Ldef/bga;->mButtonNegative:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 493
    :goto_3
    sget v0, Ldef/bfp$h;->btn_neutral:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Ldef/bga;->mButtonNeutral:Landroid/widget/Button;

    .line 494
    iget-boolean v0, p0, Ldef/bga;->cSr:Z

    if-eqz v0, :cond_6

    .line 495
    iget-object v0, p0, Ldef/bga;->mButtonNeutral:Landroid/widget/Button;

    iget-object v1, p0, Ldef/bga;->mButtonNeutralText:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 496
    iget-object v0, p0, Ldef/bga;->mButtonNeutral:Landroid/widget/Button;

    iget-object v1, p0, Ldef/bga;->cSu:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_4

    .line 498
    :cond_6
    iget-object v0, p0, Ldef/bga;->mButtonNeutral:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 501
    :goto_4
    iget-object v0, p0, Ldef/bga;->cSj:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic f(Ldef/bga;)Landroid/os/Message;
    .locals 0

    .line 47
    iget-object p0, p0, Ldef/bga;->mButtonNeutralMessage:Landroid/os/Message;

    return-object p0
.end method

.method static synthetic g(Ldef/bga;)Z
    .locals 0

    .line 47
    iget-boolean p0, p0, Ldef/bga;->cSt:Z

    return p0
.end method

.method static synthetic h(Ldef/bga;)Landroid/content/DialogInterface;
    .locals 0

    .line 47
    iget-object p0, p0, Ldef/bga;->cSi:Landroid/content/DialogInterface;

    return-object p0
.end method

.method static synthetic i(Ldef/bga;)Landroid/os/Handler;
    .locals 0

    .line 47
    iget-object p0, p0, Ldef/bga;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic j(Ldef/bga;)Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;
    .locals 0

    .line 47
    iget-object p0, p0, Ldef/bga;->cSm:Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    return-object p0
.end method

.method static synthetic k(Ldef/bga;)Landroid/view/LayoutInflater;
    .locals 0

    .line 47
    iget-object p0, p0, Ldef/bga;->mInflater:Landroid/view/LayoutInflater;

    return-object p0
.end method

.method public static synthetic lambda$XXRgzp-VrZPcKFNa9e25HRtyavU(Ldef/bga;Landroid/content/DialogInterface$OnMultiChoiceClickListener;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Ldef/bga;->a(Landroid/content/DialogInterface$OnMultiChoiceClickListener;Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method

.method public static synthetic lambda$YYMLAdfdMiKUm3T7KiI8rUqEulE(Ldef/bga;Landroid/content/DialogInterface$OnClickListener;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Ldef/bga;->a(Landroid/content/DialogInterface$OnClickListener;Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method

.method public static synthetic lambda$uOlquYV5L5H4xpJx97QQePUCzRQ(Ldef/bga;Landroid/content/DialogInterface$OnClickListener;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Ldef/bga;->b(Landroid/content/DialogInterface$OnClickListener;Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method

.method private setupView()V
    .locals 7

    .line 403
    iget-object v0, p0, Ldef/bga;->cSj:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 405
    iget-object v0, p0, Ldef/bga;->mTitleView:Landroid/widget/TextView;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 406
    :goto_0
    iget-object v3, p0, Ldef/bga;->cSk:Lcom/mimikko/mimikkoui/toolkit/widget/MaxScrollView;

    if-eqz v3, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    .line 407
    :goto_1
    iget-object v4, p0, Ldef/bga;->mImageView:Landroid/widget/ImageView;

    if-eqz v4, :cond_2

    const/4 v4, 0x1

    goto :goto_2

    :cond_2
    const/4 v4, 0x0

    .line 408
    :goto_2
    iget-object v5, p0, Ldef/bga;->cSl:Landroid/widget/FrameLayout;

    if-eqz v5, :cond_3

    const/4 v5, 0x1

    goto :goto_3

    :cond_3
    const/4 v5, 0x0

    .line 409
    :goto_3
    iget-object v6, p0, Ldef/bga;->cSm:Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    if-eqz v6, :cond_4

    const/4 v1, 0x1

    :cond_4
    if-eqz v0, :cond_5

    .line 412
    iget-object v0, p0, Ldef/bga;->cSj:Landroid/widget/LinearLayout;

    iget-object v2, p0, Ldef/bga;->mTitleView:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_5
    if-eqz v4, :cond_6

    .line 416
    iget-object v0, p0, Ldef/bga;->cSj:Landroid/widget/LinearLayout;

    iget-object v2, p0, Ldef/bga;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_6
    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v2, -0x1

    if-eqz v3, :cond_8

    .line 420
    iget v3, p0, Ldef/bga;->mMaxHeight:I

    if-le v3, v2, :cond_7

    .line 421
    iget-object v3, p0, Ldef/bga;->cSk:Lcom/mimikko/mimikkoui/toolkit/widget/MaxScrollView;

    iget v4, p0, Ldef/bga;->mMaxHeight:I

    invoke-virtual {v3, v4}, Lcom/mimikko/mimikkoui/toolkit/widget/MaxScrollView;->setMaxHeight(I)V

    .line 423
    :cond_7
    invoke-direct {p0}, Ldef/bga;->atQ()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 424
    iput v0, v3, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 425
    iget-object v4, p0, Ldef/bga;->cSj:Landroid/widget/LinearLayout;

    iget-object v6, p0, Ldef/bga;->cSk:Lcom/mimikko/mimikkoui/toolkit/widget/MaxScrollView;

    invoke-virtual {v4, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_8
    if-eqz v1, :cond_a

    .line 429
    iget v1, p0, Ldef/bga;->mMaxHeight:I

    if-le v1, v2, :cond_9

    .line 430
    iget-object v1, p0, Ldef/bga;->cSm:Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    iget v3, p0, Ldef/bga;->mMaxHeight:I

    invoke-virtual {v1, v3}, Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;->setMaxHeight(I)V

    .line 432
    :cond_9
    invoke-direct {p0}, Ldef/bga;->atQ()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 433
    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 434
    iget-object v3, p0, Ldef/bga;->cSj:Landroid/widget/LinearLayout;

    iget-object v4, p0, Ldef/bga;->cSm:Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    invoke-virtual {v3, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_a
    if-eqz v5, :cond_c

    .line 438
    iget v1, p0, Ldef/bga;->mMaxHeight:I

    if-le v1, v2, :cond_b

    iget-object v1, p0, Ldef/bga;->cSl:Landroid/widget/FrameLayout;

    instance-of v1, v1, Lcom/mimikko/mimikkoui/toolkit/widget/MaxFrameLayout;

    if-eqz v1, :cond_b

    .line 439
    iget-object v1, p0, Ldef/bga;->cSl:Landroid/widget/FrameLayout;

    check-cast v1, Lcom/mimikko/mimikkoui/toolkit/widget/MaxFrameLayout;

    iget v2, p0, Ldef/bga;->mMaxHeight:I

    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/toolkit/widget/MaxFrameLayout;->setMaxHeight(I)V

    .line 441
    :cond_b
    invoke-direct {p0}, Ldef/bga;->atQ()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 442
    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 443
    iget-object v0, p0, Ldef/bga;->cSj:Landroid/widget/LinearLayout;

    iget-object v2, p0, Ldef/bga;->cSl:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 446
    :cond_c
    invoke-direct {p0, v5}, Ldef/bga;->eL(Z)V

    return-void
.end method


# virtual methods
.method public C(Landroid/graphics/drawable/Drawable;)V
    .locals 4

    .line 156
    iget-object v0, p0, Ldef/bga;->mImageView:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    .line 157
    iget-object v0, p0, Ldef/bga;->mInflater:Landroid/view/LayoutInflater;

    sget v1, Ldef/bfp$j;->prompt_dialog_image:I

    iget-object v2, p0, Ldef/bga;->cSj:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ldef/bga;->mImageView:Landroid/widget/ImageView;

    .line 159
    :cond_0
    iget-object v0, p0, Ldef/bga;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public a(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;Landroid/os/Message;)V
    .locals 1

    .line 203
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-nez p4, :cond_1

    if-eqz p3, :cond_1

    .line 208
    iget-object p4, p0, Ldef/bga;->mHandler:Landroid/os/Handler;

    invoke-virtual {p4, p1, p3}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p4

    :cond_1
    const/4 p3, 0x1

    packed-switch p1, :pswitch_data_0

    .line 228
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Button does not exist"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 213
    :pswitch_0
    iput-object p2, p0, Ldef/bga;->mButtonPositiveText:Ljava/lang/CharSequence;

    .line 214
    iput-object p4, p0, Ldef/bga;->mButtonPositiveMessage:Landroid/os/Message;

    .line 215
    iput-boolean p3, p0, Ldef/bga;->cSp:Z

    goto :goto_0

    .line 218
    :pswitch_1
    iput-object p2, p0, Ldef/bga;->mButtonNegativeText:Ljava/lang/CharSequence;

    .line 219
    iput-object p4, p0, Ldef/bga;->mButtonNegativeMessage:Landroid/os/Message;

    .line 220
    iput-boolean p3, p0, Ldef/bga;->cSq:Z

    goto :goto_0

    .line 223
    :pswitch_2
    iput-object p2, p0, Ldef/bga;->mButtonNeutralText:Ljava/lang/CharSequence;

    .line 224
    iput-object p4, p0, Ldef/bga;->mButtonNeutralMessage:Landroid/os/Message;

    .line 225
    iput-boolean p3, p0, Ldef/bga;->cSr:Z

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch -0x3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public a(Landroid/database/Cursor;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 8

    .line 249
    new-instance v7, Landroid/widget/SimpleCursorAdapter;

    iget-object v1, p0, Ldef/bga;->mContext:Landroid/content/Context;

    sget v2, Ldef/bga;->cSd:I

    const/4 v0, 0x1

    new-array v4, v0, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p2, v4, v3

    new-array v5, v0, [I

    sget p2, Ldef/bga;->cSe:I

    aput p2, v5, v3

    const/4 v6, 0x2

    move-object v0, v7

    move-object v3, p1

    invoke-direct/range {v0 .. v6}, Landroid/widget/SimpleCursorAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;[Ljava/lang/String;[II)V

    .line 252
    invoke-virtual {p0, v7, p3}, Ldef/bga;->b(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method

.method public a(Ldef/bgb$a;)V
    .locals 1

    .line 389
    iget-object v0, p0, Ldef/bga;->cSm:Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    if-eqz v0, :cond_0

    .line 390
    iget-object v0, p0, Ldef/bga;->cSm:Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    invoke-interface {p1, v0}, Ldef/bgb$a;->onPrepareListView(Landroid/widget/ListView;)V

    :cond_0
    return-void
.end method

.method public a([Ljava/lang/CharSequence;Ljava/util/List;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/CharSequence;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Landroid/content/DialogInterface$OnClickListener;",
            ")V"
        }
    .end annotation

    .line 266
    new-instance v6, Ldef/bga$b;

    iget-object v1, p0, Ldef/bga;->mContext:Landroid/content/Context;

    sget v2, Ldef/bga;->cSf:I

    sget v3, Ldef/bga;->cSh:I

    new-instance v4, Ljava/util/ArrayList;

    .line 267
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {v4, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Ldef/bga$b;-><init>(Landroid/content/Context;IILjava/util/List;Ljava/util/List;)V

    .line 268
    iget-object p1, p0, Ldef/bga;->cSs:Ldef/bgc;

    if-eqz p1, :cond_0

    .line 269
    iget-object p1, p0, Ldef/bga;->cSs:Ldef/bgc;

    iget p1, p1, Ldef/bgc;->themeColor:I

    invoke-virtual {v6, p1}, Ldef/bga$b;->nU(I)V

    .line 271
    :cond_0
    invoke-virtual {p0, v6, p3}, Ldef/bga;->c(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method

.method public atK()Landroid/widget/ImageView;
    .locals 1

    .line 163
    iget-object v0, p0, Ldef/bga;->mImageView:Landroid/widget/ImageView;

    return-object v0
.end method

.method public atO()V
    .locals 5

    .line 193
    iget-object v0, p0, Ldef/bga;->mInflater:Landroid/view/LayoutInflater;

    sget v1, Ldef/bfp$j;->prompt_dialog_loading_progress:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 194
    iget-object v1, p0, Ldef/bga;->cSs:Ldef/bgc;

    if-eqz v1, :cond_0

    .line 195
    sget v1, Ldef/bfp$h;->progressBar:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ProgressBar;

    iget-object v2, p0, Ldef/bga;->cSs:Ldef/bgc;

    iget v2, v2, Ldef/bgc;->themeColor:I

    invoke-static {v1, v2}, Ldef/bhs;->a(Landroid/widget/ProgressBar;I)V

    .line 197
    :cond_0
    iget-object v1, p0, Ldef/bga;->mInflater:Landroid/view/LayoutInflater;

    sget v2, Ldef/bfp$j;->prompt_dialog_fullscreen_view:I

    iget-object v3, p0, Ldef/bga;->cSj:Landroid/widget/LinearLayout;

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    iput-object v1, p0, Ldef/bga;->cSl:Landroid/widget/FrameLayout;

    .line 198
    iget-object v1, p0, Ldef/bga;->cSl:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method public b(Landroid/database/Cursor;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 8

    .line 295
    new-instance v7, Landroid/widget/SimpleCursorAdapter;

    iget-object v1, p0, Ldef/bga;->mContext:Landroid/content/Context;

    sget v2, Ldef/bga;->cSf:I

    const/4 v0, 0x1

    new-array v4, v0, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p2, v4, v3

    new-array v5, v0, [I

    sget p2, Ldef/bga;->cSh:I

    aput p2, v5, v3

    const/4 v6, 0x2

    move-object v0, v7

    move-object v3, p1

    invoke-direct/range {v0 .. v6}, Landroid/widget/SimpleCursorAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;[Ljava/lang/String;[II)V

    .line 298
    invoke-virtual {p0, v7, p3}, Ldef/bga;->c(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method

.method public b(Landroid/database/Cursor;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnMultiChoiceClickListener;)V
    .locals 8

    .line 338
    new-instance v7, Ldef/bga$3;

    iget-object v2, p0, Ldef/bga;->mContext:Landroid/content/Context;

    const/4 v4, 0x0

    move-object v0, v7

    move-object v1, p0

    move-object v3, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Ldef/bga$3;-><init>(Ldef/bga;Landroid/content/Context;Landroid/database/Cursor;ZLjava/lang/String;Ljava/lang/String;)V

    .line 363
    invoke-direct {p0, v7, p4}, Ldef/bga;->a(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnMultiChoiceClickListener;)V

    return-void
.end method

.method public b(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 1

    if-eqz p2, :cond_0

    .line 239
    new-instance v0, Ldef/-$$Lambda$bga$uOlquYV5L5H4xpJx97QQePUCzRQ;

    invoke-direct {v0, p0, p2}, Ldef/-$$Lambda$bga$uOlquYV5L5H4xpJx97QQePUCzRQ;-><init>(Ldef/bga;Landroid/content/DialogInterface$OnClickListener;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-direct {p0, p1, v0}, Ldef/bga;->a(Landroid/widget/ListAdapter;Landroid/widget/AdapterView$OnItemClickListener;)Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    move-result-object p1

    iput-object p1, p0, Ldef/bga;->cSm:Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    return-void
.end method

.method public b([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 4

    .line 233
    new-instance v0, Landroid/widget/ArrayAdapter;

    iget-object v1, p0, Ldef/bga;->mContext:Landroid/content/Context;

    sget v2, Ldef/bga;->cSd:I

    sget v3, Ldef/bga;->cSe:I

    invoke-direct {v0, v1, v2, v3, p1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;II[Ljava/lang/Object;)V

    .line 235
    invoke-virtual {p0, v0, p2}, Ldef/bga;->b(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method

.method public b([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)V
    .locals 6

    .line 303
    invoke-direct {p0, p1, p2}, Ldef/bga;->a([Ljava/lang/CharSequence;[Z)V

    .line 304
    new-instance p2, Ldef/bga$2;

    iget-object v2, p0, Ldef/bga;->mContext:Landroid/content/Context;

    sget v3, Ldef/bga;->cSg:I

    sget v4, Ldef/bga;->cSh:I

    new-instance v5, Ljava/util/ArrayList;

    .line 305
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {v5, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v0, p2

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Ldef/bga$2;-><init>(Ldef/bga;Landroid/content/Context;IILjava/util/List;)V

    .line 318
    invoke-direct {p0, p2, p3}, Ldef/bga;->a(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnMultiChoiceClickListener;)V

    return-void
.end method

.method public bi(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Ljava/lang/CharSequence;",
            ">;)V"
        }
    .end annotation

    .line 285
    iget-object v0, p0, Ldef/bga;->cSm:Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bga;->cSm:Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    instance-of v0, v0, Landroid/widget/ArrayAdapter;

    if-eqz v0, :cond_0

    .line 286
    iget-object v0, p0, Ldef/bga;->cSm:Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    check-cast v0, Landroid/widget/ArrayAdapter;

    .line 287
    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->clear()V

    .line 288
    invoke-virtual {v0, p1}, Landroid/widget/ArrayAdapter;->addAll(Ljava/util/Collection;)V

    .line 289
    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method public c(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 1

    .line 276
    new-instance v0, Ldef/-$$Lambda$bga$YYMLAdfdMiKUm3T7KiI8rUqEulE;

    invoke-direct {v0, p0, p2}, Ldef/-$$Lambda$bga$YYMLAdfdMiKUm3T7KiI8rUqEulE;-><init>(Ldef/bga;Landroid/content/DialogInterface$OnClickListener;)V

    invoke-direct {p0, p1, v0}, Ldef/bga;->a(Landroid/widget/ListAdapter;Landroid/widget/AdapterView$OnItemClickListener;)Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    move-result-object p1

    iput-object p1, p0, Ldef/bga;->cSm:Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    .line 281
    iget-object p1, p0, Ldef/bga;->cSm:Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;->setChoiceMode(I)V

    return-void
.end method

.method public c([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 5

    .line 257
    new-instance v0, Ldef/bga$b;

    iget-object v1, p0, Ldef/bga;->mContext:Landroid/content/Context;

    sget v2, Ldef/bga;->cSf:I

    sget v3, Ldef/bga;->cSh:I

    new-instance v4, Ljava/util/ArrayList;

    .line 258
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {v4, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {v0, v1, v2, v3, v4}, Ldef/bga$b;-><init>(Landroid/content/Context;IILjava/util/List;)V

    .line 259
    iget-object p1, p0, Ldef/bga;->cSs:Ldef/bgc;

    if-eqz p1, :cond_0

    .line 260
    iget-object p1, p0, Ldef/bga;->cSs:Ldef/bgc;

    iget p1, p1, Ldef/bgc;->themeColor:I

    invoke-virtual {v0, p1}, Ldef/bga$b;->nU(I)V

    .line 262
    :cond_0
    invoke-virtual {p0, v0, p2}, Ldef/bga;->c(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method

.method public eK(Z)V
    .locals 1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 135
    invoke-static {}, Ldef/bgc;->atT()Ldef/bgc;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    iput-object p1, p0, Ldef/bga;->cSs:Ldef/bgc;

    .line 136
    iget-object p1, p0, Ldef/bga;->cSs:Ldef/bgc;

    if-eqz p1, :cond_1

    iget-object p1, p0, Ldef/bga;->cSs:Ldef/bgc;

    iget p1, p1, Ldef/bgc;->themeColor:I

    if-eqz p1, :cond_1

    iget-object v0, p0, Ldef/bga;->cSs:Ldef/bgc;

    :cond_1
    iput-object v0, p0, Ldef/bga;->cSs:Ldef/bgc;

    return-void
.end method

.method public eM(Z)V
    .locals 0

    .line 553
    iput-boolean p1, p0, Ldef/bga;->cSt:Z

    return-void
.end method

.method public f(ILandroid/view/View;)V
    .locals 4

    if-nez p1, :cond_0

    if-eqz p2, :cond_2

    .line 186
    :cond_0
    iget-object v0, p0, Ldef/bga;->mInflater:Landroid/view/LayoutInflater;

    sget v1, Ldef/bfp$j;->prompt_dialog_view:I

    iget-object v2, p0, Ldef/bga;->cSj:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Ldef/bga;->cSl:Landroid/widget/FrameLayout;

    if-eqz p1, :cond_1

    .line 187
    iget-object p2, p0, Ldef/bga;->mInflater:Landroid/view/LayoutInflater;

    iget-object v0, p0, Ldef/bga;->cSl:Landroid/widget/FrameLayout;

    invoke-virtual {p2, p1, v0, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 188
    :cond_1
    iget-object p1, p0, Ldef/bga;->cSl:Landroid/widget/FrameLayout;

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    :cond_2
    return-void
.end method

.method public getButton(I)Landroid/widget/Button;
    .locals 0

    packed-switch p1, :pswitch_data_0

    const/4 p1, 0x0

    return-object p1

    .line 529
    :pswitch_0
    iget-object p1, p0, Ldef/bga;->mButtonPositive:Landroid/widget/Button;

    return-object p1

    .line 531
    :pswitch_1
    iget-object p1, p0, Ldef/bga;->mButtonNegative:Landroid/widget/Button;

    return-object p1

    .line 533
    :pswitch_2
    iget-object p1, p0, Ldef/bga;->mButtonNeutral:Landroid/widget/Button;

    return-object p1

    :pswitch_data_0
    .packed-switch -0x3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getListView()Landroid/widget/ListView;
    .locals 1

    .line 540
    iget-object v0, p0, Ldef/bga;->cSm:Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    return-object v0
.end method

.method public installContent()V
    .locals 2

    .line 140
    iget-object v0, p0, Ldef/bga;->mWindow:Landroid/view/Window;

    iget-object v1, p0, Ldef/bga;->mView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/Window;->setContentView(Landroid/view/View;)V

    .line 141
    invoke-direct {p0}, Ldef/bga;->setupView()V

    return-void
.end method

.method public nT(I)V
    .locals 1

    .line 451
    iget-object v0, p0, Ldef/bga;->mMessageView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 452
    iget-object v0, p0, Ldef/bga;->mMessageView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    :cond_0
    return-void
.end method

.method public o(Ljava/lang/CharSequence;)V
    .locals 4

    .line 149
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 150
    iget-object v0, p0, Ldef/bga;->mInflater:Landroid/view/LayoutInflater;

    sget v1, Ldef/bfp$j;->prompt_dialog_title:I

    iget-object v2, p0, Ldef/bga;->cSj:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ldef/bga;->mTitleView:Landroid/widget/TextView;

    .line 151
    iget-object v0, p0, Ldef/bga;->mTitleView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public p(Ljava/lang/CharSequence;)V
    .locals 4

    .line 168
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 169
    iget-object v0, p0, Ldef/bga;->mInflater:Landroid/view/LayoutInflater;

    sget v1, Ldef/bfp$j;->prompt_dialog_message:I

    iget-object v2, p0, Ldef/bga;->cSj:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/toolkit/widget/MaxScrollView;

    iput-object v0, p0, Ldef/bga;->cSk:Lcom/mimikko/mimikkoui/toolkit/widget/MaxScrollView;

    .line 170
    iget-object v0, p0, Ldef/bga;->cSk:Lcom/mimikko/mimikkoui/toolkit/widget/MaxScrollView;

    sget v1, Ldef/bfp$h;->dialog_text_message:I

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/MaxScrollView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ldef/bga;->mMessageView:Landroid/widget/TextView;

    .line 171
    invoke-direct {p0}, Ldef/bga;->atP()V

    .line 172
    iget-object v0, p0, Ldef/bga;->mMessageView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 173
    instance-of v0, p1, Landroid/text/Spannable;

    if-eqz v0, :cond_0

    .line 175
    move-object v0, p1

    check-cast v0, Landroid/text/Spannable;

    .line 176
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    const-class v1, Landroid/text/style/ClickableSpan;

    .line 175
    invoke-interface {v0, v3, p1, v1}, Landroid/text/Spannable;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/text/style/ClickableSpan;

    if-eqz p1, :cond_0

    .line 177
    array-length p1, p1

    if-lez p1, :cond_0

    .line 178
    iget-object p1, p0, Ldef/bga;->mMessageView:Landroid/widget/TextView;

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    :cond_0
    return-void
.end method

.method public setCheckedItem(I)V
    .locals 2

    .line 395
    iput p1, p0, Ldef/bga;->mCheckedItem:I

    .line 396
    iget-object v0, p0, Ldef/bga;->cSm:Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    if-eqz v0, :cond_0

    .line 397
    iget-object v0, p0, Ldef/bga;->cSm:Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;->setItemChecked(IZ)V

    .line 398
    iget-object v0, p0, Ldef/bga;->cSm:Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;->setSelection(I)V

    :cond_0
    return-void
.end method

.method public setMaxHeight(I)V
    .locals 0

    .line 145
    iput p1, p0, Ldef/bga;->mMaxHeight:I

    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .locals 2

    .line 544
    iget-object v0, p0, Ldef/bga;->mTitleView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 545
    iget-object v0, p0, Ldef/bga;->mTitleView:Landroid/widget/TextView;

    sget v1, Ldef/bfp$h;->dialog_text_title:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 546
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 548
    :cond_0
    invoke-virtual {p0, p1}, Ldef/bga;->o(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method
