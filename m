Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798780066;
	b=frdwLflH15YNMYw+cXp1w9WxJVyuW5GIazw7IGk0/NwZNHloHzniFIQIfMwJCvW+MLRz
	 acYzPHG3ywCn/QzY9m2hrPYiknguXlWhSygmeJ/G6fOcfOOyrjkOnUEJQi5EA4ueXEK9R
	 +28KQqDfXaBRlM0J3FXlyKTGUozx5nbCxA/ziCTkoOS2juN0A1zNbiWwRfqx2paZuib1c
	 VLwLfArROVk47X8Ey5fes5t0gBF7sKdoPf0LKDLmIdOIOd9RXjZyFDpTf6tgfep/U7Yr3
	 o7Ad03gEp3xss4SFZ+gQ9kaomxEalTbAhG6pdRpcnpuJgAsXDxLcblQUCqLFLa4hmdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798780066;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2UEuDKM9a6qxGe1Gc7vFZXOqiWBV5gQkjXGL0ZG39CE=;
	b=w1kuwpN5T5CHj7cD1G9YEJYV0c21pDEUVSCD2/89KTOgBO2wtLpBO2N07rTcXgY4W9iS
	 /GG2/1bD65I90W9NbAh2X7/UTigg6MwiUkoIMRDRghEE9xqshLof8pLsrNZrTdccz15+l
	 NoHOU0VoIeKuPUZfF3U8zTF1FnQslxdU2woug8lODLrzw+MaHj/4RKNFKuwJBKKBgEVMg
	 qM+hE21uV6pq72QfcdXChSVqVbRKwvALlckI7jhTLccmceLkJXmdImw7YRWHyDASavzKL
	 GZee/Y2vS6iDFh34dFRPqRBtOe3zUNkwp9WekPSeAHOvg1a2x4NjbvHwuTBb3ZfSK1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVivGEL1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B5ED606A31F
	for <linux-rdma@vger.kernel.org>; Fri,  1 Jan 2027 05:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVivGEL1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2414A1F000C4;
	Fri,  1 Jan 2027 05:07:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798780066;
	bh=2UEuDKM9a6qxGe1Gc7vFZXOqiWBV5gQkjXGL0ZG39CE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=iVivGEL163p5uCC6BBK7nGXxs9CceXspZIF7xQyrtQE3yG4WHh79EEYgYEd7D1AXA
	 /g7LJad1cEE1H+xSMce0ZrfiGIYtGGHymAv+2TdqvJx3PDZZdv69ZR+3BEBJdltcJ/
	 0vk7Vqq1W2ygldVkwnberZ5j0Un51H1xnLnzZPxQE1Jom2Zuszice4dKM+buLfgVJS
	 hYD9Al6LTO8+NP0Xu7j/3432DSP22ninSyeFD7i37m3Ht4Np57ectoqZAfSlCJh78t
	 D64C71n0nS0C1Xdx/bwpCzmH9G1clE60cryW5vDztptXOQlOn98SPd0ETS7W07TTlD
	 9nbmQqTFwALZw==
Message-ID: <sashiko-outbox-294509@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] rds: isolate congestion maps by network
 namespace
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jaeyeong Lee" <lee@jaeyeong.cc>, linux-rdma@vger.kernel.org
In-Reply-To: <20261231.bug107.v2.signoff.ae034a255665537a@jaeyeong.cc>
References: <20261227.bug107.ce099c3dc12d3d25@jaeyeong.cc>
 <20261231.bug107.v2.signoff.ae034a255665537a@jaeyeong.cc>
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
Date: Fri, 01 Jan 2027 05:07:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] rds: rds_cong_net_exit() bounces rds_cong_lock and rebalances
  rbtree per map
--

commit 946daced59fb560f03b72e25be8ca9e3ad4dd985
Author: Jaeyeong Lee <lee@jaeyeong.cc>

rds: isolate congestion maps by network namespace

This commit moves RDS congestion maps from a global rbtree into per-netns
trees and refcounts maps so connections and netns teardown can release them
independently.

> diff --git a/net/rds/cong.c b/net/rds/cong.c
> index f7634ce3ffc10..ae3f0ff0786f3 100644
> --- a/net/rds/cong.c
> +++ b/net/rds/cong.c

[ ... ]

> @@ -396,20 +443,51 @@ int rds_cong_wait(struct rds_cong_map *map, __be16 =
port, int nonblock,
>  					!rds_cong_test_bit(map, port));
>  }
> =20
> -void rds_cong_exit(void)
> +static int __net_init rds_cong_net_init(struct net *net)
>  {
> -	struct rb_node *node;
> +	struct rds_cong_net *rn =3D net_generic(net, rds_cong_net_id);
> +
> +	rn->tree =3D RB_ROOT;
> +	return 0;
> +}
> +
> +static void __net_exit rds_cong_net_exit(struct net *net)
> +{
> +	struct rds_cong_net *rn =3D net_generic(net, rds_cong_net_id);
>  	struct rds_cong_map *map;
> -	unsigned long i;
> +	struct rb_node *node;
> +	unsigned long flags;
> =20
> -	while ((node =3D rb_first(&rds_cong_tree))) {
> +	spin_lock_irqsave(&rds_cong_lock, flags);
> +	rn->exiting =3D true;
> +	while ((node =3D rb_first(&rn->tree))) {
>  		map =3D rb_entry(node, struct rds_cong_map, m_rb_node);
> -		rdsdebug("freeing map %p\n", map);
> -		rb_erase(&map->m_rb_node, &rds_cong_tree);
> -		for (i =3D 0; i < RDS_CONG_MAP_PAGES && map->m_page_addrs[i]; i++)
> -			free_page(map->m_page_addrs[i]);
> -		kfree(map);
> +		rb_erase(node, &rn->tree);
> +		spin_unlock_irqrestore(&rds_cong_lock, flags);
> +
> +		rds_cong_put_map(map);
> +		cond_resched();
> +
> +		spin_lock_irqsave(&rds_cong_lock, flags);
>  	}
> +	spin_unlock_irqrestore(&rds_cong_lock, flags);
> +}

[Severity: Medium]
Can rds_cong_net_exit() avoid bouncing rds_cong_lock and rebalancing rn->tr=
ee
for every map?

rds_cong_lock is a global IRQ-disabling spinlock shared by all network
namespaces, including receive-path updates in rds_cong_queue_updates().
Re-acquiring it and calling rb_first() and rb_erase() per map adds avoidable
cross-namespace contention and slows netns teardown.

Since setting rn->exiting already makes rds_cong_from_addr() reject new
insertions, detaching rn->tree into a local rb_root and resetting rn->tree
to RB_ROOT under a single lock section would allow draining the detached tr=
ee
locklessly with rbtree_postorder_for_each_entry_safe().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231.bug107.v2.=
signoff.ae034a255665537a@jaeyeong.cc?part=3D1
