.class public Lcom/airbnb/lottie/model/content/ShapeTrimPath;
.super Ljava/lang/Object;
.source "ShapeTrimPath.java"

# interfaces
.implements Lcom/airbnb/lottie/model/content/b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/airbnb/lottie/model/content/ShapeTrimPath$Type;
    }
.end annotation


# instance fields
.field private final hr:Lcom/airbnb/lottie/model/content/ShapeTrimPath$Type;

.field private final jF:Ldef/bj;

.field private final jG:Ldef/bj;

.field private final jv:Ldef/bj;

.field private final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/airbnb/lottie/model/content/ShapeTrimPath$Type;Ldef/bj;Ldef/bj;Ldef/bj;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/airbnb/lottie/model/content/ShapeTrimPath;->name:Ljava/lang/String;

    .line 36
    iput-object p2, p0, Lcom/airbnb/lottie/model/content/ShapeTrimPath;->hr:Lcom/airbnb/lottie/model/content/ShapeTrimPath$Type;

    .line 37
    iput-object p3, p0, Lcom/airbnb/lottie/model/content/ShapeTrimPath;->jF:Ldef/bj;

    .line 38
    iput-object p4, p0, Lcom/airbnb/lottie/model/content/ShapeTrimPath;->jG:Ldef/bj;

    .line 39
    iput-object p5, p0, Lcom/airbnb/lottie/model/content/ShapeTrimPath;->jv:Ldef/bj;

    return-void
.end method


# virtual methods
.method public a(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/a;)Ldef/m;
    .locals 0

    .line 63
    new-instance p1, Ldef/ad;

    invoke-direct {p1, p2, p0}, Ldef/ad;-><init>(Lcom/airbnb/lottie/model/layer/a;Lcom/airbnb/lottie/model/content/ShapeTrimPath;)V

    return-object p1
.end method

.method public bY()Lcom/airbnb/lottie/model/content/ShapeTrimPath$Type;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/ShapeTrimPath;->hr:Lcom/airbnb/lottie/model/content/ShapeTrimPath$Type;

    return-object v0
.end method

.method public dl()Ldef/bj;
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/ShapeTrimPath;->jv:Ldef/bj;

    return-object v0
.end method

.method public dr()Ldef/bj;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/ShapeTrimPath;->jG:Ldef/bj;

    return-object v0
.end method

.method public ds()Ldef/bj;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/ShapeTrimPath;->jF:Ldef/bj;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/ShapeTrimPath;->name:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Trim Path: {start: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/airbnb/lottie/model/content/ShapeTrimPath;->jF:Ldef/bj;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", end: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/airbnb/lottie/model/content/ShapeTrimPath;->jG:Ldef/bj;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", offset: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/airbnb/lottie/model/content/ShapeTrimPath;->jv:Ldef/bj;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
