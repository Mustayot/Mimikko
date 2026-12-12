.class public Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;
.super Landroid/view/View;
.source "SlideBar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$a;,
        Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;
    }
.end annotation


# instance fields
.field private cmG:I

.field private cmH:I

.field private cmI:I

.field private cmJ:Z

.field private cmK:Landroid/graphics/Rect;

.field private cmL:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$a;

.field private cmM:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cmN:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cmO:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

.field private index:I

.field private padding:I

.field private paint:Landroid/graphics/Paint;

.field private textSize:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 66
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 30
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->paint:Landroid/graphics/Paint;

    const/4 v0, -0x1

    .line 33
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->index:I

    const/high16 v0, -0x1000000

    .line 36
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmG:I

    const v0, -0xff01

    .line 39
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmH:I

    const v0, -0x333334

    .line 42
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmI:I

    .line 58
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmM:Ljava/util/List;

    .line 60
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmN:Ljava/util/List;

    .line 63
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;->DEFAULT:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmO:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    const/4 v0, 0x0

    .line 67
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 71
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 30
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->paint:Landroid/graphics/Paint;

    const/4 v0, -0x1

    .line 33
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->index:I

    const/high16 v0, -0x1000000

    .line 36
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmG:I

    const v0, -0xff01

    .line 39
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmH:I

    const v0, -0x333334

    .line 42
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmI:I

    .line 58
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmM:Ljava/util/List;

    .line 60
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmN:Ljava/util/List;

    .line 63
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;->DEFAULT:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmO:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    .line 72
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 76
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 30
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3}, Landroid/graphics/Paint;-><init>()V

    iput-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->paint:Landroid/graphics/Paint;

    const/4 p3, -0x1

    .line 33
    iput p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->index:I

    const/high16 p3, -0x1000000

    .line 36
    iput p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmG:I

    const p3, -0xff01

    .line 39
    iput p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmH:I

    const p3, -0x333334

    .line 42
    iput p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmI:I

    .line 58
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmM:Ljava/util/List;

    .line 60
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmN:Ljava/util/List;

    .line 63
    sget-object p3, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;->DEFAULT:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    iput-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmO:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    .line 77
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private br(II)I
    .locals 2

    .line 197
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 198
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    const/high16 v1, 0x40000000    # 2.0f

    if-ne v0, v1, :cond_0

    move p2, p1

    goto :goto_0

    :cond_0
    const/high16 v1, -0x80000000

    if-ne v0, v1, :cond_1

    .line 202
    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p2

    :cond_1
    :goto_0
    return p2
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    .line 82
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x40800000    # 4.0f

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->padding:I

    .line 84
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmK:Landroid/graphics/Rect;

    .line 86
    sget-object v0, Lcom/android/launcher3/ba$s;->SlideBar:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 88
    :try_start_0
    sget p2, Lcom/android/launcher3/ba$s;->SlideBar_slideBar_capital_interval:I

    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->padding:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->padding:I

    .line 89
    sget p2, Lcom/android/launcher3/ba$s;->SlideBar_android_textSize:I

    const/4 v0, 0x2

    const/high16 v1, 0x41800000    # 16.0f

    .line 91
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    .line 90
    invoke-static {v0, v1, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    .line 89
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->textSize:I

    .line 92
    sget p2, Lcom/android/launcher3/ba$s;->SlideBar_android_textColor:I

    const/high16 v0, -0x1000000

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmG:I

    .line 93
    sget p2, Lcom/android/launcher3/ba$s;->SlideBar_slideBar_chooseTextColor:I

    const v0, -0xff01

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmH:I

    .line 94
    sget p2, Lcom/android/launcher3/ba$s;->SlideBar_slideBar_chooseBackgroundColor:I

    const v0, -0x333334

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmI:I

    .line 96
    sget p2, Lcom/android/launcher3/ba$s;->SlideBar_slideBar_style:I

    const/4 v0, 0x0

    .line 97
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    .line 96
    invoke-static {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;->access$000(I)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    move-result-object p2

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmO:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 99
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    :catchall_0
    move-exception p2

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 100
    throw p2
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 316
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmM:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    int-to-float v1, v1

    mul-float v0, v0, v1

    float-to-int v0, v0

    .line 318
    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->index:I

    .line 320
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v2, 0x0

    const/4 v3, 0x1

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_0

    .line 336
    :pswitch_0
    iput-boolean v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmJ:Z

    if-eq v0, v1, :cond_3

    if-ltz v0, :cond_3

    .line 337
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmM:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_3

    .line 338
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->index:I

    .line 339
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmL:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$a;

    if-eqz p1, :cond_0

    .line 341
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmL:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$a;

    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmJ:Z

    int-to-float v0, v0

    add-float/2addr v0, v2

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmM:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    invoke-interface {p1, v1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$a;->a(ZF)V

    .line 343
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->invalidate()V

    goto :goto_0

    :pswitch_1
    const/4 p1, 0x0

    .line 349
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmJ:Z

    if-ltz v0, :cond_1

    .line 350
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmM:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_1

    .line 351
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmL:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$a;

    if-eqz p1, :cond_1

    .line 353
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmL:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$a;

    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmJ:Z

    int-to-float v0, v0

    add-float/2addr v0, v2

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmM:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    invoke-interface {p1, v1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$a;->a(ZF)V

    :cond_1
    const/4 p1, -0x1

    .line 356
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->index:I

    .line 357
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->invalidate()V

    goto :goto_0

    .line 323
    :pswitch_2
    iput-boolean v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmJ:Z

    if-eq v0, v1, :cond_3

    if-ltz v0, :cond_3

    .line 324
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmM:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_3

    .line 325
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->index:I

    .line 326
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmL:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$a;

    if-eqz p1, :cond_2

    .line 328
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmL:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$a;

    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmJ:Z

    int-to-float v0, v0

    add-float/2addr v0, v2

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmM:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    invoke-interface {p1, v1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$a;->a(ZF)V

    .line 330
    :cond_2
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->invalidate()V

    :cond_3
    :goto_0
    return v3

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getLetters()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 145
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmM:Ljava/util/List;

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    .line 209
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 211
    iget-object v1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmM:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-gtz v1, :cond_0

    return-void

    .line 215
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->getWidth()I

    move-result v8

    .line 216
    invoke-virtual/range {p0 .. p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->getHeight()I

    move-result v9

    .line 219
    iget-object v1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmM:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v10

    .line 221
    div-int v11, v9, v10

    .line 223
    iget-boolean v1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmJ:Z

    const/high16 v12, 0x40000000    # 2.0f

    const/4 v13, 0x1

    if-eqz v1, :cond_3

    iget v1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmI:I

    if-eqz v1, :cond_3

    iget-object v1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmO:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    sget-object v2, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;->NONE:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    if-eq v1, v2, :cond_3

    .line 225
    iget-object v1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v13}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 226
    iget-object v1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->paint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmI:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 227
    iget-object v1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmO:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    sget-object v2, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;->CIRCLE:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    if-ne v1, v2, :cond_1

    .line 229
    invoke-static {v8, v11}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    .line 230
    invoke-static {v8, v11}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v2, v2

    .line 231
    new-instance v3, Landroid/graphics/RectF;

    sub-float/2addr v1, v2

    div-float/2addr v1, v12

    iget v2, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->index:I

    mul-int v2, v2, v11

    int-to-float v2, v2

    int-to-float v4, v11

    add-float/2addr v4, v1

    iget v5, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->index:I

    mul-int v5, v5, v11

    add-int/2addr v5, v11

    int-to-float v5, v5

    invoke-direct {v3, v1, v2, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v4, 0x0

    const/high16 v5, 0x43b40000    # 360.0f

    const/4 v6, 0x1

    iget-object v9, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move-object v2, v3

    move v3, v4

    move v4, v5

    move v5, v6

    move-object v6, v9

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    goto :goto_0

    .line 238
    :cond_1
    iget-object v1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmO:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    sget-object v2, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;->STRETCH:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    const/4 v14, 0x0

    if-ne v1, v2, :cond_2

    .line 240
    new-instance v2, Landroid/graphics/RectF;

    int-to-float v1, v8

    iget v3, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->index:I

    mul-int v3, v3, v11

    int-to-float v3, v3

    invoke-direct {v2, v14, v14, v1, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v3, 0x0

    const/high16 v4, 0x43b40000    # 360.0f

    const/4 v5, 0x1

    iget-object v6, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    goto :goto_0

    .line 249
    :cond_2
    new-instance v2, Landroid/graphics/RectF;

    int-to-float v15, v8

    int-to-float v1, v11

    invoke-direct {v2, v14, v14, v15, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v3, 0x43340000    # 180.0f

    const/high16 v4, 0x43340000    # 180.0f

    const/4 v5, 0x1

    iget-object v6, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 256
    new-instance v1, Landroid/graphics/RectF;

    div-int/lit8 v2, v11, 0x2

    int-to-float v3, v2

    sub-int v2, v9, v2

    int-to-float v2, v2

    invoke-direct {v1, v14, v3, v15, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 262
    new-instance v2, Landroid/graphics/RectF;

    sub-int v1, v9, v11

    int-to-float v1, v1

    int-to-float v3, v9

    invoke-direct {v2, v14, v1, v15, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v3, 0x0

    iget-object v6, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    :cond_3
    :goto_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v10, :cond_6

    .line 277
    iget-object v3, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 278
    iget-object v3, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 280
    iget-object v3, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v13}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 282
    iget-object v3, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->paint:Landroid/graphics/Paint;

    iget v4, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->textSize:I

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 284
    iget-object v3, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmM:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 285
    iget-object v4, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmN:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 287
    iget-object v3, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->paint:Landroid/graphics/Paint;

    iget v4, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmH:I

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_2

    .line 290
    :cond_4
    iget-object v3, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->paint:Landroid/graphics/Paint;

    iget v4, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmG:I

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 293
    :goto_2
    iget-boolean v3, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmJ:Z

    if-eqz v3, :cond_5

    .line 295
    iget-object v3, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v13}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    goto :goto_3

    .line 297
    :cond_5
    iget-object v3, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 301
    :goto_3
    div-int/lit8 v3, v8, 0x2

    int-to-float v3, v3

    add-int/lit8 v4, v2, 0x1

    mul-int v5, v11, v4

    int-to-float v5, v5

    .line 302
    iget-object v6, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->paint:Landroid/graphics/Paint;

    iget-object v9, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmM:Ljava/util/List;

    invoke-interface {v9, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v6, v9}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v6

    div-float/2addr v6, v12

    sub-float/2addr v5, v6

    .line 304
    iget-object v6, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmM:Ljava/util/List;

    invoke-interface {v6, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v6, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v2, v3, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 306
    iget-object v2, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->reset()V

    move v2, v4

    goto :goto_1

    :cond_6
    return-void
.end method

.method protected onMeasure(II)V
    .locals 5

    .line 173
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 175
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmM:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-gtz v0, :cond_0

    return-void

    .line 179
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->paint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->textSize:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 180
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->paint:Landroid/graphics/Paint;

    const-string v1, "#"

    const/4 v2, 0x0

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmK:Landroid/graphics/Rect;

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 181
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmK:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->padding:I

    add-int/2addr v0, v1

    .line 182
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmK:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->padding:I

    add-int/2addr v1, v2

    .line 184
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->getPaddingLeft()I

    move-result v2

    add-int/2addr v2, v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->getPaddingRight()I

    move-result v0

    add-int/2addr v2, v0

    .line 185
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->getPaddingTop()I

    move-result v0

    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmM:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    mul-int v1, v1, v3

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->getPaddingBottom()I

    move-result v1

    add-int/2addr v0, v1

    .line 187
    invoke-direct {p0, p1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->br(II)I

    move-result p1

    .line 188
    invoke-direct {p0, p2, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->br(II)I

    move-result p2

    .line 190
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->setMeasuredDimension(II)V

    return-void
.end method

.method public setChooseBacegroundColor(I)V
    .locals 0

    .line 124
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmI:I

    return-void
.end method

.method public setChooseChosenStyle(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmO:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    return-void
.end method

.method public setChooseColor(I)V
    .locals 0

    .line 116
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmH:I

    return-void
.end method

.method public setDefaultColor(I)V
    .locals 0

    .line 108
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmG:I

    return-void
.end method

.method public setHighlightLetters(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 166
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmN:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 167
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmN:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 168
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->invalidate()V

    return-void
.end method

.method public setLetters(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 153
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmM:Ljava/util/List;

    .line 154
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->requestLayout()V

    return-void
.end method

.method public setOnTouchLetterChangeListenner(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$a;)V
    .locals 0

    .line 162
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->cmL:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$a;

    return-void
.end method

.method public setTextSize(I)V
    .locals 0

    .line 140
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->textSize:I

    return-void
.end method
