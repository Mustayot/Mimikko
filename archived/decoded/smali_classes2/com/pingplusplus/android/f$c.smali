.class Lcom/pingplusplus/android/f$c;
.super Landroid/os/AsyncTask;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/pingplusplus/android/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Lcom/pingplusplus/android/f$b;",
        "Ljava/lang/Void;",
        "Lcom/pingplusplus/android/e;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>(Lcom/pingplusplus/android/f;)V
    .locals 0

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/pingplusplus/android/f;Lcom/pingplusplus/android/f$a;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/pingplusplus/android/f$c;-><init>(Lcom/pingplusplus/android/f;)V

    return-void
.end method


# virtual methods
.method protected varargs a([Lcom/pingplusplus/android/f$b;)Lcom/pingplusplus/android/e;
    .locals 1

    const/4 v0, 0x0

    aget-object p1, p1, v0

    invoke-static {p1}, Lcom/pingplusplus/android/f;->a(Lcom/pingplusplus/android/f$b;)Lcom/pingplusplus/android/e;

    move-result-object p1

    return-object p1
.end method

.method protected a(Lcom/pingplusplus/android/e;)V
    .locals 2

    if-eqz p1, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "status code: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Lcom/pingplusplus/android/e;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/pingplusplus/android/PingppLog;->a(Ljava/lang/String;)V

    iget-object v0, p1, Lcom/pingplusplus/android/e;->b:Ljava/lang/String;

    invoke-static {v0}, Lcom/pingplusplus/android/PingppLog;->a(Ljava/lang/String;)V

    iget-object v0, p1, Lcom/pingplusplus/android/e;->c:Lcom/pingplusplus/android/c;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Lcom/pingplusplus/android/c;->a(Lcom/pingplusplus/android/e;)V

    goto :goto_0

    :cond_0
    const-string p1, "response is null"

    invoke-static {p1}, Lcom/pingplusplus/android/PingppLog;->d(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, [Lcom/pingplusplus/android/f$b;

    invoke-virtual {p0, p1}, Lcom/pingplusplus/android/f$c;->a([Lcom/pingplusplus/android/f$b;)Lcom/pingplusplus/android/e;

    move-result-object p1

    return-object p1
.end method

.method protected synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Lcom/pingplusplus/android/e;

    invoke-virtual {p0, p1}, Lcom/pingplusplus/android/f$c;->a(Lcom/pingplusplus/android/e;)V

    return-void
.end method
