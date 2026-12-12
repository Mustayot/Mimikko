.class final Ldef/bbb$1;
.super Ldef/qu;
.source "Utils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bbb;->a(Landroid/content/Context;Landroid/net/Uri;Landroid/widget/ImageView;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/qu<",
        "Landroid/graphics/drawable/Drawable;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic cBY:I

.field final synthetic cBZ:I

.field final synthetic cCa:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(IILandroid/widget/ImageView;)V
    .locals 0

    .line 96
    iput p1, p0, Ldef/bbb$1;->cBY:I

    iput p2, p0, Ldef/bbb$1;->cBZ:I

    iput-object p3, p0, Ldef/bbb$1;->cCa:Landroid/widget/ImageView;

    invoke-direct {p0}, Ldef/qu;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/graphics/drawable/Drawable;Ldef/re;)V
    .locals 1
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/re;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/drawable/Drawable;",
            "Ldef/re<",
            "-",
            "Landroid/graphics/drawable/Drawable;",
            ">;)V"
        }
    .end annotation

    .line 99
    iget p2, p0, Ldef/bbb$1;->cBY:I

    iget v0, p0, Ldef/bbb$1;->cBZ:I

    invoke-static {p1, p2, v0}, Ldef/bbb;->b(Landroid/graphics/drawable/Drawable;II)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 100
    iget-object p2, p0, Ldef/bbb$1;->cCa:Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;Ldef/re;)V
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/re;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 96
    check-cast p1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p1, p2}, Ldef/bbb$1;->a(Landroid/graphics/drawable/Drawable;Ldef/re;)V

    return-void
.end method
