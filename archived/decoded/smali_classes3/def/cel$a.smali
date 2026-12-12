.class public Ldef/cel$a;
.super Ljava/lang/Object;
.source "Trie.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/cel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private dZs:Ldef/cem;

.field private dZt:Ldef/cel;


# direct methods
.method private constructor <init>()V
    .locals 3

    .line 242
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 238
    new-instance v0, Ldef/cem;

    invoke-direct {v0}, Ldef/cem;-><init>()V

    iput-object v0, p0, Ldef/cel$a;->dZs:Ldef/cem;

    .line 240
    new-instance v0, Ldef/cel;

    iget-object v1, p0, Ldef/cel$a;->dZs:Ldef/cem;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ldef/cel;-><init>(Ldef/cem;Ldef/cel$1;)V

    iput-object v0, p0, Ldef/cel$a;->dZt:Ldef/cel;

    return-void
.end method

.method synthetic constructor <init>(Ldef/cel$1;)V
    .locals 0

    .line 236
    invoke-direct {p0}, Ldef/cel$a;-><init>()V

    return-void
.end method


# virtual methods
.method public aUU()Ldef/cel$a;
    .locals 2

    .line 245
    iget-object v0, p0, Ldef/cel$a;->dZs:Ldef/cem;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ldef/cem;->gO(Z)V

    return-object p0
.end method

.method public aUV()Ldef/cel$a;
    .locals 2

    .line 250
    iget-object v0, p0, Ldef/cel$a;->dZs:Ldef/cem;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldef/cem;->gL(Z)V

    return-object p0
.end method

.method public aUW()Ldef/cel$a;
    .locals 2

    .line 255
    iget-object v0, p0, Ldef/cel$a;->dZs:Ldef/cem;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ldef/cem;->gM(Z)V

    return-object p0
.end method

.method public aUX()Ldef/cel$a;
    .locals 2

    .line 260
    iget-object v0, p0, Ldef/cel$a;->dZs:Ldef/cem;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ldef/cem;->gN(Z)V

    return-object p0
.end method

.method public aUY()Ldef/cel$a;
    .locals 2

    .line 270
    iget-object v0, p0, Ldef/cel$a;->dZt:Ldef/cel;

    invoke-static {v0}, Ldef/cel;->a(Ldef/cel;)Ldef/cem;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ldef/cem;->gK(Z)V

    return-object p0
.end method

.method public aUZ()Ldef/cel;
    .locals 1

    .line 275
    iget-object v0, p0, Ldef/cel$a;->dZt:Ldef/cel;

    invoke-static {v0}, Ldef/cel;->b(Ldef/cel;)V

    .line 276
    iget-object v0, p0, Ldef/cel$a;->dZt:Ldef/cel;

    return-object v0
.end method

.method public pb(Ljava/lang/String;)Ldef/cel$a;
    .locals 1

    .line 265
    iget-object v0, p0, Ldef/cel$a;->dZt:Ldef/cel;

    invoke-static {v0, p1}, Ldef/cel;->a(Ldef/cel;Ljava/lang/String;)V

    return-object p0
.end method
