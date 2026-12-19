.class public final synthetic Ldev/verlari/relapse/Mdns$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Ldev/verlari/relapse/Mdns$Svc;

    check-cast p2, Ldev/verlari/relapse/Mdns$Svc;

    invoke-static {p1, p2}, Ldev/verlari/relapse/Mdns;->lambda$connectAll$0(Ldev/verlari/relapse/Mdns$Svc;Ldev/verlari/relapse/Mdns$Svc;)I

    move-result p1

    return p1
.end method
