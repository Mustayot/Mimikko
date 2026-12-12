.class public Lio/requery/sql/al;
.super Lio/requery/w;
.source "MissingKeyException.java"


# instance fields
.field private proxy:Lio/requery/proxy/i;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Lio/requery/w;-><init>()V

    return-void
.end method

.method constructor <init>(Lio/requery/proxy/i;)V
    .locals 1

    const-string v0, "No key in provided entity"

    .line 30
    invoke-direct {p0, v0}, Lio/requery/w;-><init>(Ljava/lang/String;)V

    .line 31
    iput-object p1, p0, Lio/requery/sql/al;->proxy:Lio/requery/proxy/i;

    return-void
.end method


# virtual methods
.method public getProxy()Lio/requery/proxy/i;
    .locals 1

    .line 35
    iget-object v0, p0, Lio/requery/sql/al;->proxy:Lio/requery/proxy/i;

    return-object v0
.end method
