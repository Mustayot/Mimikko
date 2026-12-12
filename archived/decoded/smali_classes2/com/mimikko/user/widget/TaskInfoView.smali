.class public Lcom/mimikko/user/widget/TaskInfoView;
.super Landroid/widget/FrameLayout;
.source "TaskInfoView.java"


# instance fields
.field dvR:Landroid/widget/TextView;

.field dvS:Landroid/widget/TextView;

.field dvT:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 23
    invoke-direct {p0, p1, v0}, Lcom/mimikko/user/widget/TaskInfoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 27
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/user/widget/TaskInfoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 31
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 33
    invoke-direct {p0, p1}, Lcom/mimikko/user/widget/TaskInfoView;->cB(Landroid/content/Context;)V

    return-void
.end method

.method private cB(Landroid/content/Context;)V
    .locals 2

    .line 38
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/mimikko/user/b$l;->layout_task_info:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 40
    sget v0, Lcom/mimikko/user/b$i;->tv_align_top:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/widget/TaskInfoView;->dvR:Landroid/widget/TextView;

    .line 41
    sget v0, Lcom/mimikko/user/b$i;->tv_align_center:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/widget/TaskInfoView;->dvS:Landroid/widget/TextView;

    .line 42
    sget v0, Lcom/mimikko/user/b$i;->tv_align_bottom:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/widget/TaskInfoView;->dvT:Landroid/widget/TextView;

    .line 44
    invoke-virtual {p0, p1}, Lcom/mimikko/user/widget/TaskInfoView;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public setBottomText(Ljava/lang/String;)V
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/mimikko/user/widget/TaskInfoView;->dvT:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setCenterText(Ljava/lang/String;)V
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/mimikko/user/widget/TaskInfoView;->dvS:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setTopText(Ljava/lang/String;)V
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/mimikko/user/widget/TaskInfoView;->dvR:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
