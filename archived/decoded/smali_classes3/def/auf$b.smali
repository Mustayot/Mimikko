.class Ldef/auf$b;
.super Ljava/lang/Object;
.source "AccelHelper.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/auf;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field final synthetic bPP:Ldef/auf;


# direct methods
.method private constructor <init>(Ldef/auf;)V
    .locals 0

    .line 260
    iput-object p1, p0, Ldef/auf$b;->bPP:Ldef/auf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldef/auf;Ldef/auf$1;)V
    .locals 0

    .line 260
    invoke-direct {p0, p1}, Ldef/auf$b;-><init>(Ldef/auf;)V

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 6

    .line 265
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 270
    :pswitch_0
    iget-object v0, p0, Ldef/auf$b;->bPP:Ldef/auf;

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    invoke-virtual {p1}, [F->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [F

    invoke-static {v0, p1}, Ldef/auf;->b(Ldef/auf;[F)[F

    .line 271
    iget-object p1, p0, Ldef/auf$b;->bPP:Ldef/auf;

    invoke-static {p1, v1}, Ldef/auf;->a(Ldef/auf;Z)Z

    goto :goto_0

    .line 267
    :pswitch_1
    iget-object v0, p0, Ldef/auf$b;->bPP:Ldef/auf;

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    invoke-virtual {p1}, [F->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [F

    invoke-static {v0, p1}, Ldef/auf;->a(Ldef/auf;[F)[F

    .line 275
    :goto_0
    iget-object p1, p0, Ldef/auf$b;->bPP:Ldef/auf;

    invoke-static {p1}, Ldef/auf;->a(Ldef/auf;)[F

    move-result-object p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Ldef/auf$b;->bPP:Ldef/auf;

    invoke-static {p1}, Ldef/auf;->b(Ldef/auf;)[F

    move-result-object p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Ldef/auf$b;->bPP:Ldef/auf;

    invoke-static {p1}, Ldef/auf;->c(Ldef/auf;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 276
    iget-object p1, p0, Ldef/auf$b;->bPP:Ldef/auf;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ldef/auf;->a(Ldef/auf;Z)Z

    const/16 p1, 0x10

    .line 278
    new-array v2, p1, [F

    .line 279
    new-array p1, p1, [F

    .line 281
    iget-object v3, p0, Ldef/auf$b;->bPP:Ldef/auf;

    invoke-static {v3}, Ldef/auf;->b(Ldef/auf;)[F

    move-result-object v3

    iget-object v4, p0, Ldef/auf$b;->bPP:Ldef/auf;

    invoke-static {v4}, Ldef/auf;->a(Ldef/auf;)[F

    move-result-object v4

    invoke-static {v2, p1, v3, v4}, Landroid/hardware/SensorManager;->getRotationMatrix([F[F[F[F)Z

    .line 283
    iget-object p1, p0, Ldef/auf$b;->bPP:Ldef/auf;

    invoke-static {p1}, Ldef/auf;->d(Ldef/auf;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Ldef/auf;->cy(Landroid/content/Context;)I

    move-result p1

    const/4 v2, 0x0

    const/4 v3, 0x2

    const v4, 0x411ce80a

    if-nez p1, :cond_0

    .line 290
    iget-object p1, p0, Ldef/auf$b;->bPP:Ldef/auf;

    invoke-static {p1}, Ldef/auf;->b(Ldef/auf;)[F

    move-result-object p1

    aget p1, p1, v0

    neg-float p1, p1

    div-float v2, p1, v4

    .line 291
    iget-object p1, p0, Ldef/auf$b;->bPP:Ldef/auf;

    invoke-static {p1}, Ldef/auf;->b(Ldef/auf;)[F

    move-result-object p1

    aget p1, p1, v1

    neg-float p1, p1

    div-float/2addr p1, v4

    .line 292
    iget-object v0, p0, Ldef/auf$b;->bPP:Ldef/auf;

    invoke-static {v0}, Ldef/auf;->b(Ldef/auf;)[F

    move-result-object v0

    aget v0, v0, v3

    neg-float v0, v0

    div-float/2addr v0, v4

    goto :goto_1

    :cond_0
    if-ne p1, v1, :cond_1

    .line 294
    iget-object p1, p0, Ldef/auf$b;->bPP:Ldef/auf;

    invoke-static {p1}, Ldef/auf;->b(Ldef/auf;)[F

    move-result-object p1

    aget p1, p1, v1

    div-float v2, p1, v4

    .line 295
    iget-object p1, p0, Ldef/auf$b;->bPP:Ldef/auf;

    invoke-static {p1}, Ldef/auf;->b(Ldef/auf;)[F

    move-result-object p1

    aget p1, p1, v0

    neg-float p1, p1

    div-float/2addr p1, v4

    .line 296
    iget-object v0, p0, Ldef/auf$b;->bPP:Ldef/auf;

    invoke-static {v0}, Ldef/auf;->b(Ldef/auf;)[F

    move-result-object v0

    aget v0, v0, v3

    neg-float v0, v0

    div-float/2addr v0, v4

    goto :goto_1

    :cond_1
    if-ne p1, v3, :cond_2

    .line 298
    iget-object p1, p0, Ldef/auf$b;->bPP:Ldef/auf;

    invoke-static {p1}, Ldef/auf;->b(Ldef/auf;)[F

    move-result-object p1

    aget p1, p1, v0

    div-float v2, p1, v4

    .line 299
    iget-object p1, p0, Ldef/auf$b;->bPP:Ldef/auf;

    invoke-static {p1}, Ldef/auf;->b(Ldef/auf;)[F

    move-result-object p1

    aget p1, p1, v1

    div-float/2addr p1, v4

    .line 300
    iget-object v0, p0, Ldef/auf$b;->bPP:Ldef/auf;

    invoke-static {v0}, Ldef/auf;->b(Ldef/auf;)[F

    move-result-object v0

    aget v0, v0, v3

    neg-float v0, v0

    div-float/2addr v0, v4

    goto :goto_1

    :cond_2
    const/4 v5, 0x3

    if-ne p1, v5, :cond_3

    .line 303
    iget-object p1, p0, Ldef/auf$b;->bPP:Ldef/auf;

    invoke-static {p1}, Ldef/auf;->b(Ldef/auf;)[F

    move-result-object p1

    aget p1, p1, v1

    neg-float p1, p1

    div-float v2, p1, v4

    .line 304
    iget-object p1, p0, Ldef/auf$b;->bPP:Ldef/auf;

    invoke-static {p1}, Ldef/auf;->b(Ldef/auf;)[F

    move-result-object p1

    aget p1, p1, v0

    div-float/2addr p1, v4

    .line 305
    iget-object v0, p0, Ldef/auf$b;->bPP:Ldef/auf;

    invoke-static {v0}, Ldef/auf;->b(Ldef/auf;)[F

    move-result-object v0

    aget v0, v0, v3

    neg-float v0, v0

    div-float/2addr v0, v4

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    const/4 v0, 0x0

    .line 309
    :goto_1
    iget-object v1, p0, Ldef/auf$b;->bPP:Ldef/auf;

    invoke-virtual {v1, v2, p1, v0}, Ldef/auf;->k(FFF)V

    :cond_4
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
