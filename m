Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797650990;
	b=067Cb50j8aMreZ/VR53M0OYB00cb0vY69l6QXyyVx+kaamm+s+2fk/ghyFn66Xae2DXe
	 8oINbGnGXDTvyyJNfTpFMyucdEZf5EtrwolIQNhvorLsltLUQUpmkrtoVIpXMw3/QprEY
	 XpNURZ7TfaFfDZSegBQCLoXnAq6k6DGu16bCd4u4lFY7d296yxb/yelD+3Uwd81J407VL
	 jKmfgAiMZjRejgtmKx+VGXAyVFp3TbI52ujVLODalsv9l5PBZ9HgBTYldWpOrtwQufbcn
	 Ne7lGPlWthcwFJcCjiUQiVQT0hYNXszg6j2BqK/3dD522vvnCqrsOo5BJ4Cnv2eHOxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797650990;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X1EbsgpzmCubLpGkrzJGc9kDD18qlUMucsuVmL7bLgY=;
	b=UymfjmQOZd4vFSEbUSLixQkhAOV7VBCrWsmsSIdMOqMRiuSF8+5D+peFGMJg79vUasdg
	 j2YDncy4LpgbhKcg+JHa/K0cRX8zRnzbjXys1tnqHvWV/y0Vrw4maq8RarhV5h2t+0c5S
	 PopaC1oWGRsVbQwtyq+q0OjmWPc9ec6wokwYSedYYlSUIbfc24sXt0uM8N3Ij/o3dsCdd
	 15+Mi5eVqarYM4dw84toCLlLFEoUsWE0aDURYlIWjRcrkOTOIyncjSmHVvSdDaArRYbMq
	 Rag1yCNMcxf1q7iJ1HqOeWyhBJOOBhhoZuOjVusqDDqyG5Sa1lNV6cwAu2Po4tF7MjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRXNQ3lq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15226606A332
	for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 03:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRXNQ3lq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A2CD1F000D9;
	Sat, 19 Dec 2026 03:29:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797650989;
	bh=X1EbsgpzmCubLpGkrzJGc9kDD18qlUMucsuVmL7bLgY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XRXNQ3lq6sHI0DKwLvqpstxZRD3X/0Noh2Ye7Zi0CJm6Is5eSIZZYSFYlu+XmBysD
	 1iuKvLHKqk12IdUTeF3ZvZF2ipwSVi+KWMaN04LRzTHf7sj5zGs0209B3JG4i1m49X
	 AIKM0YdVcDJ1PV7+hOLn2zldaOkg9lM9lYYC+tM6jqRbc2him4IWknksgeZQ9idpM3
	 aphOcAAddu5h3yNczzFsPfiOCnISTp64BcpXdtieADb4a3yc5ugQxE9yX1rww9mcO6
	 DD+K8JnC1mTTOKRSYbzoV7IVwwCif/UOaXE+ojTtDatuKSdZtAtFqbp300o/ac+z8d
	 CXtDiw2nkZJaw==
Message-ID: <sashiko-outbox-278956@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-rc 1/1] RDMA/rxe: fix per-netns UDP socket lifetime
 races
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shirong Zhao" <shxzhaosr@163.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261218032927.18-2-shxzhaosr@163.com>
References: <20261218032927.18-1-shxzhaosr@163.com>
 <20261218032927.18-2-shxzhaosr@163.com>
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
Date: Sat, 19 Dec 2026 03:29:49 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] RDMA/rxe: struct net UAF and netns mismatch in
  rxe_net_add()/rxe_ns_attach()
- [Medium] RDMA/rxe: global rxe_ns_mutex stalls cleanup_net() and RTNL
  during teardown
- [Medium] RDMA/rxe: O(N) synchronize_rcu() on teardown and unnecessary
  wait without sk6
--

commit 8fb405476e97b16c71ff09f5f91e0091afff8465
Author: Shirong Zhao <shxzhaosr@163.com>

RDMA/rxe: fix per-netns UDP socket lifetime races

This commit replaces the sk_refcnt-based sharing of per-netns RoCEv2 UDP
tunnel sockets with an explicit per-namespace device list protected by a
mutex, and moves rxe_find_route6() socket access inside an RCU read-side
critical section.

> diff --git a/drivers/infiniband/sw/rxe/rxe_net.c b/drivers/infiniband/sw/=
rxe/rxe_net.c
> index c572cda8fe18c..20a320722903f 100644
> --- a/drivers/infiniband/sw/rxe/rxe_net.c
> +++ b/drivers/infiniband/sw/rxe/rxe_net.c
[ ... ]
> @@ -654,50 +646,33 @@ int rxe_net_add(const char *ibdev_name, struct net_=
device *ndev)
>  	if (!rxe)
>  		return -ENOMEM;
> =20
> +	INIT_LIST_HEAD(&rxe->ns_node);
> +	err =3D rxe_ns_attach(rxe, dev_net(ndev));
> +	if (err)
> +		goto err_dealloc;
> +
>  	ib_mark_name_assigned_by_user(&rxe->ib_dev);
> =20
>  	err =3D rxe_add(rxe, ndev->mtu, ibdev_name, ndev);

[Severity: Medium]
Can reading dev_net(ndev) here race with moving ndev to a dying namespace
and cause a use-after-free on struct net and rxe_ns_sock?

nldev_newlink() calls rxe_net_add() without rtnl_lock() or
netdev_lock(ndev), so __dev_change_net_namespace() can move ndev to a
new namespace while rxe_net_add() reads dev_net(ndev) unpinned.
rxe_ns_attach() then uses net without checking if rxe_ns_exit() ran:

CPU0                              CPU1
nldev_newlink(net1)
  dev_get_by_name(net1, ...)
                                  __dev_change_net_namespace(ndev, net2)
  rxe_net_add(ndev)
    net =3D dev_net(ndev) /* net2 */
                                  cleanup_net(net2)
                                    rxe_ns_exit(net2)
                                      mutex_lock(&rxe_ns_mutex)
                                      /* ns_sk->devs empty */
                                      mutex_unlock(&rxe_ns_mutex)
    rxe_ns_attach(rxe, net2)
      list_add_tail(&rxe->ns_node, ...)
      rxe->ns_net =3D net2
                                    ops_free_list() /* frees ns_sk */
                                    net_free(net2)
  rxe_ns_detach(rxe)
    rxe_ns_sk(rxe->ns_net)  <-- use-after-free

If cleanup_net(net2) frees net2 before rxe_ns_attach() runs, rxe_ns_sk()
hits the use-after-free directly.

Also, because rxe_ns_attach() runs before rxe_add() registers rxe on ndev,
moving ndev in between causes NETDEV_UNREGISTER to miss rxe, leaving
rxe->ns_net on the old namespace without sockets in the new one.

[ ... ]

> diff --git a/drivers/infiniband/sw/rxe/rxe_ns.c b/drivers/infiniband/sw/r=
xe/rxe_ns.c
> index 64621c89f8bf1..f5122b6e0d28d 100644
> --- a/drivers/infiniband/sw/rxe/rxe_ns.c
> +++ b/drivers/infiniband/sw/rxe/rxe_ns.c
[ ... ]
> @@ -31,34 +48,52 @@ static int rxe_ns_init(struct net *net)
[ ... ]
> +/* Unpublish and release both sockets. Caller holds rxe_ns_mutex. */
> +static void rxe_ns_release_socks(struct rxe_ns_sock *ns_sk)
> +{
> +	struct sock *sk4, *sk6;
> +
> +	lockdep_assert_held(&rxe_ns_mutex);
> +
> +	sk4 =3D rcu_replace_pointer(ns_sk->rxe_sk4, NULL,
> +				  lockdep_is_held(&rxe_ns_mutex));
> +	sk6 =3D rcu_replace_pointer(ns_sk->rxe_sk6, NULL,
> +				  lockdep_is_held(&rxe_ns_mutex));
> +	if (!sk4 && !sk6)
> +		return;
> +
> +	/* wait for rcu readers, e.g. rxe_find_route6() */
> +	synchronize_rcu();
> +
> +	if (sk4)
> +		udp_tunnel_sock_release(sk4);
> +	if (sk6)
> +		udp_tunnel_sock_release(sk6);
> +}

[Severity: Medium]
Does calling synchronize_rcu() here per namespace regress teardown across
many namespaces from O(1) to O(N) RCU grace periods?

On rmmod, ib_unregister_driver() calls rxe_dealloc() -> rxe_ns_detach()
for every device, and batched netns teardown invokes .exit =3D rxe_ns_exit()
per namespace under pernet_ops_rwsem.  With N namespaces using rxe, both
paths now wait for N sequential grace periods instead of coalescing them.

In addition, ns_sk->rxe_sk4 has no RCU readers anywhere in rxe, so
synchronize_rcu() is unnecessary when sk6 is NULL.

>  static void rxe_ns_exit(struct net *net)
>  {
[ ... ]
> +	mutex_lock(&rxe_ns_mutex);
> +	list_for_each_entry_safe(rxe, tmp, &ns_sk->devs, ns_node) {
> +		list_del_init(&rxe->ns_node);
> +		rxe->ns_net =3D NULL;
>  	}
> +	rxe_ns_release_socks(ns_sk);
> +	mutex_unlock(&rxe_ns_mutex);
>  }

[Severity: Medium]
Will taking a single global rxe_ns_mutex here stall unrelated cleanup_net()
and rtnl_lock() callers across the host?

rxe_ns_release_socks() holds rxe_ns_mutex across synchronize_rcu() and
udp_tunnel_sock_release(), and rxe_ns_attach() holds it across
rxe_setup_udp_tunnel().  Meanwhile rxe_ns_exit() unconditionally takes
rxe_ns_mutex under pernet_ops_rwsem for every dying netns on the host.

rxe_notify() also calls rxe_net_del() -> rxe_ns_detach() under rtnl_lock(),
so any namespace releasing its last rxe device blocks unrelated netns
teardowns and RTNL holders.  Using a per-namespace lock or dropping the
mutex before synchronize_rcu() and udp_tunnel_sock_release() avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218032927.18-1=
-shxzhaosr@163.com?part=3D1
