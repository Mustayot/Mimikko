.class final Ldef/hn$3;
.super Ljava/lang/Object;
.source "Collectors.java"

# interfaces
.implements Ldef/is;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/hn;->a(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;)Ldef/hm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/is<",
        "Ljava/lang/StringBuilder;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic apE:Ljava/lang/String;

.field final synthetic apF:Ljava/lang/CharSequence;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/CharSequence;)V
    .locals 0

    .line 243
    iput-object p1, p0, Ldef/hn$3;->apE:Ljava/lang/String;

    iput-object p2, p0, Ldef/hn$3;->apF:Ljava/lang/CharSequence;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/StringBuilder;)Ljava/lang/String;
    .locals 1

    .line 246
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_0

    .line 247
    iget-object p1, p0, Ldef/hn$3;->apE:Ljava/lang/String;

    return-object p1

    .line 249
    :cond_0
    iget-object v0, p0, Ldef/hn$3;->apF:Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 250
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 243
    check-cast p1, Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ldef/hn$3;->a(Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
