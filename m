Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442726;
	b=EgTLxCvCDEXbqQYSvDW4YVSvEjjRwX9YpgQnysZM9JlvE1JyF+o87hDZ6isCcRawx602
	 oNC0S18Tk+g2eiwCpZz0UxFJWJLVc3DEmOAV/FNr41TY7GpQLrMy5ozuOWdhjlJUzVsGH
	 4CSM6TIMcfBlRv67E1OAojRUDLA4mnnEtbAUhspvNx5Zp2BiFSOZCgOPeCFWTGC3ud0wk
	 wbAEKzeJDZrjDYNLzYC14ZBuI5mIkCS5dDgeesNmmjStWR/L8d8g9r4mAtyroH4Aq8c95
	 qB3Ba2g2RqiGm/jLGI5bjOb427jwEmRXaqAF5agPGdmTV6VOSVUuobnghC+7H3BFuMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442726;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Xdz2mMAcBn9Nl4Qte6nTHfa9SfV/9qM6xjZWA482duQ=;
	b=x8jLlOfHjtWW+FTMzC9ULEvwJqvf6Wrx0XXuiItMMRkbistTaxdlD4sWw/TuoAMhY3Iu
	 bRjepZ/Owmg/cavc5NwW6Mc8NnhkYz5nAQvVAzXiE1y70u/SNkwyV5XETUanuoG1ceRCg
	 fwjyHcgPMm/HNDx4+UizVkJJSsk0ohlNxKgvnuT9w7EJHnA7N32KQxB4Yz/cz14HnJDV4
	 MPnD1ru1lxI0lW4qiLM37m3x7Wxb6F35Bj8QDZXv+zEWBqqZFicYCZPudzqFwhIDBfXx5
	 zHupD5ATL0luk81JvwFte0OsubgHN7Nhs9ehb3Srk7K49XpHLrr3JXBGev2Te6/kwDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTMPA8sX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE7D606A31F
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 07:25:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTMPA8sX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 156101F000DA;
	Mon, 28 Dec 2026 07:25:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798442726;
	bh=Xdz2mMAcBn9Nl4Qte6nTHfa9SfV/9qM6xjZWA482duQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=iTMPA8sXYkFfZCvoHvw5lGnqxe7aQAjS9dzLM2Iu/9USGN8kuydcMlEx2M543TtMx
	 q4U6Znvr3QmP/DbDEBTz2i3Rr5lfKMsdBpUM12cy3Lu0ngYcqSmc2DrRo3xeI73RTT
	 betO/YBcqIL37V0dcvygm9PnU8mA2P6IQTIqLS4hQESvUtmAsacIzfyyBQTFHbS+HS
	 7LvT4XuiGB3ksEv96l6Lo3l1RJMqIYsKjdNHFnmTsI6541bl5kotKeusa4XRNxH4xY
	 Rymvey3AbpJsvbjAKYM6P/Xc/i9JBy5F5FuPfqtDkLWhn9Z+FN0UqygmFjzDsIgyZN
	 VlDxI32ofCCZA==
Message-ID: <sashiko-outbox-290112@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] rds: isolate congestion maps by network namespace
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jaeyeong Lee" <lee@jaeyeong.cc>, linux-rdma@vger.kernel.org
In-Reply-To: <20261227.bug107.ce099c3dc12d3d25@jaeyeong.cc>
References: <20261227.bug107.ce099c3dc12d3d25@jaeyeong.cc>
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
Date: Mon, 28 Dec 2026 07:25:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] rds: missing Signed-off-by trailer in commit message
- [Medium] rds: rds_cong_net_exit() bounces rds_cong_lock and rebalances
  rbtree per map
--

commit 0f79ff0d973625a9e10307d2557c81ca2ebe4c57
Author: Jaeyeong Lee <lee@jaeyeong.cc>

> rds: isolate congestion maps by network namespace
>
> RDS congestion maps are stored in a global tree keyed only by address.
> RDS-TCP connections in different network namespaces can therefore share
> the same map. A full receive queue at an address in one namespace can
> set a congestion bit that makes an unrelated send in another namespace
> fail with -ENOBUFS. Closing a socket can similarly clear another
> namespace's congestion state.
>
> Give each namespace its own congestion-map tree. Use the connection's
> namespace when acquiring maps and the socket's namespace when clearing
> a closed port. Limit congestion-monitor notifications to sockets in
> the map's namespace as well.
>
> Release the namespace's map references from its pernet exit callback.
> Each connection holds references to its local and remote maps until
> its final free, including connections whose final release follows the
> transport's netns exit callback. Drop those references on every
> connection creation failure and duplicate-connection path. Socket close
> takes a temporary map reference before leaving the tree lock.
>
> This allows namespace teardown to reclaim its maps without freeing
> pages still used by a connection or its congestion-update messages.
> Reject new map acquisitions once the namespace's map teardown starts.
>
> This issue was found with static analysis.
>
> Fixes: d5a8ac28a7ff ("RDS-TCP: Make RDS-TCP work correctly when it is set=
 up in a netns other than init_net")

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required by
Documentation/process/submitting-patches.rst for Developer Certificate
of Origin certification.

[ ... ]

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
Can rds_cong_net_exit() detach rn->tree once under rds_cong_lock instead
of bouncing the lock and rebalancing the rbtree for every map?

rds_cong_lock is a global spinlock taken with interrupts disabled across
all namespaces, including runtime updates in rds_cong_queue_updates()
from rds_recv_rcvbuf_delta().  Repeatedly locking it to call rb_first()
and rb_erase() per map adds contention and latency to active namespaces.

Once rn->exiting is set under rds_cong_lock, no new maps can be inserted.
Detaching rn->tree into a local rb_root and walking it locklessly with
rbtree_postorder_for_each_entry_safe() avoids both the lock bouncing and
rbtree rebalancing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227.bug107.ce0=
99c3dc12d3d25@jaeyeong.cc?part=3D1
