Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540655;
	b=n/DNziXRTNOpIDa+sX+shL/su2fZQYaGRoXQDYtoLweYvwUexRIqAMCYpMILzjOIYH9e
	 DahxPTiEh6AbyqYifGCkx2zWGSBZ0KSnOKxNhn9U2KK4xMGcPd2MGtx0p60kJ13KDjf6F
	 7UgdwCYQ3uk0NeeHfQx3eYvP3vHB1haKVgRmSEifQF/BY1L19V9J3g2JcHGw6bFVMaAeM
	 U17VhCjjvHQ68VJ234rV7O+Uwql28kkLEh+t8++c3qImj5dC6SOXyzcgmbPUkZsQfE/fv
	 fS/VrpeAXs+YfI8OjUFuYmNVWTHKCeG/4qYVLYB+GB6UoUNwvmQTt8kDGb+BiReEZZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540655;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vZaLaldX5Lt1TN6ByGHkoqp/EoLbv4OaSNrwcJ+rbic=;
	b=LKPiXalf1uxrwcvzDdNgXj8Fm51rJUKf8FULdkxj+ksIKsNUYarFytEcnY1eUbfswX67
	 cmGPfVTObKXuzXezQGrwwde+qAS7g0Gc3FVbfaTwydLSr7LezxhKVXwjq2r9HZGWmMDqb
	 C4ecri4sK3iGdWk6lHjA6opPJmV2dJM1E+FCrPrNEv+gdFTT4Qo7nreS7atp6NP8p+sqL
	 JyNUqguhXZTIPvBc2G3mnBWL2MkbwU/EDn8DGpY1BcN4to3ddpFBFVUzQvXw1t4FlWu/m
	 8sSCbszZnuKz0ISgstuS59M10HDHqqScYQLpqKVTnJIYp9RFWsWqTgH1dCs0zihCXfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YAvdZZz5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 545F3606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 10:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YAvdZZz5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 036281F000D9;
	Tue, 29 Dec 2026 10:37:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798540655;
	bh=vZaLaldX5Lt1TN6ByGHkoqp/EoLbv4OaSNrwcJ+rbic=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=YAvdZZz5jMYj00XgbjKODPyK3OZ9WHgehHZWP51X9Zyy88YWsCFGThQX2f6R8WWve
	 v2ZSz1ku9ljnpIY9YCn7xKKEaH6TXinF2TbolVf2/f6fPkMVjCmXZHcXBmeq7IUQok
	 E7KMgEgldKmtVJtJmMZLUU+AVUglvdtj869nSldOCITgs3gHvKA3Vjfbl3g31ZBOEq
	 5Zw9pH2sb759RMeoznpbH8OwctJW08arEL/3LSf1zUFzKoUy6Lxh6A7WWOIOvv6zAE
	 0MqedpqCSvJ3exicwXDmuXqBq/ulhQZXnO74nhftwtp0Z7ZDQ6ELYhnlAOGzzNi0eD
	 mobWNzgp7SdsQ==
Message-ID: <sashiko-outbox-291366@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-rc v2] RDMA/rxe: check ndev->addr_len before
 dev_mc_add/del
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haoxiang Lin" <1328216639@qq.com>, linux-rdma@vger.kernel.org
In-Reply-To: <tencent_47230F33FF6FCDF6AA54307E21996B91C805@qq.com>
References: <tencent_47230F33FF6FCDF6AA54307E21996B91C805@qq.com>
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
Date: Tue, 29 Dec 2026 10:37:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/rxe: global rtnl_lock() in rxe_mcast_add/del() causes
  lock contention
--

commit 91db73e20cceae46f4d535b9327c3a849927aab9
Author: Haoxiang Lin <1328216639@qq.com>

RDMA/rxe: check ndev->addr_len before dev_mc_add/del

This commit checks ndev->addr_len under rtnl_lock() before calling
dev_mc_add() or dev_mc_del() in rxe_mcast_add() and rxe_mcast_del(), and
refuses NETDEV_PRE_TYPE_CHANGE in rxe_notify().

> diff --git a/drivers/infiniband/sw/rxe/rxe_mcast.c b/drivers/infiniband/s=
w/rxe/rxe_mcast.c
> index 5ca9211ab33bc..c94a5a1df9c98 100644
> --- a/drivers/infiniband/sw/rxe/rxe_mcast.c
> +++ b/drivers/infiniband/sw/rxe/rxe_mcast.c

[ ... ]

> @@ -38,9 +39,17 @@ static int rxe_mcast_add(struct rxe_dev *rxe, union ib=
_gid *mgid)
>  	if (!ndev)
>  		return -ENODEV;
> =20
> +	rtnl_lock();
> +	if (ndev->addr_len !=3D ETH_ALEN) {
> +		rtnl_unlock();
> +		dev_put(ndev);
> +		return -EOPNOTSUPP;
> +	}
> +
>  	ipv6_eth_mc_map((struct in6_addr *)mgid->raw, ll_addr);
> =20
>  	ret =3D dev_mc_add(ndev, ll_addr);
> +	rtnl_unlock();
>  	dev_put(ndev);
> =20
>  	return ret;
> @@ -63,9 +72,17 @@ static int rxe_mcast_del(struct rxe_dev *rxe, union ib=
_gid *mgid)
>  	if (!ndev)
>  		return -ENODEV;
> =20
> +	rtnl_lock();
> +	if (ndev->addr_len !=3D ETH_ALEN) {
> +		rtnl_unlock();
> +		dev_put(ndev);
> +		return -EOPNOTSUPP;
> +	}
> +
>  	ipv6_eth_mc_map((struct in6_addr *)mgid->raw, ll_addr);
> =20
>  	ret =3D dev_mc_del(ndev, ll_addr);
> +	rtnl_unlock();
>  	dev_put(ndev);
> =20
>  	return ret;

[Severity: Medium]
Does taking rtnl_lock() in rxe_mcast_add() and rxe_mcast_del() introduce
avoidable global rtnl_mutex contention?

Previously, dev_mc_add() and dev_mc_del() only took the per-device
netif_addr_lock_bh(), keeping multicast updates isolated per net_device.
Acquiring rtnl_mutex here serializes multicast group attach and detach
across all rxe devices against unrelated networking control plane work.

An unprivileged user calling ib_uverbs_attach_mcast() can now repeatedly
contend on rtnl_mutex, or stall behind sleeping holders while holding
uverbs locks.

Since rxe_notify() already rejects NETDEV_PRE_TYPE_CHANGE, sizing ll_addr
to MAX_ADDR_LEN and zero-initializing it (as igmp6_group_added() does)
alongside READ_ONCE(ndev->addr_len) !=3D ETH_ALEN would prevent any stack
out-of-bounds read without taking rtnl_lock().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_47230F33FF6=
FCDF6AA54307E21996B91C805@qq.com?part=3D1
