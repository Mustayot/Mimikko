.class public Lio/requery/sql/b;
.super Ljava/lang/Object;
.source "AutoIncrementColumnDefinition.java"

# interfaces
.implements Lio/requery/sql/aa;


# instance fields
.field private final dHB:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, "auto_increment"

    .line 26
    invoke-direct {p0, v0}, Lio/requery/sql/b;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lio/requery/sql/b;->dHB:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a(Lio/requery/sql/av;Lio/requery/meta/a;)V
    .locals 0

    .line 45
    iget-object p2, p0, Lio/requery/sql/b;->dHB:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    return-void
.end method

.method public aJx()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public aJy()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
