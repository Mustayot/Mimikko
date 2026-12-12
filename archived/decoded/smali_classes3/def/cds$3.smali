.class final Ldef/cds$3;
.super Ljava/lang/Object;
.source "Okio.java"

# interfaces
.implements Ldef/cea;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/cds;->aUC()Ldef/cea;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 199
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public flush()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public timeout()Ldef/cec;
    .locals 1

    .line 208
    sget-object v0, Ldef/cec;->NONE:Ldef/cec;

    return-object v0
.end method

.method public write(Ldef/cdf;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 201
    invoke-virtual {p1, p2, p3}, Ldef/cdf;->dI(J)V

    return-void
.end method
