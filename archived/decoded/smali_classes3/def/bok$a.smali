.class Ldef/bok$a;
.super Ljava/lang/Object;
.source "DBManager.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bok;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ldef/bol;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic dCv:Ldef/bok;


# direct methods
.method private constructor <init>(Ldef/bok;)V
    .locals 0

    .line 105
    iput-object p1, p0, Ldef/bok$a;->dCv:Ldef/bok;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldef/bok;Ldef/bok$1;)V
    .locals 0

    .line 105
    invoke-direct {p0, p1}, Ldef/bok$a;-><init>(Ldef/bok;)V

    return-void
.end method


# virtual methods
.method public a(Ldef/bol;Ldef/bol;)I
    .locals 2

    .line 108
    invoke-virtual {p1}, Ldef/bol;->aFx()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 109
    invoke-virtual {p2}, Ldef/bol;->aFx()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    .line 110
    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 105
    check-cast p1, Ldef/bol;

    check-cast p2, Ldef/bol;

    invoke-virtual {p0, p1, p2}, Ldef/bok$a;->a(Ldef/bol;Ldef/bol;)I

    move-result p1

    return p1
.end method
