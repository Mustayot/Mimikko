.class public Lio/requery/sql/am;
.super Lio/requery/w;
.source "MissingVersionException.java"


# instance fields
.field private final proxy:Lio/requery/proxy/i;


# direct methods
.method constructor <init>(Lio/requery/proxy/i;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Lio/requery/w;-><init>()V

    .line 27
    iput-object p1, p0, Lio/requery/sql/am;->proxy:Lio/requery/proxy/i;

    return-void
.end method


# virtual methods
.method public getProxy()Lio/requery/proxy/i;
    .locals 1

    .line 31
    iget-object v0, p0, Lio/requery/sql/am;->proxy:Lio/requery/proxy/i;

    return-object v0
.end method
