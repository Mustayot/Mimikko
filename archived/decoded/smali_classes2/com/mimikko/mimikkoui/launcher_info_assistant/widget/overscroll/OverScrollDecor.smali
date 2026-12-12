.class public Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor;
.super Landroid/widget/FrameLayout;
.source "OverScrollDecor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor$a;
    }
.end annotation


# instance fields
.field private cxT:Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 26
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 30
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 35
    new-instance p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor$a;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor$a;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor;Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor$1;)V

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p0, p2, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b;->a(Landroid/view/ViewGroup;FLcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b$a;)Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor;->cxT:Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b;

    .line 36
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor;->cxT:Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b;

    const/high16 p2, 0x40000000    # 2.0f

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b;->be(F)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor;)Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor;->cxT:Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b;

    return-object p0
.end method


# virtual methods
.method public computeScroll()V
    .locals 2

    .line 62
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor;->cxT:Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b;->continueSettling(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 63
    invoke-static {p0}, Landroid/support/v4/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 43
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor;->cxT:Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b;->shouldInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 45
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 53
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor;->cxT:Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b;->processTouchEvent(Landroid/view/MotionEvent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 55
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    const/4 p1, 0x1

    return p1
.end method
