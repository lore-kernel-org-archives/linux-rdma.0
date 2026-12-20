Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797758209;
	b=gpAmPHGGv1n1KPliMda9hdp6iOtRJ7/gdFuUGhnFjyj9WnkPbtSB8FfKXqPF4iQLME7W
	 cET7wpJj8NL8VzvniF4XKbszmaTJ8Hi121LZwh7sWJSQc9DGxv1Z3Cv6pGqKwmgcw+wlg
	 FwVBcqyCA4oOUknYOu95vjEbt/x/mCebV6D0kEh8VEYLrLQ1Bw8/+K09KouAyPAdBYc7o
	 msIGrd02zvn4rpOZD+90jjzMPP+n9zJkDRSG51deO01MsfrDa8OGuqXvhms+jrTpQ/7gO
	 9tvurpQ2TN1Jo/JpovnZXK01psxpg7n5B7/e/G3j3kW/Q+R55lcbN5zTTO9PxTpAb0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797758209;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h94F2Fwyd33YSgiF0NEQ5Sws2xuSwAeX1CyAg7nFUtc=;
	b=phKARBLS4IcBwq3ssqa5sET5PSJZ+yQxTB7ODnOutE8wLS5ksJ8U2aA1EGNYgr9SV+8T
	 6EmtHKRgWFjUuSmGc3MhCxvKCc5rYPWZ4aOCPs/HHLqocoBwn2HOr3fV18wkle+mKUO5F
	 IRsAgAvOhYvvWR/Dy3c86SdURnKfVzUhYD0XPP/uvxLe4ECFmsIKgRJ+Qtff8Gqyg9TRw
	 wzxGMHpQwhdePGLfEzTRIUkD9HFdeaqSvMJ+phjijQB5AwIPoOioCmvSIQ0kXGurZlsn3
	 ZzCUWW8hjraVeY5VQesMDyVFfRZ75RJj8GfFFFzG6D7YugOxxKJUfXNAjNaUDQdOYpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sdd4BFYA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E38606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 09:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sdd4BFYA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7609A1F000D9;
	Sun, 20 Dec 2026 09:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797758208;
	bh=h94F2Fwyd33YSgiF0NEQ5Sws2xuSwAeX1CyAg7nFUtc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Sdd4BFYAepYyQ/txqBE9mcCRyihwhakgyM/EDpEzpWBQxMm5+OWTZdXhSmxdiwGk2
	 UzVMlTR5yRUJnOWIqyto/4TeBWJI5fq/1Fj5M3QJh+SJDuIQ2WCdR+JqurAqfUOi+N
	 jXq89t+J3c+AI+Z0sjj4cgRf4e7uNkVaaL6L+41AthELDwdeyGAA42N6cnzMLBngjE
	 ooi5DlYo4r2FAV0W5pWCqP9/eIMeP4yTv4/AcQKlm4CSC2ZzbWaqs9pqaZNEuRE+3b
	 jo8kWGsHolOgjvgH5NeA2TIZwl7pLOpQHjs2mi2Q/nhrDWRUBabMe2EfhgEszMkYSp
	 GDN4nQS9R4G2A==
Message-ID: <sashiko-outbox-280209@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-rc v2] RDMA/rxe: fix per-netns UDP socket lifetime
 races
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shirong Zhao" <shxzhaosr@163.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261219091620.18-1-shxzhaosr@163.com>
References: <20261219091620.18-1-shxzhaosr@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 09:16:48 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] RDMA/rxe: use-after-free of rxe in rxe_net_add() after
  rxe_add()
- [High] RDMA/rxe: per-netns UAF when rxe_ns_detach() races
  cleanup_net()
- [Medium] RDMA/rxe: TOCTOU re-attach after detach in rxe_net_add()
- [Medium] RDMA/rxe: EADDRINUSE race between rxe_ns_detach() and
  rxe_ns_attach()
- [Medium] RDMA/rxe: synchronize_rcu() called under rtnl_lock() in
  rxe_ns_detach()
- [Medium] RDMA/rxe: O(N) synchronize_rcu() in rxe_ns_exit() and
  rxe_dealloc()
--

commit 0d3353d3c30eb1fb275fde1016f3e654ef4b8ae8
Author: Shirong Zhao <shxzhaosr@163.com>

RDMA/rxe: fix per-netns UDP socket lifetime races

This commit replaces the sk_refcnt-based sharing of per-netns RoCEv2 UDP
tunnel sockets with an explicit per-namespace device list protected by
rxe_ns_mutex.  It also adds a post-registration namespace recheck in
rxe_net_add() and defers synchronize_rcu() and udp_tunnel_sock_release()
until after rxe_ns_mutex is dropped.

> diff --git a/drivers/infiniband/sw/rxe/rxe_net.c b/drivers/infiniband/sw/=
rxe/rxe_net.c
> index c572cda8fe18c..4a1d79db06d6e 100644
> --- a/drivers/infiniband/sw/rxe/rxe_net.c
> +++ b/drivers/infiniband/sw/rxe/rxe_net.c
[ ... ]
> @@ -654,50 +648,90 @@ int rxe_net_add(const char *ibdev_name, struct net_=
device *ndev)
[ ... ]
>  	err =3D rxe_add(rxe, ndev->mtu, ibdev_name, ndev);
>  	if (err) {
> -		ib_dealloc_device(&rxe->ib_dev);
> -		return err;
> +		rxe_ns_detach(rxe);
> +		put_net(net);
> +		goto err_dealloc;
>  	}
> =20
> +	/*
> +	 * rxe_add() can call ib_get_eth_speed(), which takes RTNL itself,
> +	 * so RTNL cannot be held across it.  If ndev was moved before rxe
> +	 * became visible to the NETDEV_UNREGISTER notifier, the attach
> +	 * above still refers to the old namespace.  Recheck under RTNL
> +	 * once the device is registered; if it moved, move the socket
> +	 * membership to the new namespace.  A move after registration is
> +	 * handled by rxe_notify() -> rxe_net_del() in the usual way (it
> +	 * clears rxe->ns_net before this check observes it).  The compare
> +	 * uses rxe_ns_has_moved() so rxe->ns_net is read under
> +	 * rxe_ns_mutex; rxe_ns_detach() from the dellink path does not hold
> +	 * RTNL.
> +	 */
> +	rtnl_lock();
> +	new_net =3D dev_net(ndev);
> +	if (rxe_ns_has_moved(rxe, new_net)) {
> +		if (!maybe_get_net(new_net)) {
> +			rtnl_unlock();
> +			put_net(net);
> +			ib_unregister_device_queued(&rxe->ib_dev);
> +			return -ENODEV;
> +		}

[Severity: High]
Can this use-after-free rxe once rxe_add() returns?

rxe_add() calls ib_register_device(), which drops its own reference via
ib_device_put() before returning 0, so rxe_net_add() holds no reference on
rxe->ib_dev while it sleeps on rtnl_lock() and dereferences rxe:

CPU0                              CPU1
rxe_net_add()
  rxe_add()
    ib_register_device()
      ib_device_put()
                                  nldev_dellink()
                                    ib_unregister_device_and_put()
                                      ib_dealloc_device()
                                        put_device() -> kfree(rxe)
  rtnl_lock()
  rxe_ns_has_moved(rxe, ...)  <-- use-after-free

Even before kfree(rxe), ib_unregister_device_queued(&rxe->ib_dev) requires a
live ib_dev->refcount and will hit WARN_ON(!refcount_read(&ib_dev->refcount=
))
if concurrent unregistration already ran disable_device().  Also, on the
!maybe_get_net(new_net) error branch, put_net(net) runs before rxe is detac=
hed
from net, leaving detachment deferred to asynchronous unregistration.

> +		rxe_ns_detach(rxe);
> +		err =3D rxe_ns_attach(rxe, new_net);
> +		rtnl_unlock();

[Severity: Medium]
Can a concurrent nldev_dellink() run between rxe_ns_has_moved() and
rxe_ns_attach() and leave a torn-down rxe linked onto new_net?

rxe_ns_has_moved() drops rxe_ns_mutex before returning, and nldev_dellink()
does not hold rtnl_lock():

CPU0                              CPU1
rxe_net_add() (under RTNL)
  rxe_ns_has_moved(rxe, new_net)
    (locks/unlocks rxe_ns_mutex)
                                  nldev_dellink() (no RTNL)
                                    rxe_dellink() -> rxe_ns_detach(rxe)
                                    ib_unregister_device_and_put()
                                      rxe_dealloc() -> rxe_ns_detach(rxe)
  rxe_ns_detach(rxe) (no-op)
  rxe_ns_attach(rxe, new_net)  <-- re-links torn-down rxe

Once rxe_dealloc() has finished, no teardown path remains to detach rxe from
new_net, leaking new_net's UDP sockets and leaving a dangling entry on
ns_sk->devs when rxe is freed.  Because rxe_dealloc() runs before
put_device(), this race persists even if rxe is pinned by an extra device
reference.

> diff --git a/drivers/infiniband/sw/rxe/rxe_ns.c b/drivers/infiniband/sw/r=
xe/rxe_ns.c
> index 64621c89f8bf1..1d09a247f3b5a 100644
> --- a/drivers/infiniband/sw/rxe/rxe_ns.c
> +++ b/drivers/infiniband/sw/rxe/rxe_ns.c
[ ... ]
> @@ -31,34 +48,73 @@ static int rxe_ns_init(struct net *net)
[ ... ]
> +/*
> + * Unpublish both sockets and hand them back to the caller, which still
> + * holds rxe_ns_mutex.  Deciding "I am the last user" stays atomic with
> + * the unpublish, but the caller must drop rxe_ns_mutex before passing
> + * the result to rxe_ns_finish_release() -- that step can block for a
> + * full RCU grace period and must not hold a lock that cleanup_net()
> + * (via rxe_ns_exit(), under pernet_ops_rwsem) or RTNL (via the
> + * NETDEV_UNREGISTER notifier, via rxe_ns_detach()) may be waiting on.
> + */

[Severity: Medium]
Does rxe_ns_detach() still block in synchronize_rcu() while holding
rtnl_lock()?

rxe_net_add() newly calls rxe_ns_detach() -> rxe_ns_finish_release() ->
synchronize_rcu() directly under rtnl_lock() when a netdev moves namespaces,
and also holds both rtnl_lock() and rxe_ns_mutex across UDP tunnel creation=
 in
rxe_ns_attach().  Likewise, rxe_notify() on NETDEV_UNREGISTER calls
rxe_net_del() -> rxe_ns_detach() -> synchronize_rcu() under rtnl_lock() for
each unregistering device inside unregister_netdevice_many_notify().

Blocking on synchronize_rcu() under global rtnl_lock() stalls host-wide
networking control-plane operations for full RCU grace periods and defeats
batched netdev teardown under both rtnl_lock() and pernet_ops_rwsem.

[ ... ]
> +static void rxe_ns_finish_release(struct sock *sk4, struct sock *sk6)
> +{
> +	if (!sk4 && !sk6)
> +		return;
> +
> +	if (sk6)
> +		synchronize_rcu();
> +
> +	if (sk4)
> +		udp_tunnel_sock_release(sk4);
> +	if (sk6)
> +		udp_tunnel_sock_release(sk6);
> +}
> +
>  static void rxe_ns_exit(struct net *net)
>  {
[ ... ]
> +	rxe_ns_finish_release(sk4, sk6);
>  }
> =20
>  /*
> @@ -71,45 +127,118 @@ static struct pernet_operations rxe_net_ops =3D {
>  	.size =3D sizeof(struct rxe_ns_sock),
>  };

[Severity: Medium]
Does this introduce O(N) sequential synchronize_rcu() waits during batched
netns teardown and module unload?

On CONFIG_IPV6=3Dy kernels, every namespace with an rxe device creates rxe_=
sk6,
so skipping synchronize_rcu() when sk6 is absent does not trigger.  Because
rxe_net_ops uses .exit instead of .exit_batch, ops_exit_list() runs
rxe_ns_exit() -> synchronize_rcu() once per dying namespace while holding
pernet_ops_rwsem; similarly, rmmod rdma_rxe calls ib_unregister_driver() ->
rxe_dealloc() -> rxe_ns_detach() -> synchronize_rcu() per namespace.

Compared to the prior code (which did not call synchronize_rcu() in
rxe_ns_exit() or rxe_dealloc()), tearing down many namespaces stalls for N
sequential RCU grace periods under pernet_ops_rwsem.  Using .exit_batch wou=
ld
allow unpublishing all dying namespaces before a single synchronize_rcu().

[ ... ]
> +	if (!list_empty(&ns_sk->devs))
> +		goto attach;
> =20
> -	rcu_read_lock();
> -	sk =3D rcu_dereference(ns_sk->rxe_sk4);
> -	rcu_read_unlock();
> +	sock4 =3D rxe_setup_udp_tunnel(net, htons(ROCE_V2_UDP_DPORT), false);

[Severity: Medium]
Can a concurrent rxe_ns_attach() fail with -EADDRINUSE while rxe_ns_detach()
is waiting in synchronize_rcu()?

CPU0                              CPU1
rxe_ns_detach()
  mutex_lock(&rxe_ns_mutex)
  list_del_init(&rxe->ns_node)
  rxe_ns_unpublish(...)
  mutex_unlock(&rxe_ns_mutex)
  rxe_ns_finish_release()
    synchronize_rcu()
    (port 4791 still bound)
                                  rxe_ns_attach()
                                    mutex_lock(&rxe_ns_mutex)
                                    list_empty(&ns_sk->devs) =3D=3D true
                                    rxe_setup_udp_tunnel()  <-- -EADDRINUSE
    udp_tunnel_sock_release()

Because rxe_ns_detach() unlocks rxe_ns_mutex before closing the sockets, bo=
th
sk4 and sk6 remain bound to UDP port 4791 for a full RCU grace period.
udp_sock_create4() and udp_sock_create6() bind without SO_REUSEADDR or
SO_REUSEPORT, so a concurrent rdma link add in the same namespace fails with
-EADDRINUSE.

[ ... ]
> +	ns_sk =3D rxe_ns_sk(rxe->ns_net);
> +	list_del_init(&rxe->ns_node);
> +	rxe->ns_net =3D NULL;
> +	if (list_empty(&ns_sk->devs))
> +		rxe_ns_unpublish(ns_sk, &sk4, &sk6);
> +	mutex_unlock(&rxe_ns_mutex);
> =20
> -	return sk;
> +	rxe_ns_finish_release(sk4, sk6);
>  }

[Severity: High]
Can rxe_ns_finish_release() use-after-free per-netns state if cleanup_net()
runs concurrently with rxe_ns_detach()?

Kernel UDP tunnel sockets do not hold an active get_net() reference, and
callers such as rxe_dellink() and rxe_dealloc() do not pin the namespace:

CPU0                              CPU1
rxe_ns_detach() (e.g. dellink)
  mutex_lock(&rxe_ns_mutex)
  rxe_ns_unpublish(ns_sk, ...)
  mutex_unlock(&rxe_ns_mutex)
  rxe_ns_finish_release()
    synchronize_rcu()
                                  cleanup_net() -> ops_undo_list()
                                    rxe_ns_exit(net)
                                      (devs empty, sk4/sk6 NULL; returns)
                                    udp_pernet_exit(net)
                                    sock_inuse_exit_net(net)
                                      free_percpu(net->core.prot_inuse)
    udp_tunnel_sock_release(sk4)
      ... -> udp_lib_unhash()
        sock_prot_inuse_add()  <-- use-after-free

Once rxe_ns_detach() unpublishes the sockets and drops rxe_ns_mutex,
rxe_ns_exit() returns immediately without waiting for the in-flight release,
so cleanup_net() frees net->core.prot_inuse (and net->ipv4.udp_table when
per-netns UDP hash tables are active) before udp_tunnel_sock_release()
unhashes the sockets.  Tracking in-flight releases so rxe_ns_exit() waits f=
or
them (or pinning the namespace across rxe_ns_finish_release()) would avoid
tearing down the namespace underneath socket release.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219091620.18-1=
-shxzhaosr@163.com?part=3D1
