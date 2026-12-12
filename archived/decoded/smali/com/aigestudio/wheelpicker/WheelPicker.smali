.class public Lcom/aigestudio/wheelpicker/WheelPicker;
.super Landroid/view/View;
.source "WheelPicker.java"

# interfaces
.implements Lcom/aigestudio/wheelpicker/b;
.implements Lcom/aigestudio/wheelpicker/c;
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/aigestudio/wheelpicker/WheelPicker$b;,
        Lcom/aigestudio/wheelpicker/WheelPicker$a;
    }
.end annotation


# static fields
.field public static final ALIGN_CENTER:I = 0x0

.field public static final ALIGN_LEFT:I = 0x1

.field public static final ALIGN_RIGHT:I = 0x2

.field public static final SCROLL_STATE_DRAGGING:I = 0x1

.field public static final SCROLL_STATE_IDLE:I = 0x0

.field private static final TAG:Ljava/lang/String; = "WheelPicker"

.field public static final cR:I = 0x2


# instance fields
.field private cS:Landroid/view/VelocityTracker;

.field private cT:Lcom/aigestudio/wheelpicker/WheelPicker$a;

.field private cU:Lcom/aigestudio/wheelpicker/WheelPicker$b;

.field private cV:Landroid/graphics/Rect;

.field private cW:Landroid/graphics/Rect;

.field private cX:Landroid/graphics/Rect;

.field private cY:Landroid/graphics/Rect;

.field private cZ:Landroid/graphics/Camera;

.field private dA:I

.field private dB:I

.field private dC:I

.field private dD:I

.field private dE:I

.field private dF:I

.field private dG:I

.field private dH:I

.field private dI:Z

.field private dJ:Z

.field private dK:Z

.field private dL:Z

.field private dM:Z

.field private dN:Z

.field private dO:Z

.field private dP:Z

.field private dQ:Z

.field private da:Landroid/graphics/Matrix;

.field private dc:Landroid/graphics/Matrix;

.field private dd:Ljava/lang/String;

.field private de:I

.field private df:I

.field private dg:I

.field private dh:I

.field private di:I

.field private dj:I

.field private dk:I

.field private dl:I

.field private dm:I

.field private do:I

.field private dp:I

.field private dq:I

.field private dt:I

.field private du:I

.field private dv:I

.field private dw:I

.field private dx:I

.field private dy:I

.field private dz:I

.field private mData:Ljava/util/List;

.field private final mHandler:Landroid/os/Handler;

.field private mIndicatorColor:I

.field private mMaximumVelocity:I

.field private mMinimumVelocity:I

.field private mPaint:Landroid/graphics/Paint;

.field private mScroller:Landroid/widget/Scroller;

.field private mTouchSlop:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 280
    invoke-direct {p0, p1, v0}, Lcom/aigestudio/wheelpicker/WheelPicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    .line 284
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 56
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mHandler:Landroid/os/Handler;

    const/16 v0, 0x32

    .line 188
    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mMinimumVelocity:I

    const/16 v0, 0x1f40

    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mMaximumVelocity:I

    const/16 v0, 0x8

    .line 223
    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mTouchSlop:I

    .line 286
    sget-object v0, Lcom/aigestudio/wheelpicker/d$g;->WheelPicker:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 287
    sget p2, Lcom/aigestudio/wheelpicker/d$g;->WheelPicker_wheel_data:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    .line 288
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    if-nez p2, :cond_0

    sget p2, Lcom/aigestudio/wheelpicker/d$a;->WheelArrayDefault:I

    .line 289
    :cond_0
    invoke-virtual {v1, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    .line 288
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    iput-object p2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mData:Ljava/util/List;

    .line 290
    sget p2, Lcom/aigestudio/wheelpicker/d$g;->WheelPicker_wheel_item_text_size:I

    .line 291
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/aigestudio/wheelpicker/d$c;->WheelItemTextSize:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 290
    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dl:I

    .line 292
    sget p2, Lcom/aigestudio/wheelpicker/d$g;->WheelPicker_wheel_visible_item_count:I

    const/4 v1, 0x7

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->de:I

    .line 293
    sget p2, Lcom/aigestudio/wheelpicker/d$g;->WheelPicker_wheel_selected_item_position:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dw:I

    .line 294
    sget p2, Lcom/aigestudio/wheelpicker/d$g;->WheelPicker_wheel_same_width:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dI:Z

    .line 295
    sget p2, Lcom/aigestudio/wheelpicker/d$g;->WheelPicker_wheel_maximum_width_text_position:I

    const/4 v1, -0x1

    .line 296
    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dF:I

    .line 297
    sget p2, Lcom/aigestudio/wheelpicker/d$g;->WheelPicker_wheel_maximum_width_text:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dd:Ljava/lang/String;

    .line 298
    sget p2, Lcom/aigestudio/wheelpicker/d$g;->WheelPicker_wheel_selected_item_text_color:I

    .line 299
    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dk:I

    .line 300
    sget p2, Lcom/aigestudio/wheelpicker/d$g;->WheelPicker_wheel_item_text_color:I

    const v1, -0x777778

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dj:I

    .line 301
    sget p2, Lcom/aigestudio/wheelpicker/d$g;->WheelPicker_wheel_item_space:I

    .line 302
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/aigestudio/wheelpicker/d$c;->WheelItemSpace:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 301
    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dp:I

    .line 303
    sget p2, Lcom/aigestudio/wheelpicker/d$g;->WheelPicker_wheel_cyclic:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dM:Z

    .line 304
    sget p2, Lcom/aigestudio/wheelpicker/d$g;->WheelPicker_wheel_indicator:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dJ:Z

    .line 305
    sget p2, Lcom/aigestudio/wheelpicker/d$g;->WheelPicker_wheel_indicator_color:I

    const v1, -0x11cccd

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mIndicatorColor:I

    .line 306
    sget p2, Lcom/aigestudio/wheelpicker/d$g;->WheelPicker_wheel_indicator_size:I

    .line 307
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/aigestudio/wheelpicker/d$c;->WheelIndicatorSize:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 306
    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dm:I

    .line 308
    sget p2, Lcom/aigestudio/wheelpicker/d$g;->WheelPicker_wheel_curtain:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dK:Z

    .line 309
    sget p2, Lcom/aigestudio/wheelpicker/d$g;->WheelPicker_wheel_curtain_color:I

    const v1, -0x77000001

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->do:I

    .line 310
    sget p2, Lcom/aigestudio/wheelpicker/d$g;->WheelPicker_wheel_atmospheric:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dL:Z

    .line 311
    sget p2, Lcom/aigestudio/wheelpicker/d$g;->WheelPicker_wheel_curved:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dN:Z

    .line 312
    sget p2, Lcom/aigestudio/wheelpicker/d$g;->WheelPicker_wheel_item_align:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dq:I

    .line 313
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 317
    invoke-direct {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->aK()V

    .line 319
    new-instance p1, Landroid/graphics/Paint;

    const/16 p2, 0x45

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    .line 320
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    iget p2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dl:I

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 324
    invoke-direct {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->aM()V

    .line 328
    invoke-direct {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->aL()V

    .line 330
    new-instance p1, Landroid/widget/Scroller;

    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mScroller:Landroid/widget/Scroller;

    .line 332
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 p2, 0x4

    if-lt p1, p2, :cond_1

    .line 333
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    .line 334
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result p2

    iput p2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mMinimumVelocity:I

    .line 335
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result p2

    iput p2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mMaximumVelocity:I

    .line 336
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mTouchSlop:I

    .line 338
    :cond_1
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cV:Landroid/graphics/Rect;

    .line 340
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cW:Landroid/graphics/Rect;

    .line 341
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cX:Landroid/graphics/Rect;

    .line 343
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cY:Landroid/graphics/Rect;

    .line 345
    new-instance p1, Landroid/graphics/Camera;

    invoke-direct {p1}, Landroid/graphics/Camera;-><init>()V

    iput-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cZ:Landroid/graphics/Camera;

    .line 347
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->da:Landroid/graphics/Matrix;

    .line 348
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dc:Landroid/graphics/Matrix;

    return-void
.end method

.method private a(III)I
    .locals 1

    const/high16 v0, 0x40000000    # 2.0f

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/high16 v0, -0x80000000

    if-ne p1, v0, :cond_1

    .line 440
    invoke-static {p3, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    goto :goto_0

    :cond_1
    move p2, p3

    :goto_0
    return p2
.end method

.method private aK()V
    .locals 2

    .line 352
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->de:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_1

    .line 357
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->de:I

    rem-int/2addr v0, v1

    if-nez v0, :cond_0

    .line 358
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->de:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->de:I

    .line 359
    :cond_0
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->de:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->df:I

    .line 360
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->df:I

    div-int/2addr v0, v1

    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dg:I

    return-void

    .line 353
    :cond_1
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "Wheel\'s visible item count can not be less than 2!"

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private aL()V
    .locals 3

    const/4 v0, 0x0

    .line 364
    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->di:I

    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dh:I

    .line 365
    iget-boolean v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dI:Z

    if-eqz v1, :cond_0

    .line 366
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mData:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dh:I

    goto :goto_1

    .line 367
    :cond_0
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dF:I

    invoke-direct {p0, v0}, Lcom/aigestudio/wheelpicker/WheelPicker;->l(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 368
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mData:Ljava/util/List;

    iget v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dF:I

    .line 369
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dh:I

    goto :goto_1

    .line 370
    :cond_1
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dd:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 371
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dd:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dh:I

    goto :goto_1

    .line 373
    :cond_2
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 374
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 375
    iget-object v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    float-to-int v1, v1

    .line 376
    iget v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dh:I

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dh:I

    goto :goto_0

    .line 379
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    .line 380
    iget v1, v0, Landroid/graphics/Paint$FontMetrics;->bottom:F

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->top:F

    sub-float/2addr v1, v0

    float-to-int v0, v1

    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->di:I

    return-void
.end method

.method private aM()V
    .locals 2

    .line 384
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dq:I

    packed-switch v0, :pswitch_data_0

    .line 392
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    goto :goto_0

    .line 389
    :pswitch_0
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    goto :goto_0

    .line 386
    :pswitch_1
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private aN()V
    .locals 3

    .line 484
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dq:I

    packed-switch v0, :pswitch_data_0

    .line 492
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dA:I

    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dC:I

    goto :goto_0

    .line 489
    :pswitch_0
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cV:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dC:I

    goto :goto_0

    .line 486
    :pswitch_1
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cV:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dC:I

    .line 495
    :goto_0
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dB:I

    int-to-float v0, v0

    iget-object v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->ascent()F

    move-result v1

    iget-object v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->descent()F

    move-result v2

    add-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dD:I

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private aO()V
    .locals 3

    .line 499
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dw:I

    iget v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dt:I

    mul-int v0, v0, v1

    .line 500
    iget-boolean v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dM:Z

    if-eqz v1, :cond_0

    const/high16 v1, -0x80000000

    goto :goto_0

    :cond_0
    iget v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dt:I

    neg-int v1, v1

    iget-object v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mData:Ljava/util/List;

    .line 501
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    mul-int v1, v1, v2

    add-int/2addr v1, v0

    :goto_0
    iput v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dy:I

    .line 502
    iget-boolean v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dM:Z

    if-eqz v1, :cond_1

    const v0, 0x7fffffff

    :cond_1
    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dz:I

    return-void
.end method

.method private aP()V
    .locals 7

    .line 506
    iget-boolean v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dJ:Z

    if-nez v0, :cond_0

    return-void

    .line 507
    :cond_0
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dm:I

    div-int/lit8 v0, v0, 0x2

    .line 508
    iget v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dB:I

    iget v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->du:I

    add-int/2addr v1, v2

    .line 509
    iget v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dB:I

    iget v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->du:I

    sub-int/2addr v2, v3

    .line 510
    iget-object v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cW:Landroid/graphics/Rect;

    iget-object v4, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cV:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->left:I

    sub-int v5, v1, v0

    iget-object v6, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cV:Landroid/graphics/Rect;

    iget v6, v6, Landroid/graphics/Rect;->right:I

    add-int/2addr v1, v0

    invoke-virtual {v3, v4, v5, v6, v1}, Landroid/graphics/Rect;->set(IIII)V

    .line 512
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cX:Landroid/graphics/Rect;

    iget-object v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cV:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    sub-int v4, v2, v0

    iget-object v5, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cV:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->right:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method private aQ()V
    .locals 6

    .line 517
    iget-boolean v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dK:Z

    if-nez v0, :cond_0

    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dk:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return-void

    .line 518
    :cond_0
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cY:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cV:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    iget v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dB:I

    iget v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->du:I

    sub-int/2addr v2, v3

    iget-object v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cV:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->right:I

    iget v4, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dB:I

    iget v5, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->du:I

    add-int/2addr v4, v5

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method private l(I)Z
    .locals 1

    if-ltz p1, :cond_0

    .line 664
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private m(I)I
    .locals 4

    int-to-double v0, p1

    .line 668
    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    iget p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dv:I

    int-to-double v2, p1

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    double-to-int p1, v0

    return p1
.end method

.method private n(I)I
    .locals 6

    .line 672
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dv:I

    int-to-double v0, v0

    int-to-double v2, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    iget p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dv:I

    int-to-double v4, p1

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v4

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v0, v2

    double-to-int p1, v0

    return p1
.end method

.method private o(I)I
    .locals 2

    .line 759
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iget v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->du:I

    if-le v0, v1, :cond_1

    .line 760
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dE:I

    if-gez v0, :cond_0

    .line 761
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dt:I

    neg-int v0, v0

    sub-int/2addr v0, p1

    return v0

    .line 763
    :cond_0
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dt:I

    sub-int/2addr v0, p1

    return v0

    :cond_1
    neg-int p1, p1

    return p1
.end method


# virtual methods
.method public aE()Z
    .locals 1

    .line 813
    iget-boolean v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dM:Z

    return v0
.end method

.method public aF()Z
    .locals 1

    .line 883
    iget-boolean v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dI:Z

    return v0
.end method

.method public aG()Z
    .locals 1

    .line 980
    iget-boolean v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dJ:Z

    return v0
.end method

.method public aH()Z
    .locals 1

    .line 1015
    iget-boolean v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dK:Z

    return v0
.end method

.method public aI()Z
    .locals 1

    .line 1037
    iget-boolean v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dL:Z

    return v0
.end method

.method public aJ()Z
    .locals 1

    .line 1042
    iget-boolean v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dN:Z

    return v0
.end method

.method public getCurrentItemPosition()I
    .locals 1

    .line 847
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dx:I

    return v0
.end method

.method public getCurtainColor()I
    .locals 1

    .line 1020
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->do:I

    return v0
.end method

.method public getData()Ljava/util/List;
    .locals 1

    .line 852
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mData:Ljava/util/List;

    return-object v0
.end method

.method public getIndicatorColor()I
    .locals 1

    .line 997
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mIndicatorColor:I

    return v0
.end method

.method public getIndicatorSize()I
    .locals 1

    .line 985
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dm:I

    return v0
.end method

.method public getItemAlign()I
    .locals 1

    .line 1054
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dq:I

    return v0
.end method

.method public getItemSpace()I
    .locals 1

    .line 961
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dp:I

    return v0
.end method

.method public getItemTextColor()I
    .locals 1

    .line 936
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dj:I

    return v0
.end method

.method public getItemTextSize()I
    .locals 1

    .line 947
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dl:I

    return v0
.end method

.method public getMaximumWidthText()Ljava/lang/String;
    .locals 1

    .line 893
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dd:Ljava/lang/String;

    return-object v0
.end method

.method public getMaximumWidthTextPosition()I
    .locals 1

    .line 908
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dF:I

    return v0
.end method

.method public getSelectedItemPosition()I
    .locals 1

    .line 830
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dw:I

    return v0
.end method

.method public getSelectedItemTextColor()I
    .locals 1

    .line 924
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dk:I

    return v0
.end method

.method public getTypeface()Landroid/graphics/Typeface;
    .locals 1

    .line 1067
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    if-eqz v0, :cond_0

    .line 1068
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getVisibleItemCount()I
    .locals 1

    .line 801
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->de:I

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    .line 524
    iget-object v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->cU:Lcom/aigestudio/wheelpicker/WheelPicker$b;

    if-eqz v1, :cond_0

    .line 525
    iget-object v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->cU:Lcom/aigestudio/wheelpicker/WheelPicker$b;

    iget v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dE:I

    invoke-interface {v1, v2}, Lcom/aigestudio/wheelpicker/WheelPicker$b;->p(I)V

    .line 526
    :cond_0
    iget v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dE:I

    neg-int v1, v1

    iget v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dt:I

    div-int/2addr v1, v2

    iget v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dg:I

    sub-int v8, v1, v2

    .line 527
    iget v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dw:I

    add-int/2addr v1, v8

    .line 528
    iget v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dg:I

    neg-int v2, v2

    move v9, v1

    move v10, v2

    .line 529
    :goto_0
    iget v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dw:I

    add-int/2addr v1, v8

    iget v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->df:I

    add-int/2addr v1, v2

    if-ge v9, v1, :cond_11

    const-string v1, ""

    .line 532
    iget-boolean v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dM:Z

    if-eqz v2, :cond_2

    .line 533
    iget-object v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mData:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    rem-int v1, v9, v1

    if-gez v1, :cond_1

    .line 534
    iget-object v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mData:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v1, v2

    .line 535
    :cond_1
    iget-object v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mData:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 537
    :cond_2
    invoke-direct {v0, v9}, Lcom/aigestudio/wheelpicker/WheelPicker;->l(I)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 538
    iget-object v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mData:Ljava/util/List;

    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 540
    :cond_3
    :goto_1
    iget-object v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    iget v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dj:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 541
    iget-object v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 542
    iget v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dD:I

    iget v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dt:I

    mul-int v3, v3, v10

    add-int/2addr v2, v3

    iget v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dE:I

    iget v4, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dt:I

    rem-int/2addr v3, v4

    add-int/2addr v2, v3

    .line 546
    iget-boolean v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dN:Z

    const/high16 v5, 0x3f800000    # 1.0f

    if-eqz v3, :cond_8

    .line 549
    iget v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dD:I

    iget v11, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dD:I

    sub-int/2addr v11, v2

    invoke-static {v11}, Ljava/lang/Math;->abs(I)I

    move-result v11

    sub-int/2addr v3, v11

    iget-object v11, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->cV:Landroid/graphics/Rect;

    iget v11, v11, Landroid/graphics/Rect;->top:I

    sub-int/2addr v3, v11

    int-to-float v3, v3

    mul-float v3, v3, v5

    iget v11, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dD:I

    iget-object v12, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->cV:Landroid/graphics/Rect;

    iget v12, v12, Landroid/graphics/Rect;->top:I

    sub-int/2addr v11, v12

    int-to-float v11, v11

    div-float/2addr v3, v11

    .line 555
    iget v11, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dD:I

    if-le v2, v11, :cond_4

    const/4 v11, 0x1

    goto :goto_2

    .line 557
    :cond_4
    iget v11, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dD:I

    if-ge v2, v11, :cond_5

    const/4 v11, -0x1

    goto :goto_2

    :cond_5
    const/4 v11, 0x0

    :goto_2
    sub-float v3, v5, v3

    neg-float v3, v3

    const/high16 v12, 0x42b40000    # 90.0f

    mul-float v3, v3, v12

    int-to-float v11, v11

    mul-float v3, v3, v11

    const/high16 v11, -0x3d4c0000    # -90.0f

    cmpg-float v13, v3, v11

    if-gez v13, :cond_6

    const/high16 v3, -0x3d4c0000    # -90.0f

    :cond_6
    cmpl-float v11, v3, v12

    if-lez v11, :cond_7

    const/high16 v3, 0x42b40000    # 90.0f

    :cond_7
    float-to-int v11, v3

    .line 563
    invoke-direct {v0, v11}, Lcom/aigestudio/wheelpicker/WheelPicker;->m(I)I

    move-result v12

    .line 565
    iget v13, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dA:I

    .line 566
    iget v14, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dq:I

    packed-switch v14, :pswitch_data_0

    goto :goto_3

    .line 571
    :pswitch_0
    iget-object v13, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->cV:Landroid/graphics/Rect;

    iget v13, v13, Landroid/graphics/Rect;->right:I

    goto :goto_3

    .line 568
    :pswitch_1
    iget-object v13, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->cV:Landroid/graphics/Rect;

    iget v13, v13, Landroid/graphics/Rect;->left:I

    .line 574
    :goto_3
    iget v14, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dB:I

    sub-int/2addr v14, v12

    .line 576
    iget-object v15, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->cZ:Landroid/graphics/Camera;

    invoke-virtual {v15}, Landroid/graphics/Camera;->save()V

    .line 577
    iget-object v15, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->cZ:Landroid/graphics/Camera;

    invoke-virtual {v15, v3}, Landroid/graphics/Camera;->rotateX(F)V

    .line 578
    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->cZ:Landroid/graphics/Camera;

    iget-object v15, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->da:Landroid/graphics/Matrix;

    invoke-virtual {v3, v15}, Landroid/graphics/Camera;->getMatrix(Landroid/graphics/Matrix;)V

    .line 579
    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->cZ:Landroid/graphics/Camera;

    invoke-virtual {v3}, Landroid/graphics/Camera;->restore()V

    .line 580
    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->da:Landroid/graphics/Matrix;

    neg-int v15, v13

    int-to-float v15, v15

    neg-int v6, v14

    int-to-float v6, v6

    invoke-virtual {v3, v15, v6}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    .line 581
    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->da:Landroid/graphics/Matrix;

    int-to-float v13, v13

    int-to-float v14, v14

    invoke-virtual {v3, v13, v14}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 583
    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->cZ:Landroid/graphics/Camera;

    invoke-virtual {v3}, Landroid/graphics/Camera;->save()V

    .line 584
    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->cZ:Landroid/graphics/Camera;

    invoke-direct {v0, v11}, Lcom/aigestudio/wheelpicker/WheelPicker;->n(I)I

    move-result v11

    int-to-float v11, v11

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v4, v11}, Landroid/graphics/Camera;->translate(FFF)V

    .line 585
    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->cZ:Landroid/graphics/Camera;

    iget-object v4, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dc:Landroid/graphics/Matrix;

    invoke-virtual {v3, v4}, Landroid/graphics/Camera;->getMatrix(Landroid/graphics/Matrix;)V

    .line 586
    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->cZ:Landroid/graphics/Camera;

    invoke-virtual {v3}, Landroid/graphics/Camera;->restore()V

    .line 587
    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dc:Landroid/graphics/Matrix;

    invoke-virtual {v3, v15, v6}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    .line 588
    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dc:Landroid/graphics/Matrix;

    invoke-virtual {v3, v13, v14}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 590
    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->da:Landroid/graphics/Matrix;

    iget-object v4, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dc:Landroid/graphics/Matrix;

    invoke-virtual {v3, v4}, Landroid/graphics/Matrix;->postConcat(Landroid/graphics/Matrix;)Z

    goto :goto_4

    :cond_8
    const/4 v12, 0x0

    .line 592
    :goto_4
    iget-boolean v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dL:Z

    if-eqz v3, :cond_a

    .line 593
    iget v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dD:I

    iget v4, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dD:I

    sub-int/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    sub-int/2addr v3, v4

    int-to-float v3, v3

    mul-float v3, v3, v5

    iget v4, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dD:I

    int-to-float v4, v4

    div-float/2addr v3, v4

    const/high16 v4, 0x437f0000    # 255.0f

    mul-float v3, v3, v4

    float-to-int v6, v3

    if-gez v6, :cond_9

    const/4 v6, 0x0

    .line 596
    :cond_9
    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 600
    :cond_a
    iget-boolean v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dN:Z

    if-eqz v3, :cond_b

    iget v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dD:I

    sub-int/2addr v2, v12

    .line 604
    :cond_b
    iget v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dk:I

    const/4 v4, -0x1

    if-eq v3, v4, :cond_e

    .line 605
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 606
    iget-boolean v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dN:Z

    if-eqz v3, :cond_c

    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->da:Landroid/graphics/Matrix;

    invoke-virtual {v7, v3}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    .line 607
    :cond_c
    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->cY:Landroid/graphics/Rect;

    sget-object v4, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;

    invoke-virtual {v7, v3, v4}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/Rect;Landroid/graphics/Region$Op;)Z

    .line 608
    iget v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dC:I

    int-to-float v3, v3

    int-to-float v2, v2

    iget-object v4, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v3, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 609
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 611
    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    iget v4, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dk:I

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 612
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 613
    iget-boolean v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dN:Z

    if-eqz v3, :cond_d

    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->da:Landroid/graphics/Matrix;

    invoke-virtual {v7, v3}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    .line 614
    :cond_d
    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->cY:Landroid/graphics/Rect;

    invoke-virtual {v7, v3}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/Rect;)Z

    .line 615
    iget v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dC:I

    int-to-float v3, v3

    iget-object v4, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v3, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 616
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_5

    .line 618
    :cond_e
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 619
    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->cV:Landroid/graphics/Rect;

    invoke-virtual {v7, v3}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/Rect;)Z

    .line 620
    iget-boolean v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dN:Z

    if-eqz v3, :cond_f

    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->da:Landroid/graphics/Matrix;

    invoke-virtual {v7, v3}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    .line 621
    :cond_f
    iget v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dC:I

    int-to-float v3, v3

    int-to-float v2, v2

    iget-object v4, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v3, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 622
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 624
    :goto_5
    iget-boolean v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dQ:Z

    if-eqz v1, :cond_10

    .line 625
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 626
    iget-object v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->cV:Landroid/graphics/Rect;

    invoke-virtual {v7, v1}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/Rect;)Z

    .line 627
    iget-object v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    const v2, -0x11cccd

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 628
    iget v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dB:I

    iget v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dt:I

    mul-int v2, v2, v10

    add-int v11, v1, v2

    .line 629
    iget-object v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->cV:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v2, v1

    int-to-float v5, v11

    iget-object v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->cV:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->right:I

    int-to-float v4, v1

    iget-object v6, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v3, v5

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 631
    iget-object v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    const v2, -0xcccc12

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 632
    iget-object v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 633
    iget v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->du:I

    sub-int/2addr v11, v1

    .line 634
    iget-object v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->cV:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v2, v1

    int-to-float v3, v11

    iget-object v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->cV:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->right:I

    int-to-float v4, v1

    iget v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dt:I

    add-int/2addr v11, v1

    int-to-float v5, v11

    iget-object v6, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 635
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    :cond_10
    add-int/lit8 v9, v9, 0x1

    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_0

    .line 640
    :cond_11
    iget-boolean v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dK:Z

    if-eqz v1, :cond_12

    .line 641
    iget-object v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->do:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 642
    iget-object v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 643
    iget-object v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->cY:Landroid/graphics/Rect;

    iget-object v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 647
    :cond_12
    iget-boolean v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dJ:Z

    if-eqz v1, :cond_13

    .line 648
    iget-object v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mIndicatorColor:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 649
    iget-object v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 650
    iget-object v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->cW:Landroid/graphics/Rect;

    iget-object v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 651
    iget-object v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->cX:Landroid/graphics/Rect;

    iget-object v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 653
    :cond_13
    iget-boolean v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->dQ:Z

    if-eqz v1, :cond_14

    .line 654
    iget-object v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    const v2, 0x4433ee33

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 655
    iget-object v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 656
    invoke-virtual/range {p0 .. p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getPaddingLeft()I

    move-result v1

    int-to-float v4, v1

    invoke-virtual/range {p0 .. p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getHeight()I

    move-result v1

    int-to-float v5, v1

    iget-object v6, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 657
    invoke-virtual/range {p0 .. p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getWidth()I

    move-result v1

    int-to-float v4, v1

    invoke-virtual/range {p0 .. p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getPaddingTop()I

    move-result v1

    int-to-float v5, v1

    iget-object v6, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 658
    invoke-virtual/range {p0 .. p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getWidth()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v2, v1

    invoke-virtual/range {p0 .. p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getWidth()I

    move-result v1

    int-to-float v4, v1

    invoke-virtual/range {p0 .. p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getHeight()I

    move-result v1

    int-to-float v5, v1

    iget-object v6, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/4 v2, 0x0

    .line 659
    invoke-virtual/range {p0 .. p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getHeight()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getPaddingBottom()I

    move-result v3

    sub-int/2addr v1, v3

    int-to-float v3, v1

    invoke-virtual/range {p0 .. p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getWidth()I

    move-result v1

    int-to-float v4, v1

    invoke-virtual/range {p0 .. p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getHeight()I

    move-result v1

    int-to-float v5, v1

    iget-object v6, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_14
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected onMeasure(II)V
    .locals 7

    .line 399
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 400
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    .line 402
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 403
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 407
    iget v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dh:I

    .line 408
    iget v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->di:I

    iget v4, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->de:I

    mul-int v3, v3, v4

    iget v4, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dp:I

    iget v5, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->de:I

    add-int/lit8 v5, v5, -0x1

    mul-int v4, v4, v5

    add-int/2addr v3, v4

    .line 412
    iget-boolean v4, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dN:Z

    if-eqz v4, :cond_0

    mul-int/lit8 v3, v3, 0x2

    int-to-double v3, v3

    const-wide v5, 0x400921fb54442d18L    # Math.PI

    .line 413
    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v3, v5

    double-to-int v3, v3

    .line 415
    :cond_0
    iget-boolean v4, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dQ:Z

    if-eqz v4, :cond_1

    .line 416
    sget-object v4, Lcom/aigestudio/wheelpicker/WheelPicker;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Wheel\'s content size is ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ":"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ")"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 420
    :cond_1
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getPaddingLeft()I

    move-result v4

    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getPaddingRight()I

    move-result v5

    add-int/2addr v4, v5

    add-int/2addr v2, v4

    .line 421
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getPaddingTop()I

    move-result v4

    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getPaddingBottom()I

    move-result v5

    add-int/2addr v4, v5

    add-int/2addr v3, v4

    .line 422
    iget-boolean v4, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dQ:Z

    if-eqz v4, :cond_2

    .line 423
    sget-object v4, Lcom/aigestudio/wheelpicker/WheelPicker;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Wheel\'s size is ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ":"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ")"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 427
    :cond_2
    invoke-direct {p0, v0, p1, v2}, Lcom/aigestudio/wheelpicker/WheelPicker;->a(III)I

    move-result p1

    .line 428
    invoke-direct {p0, v1, p2, v3}, Lcom/aigestudio/wheelpicker/WheelPicker;->a(III)I

    move-result p2

    .line 430
    invoke-virtual {p0, p1, p2}, Lcom/aigestudio/wheelpicker/WheelPicker;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 2

    .line 449
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cV:Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getPaddingLeft()I

    move-result p2

    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getPaddingTop()I

    move-result p3

    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getWidth()I

    move-result p4

    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getPaddingRight()I

    move-result v0

    sub-int/2addr p4, v0

    .line 450
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    .line 449
    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Rect;->set(IIII)V

    .line 451
    iget-boolean p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dQ:Z

    if-eqz p1, :cond_0

    .line 452
    sget-object p1, Lcom/aigestudio/wheelpicker/WheelPicker;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Wheel\'s drawn rect size is ("

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cV:Landroid/graphics/Rect;

    invoke-virtual {p3}, Landroid/graphics/Rect;->width()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ":"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cV:Landroid/graphics/Rect;

    .line 453
    invoke-virtual {p3}, Landroid/graphics/Rect;->height()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ") and location is ("

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cV:Landroid/graphics/Rect;

    iget p3, p3, Landroid/graphics/Rect;->left:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ":"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cV:Landroid/graphics/Rect;

    iget p3, p3, Landroid/graphics/Rect;->top:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ")"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 452
    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 458
    :cond_0
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cV:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result p1

    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dA:I

    .line 459
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cV:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result p1

    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dB:I

    .line 463
    invoke-direct {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->aN()V

    .line 465
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cV:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dv:I

    .line 467
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cV:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    iget p2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->de:I

    div-int/2addr p1, p2

    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dt:I

    .line 468
    iget p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dt:I

    div-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->du:I

    .line 472
    invoke-direct {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->aO()V

    .line 476
    invoke-direct {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->aP()V

    .line 480
    invoke-direct {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->aQ()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 13

    .line 677
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_4

    .line 747
    :pswitch_0
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 748
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 749
    :cond_0
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cS:Landroid/view/VelocityTracker;

    if-eqz p1, :cond_d

    .line 750
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cS:Landroid/view/VelocityTracker;

    invoke-virtual {p1}, Landroid/view/VelocityTracker;->recycle()V

    .line 751
    iput-object v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cS:Landroid/view/VelocityTracker;

    goto/16 :goto_4

    .line 693
    :pswitch_1
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dH:I

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mTouchSlop:I

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1

    .line 694
    iput-boolean v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dO:Z

    goto/16 :goto_4

    .line 697
    :cond_1
    iput-boolean v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dO:Z

    .line 698
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cS:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 699
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cU:Lcom/aigestudio/wheelpicker/WheelPicker$b;

    if-eqz v0, :cond_2

    .line 700
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cU:Lcom/aigestudio/wheelpicker/WheelPicker$b;

    invoke-interface {v0, v2}, Lcom/aigestudio/wheelpicker/WheelPicker$b;->r(I)V

    .line 704
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dG:I

    int-to-float v1, v1

    sub-float/2addr v0, v1

    .line 705
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v1, v1, v3

    if-gez v1, :cond_3

    goto/16 :goto_4

    .line 706
    :cond_3
    iget v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dE:I

    int-to-float v1, v1

    add-float/2addr v1, v0

    float-to-int v0, v1

    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dE:I

    .line 707
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dG:I

    .line 708
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V

    goto/16 :goto_4

    .line 711
    :pswitch_2
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 712
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 713
    :cond_4
    iget-boolean v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dO:Z

    if-eqz v0, :cond_5

    goto/16 :goto_4

    .line 714
    :cond_5
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cS:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 716
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v0, 0x4

    const/16 v4, 0x3e8

    if-lt p1, v0, :cond_6

    .line 717
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cS:Landroid/view/VelocityTracker;

    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mMaximumVelocity:I

    int-to-float v0, v0

    invoke-virtual {p1, v4, v0}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    goto :goto_0

    .line 719
    :cond_6
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cS:Landroid/view/VelocityTracker;

    invoke-virtual {p1, v4}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 723
    :goto_0
    iput-boolean v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dP:Z

    .line 724
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cS:Landroid/view/VelocityTracker;

    invoke-virtual {p1}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result p1

    float-to-int v8, p1

    .line 725
    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result p1

    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mMinimumVelocity:I

    if-le p1, v0, :cond_7

    .line 726
    iget-object v4, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mScroller:Landroid/widget/Scroller;

    const/4 v5, 0x0

    iget v6, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dE:I

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    iget v11, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dy:I

    iget v12, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dz:I

    invoke-virtual/range {v4 .. v12}, Landroid/widget/Scroller;->fling(IIIIIIII)V

    .line 727
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mScroller:Landroid/widget/Scroller;

    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->getFinalY()I

    move-result v0

    iget-object v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mScroller:Landroid/widget/Scroller;

    .line 728
    invoke-virtual {v3}, Landroid/widget/Scroller;->getFinalY()I

    move-result v3

    iget v4, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dt:I

    rem-int/2addr v3, v4

    invoke-direct {p0, v3}, Lcom/aigestudio/wheelpicker/WheelPicker;->o(I)I

    move-result v3

    add-int/2addr v0, v3

    .line 727
    invoke-virtual {p1, v0}, Landroid/widget/Scroller;->setFinalY(I)V

    goto :goto_1

    .line 730
    :cond_7
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mScroller:Landroid/widget/Scroller;

    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dE:I

    iget v4, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dE:I

    iget v5, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dt:I

    rem-int/2addr v4, v5

    .line 731
    invoke-direct {p0, v4}, Lcom/aigestudio/wheelpicker/WheelPicker;->o(I)I

    move-result v4

    .line 730
    invoke-virtual {p1, v3, v0, v3, v4}, Landroid/widget/Scroller;->startScroll(IIII)V

    .line 735
    :goto_1
    iget-boolean p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dM:Z

    if-nez p1, :cond_9

    .line 736
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->getFinalY()I

    move-result p1

    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dz:I

    if-le p1, v0, :cond_8

    .line 737
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mScroller:Landroid/widget/Scroller;

    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dz:I

    invoke-virtual {p1, v0}, Landroid/widget/Scroller;->setFinalY(I)V

    goto :goto_2

    .line 738
    :cond_8
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->getFinalY()I

    move-result p1

    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dy:I

    if-ge p1, v0, :cond_9

    .line 739
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mScroller:Landroid/widget/Scroller;

    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dy:I

    invoke-virtual {p1, v0}, Landroid/widget/Scroller;->setFinalY(I)V

    .line 740
    :cond_9
    :goto_2
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 741
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cS:Landroid/view/VelocityTracker;

    if-eqz p1, :cond_d

    .line 742
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cS:Landroid/view/VelocityTracker;

    invoke-virtual {p1}, Landroid/view/VelocityTracker;->recycle()V

    .line 743
    iput-object v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cS:Landroid/view/VelocityTracker;

    goto :goto_4

    .line 679
    :pswitch_3
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 680
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 681
    :cond_a
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cS:Landroid/view/VelocityTracker;

    if-nez v0, :cond_b

    .line 682
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cS:Landroid/view/VelocityTracker;

    goto :goto_3

    .line 684
    :cond_b
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cS:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->clear()V

    .line 685
    :goto_3
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cS:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 686
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_c

    .line 687
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    .line 688
    iput-boolean v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dP:Z

    .line 690
    :cond_c
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dG:I

    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dH:I

    :cond_d
    :goto_4
    return v2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public run()V
    .locals 4

    .line 770
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mData:Ljava/util/List;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 771
    :cond_0
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dP:Z

    if-nez v0, :cond_5

    .line 772
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dt:I

    if-nez v0, :cond_1

    return-void

    .line 773
    :cond_1
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dE:I

    neg-int v0, v0

    iget v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dt:I

    div-int/2addr v0, v1

    iget v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dw:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mData:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    rem-int/2addr v0, v1

    if-gez v0, :cond_2

    .line 774
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mData:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr v0, v1

    .line 775
    :cond_2
    iget-boolean v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dQ:Z

    if-eqz v1, :cond_3

    .line 776
    sget-object v1, Lcom/aigestudio/wheelpicker/WheelPicker;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mData:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dE:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 777
    :cond_3
    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dx:I

    .line 778
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cT:Lcom/aigestudio/wheelpicker/WheelPicker$a;

    if-eqz v1, :cond_4

    .line 779
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cT:Lcom/aigestudio/wheelpicker/WheelPicker$a;

    iget-object v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mData:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, p0, v2, v0}, Lcom/aigestudio/wheelpicker/WheelPicker$a;->onItemSelected(Lcom/aigestudio/wheelpicker/WheelPicker;Ljava/lang/Object;I)V

    .line 780
    :cond_4
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cU:Lcom/aigestudio/wheelpicker/WheelPicker$b;

    if-eqz v1, :cond_5

    .line 781
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cU:Lcom/aigestudio/wheelpicker/WheelPicker$b;

    invoke-interface {v1, v0}, Lcom/aigestudio/wheelpicker/WheelPicker$b;->q(I)V

    .line 782
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cU:Lcom/aigestudio/wheelpicker/WheelPicker$b;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/aigestudio/wheelpicker/WheelPicker$b;->r(I)V

    .line 785
    :cond_5
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 786
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cU:Lcom/aigestudio/wheelpicker/WheelPicker$b;

    if-eqz v0, :cond_6

    .line 787
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cU:Lcom/aigestudio/wheelpicker/WheelPicker$b;

    const/4 v1, 0x2

    invoke-interface {v0, v1}, Lcom/aigestudio/wheelpicker/WheelPicker$b;->r(I)V

    .line 788
    :cond_6
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrY()I

    move-result v0

    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dE:I

    .line 789
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->postInvalidate()V

    .line 790
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mHandler:Landroid/os/Handler;

    const-wide/16 v1, 0x10

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_7
    return-void

    :cond_8
    :goto_0
    return-void
.end method

.method public setAtmospheric(Z)V
    .locals 0

    .line 1031
    iput-boolean p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dL:Z

    .line 1032
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V

    return-void
.end method

.method public setCurtain(Z)V
    .locals 0

    .line 1008
    iput-boolean p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dK:Z

    .line 1009
    invoke-direct {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->aQ()V

    .line 1010
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V

    return-void
.end method

.method public setCurtainColor(I)V
    .locals 0

    .line 1025
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->do:I

    .line 1026
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V

    return-void
.end method

.method public setCurved(Z)V
    .locals 0

    .line 1047
    iput-boolean p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dN:Z

    .line 1048
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->requestLayout()V

    .line 1049
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V

    return-void
.end method

.method public setCyclic(Z)V
    .locals 0

    .line 818
    iput-boolean p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dM:Z

    .line 819
    invoke-direct {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->aO()V

    .line 820
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V

    return-void
.end method

.method public setData(Ljava/util/List;)V
    .locals 2

    if-eqz p1, :cond_2

    .line 859
    iput-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mData:Ljava/util/List;

    .line 862
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dw:I

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-gt v0, v1, :cond_1

    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dx:I

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-le v0, v1, :cond_0

    goto :goto_0

    .line 865
    :cond_0
    iget p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dx:I

    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dw:I

    goto :goto_1

    .line 863
    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dx:I

    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dw:I

    :goto_1
    const/4 p1, 0x0

    .line 867
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dE:I

    .line 868
    invoke-direct {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->aL()V

    .line 869
    invoke-direct {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->aO()V

    .line 870
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->requestLayout()V

    .line 871
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V

    return-void

    .line 858
    :cond_2
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "WheelPicker\'s data can not be null!"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setDebug(Z)V
    .locals 0

    .line 796
    iput-boolean p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dQ:Z

    return-void
.end method

.method public setIndicator(Z)V
    .locals 0

    .line 973
    iput-boolean p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dJ:Z

    .line 974
    invoke-direct {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->aP()V

    .line 975
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V

    return-void
.end method

.method public setIndicatorColor(I)V
    .locals 0

    .line 1002
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mIndicatorColor:I

    .line 1003
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V

    return-void
.end method

.method public setIndicatorSize(I)V
    .locals 0

    .line 990
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dm:I

    .line 991
    invoke-direct {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->aP()V

    .line 992
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V

    return-void
.end method

.method public setItemAlign(I)V
    .locals 0

    .line 1059
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dq:I

    .line 1060
    invoke-direct {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->aM()V

    .line 1061
    invoke-direct {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->aN()V

    .line 1062
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V

    return-void
.end method

.method public setItemSpace(I)V
    .locals 0

    .line 966
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dp:I

    .line 967
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->requestLayout()V

    .line 968
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V

    return-void
.end method

.method public setItemTextColor(I)V
    .locals 0

    .line 941
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dj:I

    .line 942
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V

    return-void
.end method

.method public setItemTextSize(I)V
    .locals 1

    .line 952
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dl:I

    .line 953
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dl:I

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 954
    invoke-direct {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->aL()V

    .line 955
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->requestLayout()V

    .line 956
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V

    return-void
.end method

.method public setMaximumWidthText(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 900
    iput-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dd:Ljava/lang/String;

    .line 901
    invoke-direct {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->aL()V

    .line 902
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->requestLayout()V

    .line 903
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V

    return-void

    .line 899
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "Maximum width text can not be null!"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setMaximumWidthTextPosition(I)V
    .locals 3

    .line 913
    invoke-direct {p0, p1}, Lcom/aigestudio/wheelpicker/WheelPicker;->l(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 916
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dF:I

    .line 917
    invoke-direct {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->aL()V

    .line 918
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->requestLayout()V

    .line 919
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V

    return-void

    .line 914
    :cond_0
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Maximum width text Position must in [0, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mData:Ljava/util/List;

    .line 915
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "), but current is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setOnItemSelectedListener(Lcom/aigestudio/wheelpicker/WheelPicker$a;)V
    .locals 0

    .line 825
    iput-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cT:Lcom/aigestudio/wheelpicker/WheelPicker$a;

    return-void
.end method

.method public setOnWheelChangeListener(Lcom/aigestudio/wheelpicker/WheelPicker$b;)V
    .locals 0

    .line 888
    iput-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->cU:Lcom/aigestudio/wheelpicker/WheelPicker$b;

    return-void
.end method

.method public setSameWidth(Z)V
    .locals 0

    .line 875
    iput-boolean p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dI:Z

    .line 876
    invoke-direct {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->aL()V

    .line 877
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->requestLayout()V

    .line 878
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V

    return-void
.end method

.method public setSelectedItemPosition(I)V
    .locals 1

    .line 835
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    .line 836
    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 837
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dw:I

    .line 838
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dx:I

    .line 839
    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dE:I

    .line 840
    invoke-direct {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->aO()V

    .line 841
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->requestLayout()V

    .line 842
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V

    return-void
.end method

.method public setSelectedItemTextColor(I)V
    .locals 0

    .line 929
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->dk:I

    .line 930
    invoke-direct {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->aQ()V

    .line 931
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V

    return-void
.end method

.method public setTypeface(Landroid/graphics/Typeface;)V
    .locals 1

    .line 1074
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    if-eqz v0, :cond_0

    .line 1075
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1076
    :cond_0
    invoke-direct {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->aL()V

    .line 1077
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->requestLayout()V

    .line 1078
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V

    return-void
.end method

.method public setVisibleItemCount(I)V
    .locals 0

    .line 806
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->de:I

    .line 807
    invoke-direct {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->aK()V

    .line 808
    invoke-virtual {p0}, Lcom/aigestudio/wheelpicker/WheelPicker;->requestLayout()V

    return-void
.end method
