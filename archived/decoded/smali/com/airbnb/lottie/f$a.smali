.class public Lcom/airbnb/lottie/f$a;
.super Ljava/lang/Object;
.source "LottieComposition.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/airbnb/lottie/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/airbnb/lottie/f$a$a;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 164
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;ILcom/airbnb/lottie/o;)Lcom/airbnb/lottie/b;
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/RawRes;
        .end annotation
    .end param
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 182
    new-instance v0, Lcom/airbnb/lottie/f$a$a;

    const/4 v1, 0x0

    invoke-direct {v0, p2, v1}, Lcom/airbnb/lottie/f$a$a;-><init>(Lcom/airbnb/lottie/o;Lcom/airbnb/lottie/f$1;)V

    .line 183
    invoke-static {p0, p1}, Lcom/airbnb/lottie/g;->b(Landroid/content/Context;I)Lcom/airbnb/lottie/n;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/airbnb/lottie/n;->a(Lcom/airbnb/lottie/j;)Lcom/airbnb/lottie/n;

    return-object v0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Lcom/airbnb/lottie/o;)Lcom/airbnb/lottie/b;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 172
    new-instance v0, Lcom/airbnb/lottie/f$a$a;

    const/4 v1, 0x0

    invoke-direct {v0, p2, v1}, Lcom/airbnb/lottie/f$a$a;-><init>(Lcom/airbnb/lottie/o;Lcom/airbnb/lottie/f$1;)V

    .line 173
    invoke-static {p0, p1}, Lcom/airbnb/lottie/g;->l(Landroid/content/Context;Ljava/lang/String;)Lcom/airbnb/lottie/n;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/airbnb/lottie/n;->a(Lcom/airbnb/lottie/j;)Lcom/airbnb/lottie/n;

    return-object v0
.end method

.method public static a(Landroid/util/JsonReader;Lcom/airbnb/lottie/o;)Lcom/airbnb/lottie/b;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 212
    new-instance v0, Lcom/airbnb/lottie/f$a$a;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/airbnb/lottie/f$a$a;-><init>(Lcom/airbnb/lottie/o;Lcom/airbnb/lottie/f$1;)V

    .line 213
    invoke-static {p0, v1}, Lcom/airbnb/lottie/g;->a(Landroid/util/JsonReader;Ljava/lang/String;)Lcom/airbnb/lottie/n;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/airbnb/lottie/n;->a(Lcom/airbnb/lottie/j;)Lcom/airbnb/lottie/n;

    return-object v0
.end method

.method public static a(Ljava/io/InputStream;Lcom/airbnb/lottie/o;)Lcom/airbnb/lottie/b;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 192
    new-instance v0, Lcom/airbnb/lottie/f$a$a;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/airbnb/lottie/f$a$a;-><init>(Lcom/airbnb/lottie/o;Lcom/airbnb/lottie/f$1;)V

    .line 193
    invoke-static {p0, v1}, Lcom/airbnb/lottie/g;->a(Ljava/io/InputStream;Ljava/lang/String;)Lcom/airbnb/lottie/n;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/airbnb/lottie/n;->a(Lcom/airbnb/lottie/j;)Lcom/airbnb/lottie/n;

    return-object v0
.end method

.method public static a(Ljava/lang/String;Lcom/airbnb/lottie/o;)Lcom/airbnb/lottie/b;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 202
    new-instance v0, Lcom/airbnb/lottie/f$a$a;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/airbnb/lottie/f$a$a;-><init>(Lcom/airbnb/lottie/o;Lcom/airbnb/lottie/f$1;)V

    .line 203
    invoke-static {p0, v1}, Lcom/airbnb/lottie/g;->g(Ljava/lang/String;Ljava/lang/String;)Lcom/airbnb/lottie/n;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/airbnb/lottie/n;->a(Lcom/airbnb/lottie/j;)Lcom/airbnb/lottie/n;

    return-object v0
.end method

.method public static a(Landroid/content/res/Resources;Lorg/json/JSONObject;)Lcom/airbnb/lottie/f;
    .locals 0
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation build Landroid/support/annotation/WorkerThread;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 p0, 0x0

    .line 259
    invoke-static {p1, p0}, Lcom/airbnb/lottie/g;->d(Lorg/json/JSONObject;Ljava/lang/String;)Lcom/airbnb/lottie/m;

    move-result-object p0

    invoke-virtual {p0}, Lcom/airbnb/lottie/m;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/airbnb/lottie/f;

    return-object p0
.end method

.method public static a(Landroid/util/JsonReader;)Lcom/airbnb/lottie/f;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation build Landroid/support/annotation/WorkerThread;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 279
    invoke-static {p0, v0}, Lcom/airbnb/lottie/g;->b(Landroid/util/JsonReader;Ljava/lang/String;)Lcom/airbnb/lottie/m;

    move-result-object p0

    invoke-virtual {p0}, Lcom/airbnb/lottie/m;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/airbnb/lottie/f;

    return-object p0
.end method

.method public static a(Ljava/io/InputStream;Z)Lcom/airbnb/lottie/f;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation build Landroid/support/annotation/WorkerThread;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    if-eqz p1, :cond_0

    const-string p1, "LOTTIE"

    const-string v0, "Lottie now auto-closes input stream!"

    .line 247
    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 p1, 0x0

    .line 249
    invoke-static {p0, p1}, Lcom/airbnb/lottie/g;->b(Ljava/io/InputStream;Ljava/lang/String;)Lcom/airbnb/lottie/m;

    move-result-object p0

    invoke-virtual {p0}, Lcom/airbnb/lottie/m;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/airbnb/lottie/f;

    return-object p0
.end method

.method public static d(Ljava/io/InputStream;)Lcom/airbnb/lottie/f;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation build Landroid/support/annotation/WorkerThread;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 234
    invoke-static {p0, v0}, Lcom/airbnb/lottie/g;->b(Ljava/io/InputStream;Ljava/lang/String;)Lcom/airbnb/lottie/m;

    move-result-object p0

    invoke-virtual {p0}, Lcom/airbnb/lottie/m;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/airbnb/lottie/f;

    return-object p0
.end method

.method public static i(Landroid/content/Context;Ljava/lang/String;)Lcom/airbnb/lottie/f;
    .locals 0
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation build Landroid/support/annotation/WorkerThread;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 224
    invoke-static {p0, p1}, Lcom/airbnb/lottie/g;->m(Landroid/content/Context;Ljava/lang/String;)Lcom/airbnb/lottie/m;

    move-result-object p0

    invoke-virtual {p0}, Lcom/airbnb/lottie/m;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/airbnb/lottie/f;

    return-object p0
.end method

.method public static q(Ljava/lang/String;)Lcom/airbnb/lottie/f;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation build Landroid/support/annotation/WorkerThread;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 269
    invoke-static {p0, v0}, Lcom/airbnb/lottie/g;->h(Ljava/lang/String;Ljava/lang/String;)Lcom/airbnb/lottie/m;

    move-result-object p0

    invoke-virtual {p0}, Lcom/airbnb/lottie/m;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/airbnb/lottie/f;

    return-object p0
.end method
