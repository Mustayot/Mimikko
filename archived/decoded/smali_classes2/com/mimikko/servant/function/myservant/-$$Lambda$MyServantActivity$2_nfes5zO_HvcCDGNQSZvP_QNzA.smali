.class public final synthetic Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$2_nfes5zO_HvcCDGNQSZvP_QNzA;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field private final synthetic f$0:Landroid/widget/ProgressBar;

.field private final synthetic f$1:Landroid/widget/TextView;

.field private final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Landroid/widget/ProgressBar;Landroid/widget/TextView;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$2_nfes5zO_HvcCDGNQSZvP_QNzA;->f$0:Landroid/widget/ProgressBar;

    iput-object p2, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$2_nfes5zO_HvcCDGNQSZvP_QNzA;->f$1:Landroid/widget/TextView;

    iput p3, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$2_nfes5zO_HvcCDGNQSZvP_QNzA;->f$2:I

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$2_nfes5zO_HvcCDGNQSZvP_QNzA;->f$0:Landroid/widget/ProgressBar;

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$2_nfes5zO_HvcCDGNQSZvP_QNzA;->f$1:Landroid/widget/TextView;

    iget v2, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$MyServantActivity$2_nfes5zO_HvcCDGNQSZvP_QNzA;->f$2:I

    invoke-static {v0, v1, v2, p1}, Lcom/mimikko/servant/function/myservant/MyServantActivity;->lambda$2_nfes5zO_HvcCDGNQSZvP_QNzA(Landroid/widget/ProgressBar;Landroid/widget/TextView;ILandroid/animation/ValueAnimator;)V

    return-void
.end method
