.class public Landroid/media/MediaRouter2;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getSystemController()Landroid/media/MediaRouter2$RoutingController;
    .locals 2
    new-instance v0, Landroid/media/MediaRouter2$RoutingController;
    invoke-direct {v0}, Landroid/media/MediaRouter2$RoutingController;-><init>()V
    return-object v0
.end method

.method public unregisterTransferCallback(Landroid/media/MediaRouter2$TransferCallback;)V
    .locals 2
    return-void
.end method

.method public setRouteListingPreference(Landroid/media/RouteListingPreference;)V
    .locals 2
    return-void
.end method

.method public transferTo(Landroid/media/MediaRoute2Info;)V
    .locals 2
    return-void
.end method

.method public getRoutes()Ljava/util/List;
    .locals 2
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    return-object v0
.end method

.method public static getInstance(Landroid/content/Context;)Landroid/media/MediaRouter2;
    .locals 2
    new-instance v0, Landroid/media/MediaRouter2;
    invoke-direct {v0}, Landroid/media/MediaRouter2;-><init>()V
    return-object v0
.end method

.method public registerRouteCallback(Ljava/util/concurrent/Executor;Landroid/media/MediaRouter2$RouteCallback;Landroid/media/RouteDiscoveryPreference;)V
    .locals 2
    return-void
.end method

.method public registerTransferCallback(Ljava/util/concurrent/Executor;Landroid/media/MediaRouter2$TransferCallback;)V
    .locals 2
    return-void
.end method

.method public registerControllerCallback(Ljava/util/concurrent/Executor;Landroid/media/MediaRouter2$ControllerCallback;)V
    .locals 2
    return-void
.end method

.method public unregisterControllerCallback(Landroid/media/MediaRouter2$ControllerCallback;)V
    .locals 2
    return-void
.end method

.method public unregisterRouteCallback(Landroid/media/MediaRouter2$RouteCallback;)V
    .locals 2
    return-void
.end method
