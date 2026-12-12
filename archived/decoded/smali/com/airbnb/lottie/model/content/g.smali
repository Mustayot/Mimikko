.class public Lcom/airbnb/lottie/model/content/g;
.super Ljava/lang/Object;
.source "Repeater.java"

# interfaces
.implements Lcom/airbnb/lottie/model/content/b;


# instance fields
.field private final ju:Ldef/bj;

.field private final jv:Ldef/bj;

.field private final jw:Ldef/bt;

.field private final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ldef/bj;Ldef/bj;Ldef/bt;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/airbnb/lottie/model/content/g;->name:Ljava/lang/String;

    .line 21
    iput-object p2, p0, Lcom/airbnb/lottie/model/content/g;->ju:Ldef/bj;

    .line 22
    iput-object p3, p0, Lcom/airbnb/lottie/model/content/g;->jv:Ldef/bj;

    .line 23
    iput-object p4, p0, Lcom/airbnb/lottie/model/content/g;->jw:Ldef/bt;

    return-void
.end method


# virtual methods
.method public a(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/a;)Ldef/m;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 43
    new-instance v0, Ldef/aa;

    invoke-direct {v0, p1, p2, p0}, Ldef/aa;-><init>(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/a;Lcom/airbnb/lottie/model/content/g;)V

    return-object v0
.end method

.method public dk()Ldef/bj;
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/g;->ju:Ldef/bj;

    return-object v0
.end method

.method public dl()Ldef/bj;
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/g;->jv:Ldef/bj;

    return-object v0
.end method

.method public dm()Ldef/bt;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/g;->jw:Ldef/bt;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/g;->name:Ljava/lang/String;

    return-object v0
.end method
