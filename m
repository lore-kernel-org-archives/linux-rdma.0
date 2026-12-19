Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700709;
	b=POOI4nX4h2LuvMrKDqW1FTbKk3q9wwR0DjrUZHZavYnsMVqzHOiYgDBpIRY09JhUKDc1
	 KhbLLkuhevOLXvv+CWn5uahBRwHQZ+WMnBd5V7So/hMzM1sXzs6rbqq/I/kQ4mNREJFYw
	 ciNEbQyKdKMBmOuYvFL3yGeN5TKZRAt96TDnVbVQVe7JhMZeHzb3leg6RGhFXG+Gws9sV
	 Bgn1zS2TOj2oTihKfh25pgd4Y3hbNWAwVpEBodbJcw9TtbnleYws3IPV2/SFproBDb54E
	 Xz9FjK5jpd8rAJlFdhAglSBDR2gGBJB0Qfq/bqtY6Lbznp3r5PVNaFlToZhSjj8FY6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700709;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fcLwHjXSnuTNOxAMWe/ftBLe9HQyszz6iqrAHPph/0Q=;
	b=GzaE5sptjtAy4wNxX+0l2JEzgg86GTHx0l41rZVmAe0o3L5pw5GZ47rG6E74xUXFD/fl
	 oBJQwnAtZjUYl4Rncor0wj2xGU37XDGaVJCF1RUn1dQgv6q4ExLgVr+OhPOHzx0fk3ikE
	 6Jwylq4nKNs22MnTFsoU6VRtPxb/ouhBCu5K5DH3Vi4pHqp2Cuyp3wFn54CW32iqxsA8x
	 /YAJUXwb34dy1/iZtviyZXMThi5drzwtCc+3SD/lloaTT3V8jDd/HGyO6OmI+PwYw5VAM
	 Di8loeVTFRgVAyWV4yzUyC/CQSCf+A2CV8XUpXTExkqziwDIHi5+NQX+O9Wl2wL76Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=T0BN2e7D;
	arc=none smtp.remote-ip=95.215.58.97
Received: from mta1.migadu.com (out-97.mta1.migadu.com [95.215.58.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED66606A332
	for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 17:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ED66606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=T0BN2e7D
X-Envelope-To: linux-rdma@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fHBsGwC1Vq66Kvwp/jzWbSL5oW+f0clueR+Gvvb/tVY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797700705; v=1; x=1798305505;
 b=T0BN2e7DWKy6E8qyW8egPZF542QYbpJf77LkOxAxgHUmx5vQe1lJklRbHE9Lrf7OjhEXm2oy
 kk/e+9hOZg9KTvrSbGqUmx9pb5QxN1ZAFF3/PW0uYM5aaAHsF93qWwpKj6niX0BNSeL2FMM4WWG
 TQK/hnKCVpLLf8VgUS102vWM=
X-Envelope-To: linux-rdma@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4bf52d6da6c7f591;
	Sat, 19 Dec 2026 17:18:25 +0000
X-Mizu-Trace-ID: 4bf52d6da6c7f591
X-Migadu-Flow: FLOW_OUT
Message-ID: <96cbfcc1-5c76-45e2-a166-99745fec5026@linux.dev>
Date: Sat, 19 Dec 2026 09:18:17 -0800
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH rdma-rc v2] RDMA/rxe: fix per-netns UDP socket lifetime
 races
To: Shirong Zhao <shxzhaosr@163.com>, Zhu Yanjun <zyjzyj2000@gmail.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 "yanjun.zhu@linux.dev" <yanjun.zhu@linux.dev>
Cc: linux-rdma@vger.kernel.org, netdev@vger.kernel.org
References: <20261219091620.18-1-shxzhaosr@163.com>
From: Zhu Yanjun <yanjun.zhu@linux.dev>
In-Reply-To: <20261219091620.18-1-shxzhaosr@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


在 2026/12/19 1:16, Shirong Zhao 写道:
> The per-netns RoCEv2 UDP sockets were shared between rxe devices by
> using sk->sk_refcnt as a device counter: rxe_net_ipv{4,6}_init() looked
> the socket up under rcu_read_lock(), dropped the lock and then did an
> unconditional sock_hold(), while rxe_sock_put() decided between
> __sock_put() and releasing the socket from a racy refcount_read().
>
> A concurrent "rdma link add" and "rdma link delete" in one namespace can
> therefore take a reference on a socket that is being (or has been)
> released, which KASAN reports as a slab-use-after-free in rxe_net_init(),
> or, more often, silently leaks an unhashed socket and leaves the new
> device without a receive socket.  Transient sk_refcnt holders (sock_diag,
> BPF iterators) and dellink racing NETDEV_UNREGISTER for the same device
> also unbalance the count.
>
> Track the users of the sockets explicitly: each rxe device is attached
> to its namespace under a mutex, the sockets are created by the first
> attach and released by the last detach, and detach is idempotent and
> also called from rxe_dealloc().  rxe_ns_exit() clears attached devices
> so a late detach never touches a freed namespace.  rxe_find_route6() now
> uses the IPv6 socket only within an RCU read-side critical section.
>
> Since nldev_newlink() calls rxe_net_add() without rtnl_lock(), reading
> dev_net(ndev) and attaching could race __dev_change_net_namespace() or a
> namespace already in cleanup_net().  Pin the namespace with a temporary
> maybe_get_net() reference, resolve it and attach under RTNL, and keep the
> reference only until rxe_add() and the namespace recheck have completed.
> The device must not hold a namespace reference for its whole lifetime,
> or cleanup_net() could never run.  rxe_add() cannot run under RTNL because
> ib_get_eth_speed() takes RTNL itself, so after registration recheck under
> RTNL whether ndev moved before rxe became visible to the netns notifier
> and move the socket membership to the new namespace if needed.  Compare
> rxe->ns_net through rxe_ns_has_moved(), which reads it under
> rxe_ns_mutex, since rxe_ns_detach() on the dellink path does not hold
> RTNL.
>
> Keep the slow socket teardown out of the global namespace mutex:
> rxe_ns_unpublish() atomically clears the socket pointers while holding
> the mutex, while rxe_ns_finish_release() calls synchronize_rcu() and
> udp_tunnel_sock_release() after the mutex has been dropped.  Only sk6 has
> lockless readers, so synchronize_rcu() is skipped when sk6 is absent.
>
> Fixes: 13f2a53c2a71 ("RDMA/rxe: Add net namespace support for IPv4/IPv6 sockets")

Interesting issue—I'll keep an eye on this commit. Hopefully, we can get 
it resolved soon.

Thanks,

Yanjun Zhu

> Cc: stable@vger.kernel.org
> Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
> ---
> v2:
>    Address Sashiko AI review of v1:
>
>    - [struct net UAF / netns mismatch] Serialize the dev_net() read and
>      initial attach with RTNL, and pin the namespace with a temporary
>      maybe_get_net() reference while the device is being created.  The
>      reference is dropped after rxe_add() and the namespace recheck; no
>      lifetime reference is kept (that would prevent cleanup_net() from
>      running).  rxe_add() cannot be called under RTNL because
>      ib_get_eth_speed() takes RTNL itself, so after registration recheck
>      dev_net(ndev) under RTNL and move the socket membership if ndev
>      moved before rxe became visible to NETDEV_UNREGISTER.  The
>      comparison reads rxe->ns_net through rxe_ns_has_moved() under
>      rxe_ns_mutex, since the dellink path calls rxe_ns_detach() without
>      holding RTNL.
>
>    - [global mutex stalls cleanup_net()/RTNL] Split the old
>      rxe_ns_release_socks() into rxe_ns_unpublish() (atomic unpublish
>      under rxe_ns_mutex) and rxe_ns_finish_release() (synchronize_rcu()
>      and udp_tunnel_sock_release() with the mutex dropped).
>
>    - [O(N) synchronize_rcu() / unnecessary wait without sk6] Only sk6 has
>      lockless readers (rxe_find_route6() under rcu_read_lock()), so
>      synchronize_rcu() is skipped when sk6 is absent.
> ---
> ---
>   drivers/infiniband/sw/rxe/rxe.c       |   7 +-
>   drivers/infiniband/sw/rxe/rxe_net.c   | 201 ++++++++++--------------
>   drivers/infiniband/sw/rxe/rxe_net.h   |   2 +-
>   drivers/infiniband/sw/rxe/rxe_ns.c    | 217 ++++++++++++++++++++------
>   drivers/infiniband/sw/rxe/rxe_ns.h    |  16 +-
>   drivers/infiniband/sw/rxe/rxe_verbs.h |   4 +
>   6 files changed, 267 insertions(+), 180 deletions(-)
>
> diff --git a/drivers/infiniband/sw/rxe/rxe.c b/drivers/infiniband/sw/rxe/rxe.c
> index af39209..c9ef0d2 100644
> --- a/drivers/infiniband/sw/rxe/rxe.c
> +++ b/drivers/infiniband/sw/rxe/rxe.c
> @@ -22,6 +22,9 @@ void rxe_dealloc(struct ib_device *ib_dev)
>   {
>   	struct rxe_dev *rxe = container_of(ib_dev, struct rxe_dev, ib_dev);
>   
> +	/* safety net for paths that never called dellink (e.g. rmmod) */
> +	rxe_ns_detach(rxe);
> +
>   	rxe_pool_cleanup(&rxe->uc_pool);
>   	rxe_pool_cleanup(&rxe->pd_pool);
>   	rxe_pool_cleanup(&rxe->ah_pool);
> @@ -236,10 +239,6 @@ static int rxe_newlink(const char *ibdev_name, struct net_device *ndev)
>   		goto err;
>   	}
>   
> -	err = rxe_net_init(ndev);
> -	if (err)
> -		return err;
> -
>   	err = rxe_net_add(ibdev_name, ndev);
>   	if (err) {
>   		rxe_err("failed to add %s\n", ndev->name);
> diff --git a/drivers/infiniband/sw/rxe/rxe_net.c b/drivers/infiniband/sw/rxe/rxe_net.c
> index c572cda..4a1d79d 100644
> --- a/drivers/infiniband/sw/rxe/rxe_net.c
> +++ b/drivers/infiniband/sw/rxe/rxe_net.c
> @@ -7,6 +7,7 @@
>   #include <linux/skbuff.h>
>   #include <linux/if_arp.h>
>   #include <linux/netdevice.h>
> +#include <linux/rtnetlink.h>
>   #include <linux/if.h>
>   #include <linux/if_vlan.h>
>   #include <net/udp_tunnel.h>
> @@ -19,10 +20,6 @@
>   #include "rxe_loc.h"
>   #include "rxe_ns.h"
>   
> -#ifndef SK_REF_FOR_TUNNEL
> -#define SK_REF_FOR_TUNNEL	2
> -#endif
> -
>   #ifdef CONFIG_DEBUG_LOCK_ALLOC
>   /*
>    * lockdep can detect false positive circular dependencies
> @@ -141,7 +138,10 @@ static struct dst_entry *rxe_find_route6(struct rxe_qp *qp,
>   	memcpy(&fl6.daddr, daddr, sizeof(*daddr));
>   	fl6.flowi6_proto = IPPROTO_UDP;
>   
> -	ndst = ip6_dst_lookup_flow(net, rxe_ns_pernet_sk6(net), &fl6, NULL);
> +	/* the per-net socket is only valid inside the rcu read section */
> +	rcu_read_lock();
> +	ndst = ip6_dst_lookup_flow(net, rxe_ns_pernet_sk6_rcu(net), &fl6, NULL);
> +	rcu_read_unlock();
>   	if (IS_ERR(ndst)) {
>   		rxe_dbg_qp(qp, "no route to %pI6\n", daddr);
>   		return NULL;
> @@ -256,8 +256,7 @@ drop:
>   	return 0;
>   }
>   
> -static struct socket *rxe_setup_udp_tunnel(struct net *net, __be16 port,
> -					   bool ipv6)
> +struct socket *rxe_setup_udp_tunnel(struct net *net, __be16 port, bool ipv6)
>   {
>   	int err;
>   	struct socket *sock;
> @@ -288,12 +287,6 @@ static struct socket *rxe_setup_udp_tunnel(struct net *net, __be16 port,
>   	return sock;
>   }
>   
> -static void rxe_release_udp_tunnel(struct sock *sk)
> -{
> -	if (sk)
> -		udp_tunnel_sock_release(sk);
> -}
> -
>   static void prepare_udp_hdr(struct sk_buff *skb, __be16 src_port,
>   			    __be16 dst_port)
>   {
> @@ -647,6 +640,7 @@ const char *rxe_parent_name(struct rxe_dev *rxe, unsigned int port_num)
>   
>   int rxe_net_add(const char *ibdev_name, struct net_device *ndev)
>   {
> +	struct net *net, *new_net;
>   	int err;
>   	struct rxe_dev *rxe = NULL;
>   
> @@ -654,50 +648,90 @@ int rxe_net_add(const char *ibdev_name, struct net_device *ndev)
>   	if (!rxe)
>   		return -ENOMEM;
>   
> +	INIT_LIST_HEAD(&rxe->ns_node);
> +
> +	/*
> +	 * nldev_newlink() calls here without rtnl_lock(), so ndev's
> +	 * namespace is not otherwise stable against a concurrent
> +	 * __dev_change_net_namespace().  Resolve it and attach under RTNL
> +	 * so the two cannot interleave.  Keep a temporary reference only
> +	 * while the device is being created: rxe_ns_attach() must not make
> +	 * the namespace permanently refcounted by the device, or
> +	 * cleanup_net() could never run while an rxe device exists.
> +	 */
> +	rtnl_lock();
> +	net = dev_net(ndev);
> +	if (!maybe_get_net(net)) {
> +		rtnl_unlock();
> +		err = -ENODEV;
> +		goto err_dealloc;
> +	}
> +	err = rxe_ns_attach(rxe, net);
> +	rtnl_unlock();
> +	if (err) {
> +		put_net(net);
> +		goto err_dealloc;
> +	}
> +
>   	ib_mark_name_assigned_by_user(&rxe->ib_dev);
>   
>   	err = rxe_add(rxe, ndev->mtu, ibdev_name, ndev);
>   	if (err) {
> -		ib_dealloc_device(&rxe->ib_dev);
> -		return err;
> +		rxe_ns_detach(rxe);
> +		put_net(net);
> +		goto err_dealloc;
>   	}
>   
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
> +	new_net = dev_net(ndev);
> +	if (rxe_ns_has_moved(rxe, new_net)) {
> +		if (!maybe_get_net(new_net)) {
> +			rtnl_unlock();
> +			put_net(net);
> +			ib_unregister_device_queued(&rxe->ib_dev);
> +			return -ENODEV;
> +		}
> +		rxe_ns_detach(rxe);
> +		err = rxe_ns_attach(rxe, new_net);
> +		rtnl_unlock();
> +		put_net(new_net);
> +		put_net(net);
> +		if (err) {
> +			ib_unregister_device_queued(&rxe->ib_dev);
> +			return err;
> +		}
> +		return 0;
> +	}
> +	rtnl_unlock();
> +	put_net(net);
> +
>   	return 0;
> -}
>   
> -static void rxe_sock_put(struct sock *sk,
> -					void (*set_sk)(struct net *, struct sock *),
> -					struct net *net)
> -{
> -	if (refcount_read(&sk->sk_refcnt) > SK_REF_FOR_TUNNEL) {
> -		__sock_put(sk);
> -	} else {
> -		set_sk(net, NULL);
> -		rxe_release_udp_tunnel(sk);
> -	}
> +err_dealloc:
> +	ib_dealloc_device(&rxe->ib_dev);
> +	return err;
>   }
>   
> +/*
> + * Called from dellink, NETDEV_UNREGISTER and rxe_dealloc, possibly concurrently
> + * for the same device; rxe_ns_detach() makes this exactly-once.
> + */
>   void rxe_net_del(struct ib_device *dev)
>   {
> -	struct net_device *ndev;
> -	struct sock *sk;
> -	struct net *net;
> -
> -	ndev = ib_device_get_netdev(dev, 1);
> -	if (!ndev)
> -		return;
> -
> -	net = dev_net(ndev);
> -
> -	sk = rxe_ns_pernet_sk4(net);
> -	if (sk)
> -		rxe_sock_put(sk, rxe_ns_pernet_set_sk4, net);
> -
> -	sk = rxe_ns_pernet_sk6(net);
> -	if (sk)
> -		rxe_sock_put(sk, rxe_ns_pernet_set_sk6, net);
> -
> -	dev_put(ndev);
> +	rxe_ns_detach(container_of(dev, struct rxe_dev, ib_dev));
>   }
>   
>   static void rxe_port_event(struct rxe_dev *rxe,
> @@ -812,56 +846,6 @@ static struct notifier_block rxe_net_notifier = {
>   	.notifier_call = rxe_notify,
>   };
>   
> -static int rxe_net_ipv4_init(struct net *net)
> -{
> -	struct sock *sk;
> -	struct socket *sock;
> -
> -	sk = rxe_ns_pernet_sk4(net);
> -	if (sk) {
> -		sock_hold(sk);
> -		return 0;
> -	}
> -
> -	sock = rxe_setup_udp_tunnel(net, htons(ROCE_V2_UDP_DPORT), false);
> -	if (IS_ERR(sock)) {
> -		pr_err("Failed to create IPv4 UDP tunnel\n");
> -		return -1;
> -	}
> -	rxe_ns_pernet_set_sk4(net, sock->sk);
> -
> -	return 0;
> -}
> -
> -static int rxe_net_ipv6_init(struct net *net)
> -{
> -#if IS_ENABLED(CONFIG_IPV6)
> -	struct sock *sk;
> -	struct socket *sock;
> -
> -	sk = rxe_ns_pernet_sk6(net);
> -	if (sk) {
> -		sock_hold(sk);
> -		return 0;
> -	}
> -
> -	sock = rxe_setup_udp_tunnel(net, htons(ROCE_V2_UDP_DPORT), true);
> -	if (PTR_ERR(sock) == -EAFNOSUPPORT) {
> -		pr_warn("IPv6 is not supported, can not create a UDPv6 socket\n");
> -		return 0;
> -	}
> -
> -	if (IS_ERR(sock)) {
> -		pr_err("Failed to create IPv6 UDP tunnel\n");
> -		return -1;
> -	}
> -
> -	rxe_ns_pernet_set_sk6(net, sock->sk);
> -
> -#endif
> -	return 0;
> -}
> -
>   int rxe_register_notifier(void)
>   {
>   	int err;
> @@ -879,30 +863,3 @@ void rxe_net_exit(void)
>   {
>   	unregister_netdevice_notifier(&rxe_net_notifier);
>   }
> -
> -int rxe_net_init(struct net_device *ndev)
> -{
> -	struct net *net;
> -	struct sock *sk;
> -	int err;
> -
> -	net = dev_net(ndev);
> -
> -	err = rxe_net_ipv4_init(net);
> -	if (err)
> -		return err;
> -
> -	err = rxe_net_ipv6_init(net);
> -	if (err)
> -		goto err_out;
> -
> -	return 0;
> -
> -err_out:
> -	/* If ipv6 error, release ipv4 resource */
> -	sk = rxe_ns_pernet_sk4(net);
> -	if (sk)
> -		rxe_sock_put(sk, rxe_ns_pernet_set_sk4, net);
> -
> -	return err;
> -}
> diff --git a/drivers/infiniband/sw/rxe/rxe_net.h b/drivers/infiniband/sw/rxe/rxe_net.h
> index 5624967..3d1c5c8 100644
> --- a/drivers/infiniband/sw/rxe/rxe_net.h
> +++ b/drivers/infiniband/sw/rxe/rxe_net.h
> @@ -15,7 +15,7 @@ int rxe_net_add(const char *ibdev_name, struct net_device *ndev);
>   void rxe_net_del(struct ib_device *dev);
>   
>   int rxe_register_notifier(void);
> -int rxe_net_init(struct net_device *ndev);
> +struct socket *rxe_setup_udp_tunnel(struct net *net, __be16 port, bool ipv6);
>   void rxe_net_exit(void);
>   
>   #endif /* RXE_NET_H */
> diff --git a/drivers/infiniband/sw/rxe/rxe_ns.c b/drivers/infiniband/sw/rxe/rxe_ns.c
> index 64621c8..1d09a24 100644
> --- a/drivers/infiniband/sw/rxe/rxe_ns.c
> +++ b/drivers/infiniband/sw/rxe/rxe_ns.c
> @@ -4,25 +4,42 @@
>   #include <net/netns/generic.h>
>   #include <net/net_namespace.h>
>   #include <linux/module.h>
> +#include <linux/mutex.h>
>   #include <linux/skbuff.h>
>   #include <linux/pid_namespace.h>
>   #include <net/udp_tunnel.h>
>   
> +#include "rxe.h"
>   #include "rxe_ns.h"
>   
>   /*
> - * Per network namespace data
> + * Per network namespace data.
> + *
> + * The UDP tunnel sockets are shared by all rxe devices attached to the
> + * namespace.  Their lifetime is tied to @devs (the set of attached rxe
> + * devices), not to sk->sk_refcnt: the sockets exist iff @devs is not
> + * empty.  @devs and the publication of rxe_sk4/rxe_sk6 are protected by
> + * rxe_ns_mutex.  Lockless readers must use rcu_read_lock() and must not
> + * use the socket after rcu_read_unlock() (UDP sockets are SOCK_RCU_FREE).
>    */
>   struct rxe_ns_sock {
>   	struct sock __rcu *rxe_sk4;
>   	struct sock __rcu *rxe_sk6;
> +	struct list_head devs;
>   };
>   
> +static DEFINE_MUTEX(rxe_ns_mutex);
> +
>   /*
>    * Index to store custom data for each network namespace.
>    */
>   static unsigned int rxe_pernet_id;
>   
> +static struct rxe_ns_sock *rxe_ns_sk(struct net *net)
> +{
> +	return net_generic(net, rxe_pernet_id);
> +}
> +
>   /*
>    * Called for every existing and added network namespaces
>    */
> @@ -31,34 +48,73 @@ static int rxe_ns_init(struct net *net)
>   	/* defer socket create in the namespace to the first
>   	 * device create.
>   	 */
> +	INIT_LIST_HEAD(&rxe_ns_sk(net)->devs);
>   
>   	return 0;
>   }
>   
> +/*
> + * Unpublish both sockets and hand them back to the caller, which still
> + * holds rxe_ns_mutex.  Deciding "I am the last user" stays atomic with
> + * the unpublish, but the caller must drop rxe_ns_mutex before passing
> + * the result to rxe_ns_finish_release() -- that step can block for a
> + * full RCU grace period and must not hold a lock that cleanup_net()
> + * (via rxe_ns_exit(), under pernet_ops_rwsem) or RTNL (via the
> + * NETDEV_UNREGISTER notifier, via rxe_ns_detach()) may be waiting on.
> + */
> +static void rxe_ns_unpublish(struct rxe_ns_sock *ns_sk, struct sock **sk4,
> +			     struct sock **sk6)
> +{
> +	lockdep_assert_held(&rxe_ns_mutex);
> +
> +	*sk4 = rcu_replace_pointer(ns_sk->rxe_sk4, NULL,
> +				   lockdep_is_held(&rxe_ns_mutex));
> +	*sk6 = rcu_replace_pointer(ns_sk->rxe_sk6, NULL,
> +				   lockdep_is_held(&rxe_ns_mutex));
> +}
> +
> +/*
> + * Release sockets unpublished by rxe_ns_unpublish().  Called with
> + * rxe_ns_mutex NOT held.  rxe_sk4 has no lockless reader anywhere in
> + * this driver; only rxe_sk6 is read by rxe_find_route6() under
> + * rcu_read_lock(), so the RCU grace period is only needed when sk6 is
> + * present.
> + */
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
>   static void rxe_ns_exit(struct net *net)
>   {
> -	/* called when the network namespace is removed
> +	/* Called when the network namespace is removed, or for every
> +	 * namespace on module unload.  Devices that are still attached
> +	 * (e.g. their unregistration is queued, or ib_unregister_driver()
> +	 * did not go through dellink) are detached here, so that a later
> +	 * rxe_ns_detach() never dereferences the freed net.
>   	 */
> -	struct rxe_ns_sock *ns_sk = net_generic(net, rxe_pernet_id);
> -	struct sock *sk;
> -
> -	rcu_read_lock();
> -	sk = rcu_dereference(ns_sk->rxe_sk4);
> -	rcu_read_unlock();
> -	if (sk) {
> -		rcu_assign_pointer(ns_sk->rxe_sk4, NULL);
> -		udp_tunnel_sock_release(sk);
> +	struct rxe_ns_sock *ns_sk = rxe_ns_sk(net);
> +	struct rxe_dev *rxe, *tmp;
> +	struct sock *sk4 = NULL, *sk6 = NULL;
> +
> +	mutex_lock(&rxe_ns_mutex);
> +	list_for_each_entry_safe(rxe, tmp, &ns_sk->devs, ns_node) {
> +		list_del_init(&rxe->ns_node);
> +		rxe->ns_net = NULL;
>   	}
> +	rxe_ns_unpublish(ns_sk, &sk4, &sk6);
> +	mutex_unlock(&rxe_ns_mutex);
>   
> -#if IS_ENABLED(CONFIG_IPV6)
> -	rcu_read_lock();
> -	sk = rcu_dereference(ns_sk->rxe_sk6);
> -	rcu_read_unlock();
> -	if (sk) {
> -		rcu_assign_pointer(ns_sk->rxe_sk6, NULL);
> -		udp_tunnel_sock_release(sk);
> -	}
> -#endif
> +	rxe_ns_finish_release(sk4, sk6);
>   }
>   
>   /*
> @@ -71,45 +127,118 @@ static struct pernet_operations rxe_net_ops = {
>   	.size = sizeof(struct rxe_ns_sock),
>   };
>   
> -struct sock *rxe_ns_pernet_sk4(struct net *net)
> +/*
> + * Attach @rxe to @net, creating the namespace sockets for the first
> + * device.  Each successful call must be paired with rxe_ns_detach();
> + * extra rxe_ns_detach() calls are harmless.
> + */
> +int rxe_ns_attach(struct rxe_dev *rxe, struct net *net)
>   {
> -	struct rxe_ns_sock *ns_sk = net_generic(net, rxe_pernet_id);
> -	struct sock *sk;
> +	struct rxe_ns_sock *ns_sk;
> +	struct socket *sock4, *sock6 = NULL;
> +	int err = 0;
> +
> +	/*
> +	 * The caller holds a temporary reference on @net while this
> +	 * function runs (and until rxe_add() has completed).  The device
> +	 * itself must not keep a namespace reference: that would prevent
> +	 * cleanup_net() from ever tearing the namespace down while an rxe
> +	 * device is attached.  rxe_ns_exit() clears rxe->ns_net under
> +	 * rxe_ns_mutex before the namespace is freed.
> +	 */
> +	ns_sk = rxe_ns_sk(net);
> +	mutex_lock(&rxe_ns_mutex);
> +	if (WARN_ON_ONCE(rxe->ns_net)) {
> +		err = -EINVAL;
> +		goto out;
> +	}
> +
> +	if (!list_empty(&ns_sk->devs))
> +		goto attach;
>   
> -	rcu_read_lock();
> -	sk = rcu_dereference(ns_sk->rxe_sk4);
> -	rcu_read_unlock();
> +	sock4 = rxe_setup_udp_tunnel(net, htons(ROCE_V2_UDP_DPORT), false);
> +	if (IS_ERR(sock4)) {
> +		err = PTR_ERR(sock4);
> +		pr_err("Failed to create IPv4 UDP tunnel: %d\n", err);
> +		goto out;
> +	}
> +
> +	if (IS_ENABLED(CONFIG_IPV6)) {
> +		sock6 = rxe_setup_udp_tunnel(net, htons(ROCE_V2_UDP_DPORT),
> +					     true);
> +		if (IS_ERR(sock6)) {
> +			err = PTR_ERR(sock6);
> +			sock6 = NULL;
> +			if (err != -EAFNOSUPPORT) {
> +				pr_err("Failed to create IPv6 UDP tunnel: %d\n",
> +				       err);
> +				udp_tunnel_sock_release(sock4->sk);
> +				goto out;
> +			}
> +			pr_warn("IPv6 is not supported, can not create a UDPv6 socket\n");
> +			err = 0;
> +		}
> +	}
>   
> -	return sk;
> +	rcu_assign_pointer(ns_sk->rxe_sk4, sock4->sk);
> +	if (sock6)
> +		rcu_assign_pointer(ns_sk->rxe_sk6, sock6->sk);
> +
> +attach:
> +	list_add_tail(&rxe->ns_node, &ns_sk->devs);
> +	rxe->ns_net = net;
> +out:
> +	mutex_unlock(&rxe_ns_mutex);
> +	return err;
>   }
>   
> -void rxe_ns_pernet_set_sk4(struct net *net, struct sock *sk)
> +/*
> + * True if @rxe is attached to a namespace other than @net.  Reading
> + * rxe->ns_net here under rxe_ns_mutex is required because all other
> + * accesses to it (attach, detach, exit) use the same mutex, while the
> + * post-registration recheck in rxe_net_add() holds only RTNL.
> + */
> +bool rxe_ns_has_moved(struct rxe_dev *rxe, struct net *net)
>   {
> -	struct rxe_ns_sock *ns_sk = net_generic(net, rxe_pernet_id);
> +	bool moved;
> +
> +	mutex_lock(&rxe_ns_mutex);
> +	moved = rxe->ns_net && rxe->ns_net != net;
> +	mutex_unlock(&rxe_ns_mutex);
>   
> -	rcu_assign_pointer(ns_sk->rxe_sk4, sk);
> -	synchronize_rcu();
> +	return moved;
>   }
>   
> -#if IS_ENABLED(CONFIG_IPV6)
> -struct sock *rxe_ns_pernet_sk6(struct net *net)
> +/* Drop @rxe's use of its namespace sockets.  Idempotent. */
> +void rxe_ns_detach(struct rxe_dev *rxe)
>   {
> -	struct rxe_ns_sock *ns_sk = net_generic(net, rxe_pernet_id);
> -	struct sock *sk;
> +	struct rxe_ns_sock *ns_sk;
> +	struct sock *sk4 = NULL, *sk6 = NULL;
> +
> +	mutex_lock(&rxe_ns_mutex);
> +	if (!rxe->ns_net) {
> +		mutex_unlock(&rxe_ns_mutex);
> +		return;
> +	}
>   
> -	rcu_read_lock();
> -	sk = rcu_dereference(ns_sk->rxe_sk6);
> -	rcu_read_unlock();
> +	ns_sk = rxe_ns_sk(rxe->ns_net);
> +	list_del_init(&rxe->ns_node);
> +	rxe->ns_net = NULL;
> +	if (list_empty(&ns_sk->devs))
> +		rxe_ns_unpublish(ns_sk, &sk4, &sk6);
> +	mutex_unlock(&rxe_ns_mutex);
>   
> -	return sk;
> +	rxe_ns_finish_release(sk4, sk6);
>   }
>   
> -void rxe_ns_pernet_set_sk6(struct net *net, struct sock *sk)
> +#if IS_ENABLED(CONFIG_IPV6)
> +/*
> + * Caller must hold rcu_read_lock(); the returned socket (may be NULL)
> + * must not be used after rcu_read_unlock() and no reference is taken.
> + */
> +struct sock *rxe_ns_pernet_sk6_rcu(struct net *net)
>   {
> -	struct rxe_ns_sock *ns_sk = net_generic(net, rxe_pernet_id);
> -
> -	rcu_assign_pointer(ns_sk->rxe_sk6, sk);
> -	synchronize_rcu();
> +	return rcu_dereference(rxe_ns_sk(net)->rxe_sk6);
>   }
>   #endif /* IPV6 */
>   
> diff --git a/drivers/infiniband/sw/rxe/rxe_ns.h b/drivers/infiniband/sw/rxe/rxe_ns.h
> index 4da2709..5f4ac3f 100644
> --- a/drivers/infiniband/sw/rxe/rxe_ns.h
> +++ b/drivers/infiniband/sw/rxe/rxe_ns.h
> @@ -3,21 +3,19 @@
>   #ifndef RXE_NS_H
>   #define RXE_NS_H
>   
> -struct sock *rxe_ns_pernet_sk4(struct net *net);
> -void rxe_ns_pernet_set_sk4(struct net *net, struct sock *sk);
> +struct rxe_dev;
> +
> +int rxe_ns_attach(struct rxe_dev *rxe, struct net *net);
> +void rxe_ns_detach(struct rxe_dev *rxe);
> +bool rxe_ns_has_moved(struct rxe_dev *rxe, struct net *net);
>   
>   #if IS_ENABLED(CONFIG_IPV6)
> -void rxe_ns_pernet_set_sk6(struct net *net, struct sock *sk);
> -struct sock *rxe_ns_pernet_sk6(struct net *net);
> +struct sock *rxe_ns_pernet_sk6_rcu(struct net *net);
>   #else /* IPv6 */
> -static inline struct sock *rxe_ns_pernet_sk6(struct net *net)
> +static inline struct sock *rxe_ns_pernet_sk6_rcu(struct net *net)
>   {
>   	return NULL;
>   }
> -
> -static inline void rxe_ns_pernet_set_sk6(struct net *net, struct sock *sk)
> -{
> -}
>   #endif /* IPv6 */
>   
>   int rxe_namespace_init(void);
> diff --git a/drivers/infiniband/sw/rxe/rxe_verbs.h b/drivers/infiniband/sw/rxe/rxe_verbs.h
> index 80df376..044385d 100644
> --- a/drivers/infiniband/sw/rxe/rxe_verbs.h
> +++ b/drivers/infiniband/sw/rxe/rxe_verbs.h
> @@ -449,6 +449,10 @@ struct rxe_dev {
>   	atomic64_t		stats_counters[RXE_NUM_OF_COUNTERS];
>   
>   	struct rxe_port		port;
> +
> +	/* per-netns UDP socket membership, protected by rxe_ns_mutex */
> +	struct net		*ns_net;
> +	struct list_head	ns_node;
>   };
>   
>   static inline void rxe_counter_inc(struct rxe_dev *rxe, enum rxe_counters index)

-- 
Best Regards,
Yanjun.Zhu

