.class Lcom/aleaf/eleastictyview/e$1;
.super Landroid/view/animation/Animation;
.source "ElasticityViewHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/aleaf/eleastictyview/e;->ev()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic me:Lcom/aleaf/eleastictyview/e;


# direct methods
.method constructor <init>(Lcom/aleaf/eleastictyview/e;)V
    .locals 0

    .line 519
    iput-object p1, p0, Lcom/aleaf/eleastictyview/e$1;->me:Lcom/aleaf/eleastictyview/e;

    invoke-direct {p0}, Landroid/view/animation/Animation;-><init>()V

    return-void
.end method


# virtual methods
.method protected applyTransformation(FLandroid/view/animation/Transformation;)V
    .locals 1

    .line 522
    iget-object p2, p0, Lcom/aleaf/eleastictyview/e$1;->me:Lcom/aleaf/eleastictyview/e;

    iget-object v0, p0, Lcom/aleaf/eleastictyview/e$1;->me:Lcom/aleaf/eleastictyview/e;

    iget v0, v0, Lcom/aleaf/eleastictyview/e;->mFrom:F

    mul-float v0, v0, p1

    iput v0, p2, Lcom/aleaf/eleastictyview/e;->mOffset:F

    .line 523
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/e$1;->hasEnded()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 524
    iget-object p1, p0, Lcom/aleaf/eleastictyview/e$1;->me:Lcom/aleaf/eleastictyview/e;

    const/4 p2, 0x0

    iput p2, p1, Lcom/aleaf/eleastictyview/e;->mOffset:F

    .line 525
    iget-object p1, p0, Lcom/aleaf/eleastictyview/e$1;->me:Lcom/aleaf/eleastictyview/e;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/aleaf/eleastictyview/e;->setState(I)V

    .line 528
    :cond_0
    iget-object p1, p0, Lcom/aleaf/eleastictyview/e$1;->me:Lcom/aleaf/eleastictyview/e;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "springAnimation mOffset="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/aleaf/eleastictyview/e$1;->me:Lcom/aleaf/eleastictyview/e;

    iget v0, v0, Lcom/aleaf/eleastictyview/e;->mOffset:F

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/aleaf/eleastictyview/e;->H(Ljava/lang/String;)V

    .line 530
    iget-object p1, p0, Lcom/aleaf/eleastictyview/e$1;->me:Lcom/aleaf/eleastictyview/e;

    invoke-static {p1}, Lcom/aleaf/eleastictyview/e;->a(Lcom/aleaf/eleastictyview/e;)V

    return-void
.end method
