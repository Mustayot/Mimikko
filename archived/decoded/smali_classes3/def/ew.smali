.class public Ldef/ew;
.super Ljava/lang/Object;
.source "LogisticsCenter.java"


# static fields
.field private static mContext:Landroid/content/Context;

.field static mu:Ljava/util/concurrent/ThreadPoolExecutor;

.field private static mv:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static L(Ljava/lang/String;)V
    .locals 4

    .line 79
    invoke-static {p0}, Ldef/gk;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 81
    :try_start_0
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    .line 82
    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 83
    instance-of v1, v0, Ldef/fy;

    if-eqz v1, :cond_0

    .line 84
    check-cast v0, Ldef/fy;

    invoke-static {v0}, Ldef/ew;->a(Ldef/fy;)V

    goto :goto_0

    .line 85
    :cond_0
    instance-of v1, v0, Ldef/fw;

    if-eqz v1, :cond_1

    .line 86
    check-cast v0, Ldef/fw;

    invoke-static {v0}, Ldef/ew;->a(Ldef/fw;)V

    goto :goto_0

    .line 87
    :cond_1
    instance-of v1, v0, Ldef/fs;

    if-eqz v1, :cond_2

    .line 88
    check-cast v0, Ldef/fs;

    invoke-static {v0}, Ldef/ew;->a(Ldef/fs;)V

    goto :goto_0

    .line 90
    :cond_2
    sget-object v0, Ldef/ga;->mW:Ldef/ft;

    const-string v1, "ARouter::"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "register failed, class name: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " should implements one of IRouteRoot/IProviderGroup/IInterceptorGroup."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ldef/ft;->n(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 94
    :catch_0
    sget-object v0, Ldef/ga;->mW:Ldef/ft;

    const-string v1, "ARouter::"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "register class error:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, v1, p0}, Ldef/ft;->p(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public static M(Ljava/lang/String;)Ldef/fb;
    .locals 2

    .line 219
    sget-object v0, Ldef/ex;->mB:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ldef/fj;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 224
    :cond_0
    new-instance v0, Ldef/fb;

    invoke-virtual {p0}, Ldef/fj;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Ldef/fj;->getGroup()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Ldef/fb;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static declared-synchronized a(Landroid/content/Context;Ljava/util/concurrent/ThreadPoolExecutor;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/ey;
        }
    .end annotation

    const-class v0, Ldef/ew;

    monitor-enter v0

    .line 153
    :try_start_0
    sput-object p0, Ldef/ew;->mContext:Landroid/content/Context;

    .line 154
    sput-object p1, Ldef/ew;->mu:Ljava/util/concurrent/ThreadPoolExecutor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 157
    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 160
    invoke-static {}, Ldef/ew;->eJ()V

    .line 161
    sget-boolean p1, Ldef/ew;->mv:Z

    const/4 v3, 0x0

    if-eqz p1, :cond_0

    .line 162
    sget-object p0, Ldef/ga;->mW:Ldef/ft;

    const-string p1, "ARouter::"

    const-string v4, "Load router map by arouter-auto-register plugin."

    invoke-interface {p0, p1, v4}, Ldef/ft;->n(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3

    .line 167
    :cond_0
    invoke-static {}, Ldef/ga;->fh()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-static {p0}, Ldef/gj;->E(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    .line 177
    :cond_1
    sget-object p1, Ldef/ga;->mW:Ldef/ft;

    const-string v4, "ARouter::"

    const-string v5, "Load router map from cache."

    invoke-interface {p1, v4, v5}, Ldef/ft;->n(Ljava/lang/String;Ljava/lang/String;)V

    .line 178
    new-instance p1, Ljava/util/HashSet;

    const-string v4, "SP_AROUTER_CACHE"

    invoke-virtual {p0, v4, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v4, "ROUTER_MAP"

    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    invoke-interface {p0, v4, v5}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    goto :goto_1

    .line 168
    :cond_2
    :goto_0
    sget-object p1, Ldef/ga;->mW:Ldef/ft;

    const-string v4, "ARouter::"

    const-string v5, "Run with debug mode or new install, rebuild router map."

    invoke-interface {p1, v4, v5}, Ldef/ft;->n(Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    sget-object p1, Ldef/ew;->mContext:Landroid/content/Context;

    const-string v4, "com.alibaba.android.arouter.routes"

    invoke-static {p1, v4}, Ldef/gf;->p(Landroid/content/Context;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    .line 171
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "SP_AROUTER_CACHE"

    .line 172
    invoke-virtual {p0, v4, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "ROUTER_MAP"

    invoke-interface {v4, v5, p1}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 175
    :cond_3
    invoke-static {p0}, Ldef/gj;->F(Landroid/content/Context;)V

    .line 181
    :goto_1
    sget-object p0, Ldef/ga;->mW:Ldef/ft;

    const-string v4, "ARouter::"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Find router map finished, map size = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", cost "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const/4 v8, 0x0

    sub-long/2addr v6, v1

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " ms."

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v4, v1}, Ldef/ft;->n(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 184
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const-string v4, "com.alibaba.android.arouter.routes.ARouter$$Root"

    .line 185
    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 187
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {p1, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {p1, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/fy;

    check-cast p1, Ldef/fy;

    sget-object v4, Ldef/ex;->mx:Ljava/util/Map;

    invoke-interface {p1, v4}, Ldef/fy;->loadInto(Ljava/util/Map;)V

    goto :goto_2

    :cond_5
    const-string v4, "com.alibaba.android.arouter.routes.ARouter$$Interceptors"

    .line 188
    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 190
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {p1, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {p1, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/fs;

    check-cast p1, Ldef/fs;

    sget-object v4, Ldef/ex;->mC:Ljava/util/Map;

    invoke-interface {p1, v4}, Ldef/fs;->loadInto(Ljava/util/Map;)V

    goto :goto_2

    :cond_6
    const-string v4, "com.alibaba.android.arouter.routes.ARouter$$Providers"

    .line 191
    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 193
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {p1, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {p1, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/fw;

    check-cast p1, Ldef/fw;

    sget-object v4, Ldef/ex;->mB:Ljava/util/Map;

    invoke-interface {p1, v4}, Ldef/fw;->loadInto(Ljava/util/Map;)V

    goto :goto_2

    .line 198
    :cond_7
    :goto_3
    sget-object p0, Ldef/ga;->mW:Ldef/ft;

    const-string p1, "ARouter::"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Load root element finished, cost "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const/4 v7, 0x0

    sub-long/2addr v5, v1

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " ms."

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, p1, v1}, Ldef/ft;->n(Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    sget-object p0, Ldef/ex;->mx:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    if-nez p0, :cond_8

    .line 201
    sget-object p0, Ldef/ga;->mW:Ldef/ft;

    const-string p1, "ARouter::"

    const-string v1, "No mapping files were found, check your configuration please!"

    invoke-interface {p0, p1, v1}, Ldef/ft;->p(Ljava/lang/String;Ljava/lang/String;)V

    .line 204
    :cond_8
    invoke-static {}, Ldef/ga;->fh()Z

    move-result p0

    if-eqz p0, :cond_9

    .line 205
    sget-object p0, Ldef/ga;->mW:Ldef/ft;

    const-string p1, "ARouter::"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    const-string v2, "LogisticsCenter has already been loaded, GroupIndex[%d], InterceptorIndex[%d], ProviderIndex[%d]"

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    sget-object v5, Ldef/ex;->mx:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->size()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v3

    const/4 v3, 0x1

    sget-object v5, Ldef/ex;->mC:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->size()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v3

    const/4 v3, 0x2

    sget-object v5, Ldef/ex;->mB:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->size()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v3

    invoke-static {v1, v2, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, p1, v1}, Ldef/ft;->m(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 210
    :cond_9
    monitor-exit v0

    return-void

    :catch_0
    move-exception p0

    .line 208
    :try_start_2
    new-instance p1, Ldef/ey;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ARouter::ARouter init logistics center exception! ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ldef/ey;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception p0

    .line 152
    monitor-exit v0

    throw p0
.end method

.method private static a(Ldef/fb;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 327
    invoke-static {p2}, Ldef/gk;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    invoke-static {p3}, Ldef/gk;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    if-eqz p1, :cond_b

    .line 333
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sget-object v1, Lcom/alibaba/android/arouter/facade/enums/TypeKind;->BOOLEAN:Lcom/alibaba/android/arouter/facade/enums/TypeKind;

    invoke-virtual {v1}, Lcom/alibaba/android/arouter/facade/enums/TypeKind;->ordinal()I

    move-result v1

    if-ne v0, v1, :cond_1

    .line 334
    invoke-static {p3}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p1

    invoke-virtual {p0, p2, p1}, Ldef/fb;->c(Ljava/lang/String;Z)Ldef/fb;

    goto/16 :goto_1

    .line 335
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sget-object v1, Lcom/alibaba/android/arouter/facade/enums/TypeKind;->BYTE:Lcom/alibaba/android/arouter/facade/enums/TypeKind;

    invoke-virtual {v1}, Lcom/alibaba/android/arouter/facade/enums/TypeKind;->ordinal()I

    move-result v1

    if-ne v0, v1, :cond_2

    .line 336
    invoke-static {p3}, Ljava/lang/Byte;->valueOf(Ljava/lang/String;)Ljava/lang/Byte;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Byte;->byteValue()B

    move-result p1

    invoke-virtual {p0, p2, p1}, Ldef/fb;->a(Ljava/lang/String;B)Ldef/fb;

    goto/16 :goto_1

    .line 337
    :cond_2
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sget-object v1, Lcom/alibaba/android/arouter/facade/enums/TypeKind;->SHORT:Lcom/alibaba/android/arouter/facade/enums/TypeKind;

    invoke-virtual {v1}, Lcom/alibaba/android/arouter/facade/enums/TypeKind;->ordinal()I

    move-result v1

    if-ne v0, v1, :cond_3

    .line 338
    invoke-static {p3}, Ljava/lang/Short;->valueOf(Ljava/lang/String;)Ljava/lang/Short;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Short;->shortValue()S

    move-result p1

    invoke-virtual {p0, p2, p1}, Ldef/fb;->a(Ljava/lang/String;S)Ldef/fb;

    goto/16 :goto_1

    .line 339
    :cond_3
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sget-object v1, Lcom/alibaba/android/arouter/facade/enums/TypeKind;->INT:Lcom/alibaba/android/arouter/facade/enums/TypeKind;

    invoke-virtual {v1}, Lcom/alibaba/android/arouter/facade/enums/TypeKind;->ordinal()I

    move-result v1

    if-ne v0, v1, :cond_4

    .line 340
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p2, p1}, Ldef/fb;->i(Ljava/lang/String;I)Ldef/fb;

    goto/16 :goto_1

    .line 341
    :cond_4
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sget-object v1, Lcom/alibaba/android/arouter/facade/enums/TypeKind;->LONG:Lcom/alibaba/android/arouter/facade/enums/TypeKind;

    invoke-virtual {v1}, Lcom/alibaba/android/arouter/facade/enums/TypeKind;->ordinal()I

    move-result v1

    if-ne v0, v1, :cond_5

    .line 342
    invoke-static {p3}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p0, p2, v0, v1}, Ldef/fb;->a(Ljava/lang/String;J)Ldef/fb;

    goto/16 :goto_1

    .line 343
    :cond_5
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sget-object v1, Lcom/alibaba/android/arouter/facade/enums/TypeKind;->FLOAT:Lcom/alibaba/android/arouter/facade/enums/TypeKind;

    invoke-virtual {v1}, Lcom/alibaba/android/arouter/facade/enums/TypeKind;->ordinal()I

    move-result v1

    if-ne v0, v1, :cond_6

    .line 344
    invoke-static {p3}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {p0, p2, p1}, Ldef/fb;->b(Ljava/lang/String;F)Ldef/fb;

    goto/16 :goto_1

    .line 345
    :cond_6
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sget-object v1, Lcom/alibaba/android/arouter/facade/enums/TypeKind;->DOUBLE:Lcom/alibaba/android/arouter/facade/enums/TypeKind;

    invoke-virtual {v1}, Lcom/alibaba/android/arouter/facade/enums/TypeKind;->ordinal()I

    move-result v1

    if-ne v0, v1, :cond_7

    .line 346
    invoke-static {p3}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p0, p2, v0, v1}, Ldef/fb;->a(Ljava/lang/String;D)Ldef/fb;

    goto :goto_1

    .line 347
    :cond_7
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sget-object v1, Lcom/alibaba/android/arouter/facade/enums/TypeKind;->STRING:Lcom/alibaba/android/arouter/facade/enums/TypeKind;

    invoke-virtual {v1}, Lcom/alibaba/android/arouter/facade/enums/TypeKind;->ordinal()I

    move-result v1

    if-ne v0, v1, :cond_8

    .line 348
    invoke-virtual {p0, p2, p3}, Ldef/fb;->l(Ljava/lang/String;Ljava/lang/String;)Ldef/fb;

    goto :goto_1

    .line 349
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sget-object v1, Lcom/alibaba/android/arouter/facade/enums/TypeKind;->PARCELABLE:Lcom/alibaba/android/arouter/facade/enums/TypeKind;

    invoke-virtual {v1}, Lcom/alibaba/android/arouter/facade/enums/TypeKind;->ordinal()I

    move-result v1

    if-ne v0, v1, :cond_9

    goto :goto_1

    .line 351
    :cond_9
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    sget-object v0, Lcom/alibaba/android/arouter/facade/enums/TypeKind;->OBJECT:Lcom/alibaba/android/arouter/facade/enums/TypeKind;

    invoke-virtual {v0}, Lcom/alibaba/android/arouter/facade/enums/TypeKind;->ordinal()I

    move-result v0

    if-ne p1, v0, :cond_a

    .line 352
    invoke-virtual {p0, p2, p3}, Ldef/fb;->l(Ljava/lang/String;Ljava/lang/String;)Ldef/fb;

    goto :goto_1

    .line 354
    :cond_a
    invoke-virtual {p0, p2, p3}, Ldef/fb;->l(Ljava/lang/String;Ljava/lang/String;)Ldef/fb;

    goto :goto_1

    :catch_0
    move-exception p0

    goto :goto_0

    .line 357
    :cond_b
    invoke-virtual {p0, p2, p3}, Ldef/fb;->l(Ljava/lang/String;Ljava/lang/String;)Ldef/fb;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 360
    :goto_0
    sget-object p1, Ldef/ga;->mW:Ldef/ft;

    const-string p2, "ARouter::"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "LogisticsCenter setValue failed! "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p2, p0}, Ldef/ft;->o(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void

    :cond_c
    :goto_2
    return-void
.end method

.method private static a(Ldef/fs;)V
    .locals 1

    .line 119
    invoke-static {}, Ldef/ew;->eK()V

    if-eqz p0, :cond_0

    .line 121
    sget-object v0, Ldef/ex;->mC:Ljava/util/Map;

    invoke-interface {p0, v0}, Ldef/fs;->loadInto(Ljava/util/Map;)V

    :cond_0
    return-void
.end method

.method private static a(Ldef/fw;)V
    .locals 1

    .line 132
    invoke-static {}, Ldef/ew;->eK()V

    if-eqz p0, :cond_0

    .line 134
    sget-object v0, Ldef/ex;->mB:Ljava/util/Map;

    invoke-interface {p0, v0}, Ldef/fw;->loadInto(Ljava/util/Map;)V

    :cond_0
    return-void
.end method

.method private static a(Ldef/fy;)V
    .locals 1

    .line 106
    invoke-static {}, Ldef/ew;->eK()V

    if-eqz p0, :cond_0

    .line 108
    sget-object v0, Ldef/ex;->mx:Ljava/util/Map;

    invoke-interface {p0, v0}, Ldef/fy;->loadInto(Ljava/util/Map;)V

    :cond_0
    return-void
.end method

.method public static declared-synchronized b(Ldef/fb;)V
    .locals 11

    const-class v0, Ldef/ew;

    monitor-enter v0

    if-eqz p0, :cond_8

    .line 238
    :try_start_0
    sget-object v1, Ldef/ex;->my:Ljava/util/Map;

    invoke-virtual {p0}, Ldef/fb;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/fj;

    const/4 v2, 0x0

    if-nez v1, :cond_3

    .line 240
    sget-object v1, Ldef/ex;->mx:Ljava/util/Map;

    invoke-virtual {p0}, Ldef/fb;->getGroup()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_2

    .line 246
    :try_start_1
    invoke-static {}, Ldef/ga;->fh()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x2

    if-eqz v3, :cond_0

    .line 247
    sget-object v3, Ldef/ga;->mW:Ldef/ft;

    const-string v6, "ARouter::"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    const-string v8, "The group [%s] starts loading, trigger by [%s]"

    new-array v9, v5, [Ljava/lang/Object;

    invoke-virtual {p0}, Ldef/fb;->getGroup()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v2

    invoke-virtual {p0}, Ldef/fb;->getPath()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v4

    invoke-static {v7, v8, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v3, v6, v7}, Ldef/ft;->m(Ljava/lang/String;Ljava/lang/String;)V

    .line 250
    :cond_0
    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/fx;

    .line 251
    sget-object v3, Ldef/ex;->my:Ljava/util/Map;

    invoke-interface {v1, v3}, Ldef/fx;->loadInto(Ljava/util/Map;)V

    .line 252
    sget-object v1, Ldef/ex;->mx:Ljava/util/Map;

    invoke-virtual {p0}, Ldef/fb;->getGroup()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 254
    invoke-static {}, Ldef/ga;->fh()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 255
    sget-object v1, Ldef/ga;->mW:Ldef/ft;

    const-string v3, "ARouter::"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    const-string v7, "The group [%s] has already been loaded, trigger by [%s]"

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {p0}, Ldef/fb;->getGroup()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v5, v2

    invoke-virtual {p0}, Ldef/fb;->getPath()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v5, v4

    invoke-static {v6, v7, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v3, v2}, Ldef/ft;->m(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 261
    :cond_1
    :try_start_2
    invoke-static {p0}, Ldef/ew;->b(Ldef/fb;)V

    goto/16 :goto_2

    :catch_0
    move-exception p0

    .line 258
    new-instance v1, Ldef/ey;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ARouter::Fatal exception when loading group meta. ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ldef/ey;-><init>(Ljava/lang/String;)V

    throw v1

    .line 242
    :cond_2
    new-instance v1, Ldef/fa;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ARouter::There is no route match the path ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ldef/fb;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "], in group ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ldef/fb;->getGroup()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ldef/fa;-><init>(Ljava/lang/String;)V

    throw v1

    .line 264
    :cond_3
    invoke-virtual {v1}, Ldef/fj;->eZ()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {p0, v3}, Ldef/fb;->m(Ljava/lang/Class;)Ldef/fj;

    .line 265
    invoke-virtual {v1}, Ldef/fj;->eY()Lcom/alibaba/android/arouter/facade/enums/RouteType;

    move-result-object v3

    invoke-virtual {p0, v3}, Ldef/fb;->a(Lcom/alibaba/android/arouter/facade/enums/RouteType;)Ldef/fj;

    .line 266
    invoke-virtual {v1}, Ldef/fj;->getPriority()I

    move-result v3

    invoke-virtual {p0, v3}, Ldef/fb;->A(I)Ldef/fj;

    .line 267
    invoke-virtual {v1}, Ldef/fj;->fa()I

    move-result v3

    invoke-virtual {p0, v3}, Ldef/fb;->B(I)Ldef/fj;

    .line 269
    invoke-virtual {p0}, Ldef/fb;->getUri()Landroid/net/Uri;

    move-result-object v3

    if-eqz v3, :cond_6

    .line 271
    invoke-static {v3}, Ldef/gk;->e(Landroid/net/Uri;)Ljava/util/Map;

    move-result-object v4

    .line 272
    invoke-virtual {v1}, Ldef/fj;->eW()Ljava/util/Map;

    move-result-object v5

    .line 274
    invoke-static {v5}, Ldef/gi;->d(Ljava/util/Map;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 276
    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    .line 278
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    .line 279
    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 280
    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v4, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 277
    invoke-static {p0, v8, v9, v7}, Ldef/ew;->a(Ldef/fb;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 284
    :cond_4
    invoke-virtual {p0}, Ldef/fb;->getExtras()Landroid/os/Bundle;

    move-result-object v4

    const-string v6, "wmHzgD4lOj5o4241"

    invoke-interface {v5}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v5

    new-array v7, v2, [Ljava/lang/String;

    invoke-interface {v5, v7}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/String;

    invoke-virtual {v4, v6, v5}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_5
    const-string v4, "NTeRQWvye18AkPd6G"

    .line 288
    invoke-virtual {v3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v4, v3}, Ldef/fb;->l(Ljava/lang/String;Ljava/lang/String;)Ldef/fb;

    .line 291
    :cond_6
    sget-object v3, Ldef/ew$1;->mw:[I

    invoke-virtual {v1}, Ldef/fj;->eY()Lcom/alibaba/android/arouter/facade/enums/RouteType;

    move-result-object v4

    invoke-virtual {v4}, Lcom/alibaba/android/arouter/facade/enums/RouteType;->ordinal()I

    move-result v4

    aget v3, v3, v4

    packed-switch v3, :pswitch_data_0

    goto :goto_2

    .line 311
    :pswitch_0
    invoke-virtual {p0}, Ldef/fb;->eR()Ldef/fb;

    goto :goto_2

    .line 294
    :pswitch_1
    invoke-virtual {v1}, Ldef/fj;->eZ()Ljava/lang/Class;

    move-result-object v1

    .line 295
    sget-object v3, Ldef/ex;->mz:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/fv;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v3, :cond_7

    .line 299
    :try_start_3
    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Ldef/fv;

    .line 300
    sget-object v2, Ldef/ew;->mContext:Landroid/content/Context;

    invoke-interface {v3, v2}, Ldef/fv;->init(Landroid/content/Context;)V

    .line 301
    sget-object v2, Ldef/ex;->mz:Ljava/util/Map;

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :catch_1
    move-exception p0

    .line 304
    :try_start_4
    new-instance v1, Ldef/ey;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Init provider failed! "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ldef/ey;-><init>(Ljava/lang/String;)V

    throw v1

    .line 307
    :cond_7
    :goto_1
    invoke-virtual {p0, v3}, Ldef/fb;->a(Ldef/fv;)Ldef/fb;

    .line 308
    invoke-virtual {p0}, Ldef/fb;->eR()Ldef/fb;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 316
    :goto_2
    monitor-exit v0

    return-void

    .line 235
    :cond_8
    :try_start_5
    new-instance p0, Ldef/fa;

    const-string v1, "ARouter::No postcard!"

    invoke-direct {p0, v1}, Ldef/fa;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :catchall_0
    move-exception p0

    .line 233
    monitor-exit v0

    throw p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static eJ()V
    .locals 1

    const/4 v0, 0x0

    .line 64
    sput-boolean v0, Ldef/ew;->mv:Z

    return-void
.end method

.method private static eK()V
    .locals 1

    .line 144
    sget-boolean v0, Ldef/ew;->mv:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 145
    sput-boolean v0, Ldef/ew;->mv:Z

    :cond_0
    return-void
.end method

.method public static suspend()V
    .locals 0

    .line 368
    invoke-static {}, Ldef/ex;->clear()V

    return-void
.end method
