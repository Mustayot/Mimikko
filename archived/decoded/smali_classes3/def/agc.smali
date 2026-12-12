.class public Ldef/agc;
.super Ljava/lang/Object;
.source "BTree.java"


# instance fields
.field private bms:Ldef/agc;

.field private bmt:Ldef/agc;

.field private value:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public g(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 2

    .line 36
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    .line 37
    iput-object p2, p0, Ldef/agc;->value:Ljava/lang/Object;

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 40
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x30

    if-ne v0, v1, :cond_2

    .line 43
    iget-object v0, p0, Ldef/agc;->bms:Ldef/agc;

    if-nez v0, :cond_1

    .line 44
    new-instance v0, Ldef/agc;

    invoke-direct {v0}, Ldef/agc;-><init>()V

    iput-object v0, p0, Ldef/agc;->bms:Ldef/agc;

    .line 45
    :cond_1
    iget-object v0, p0, Ldef/agc;->bms:Ldef/agc;

    goto :goto_0

    .line 47
    :cond_2
    iget-object v0, p0, Ldef/agc;->bmt:Ldef/agc;

    if-nez v0, :cond_3

    .line 48
    new-instance v0, Ldef/agc;

    invoke-direct {v0}, Ldef/agc;-><init>()V

    iput-object v0, p0, Ldef/agc;->bmt:Ldef/agc;

    .line 49
    :cond_3
    iget-object v0, p0, Ldef/agc;->bmt:Ldef/agc;

    :goto_0
    const/4 v1, 0x1

    .line 51
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Ldef/agc;->g(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public getValue()Ljava/lang/Object;
    .locals 1

    .line 62
    iget-object v0, p0, Ldef/agc;->value:Ljava/lang/Object;

    return-object v0
.end method

.method public hh(I)Ldef/agc;
    .locals 0

    if-nez p1, :cond_0

    .line 56
    iget-object p1, p0, Ldef/agc;->bms:Ldef/agc;

    return-object p1

    .line 58
    :cond_0
    iget-object p1, p0, Ldef/agc;->bmt:Ldef/agc;

    return-object p1
.end method
