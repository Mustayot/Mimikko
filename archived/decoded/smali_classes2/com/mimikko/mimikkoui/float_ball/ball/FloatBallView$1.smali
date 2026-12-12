.class Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView$1;
.super Landroid/util/Property;
.source "FloatBallView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/Property<",
        "Landroid/view/View;",
        "Ljava/lang/Float;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic cgv:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;Ljava/lang/Class;Ljava/lang/String;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView$1;->cgv:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    invoke-direct {p0, p2, p3}, Landroid/util/Property;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public get(Landroid/view/View;)Ljava/lang/Float;
    .locals 0

    .line 112
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView$1;->cgv:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->getBallAlpha()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 103
    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView$1;->get(Landroid/view/View;)Ljava/lang/Float;

    move-result-object p1

    return-object p1
.end method

.method public set(Landroid/view/View;Ljava/lang/Float;)V
    .locals 0

    .line 107
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView$1;->cgv:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->setBallAlpha(F)V

    return-void
.end method

.method public bridge synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 103
    check-cast p1, Landroid/view/View;

    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView$1;->set(Landroid/view/View;Ljava/lang/Float;)V

    return-void
.end method
