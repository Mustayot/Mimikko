.class Lio/requery/sql/EntityWriter$7;
.super Lio/requery/sql/y;
.source "EntityWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/requery/sql/EntityWriter;->a(Ljava/lang/Object;Lio/requery/proxy/i;Lio/requery/sql/EntityWriter$Cascade;Lio/requery/sql/ac;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dEb:Ljava/lang/Object;

.field final synthetic dIV:Lio/requery/sql/EntityWriter;

.field final synthetic dIW:Ldef/btt;


# direct methods
.method constructor <init>(Lio/requery/sql/EntityWriter;Lio/requery/sql/bb;Lio/requery/sql/ad;Ljava/lang/Object;Ldef/btt;)V
    .locals 0

    .line 433
    iput-object p1, p0, Lio/requery/sql/EntityWriter$7;->dIV:Lio/requery/sql/EntityWriter;

    iput-object p4, p0, Lio/requery/sql/EntityWriter$7;->dEb:Ljava/lang/Object;

    iput-object p5, p0, Lio/requery/sql/EntityWriter$7;->dIW:Ldef/btt;

    invoke-direct {p0, p2, p3}, Lio/requery/sql/y;-><init>(Lio/requery/sql/bb;Lio/requery/sql/ad;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/sql/PreparedStatement;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 436
    iget-object v0, p0, Lio/requery/sql/EntityWriter$7;->dIV:Lio/requery/sql/EntityWriter;

    iget-object v1, p0, Lio/requery/sql/EntityWriter$7;->dEb:Ljava/lang/Object;

    iget-object v2, p0, Lio/requery/sql/EntityWriter$7;->dIW:Ldef/btt;

    invoke-virtual {v0, p1, v1, v2}, Lio/requery/sql/EntityWriter;->a(Ljava/sql/PreparedStatement;Ljava/lang/Object;Ldef/btt;)I

    move-result p1

    return p1
.end method
