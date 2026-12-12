.class Ldef/aca$1;
.super Ljava/util/AbstractList;
.source "OneJpegPerIframe.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/aca;->JY()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "Ldef/abd;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic bhf:Ldef/aca;


# direct methods
.method constructor <init>(Ldef/aca;)V
    .locals 0

    .line 1
    iput-object p1, p0, Ldef/aca$1;->bhf:Ldef/aca;

    .line 143
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    return-void
.end method

.method static synthetic a(Ldef/aca$1;)Ldef/aca;
    .locals 0

    .line 143
    iget-object p0, p0, Ldef/aca$1;->bhf:Ldef/aca;

    return-object p0
.end method


# virtual methods
.method public eg(I)Ldef/abd;
    .locals 1

    .line 152
    new-instance v0, Ldef/aca$1$1;

    invoke-direct {v0, p0, p1}, Ldef/aca$1$1;-><init>(Ldef/aca$1;I)V

    return-object v0
.end method

.method public synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Ldef/aca$1;->eg(I)Ldef/abd;

    move-result-object p1

    return-object p1
.end method

.method public size()I
    .locals 1

    .line 147
    iget-object v0, p0, Ldef/aca$1;->bhf:Ldef/aca;

    iget-object v0, v0, Ldef/aca;->bhe:[Ljava/io/File;

    array-length v0, v0

    return v0
.end method
