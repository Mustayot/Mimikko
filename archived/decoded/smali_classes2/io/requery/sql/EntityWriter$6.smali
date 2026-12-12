.class Lio/requery/sql/EntityWriter$6;
.super Ljava/lang/Object;
.source "EntityWriter.java"

# interfaces
.implements Lio/requery/sql/ad;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/requery/sql/EntityWriter;->a(Ljava/lang/Object;Lio/requery/proxy/i;Lio/requery/sql/EntityWriter$Cascade;Lio/requery/sql/ac;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dIV:Lio/requery/sql/EntityWriter;

.field final synthetic dJe:Lio/requery/proxy/ac;


# direct methods
.method constructor <init>(Lio/requery/sql/EntityWriter;Lio/requery/proxy/ac;)V
    .locals 0

    .line 419
    iput-object p1, p0, Lio/requery/sql/EntityWriter$6;->dIV:Lio/requery/sql/EntityWriter;

    iput-object p2, p0, Lio/requery/sql/EntityWriter$6;->dJe:Lio/requery/proxy/ac;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(ILjava/sql/ResultSet;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 422
    invoke-interface {p2}, Ljava/sql/ResultSet;->next()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 423
    iget-object p1, p0, Lio/requery/sql/EntityWriter$6;->dIV:Lio/requery/sql/EntityWriter;

    iget-object v0, p0, Lio/requery/sql/EntityWriter$6;->dJe:Lio/requery/proxy/ac;

    invoke-static {p1, v0, p2}, Lio/requery/sql/EntityWriter;->a(Lio/requery/sql/EntityWriter;Lio/requery/proxy/ac;Ljava/sql/ResultSet;)V

    :cond_0
    return-void
.end method

.method public aKq()[Ljava/lang/String;
    .locals 1

    .line 428
    iget-object v0, p0, Lio/requery/sql/EntityWriter$6;->dIV:Lio/requery/sql/EntityWriter;

    invoke-static {v0}, Lio/requery/sql/EntityWriter;->c(Lio/requery/sql/EntityWriter;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
