.class public final synthetic Ldef/-$$Lambda$bfm$ZzaKw1iJVA5mQacYilUTLN4DzwM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/bfm$a;


# instance fields
.field private final synthetic f$0:Ldef/bfm;

.field private final synthetic f$1:Landroid/graphics/Bitmap;

.field private final synthetic f$2:Landroid/content/ComponentName;

.field private final synthetic f$3:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Ldef/bfm;Landroid/graphics/Bitmap;Landroid/content/ComponentName;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bfm$ZzaKw1iJVA5mQacYilUTLN4DzwM;->f$0:Ldef/bfm;

    iput-object p2, p0, Ldef/-$$Lambda$bfm$ZzaKw1iJVA5mQacYilUTLN4DzwM;->f$1:Landroid/graphics/Bitmap;

    iput-object p3, p0, Ldef/-$$Lambda$bfm$ZzaKw1iJVA5mQacYilUTLN4DzwM;->f$2:Landroid/content/ComponentName;

    iput-object p4, p0, Ldef/-$$Lambda$bfm$ZzaKw1iJVA5mQacYilUTLN4DzwM;->f$3:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final obtain()Landroid/graphics/Bitmap;
    .locals 4

    iget-object v0, p0, Ldef/-$$Lambda$bfm$ZzaKw1iJVA5mQacYilUTLN4DzwM;->f$0:Ldef/bfm;

    iget-object v1, p0, Ldef/-$$Lambda$bfm$ZzaKw1iJVA5mQacYilUTLN4DzwM;->f$1:Landroid/graphics/Bitmap;

    iget-object v2, p0, Ldef/-$$Lambda$bfm$ZzaKw1iJVA5mQacYilUTLN4DzwM;->f$2:Landroid/content/ComponentName;

    iget-object v3, p0, Ldef/-$$Lambda$bfm$ZzaKw1iJVA5mQacYilUTLN4DzwM;->f$3:Landroid/content/Context;

    invoke-static {v0, v1, v2, v3}, Ldef/bfm;->lambda$ZzaKw1iJVA5mQacYilUTLN4DzwM(Ldef/bfm;Landroid/graphics/Bitmap;Landroid/content/ComponentName;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method
