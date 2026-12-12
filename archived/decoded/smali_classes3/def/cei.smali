.class public Ldef/cei;
.super Ldef/cek;
.source "MatchToken.java"


# instance fields
.field private dZn:Ldef/ceg;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ldef/ceg;)V
    .locals 0

    .line 8
    invoke-direct {p0, p1}, Ldef/cek;-><init>(Ljava/lang/String;)V

    .line 9
    iput-object p2, p0, Ldef/cei;->dZn:Ldef/ceg;

    return-void
.end method


# virtual methods
.method public aUM()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public aUN()Ldef/ceg;
    .locals 1

    .line 19
    iget-object v0, p0, Ldef/cei;->dZn:Ldef/ceg;

    return-object v0
.end method
