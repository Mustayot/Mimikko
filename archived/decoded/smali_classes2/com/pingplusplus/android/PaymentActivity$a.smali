.class Lcom/pingplusplus/android/PaymentActivity$a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pingplusplus/android/PaymentActivity;->c()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/pingplusplus/android/PaymentActivity;


# direct methods
.method constructor <init>(Lcom/pingplusplus/android/PaymentActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/pingplusplus/android/PaymentActivity$a;->a:Lcom/pingplusplus/android/PaymentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object v0

    iget-boolean v0, v0, Lcom/pingplusplus/android/PingppObject;->isOne:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object v0

    iget-object v0, v0, Lcom/pingplusplus/android/PingppObject;->dataCollection:Lcom/pingplusplus/android/PingppDataCollection;

    sget-object v1, Lcom/pingplusplus/android/PingppDataCollection$b;->c:Lcom/pingplusplus/android/PingppDataCollection$b;

    invoke-virtual {v0, v1}, Lcom/pingplusplus/android/PingppDataCollection;->a(Lcom/pingplusplus/android/PingppDataCollection$b;)V

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object v0

    iget-object v0, v0, Lcom/pingplusplus/android/PingppObject;->dataCollection:Lcom/pingplusplus/android/PingppDataCollection;

    iget-object v1, p0, Lcom/pingplusplus/android/PaymentActivity$a;->a:Lcom/pingplusplus/android/PaymentActivity;

    invoke-static {v1}, Lcom/pingplusplus/android/PaymentActivity;->a(Lcom/pingplusplus/android/PaymentActivity;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/pingplusplus/android/PingppDataCollection;->a(Lorg/json/JSONObject;)V

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/pingplusplus/android/PingppDataCollection;

    iget-object v1, p0, Lcom/pingplusplus/android/PaymentActivity$a;->a:Lcom/pingplusplus/android/PaymentActivity;

    invoke-direct {v0, v1}, Lcom/pingplusplus/android/PingppDataCollection;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/pingplusplus/android/PaymentActivity$a;->a:Lcom/pingplusplus/android/PaymentActivity;

    invoke-static {v1}, Lcom/pingplusplus/android/PaymentActivity;->a(Lcom/pingplusplus/android/PaymentActivity;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/pingplusplus/android/PingppDataCollection;->a(Lorg/json/JSONObject;)V

    sget-object v1, Lcom/pingplusplus/android/PingppDataCollection$b;->b:Lcom/pingplusplus/android/PingppDataCollection$b;

    invoke-virtual {v0, v1}, Lcom/pingplusplus/android/PingppDataCollection;->a(Lcom/pingplusplus/android/PingppDataCollection$b;)V

    invoke-virtual {v0}, Lcom/pingplusplus/android/PingppDataCollection;->sendToServer()V

    :goto_0
    return-void
.end method
