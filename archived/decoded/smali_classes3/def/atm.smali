.class public Ldef/atm;
.super Ljava/lang/Object;
.source "DegradeServiceImpl.java"

# interfaces
.implements Ldef/fn;


# annotations
.annotation build Ldef/ff;
    path = "/service/degrade"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "DegradeServiceImpl"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ldef/fb;)V
    .locals 3

    .line 20
    invoke-virtual {p2}, Ldef/fb;->getPath()Ljava/lang/String;

    move-result-object p1

    .line 21
    invoke-virtual {p2}, Ldef/fb;->fa()I

    move-result p2

    const-string v0, "DegradeServiceImpl"

    .line 22
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "path = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " extra = "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public init(Landroid/content/Context;)V
    .locals 0

    return-void
.end method
