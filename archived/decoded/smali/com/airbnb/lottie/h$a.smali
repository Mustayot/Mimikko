.class Lcom/airbnb/lottie/h$a;
.super Ljava/lang/Object;
.source "LottieDrawable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/airbnb/lottie/h;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field final colorFilter:Landroid/graphics/ColorFilter;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field final fy:Ljava/lang/String;

.field final fz:Ljava/lang/String;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/ColorFilter;)V
    .locals 0
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Landroid/graphics/ColorFilter;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 941
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 942
    iput-object p1, p0, Lcom/airbnb/lottie/h$a;->fy:Ljava/lang/String;

    .line 943
    iput-object p2, p0, Lcom/airbnb/lottie/h$a;->fz:Ljava/lang/String;

    .line 944
    iput-object p3, p0, Lcom/airbnb/lottie/h$a;->colorFilter:Landroid/graphics/ColorFilter;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 964
    :cond_0
    instance-of v1, p1, Lcom/airbnb/lottie/h$a;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 968
    :cond_1
    check-cast p1, Lcom/airbnb/lottie/h$a;

    .line 970
    invoke-virtual {p0}, Lcom/airbnb/lottie/h$a;->hashCode()I

    move-result v1

    invoke-virtual {p1}, Lcom/airbnb/lottie/h$a;->hashCode()I

    move-result v3

    if-ne v1, v3, :cond_2

    iget-object v1, p0, Lcom/airbnb/lottie/h$a;->colorFilter:Landroid/graphics/ColorFilter;

    iget-object p1, p1, Lcom/airbnb/lottie/h$a;->colorFilter:Landroid/graphics/ColorFilter;

    if-ne v1, p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public hashCode()I
    .locals 2

    .line 949
    iget-object v0, p0, Lcom/airbnb/lottie/h$a;->fy:Ljava/lang/String;

    if-eqz v0, :cond_0

    const/16 v0, 0x20f

    .line 950
    iget-object v1, p0, Lcom/airbnb/lottie/h$a;->fy:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    mul-int v0, v0, v1

    goto :goto_0

    :cond_0
    const/16 v0, 0x11

    .line 953
    :goto_0
    iget-object v1, p0, Lcom/airbnb/lottie/h$a;->fz:Ljava/lang/String;

    if-eqz v1, :cond_1

    mul-int/lit8 v0, v0, 0x1f

    .line 954
    iget-object v1, p0, Lcom/airbnb/lottie/h$a;->fz:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    mul-int v0, v0, v1

    :cond_1
    return v0
.end method
