.class public Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;
.super Landroid/view/ViewGroup;
.source "RadioContainer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer$a;
    }
.end annotation


# static fields
.field public static final cmw:I = 0x1

.field public static final cmx:I = 0x2

.field public static final cmy:I = 0x3


# instance fields
.field private cmA:Landroid/widget/ImageView;

.field private cmB:Lcom/android/launcher3/k;

.field private cmC:I

.field private cmD:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer$a;

.field private cmE:Landroid/graphics/drawable/Drawable;

.field private cmF:Landroid/graphics/drawable/Drawable;

.field private cmz:Lcom/android/launcher3/BubbleTextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 43
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 47
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 51
    invoke-direct {p0, p1, p2, p3}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 52
    invoke-virtual {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->a(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private ajC()V
    .locals 3

    .line 79
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmD:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer$a;

    if-nez v0, :cond_0

    return-void

    .line 83
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->ajD()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 85
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmD:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer$a;

    xor-int/lit8 v0, v0, 0x1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmz:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {v2}, Lcom/android/launcher3/BubbleTextView;->getTag()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer$a;->a(ZLjava/lang/Object;)V

    const/4 v0, 0x2

    .line 86
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->setRadioState(I)V

    goto :goto_0

    .line 90
    :cond_1
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmD:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer$a;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer$a;->ajq()Z

    move-result v1

    if-nez v1, :cond_2

    return-void

    .line 93
    :cond_2
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmD:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer$a;

    xor-int/lit8 v0, v0, 0x1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmz:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {v2}, Lcom/android/launcher3/BubbleTextView;->getTag()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer$a;->a(ZLjava/lang/Object;)V

    const/4 v0, 0x3

    .line 94
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->setRadioState(I)V

    :goto_0
    return-void
.end method

.method private synthetic bj(Landroid/view/View;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->ajC()V

    return-void
.end method

.method private synthetic bk(Landroid/view/View;)V
    .locals 0

    .line 59
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->ajE()Z

    move-result p1

    if-nez p1, :cond_0

    .line 60
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->ajC()V

    :cond_0
    return-void
.end method

.method public static synthetic lambda$TaxMPlfBYyGk6gJcuDIl-XKzW8Q(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->bk(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$vgK4yswKlBW3M7PWIH_me_rZ3no(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->bj(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method protected a(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 56
    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmB:Lcom/android/launcher3/k;

    .line 58
    new-instance p1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/-$$Lambda$RadioContainer$TaxMPlfBYyGk6gJcuDIl-XKzW8Q;

    invoke-direct {p1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/-$$Lambda$RadioContainer$TaxMPlfBYyGk6gJcuDIl-XKzW8Q;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;)V

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected ajD()Z
    .locals 2

    .line 138
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmC:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected ajE()Z
    .locals 2

    .line 141
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmC:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public getIcon()Lcom/android/launcher3/BubbleTextView;
    .locals 1

    .line 157
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmz:Lcom/android/launcher3/BubbleTextView;

    return-object v0
.end method

.method public getIconPaddingTop()I
    .locals 2

    .line 183
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmz:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {v0}, Lcom/android/launcher3/BubbleTextView;->getPaddingTop()I

    move-result v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->getPaddingTop()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public getRadioIcon()Landroid/widget/ImageView;
    .locals 1

    .line 161
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmA:Landroid/widget/ImageView;

    return-object v0
.end method

.method protected onFinishInflate()V
    .locals 2

    .line 67
    invoke-super {p0}, Landroid/view/ViewGroup;->onFinishInflate()V

    .line 68
    sget v0, Lcom/android/launcher3/ba$j;->radio_icon:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/BubbleTextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmz:Lcom/android/launcher3/BubbleTextView;

    .line 69
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmz:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {v0}, Lcom/android/launcher3/BubbleTextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmB:Lcom/android/launcher3/k;

    iget v1, v1, Lcom/android/launcher3/k;->vW:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 71
    sget v0, Lcom/android/launcher3/ba$j;->radio_dot:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmA:Landroid/widget/ImageView;

    .line 73
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmA:Landroid/widget/ImageView;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/-$$Lambda$RadioContainer$vgK4yswKlBW3M7PWIH_me_rZ3no;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/-$$Lambda$RadioContainer$vgK4yswKlBW3M7PWIH_me_rZ3no;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 134
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->ajE()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method protected onLayout(ZIIII)V
    .locals 1

    .line 115
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmz:Lcom/android/launcher3/BubbleTextView;

    .line 116
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->getPaddingLeft()I

    move-result p2

    .line 117
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->getPaddingTop()I

    move-result p3

    .line 118
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->getPaddingLeft()I

    move-result p4

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->getMeasuredWidth()I

    move-result p5

    add-int/2addr p4, p5

    .line 119
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->getPaddingTop()I

    move-result p5

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->getMeasuredHeight()I

    move-result v0

    add-int/2addr p5, v0

    .line 115
    invoke-virtual {p1, p2, p3, p4, p5}, Lcom/android/launcher3/BubbleTextView;->layout(IIII)V

    .line 121
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->getPaddingLeft()I

    move-result p1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->getMeasuredWidth()I

    move-result p2

    iget-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmB:Lcom/android/launcher3/k;

    iget p3, p3, Lcom/android/launcher3/k;->wa:I

    sub-int/2addr p2, p3

    div-int/lit8 p2, p2, 0x2

    add-int/2addr p1, p2

    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmB:Lcom/android/launcher3/k;

    iget p2, p2, Lcom/android/launcher3/k;->wa:I

    add-int/2addr p1, p2

    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmB:Lcom/android/launcher3/k;

    iget p2, p2, Lcom/android/launcher3/k;->wc:I

    sub-int/2addr p1, p2

    .line 123
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->getPaddingTop()I

    move-result p2

    iget-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmz:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {p3}, Lcom/android/launcher3/BubbleTextView;->getPaddingTop()I

    move-result p3

    add-int/2addr p2, p3

    .line 124
    iget-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmA:Landroid/widget/ImageView;

    iget-object p4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmB:Lcom/android/launcher3/k;

    iget p4, p4, Lcom/android/launcher3/k;->wc:I

    add-int/2addr p4, p1

    iget-object p5, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmB:Lcom/android/launcher3/k;

    iget p5, p5, Lcom/android/launcher3/k;->wc:I

    add-int/2addr p5, p2

    invoke-virtual {p3, p1, p2, p4, p5}, Landroid/widget/ImageView;->layout(IIII)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 2

    .line 100
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->onMeasure(II)V

    .line 102
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmz:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/BubbleTextView;->measure(II)V

    .line 103
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmA:Landroid/widget/ImageView;

    invoke-virtual {v0, p1, p2}, Landroid/widget/ImageView;->measure(II)V

    .line 105
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmz:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getMeasuredWidth()I

    move-result p1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->getPaddingLeft()I

    move-result p2

    add-int/2addr p1, p2

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->getPaddingRight()I

    move-result p2

    add-int/2addr p1, p2

    const/high16 p2, 0x40000000    # 2.0f

    .line 106
    invoke-static {p1, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    .line 108
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->getPaddingTop()I

    move-result v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->getPaddingBottom()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmz:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {v1}, Lcom/android/launcher3/BubbleTextView;->getMeasuredHeight()I

    move-result v1

    add-int/2addr v0, v1

    .line 109
    invoke-static {v0, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 110
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->setMeasuredDimension(II)V

    return-void
.end method

.method public setCallback(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer$a;)V
    .locals 0

    .line 165
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmD:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer$a;

    return-void
.end method

.method public setRadioState(I)V
    .locals 2

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 145
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmA:Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x3

    const/4 v1, 0x0

    if-ne p1, v0, :cond_1

    .line 147
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmA:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 148
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmA:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmF:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 150
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmA:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 151
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmA:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmE:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 153
    :goto_0
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmC:I

    return-void
.end method

.method public setSelelctedBackground(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 173
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmF:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setUnSelectedBackground(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 169
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->cmE:Landroid/graphics/drawable/Drawable;

    return-void
.end method
