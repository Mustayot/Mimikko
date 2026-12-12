.class public Ldef/cfe;
.super Ljava/lang/Object;
.source "InterTypeDeclarationImpl.java"

# interfaces
.implements Lorg/aspectj/lang/reflect/o;


# instance fields
.field private aVm:I

.field private dZW:Lorg/aspectj/lang/reflect/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/aspectj/lang/reflect/c<",
            "*>;"
        }
    .end annotation
.end field

.field protected eao:Ljava/lang/String;

.field private eap:Lorg/aspectj/lang/reflect/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/aspectj/lang/reflect/c<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/aspectj/lang/reflect/c;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/aspectj/lang/reflect/c<",
            "*>;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Ldef/cfe;->dZW:Lorg/aspectj/lang/reflect/c;

    .line 30
    iput-object p2, p0, Ldef/cfe;->eao:Ljava/lang/String;

    .line 31
    iput p3, p0, Ldef/cfe;->aVm:I

    .line 33
    :try_start_0
    invoke-interface {p1}, Lorg/aspectj/lang/reflect/c;->aVv()Ljava/lang/Class;

    move-result-object p1

    invoke-static {p2, p1}, Ldef/cfm;->o(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/reflect/Type;

    move-result-object p1

    check-cast p1, Lorg/aspectj/lang/reflect/c;

    iput-object p1, p0, Ldef/cfe;->eap:Lorg/aspectj/lang/reflect/c;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public constructor <init>(Lorg/aspectj/lang/reflect/c;Lorg/aspectj/lang/reflect/c;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/aspectj/lang/reflect/c<",
            "*>;",
            "Lorg/aspectj/lang/reflect/c<",
            "*>;I)V"
        }
    .end annotation

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Ldef/cfe;->dZW:Lorg/aspectj/lang/reflect/c;

    .line 41
    iput-object p2, p0, Ldef/cfe;->eap:Lorg/aspectj/lang/reflect/c;

    .line 42
    invoke-interface {p2}, Lorg/aspectj/lang/reflect/c;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/cfe;->eao:Ljava/lang/String;

    .line 43
    iput p3, p0, Ldef/cfe;->aVm:I

    return-void
.end method


# virtual methods
.method public aVp()Lorg/aspectj/lang/reflect/c;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/aspectj/lang/reflect/c<",
            "*>;"
        }
    .end annotation

    .line 50
    iget-object v0, p0, Ldef/cfe;->dZW:Lorg/aspectj/lang/reflect/c;

    return-object v0
.end method

.method public aWe()Lorg/aspectj/lang/reflect/c;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/aspectj/lang/reflect/c<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 57
    iget-object v0, p0, Ldef/cfe;->eap:Lorg/aspectj/lang/reflect/c;

    if-eqz v0, :cond_0

    .line 58
    iget-object v0, p0, Ldef/cfe;->eap:Lorg/aspectj/lang/reflect/c;

    return-object v0

    .line 57
    :cond_0
    new-instance v0, Ljava/lang/ClassNotFoundException;

    iget-object v1, p0, Ldef/cfe;->eao:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/ClassNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getModifiers()I
    .locals 1

    .line 65
    iget v0, p0, Ldef/cfe;->aVm:I

    return v0
.end method
