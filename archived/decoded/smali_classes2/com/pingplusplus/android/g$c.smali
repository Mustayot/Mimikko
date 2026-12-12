.class public final Lcom/pingplusplus/android/g$c;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/pingplusplus/android/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "c"
.end annotation


# instance fields
.field final synthetic a:Lcom/pingplusplus/android/g;


# direct methods
.method public constructor <init>(Lcom/pingplusplus/android/g;)V
    .locals 0

    iput-object p1, p0, Lcom/pingplusplus/android/g$c;->a:Lcom/pingplusplus/android/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public showSource(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "\u652f\u4ed8\u6210\u529f"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/pingplusplus/android/g$c;->a:Lcom/pingplusplus/android/g;

    iput-boolean v1, v0, Lcom/pingplusplus/android/g;->j:Z

    iget-object v0, v0, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    const-string v2, "success"

    iput-object v2, v0, Lcom/pingplusplus/android/PaymentActivity;->e:Ljava/lang/String;

    :cond_0
    const-string v0, "\u60a8\u5df2\u8d2d\u4e70\u6210\u529f"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "\u672c\u6b21\u6d88\u8d39\u5df2\u8ba1\u5165\u60a8\u7684\u8d26\u5355"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    iget-object p1, p0, Lcom/pingplusplus/android/g$c;->a:Lcom/pingplusplus/android/g;

    iput-boolean v1, p1, Lcom/pingplusplus/android/g;->j:Z

    iget-object p1, p1, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    const-string v0, "success"

    iput-object v0, p1, Lcom/pingplusplus/android/PaymentActivity;->e:Ljava/lang/String;

    :cond_2
    return-void
.end method
