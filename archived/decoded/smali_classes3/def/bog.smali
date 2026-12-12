.class public Ldef/bog;
.super Landroid/app/Dialog;
.source "LoadingDialog.java"


# instance fields
.field private mLoadingView:Lcom/yanzhenjie/loading/LoadingView;

.field private mTvMessage:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 35
    sget v0, Lcom/yanzhenjie/loading/f$d;->loadingDialog_Loading:I

    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/4 p1, 0x0

    .line 36
    invoke-virtual {p0, p1}, Ldef/bog;->setCancelable(Z)V

    .line 37
    invoke-virtual {p0, p1}, Ldef/bog;->setCanceledOnTouchOutside(Z)V

    .line 38
    sget p1, Lcom/yanzhenjie/loading/f$b;->loading_wait_dialog:I

    invoke-virtual {p0, p1}, Ldef/bog;->setContentView(I)V

    .line 40
    sget p1, Lcom/yanzhenjie/loading/f$a;->loading_view:I

    invoke-virtual {p0, p1}, Ldef/bog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/yanzhenjie/loading/LoadingView;

    iput-object p1, p0, Ldef/bog;->mLoadingView:Lcom/yanzhenjie/loading/LoadingView;

    .line 41
    sget p1, Lcom/yanzhenjie/loading/f$a;->loading_tv_message:I

    invoke-virtual {p0, p1}, Ldef/bog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Ldef/bog;->mTvMessage:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public qC(I)V
    .locals 1

    .line 55
    iget-object v0, p0, Ldef/bog;->mTvMessage:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method

.method public setCircleColors(III)V
    .locals 1

    .line 48
    iget-object v0, p0, Ldef/bog;->mLoadingView:Lcom/yanzhenjie/loading/LoadingView;

    invoke-virtual {v0, p1, p2, p3}, Lcom/yanzhenjie/loading/LoadingView;->setCircleColors(III)V

    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
    .locals 1

    .line 62
    iget-object v0, p0, Ldef/bog;->mTvMessage:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
