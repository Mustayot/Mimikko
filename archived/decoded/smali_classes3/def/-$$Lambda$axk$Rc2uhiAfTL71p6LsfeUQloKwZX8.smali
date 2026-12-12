.class public final synthetic Ldef/-$$Lambda$axk$Rc2uhiAfTL71p6LsfeUQloKwZX8;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private final synthetic f$0:Ldef/axk;

.field private final synthetic f$1:I

.field private final synthetic f$2:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Ldef/axk;ILjava/util/List;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$axk$Rc2uhiAfTL71p6LsfeUQloKwZX8;->f$0:Ldef/axk;

    iput p2, p0, Ldef/-$$Lambda$axk$Rc2uhiAfTL71p6LsfeUQloKwZX8;->f$1:I

    iput-object p3, p0, Ldef/-$$Lambda$axk$Rc2uhiAfTL71p6LsfeUQloKwZX8;->f$2:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    iget-object v0, p0, Ldef/-$$Lambda$axk$Rc2uhiAfTL71p6LsfeUQloKwZX8;->f$0:Ldef/axk;

    iget v1, p0, Ldef/-$$Lambda$axk$Rc2uhiAfTL71p6LsfeUQloKwZX8;->f$1:I

    iget-object v2, p0, Ldef/-$$Lambda$axk$Rc2uhiAfTL71p6LsfeUQloKwZX8;->f$2:Ljava/util/List;

    invoke-static {v0, v1, v2, p1, p2}, Ldef/axk;->lambda$Rc2uhiAfTL71p6LsfeUQloKwZX8(Ldef/axk;ILjava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method
