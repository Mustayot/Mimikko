.class Lcom/airbnb/lottie/model/layer/a$1;
.super Ljava/lang/Object;
.source "BaseLayer.java"

# interfaces
.implements Ldef/af$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/airbnb/lottie/model/layer/a;->dv()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic jZ:Ldef/ah;

.field final synthetic ka:Lcom/airbnb/lottie/model/layer/a;


# direct methods
.method constructor <init>(Lcom/airbnb/lottie/model/layer/a;Ldef/ah;)V
    .locals 0

    .line 145
    iput-object p1, p0, Lcom/airbnb/lottie/model/layer/a$1;->ka:Lcom/airbnb/lottie/model/layer/a;

    iput-object p2, p0, Lcom/airbnb/lottie/model/layer/a$1;->jZ:Ldef/ah;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bP()V
    .locals 3

    .line 147
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/a$1;->ka:Lcom/airbnb/lottie/model/layer/a;

    iget-object v1, p0, Lcom/airbnb/lottie/model/layer/a$1;->jZ:Ldef/ah;

    invoke-virtual {v1}, Ldef/ah;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v0, v1}, Lcom/airbnb/lottie/model/layer/a;->a(Lcom/airbnb/lottie/model/layer/a;Z)V

    return-void
.end method
