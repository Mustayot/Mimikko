.class public Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/ServicePageView;
.super Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor;
.source "ServicePageView.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 13
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 17
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 21
    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method protected onFinishInflate()V
    .locals 0

    .line 26
    invoke-super {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor;->onFinishInflate()V

    return-void
.end method
