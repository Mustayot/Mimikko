.class public Lcom/android/launcher3/shortcuts/DeepShortcutView;
.super Landroid/widget/FrameLayout;
.source "DeepShortcutView.java"


# static fields
.field private static final aje:Landroid/graphics/Point;


# instance fields
.field private final ahP:Landroid/graphics/Rect;

.field private ahQ:Landroid/view/View;

.field private aip:Lcom/android/launcher3/shortcuts/e;

.field private ajf:Lcom/android/launcher3/BubbleTextView;

.field private ajg:Lcom/android/launcher3/bb;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 39
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    sput-object v0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->aje:Landroid/graphics/Point;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 50
    invoke-direct {p0, p1, v0, v1}, Lcom/android/launcher3/shortcuts/DeepShortcutView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 54
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/shortcuts/DeepShortcutView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 58
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 60
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->ahP:Landroid/graphics/Rect;

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/bb;Lcom/android/launcher3/shortcuts/e;Lcom/android/launcher3/shortcuts/ShortcutsItemView;)V
    .locals 2

    .line 102
    iput-object p1, p0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->ajg:Lcom/android/launcher3/bb;

    .line 103
    iput-object p2, p0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->aip:Lcom/android/launcher3/shortcuts/e;

    .line 104
    iget-object p2, p0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->ajf:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {p2, p1}, Lcom/android/launcher3/BubbleTextView;->a(Lcom/android/launcher3/bb;)V

    .line 105
    iget-object p1, p0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->ahQ:Landroid/view/View;

    iget-object p2, p0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->ajf:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {p2}, Lcom/android/launcher3/BubbleTextView;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 108
    iget-object p1, p0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->aip:Lcom/android/launcher3/shortcuts/e;

    invoke-virtual {p1}, Lcom/android/launcher3/shortcuts/e;->getLongLabel()Ljava/lang/CharSequence;

    move-result-object p1

    .line 109
    iget-object p2, p0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->ajf:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {p2}, Lcom/android/launcher3/BubbleTextView;->getWidth()I

    move-result p2

    iget-object v0, p0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->ajf:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {v0}, Lcom/android/launcher3/BubbleTextView;->getTotalPaddingLeft()I

    move-result v0

    sub-int/2addr p2, v0

    iget-object v0, p0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->ajf:Lcom/android/launcher3/BubbleTextView;

    .line 110
    invoke-virtual {v0}, Lcom/android/launcher3/BubbleTextView;->getTotalPaddingRight()I

    move-result v0

    sub-int/2addr p2, v0

    .line 111
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->ajf:Lcom/android/launcher3/BubbleTextView;

    .line 112
    invoke-virtual {v0}, Lcom/android/launcher3/BubbleTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    int-to-float p2, p2

    cmpg-float p2, v0, p2

    if-gtz p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 113
    :goto_0
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->ajf:Lcom/android/launcher3/BubbleTextView;

    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->aip:Lcom/android/launcher3/shortcuts/e;

    invoke-virtual {p1}, Lcom/android/launcher3/shortcuts/e;->getShortLabel()Ljava/lang/CharSequence;

    move-result-object p1

    :goto_1
    invoke-virtual {v0, p1}, Lcom/android/launcher3/BubbleTextView;->setText(Ljava/lang/CharSequence;)V

    .line 116
    iget-object p1, p0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->ajf:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {p0}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/launcher3/BubbleTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 117
    iget-object p1, p0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->ajf:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {p1, p3}, Lcom/android/launcher3/BubbleTextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 118
    iget-object p1, p0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->ajf:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {p1, p3}, Lcom/android/launcher3/BubbleTextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method public getBubbleText()Lcom/android/launcher3/BubbleTextView;
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->ajf:Lcom/android/launcher3/BubbleTextView;

    return-object v0
.end method

.method public getFinalInfo()Lcom/android/launcher3/bb;
    .locals 3

    .line 125
    new-instance v0, Lcom/android/launcher3/bb;

    iget-object v1, p0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->ajg:Lcom/android/launcher3/bb;

    invoke-direct {v0, v1}, Lcom/android/launcher3/bb;-><init>(Lcom/android/launcher3/bb;)V

    .line 128
    invoke-virtual {p0}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jy()Lcom/android/launcher3/LauncherModel;

    move-result-object v1

    iget-object v2, p0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->aip:Lcom/android/launcher3/shortcuts/e;

    .line 129
    invoke-virtual {v1, v0, v2}, Lcom/android/launcher3/LauncherModel;->a(Lcom/android/launcher3/bb;Lcom/android/launcher3/shortcuts/e;)V

    return-object v0
.end method

.method public getIconCenter()Landroid/graphics/Point;
    .locals 3

    .line 86
    sget-object v0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->aje:Landroid/graphics/Point;

    sget-object v1, Lcom/android/launcher3/shortcuts/DeepShortcutView;->aje:Landroid/graphics/Point;

    invoke-virtual {p0}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->getMeasuredHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    iput v2, v1, Landroid/graphics/Point;->x:I

    iput v2, v0, Landroid/graphics/Point;->y:I

    .line 87
    invoke-virtual {p0}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/bf;->b(Landroid/content/res/Resources;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 88
    sget-object v0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->aje:Landroid/graphics/Point;

    invoke-virtual {p0}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->getMeasuredWidth()I

    move-result v1

    sget-object v2, Lcom/android/launcher3/shortcuts/DeepShortcutView;->aje:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->x:I

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Point;->x:I

    .line 90
    :cond_0
    sget-object v0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->aje:Landroid/graphics/Point;

    return-object v0
.end method

.method public getIconView()Landroid/view/View;
    .locals 1

    .line 134
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->ahQ:Landroid/view/View;

    return-object v0
.end method

.method protected onFinishInflate()V
    .locals 1

    .line 65
    invoke-super {p0}, Landroid/widget/FrameLayout;->onFinishInflate()V

    .line 66
    sget v0, Lcom/android/launcher3/ba$j;->bubble_text:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/BubbleTextView;

    iput-object v0, p0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->ajf:Lcom/android/launcher3/BubbleTextView;

    .line 67
    sget v0, Lcom/android/launcher3/ba$j;->icon:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->ahQ:Landroid/view/View;

    return-void
.end method

.method protected onMeasure(II)V
    .locals 2

    .line 95
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    .line 96
    iget-object p1, p0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->ahP:Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->getMeasuredWidth()I

    move-result p2

    invoke-virtual {p0}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->getMeasuredHeight()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v1, p2, v0}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method public setWillDrawIcon(Z)V
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->ahQ:Landroid/view/View;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x4

    :goto_0
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public sp()Z
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/DeepShortcutView;->ahQ:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
