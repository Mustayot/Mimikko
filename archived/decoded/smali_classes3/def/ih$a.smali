.class public Ldef/ih$a;
.super Ljava/lang/Object;
.source "BooleanPredicate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ih;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ldef/ih;Ldef/ih;)Ldef/ih;
    .locals 1

    .line 48
    new-instance v0, Ldef/ih$a$2;

    invoke-direct {v0, p0, p1}, Ldef/ih$a$2;-><init>(Ldef/ih;Ldef/ih;)V

    return-object v0
.end method

.method public static b(Ldef/ih;Ldef/ih;)Ldef/ih;
    .locals 1

    .line 65
    new-instance v0, Ldef/ih$a$3;

    invoke-direct {v0, p0, p1}, Ldef/ih$a$3;-><init>(Ldef/ih;Ldef/ih;)V

    return-object v0
.end method

.method public static c(Ldef/ih;Ldef/ih;)Ldef/ih;
    .locals 1

    .line 82
    new-instance v0, Ldef/ih$a$4;

    invoke-direct {v0, p0, p1}, Ldef/ih$a$4;-><init>(Ldef/ih;Ldef/ih;)V

    return-object v0
.end method

.method public static d(Ldef/ih;)Ldef/ih;
    .locals 1

    .line 98
    new-instance v0, Ldef/ih$a$5;

    invoke-direct {v0, p0}, Ldef/ih$a$5;-><init>(Ldef/ih;)V

    return-object v0
.end method

.method public static vj()Ldef/ih;
    .locals 1

    .line 31
    new-instance v0, Ldef/ih$a$1;

    invoke-direct {v0}, Ldef/ih$a$1;-><init>()V

    return-object v0
.end method
