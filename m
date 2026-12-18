Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630269;
	b=yLs9mTDWAY3vgcP/pzBIPacmOOmzauecQGPsf4lziE5pt46BnP1pQzGGC9DxhokGn7oc
	 zYAlIew28wC8NWZL/6h+tVBlRc76DEb/mu+RmYRNGdfzA2ixGZrDQ7NBRdFCjDvLSI66O
	 PtqCIhPUlgquAQcJtl6E/ZYDYD2TOre89Xhcr0z/ohCJ6Iu5HYcS69GG17hqPTvmZceA2
	 I7Ryme+KXPk/A8ooUov4/EvMT78OiIskKRRSboHISNYtfpTd80Z+DmyK5D7MWWLdjiKi9
	 xi3beKMqY7iIVK2ZrtkAVSsMiNaioQK7DIafEAQJpq0mRyFuVxHqa3pp/zO4TLKW92A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630269;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I7LXC+V/C2g9SIIAdLJvGElqBK47W1wimXrT4hvR3GI=;
	b=nIFBCVw23Z2cPUVsXI+farxFVRleYbYtNCUEOTUJ7M4ESotuHDTKwfp68YYt5j/DDx5h
	 68W3PgYvDZb22PD3nUDkGxRaEHUpuJ9g8dQ2C1V0eci2P14N3e6VbH2FcLEaI0Brxf+hK
	 yBNUj7H1VA4dk+9fcG2y5Lfzg22kqLjXzOYTJIbJR2CCH/ZP3REwpeasjHKEBPhRDo4Z0
	 5KDJHZb857imSUxM5nuznevcv5dpCbMiRot2qJH3jzmR8wMlpeDkp/v8NG/1fG2DbsxDz
	 sWT7F3hP9r0AjHwhzBGI0UHvjudF/YFC508OgUAGA8PEObO87BRCiyeDK1jYEFKxdkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lJU+X/rz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C46B606A331
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 21:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJU+X/rz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 656131F000DA;
	Fri, 18 Dec 2026 21:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797630269;
	bh=I7LXC+V/C2g9SIIAdLJvGElqBK47W1wimXrT4hvR3GI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lJU+X/rzKk3UAGTDLwFHR3QcfpMlvVvv1yYtoefSecWfeCqnN+J2n9JAMJ2vC/1DI
	 6xHzi0vnH26a+X5ywCtJx9H5cMqz/f815mauLyRi6nNasMU2kK45GsAhAQPrCBUuju
	 dflc/4FkrLHpvpQSwZnjypJl9QEr8uMd1Cu4R4317Xg2UU55ygfBqfWcSLoKoxjYnW
	 kzHIVx2M0B7mn4AooWu5aBU5YYld+5XsrGQqMrtatMkps5EbzZSWJDQzeflAaPVCWT
	 L0+Ra1PFIjtTQ1cSWhnZ6g4Mt3fBkqXU6A5uQuFWuqMwUOmTr6PIjZ8PtH+RkOCCCF
	 WSbWHhQ+iNxZw==
Message-ID: <sashiko-outbox-278709@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 4/4] net/mlx5e: TC, allow filters with IPsec
 tunnel mode packet offload
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217214412.1857499-5-acassen@corp.free.fr>
References: <20261217214412.1857499-1-acassen@corp.free.fr>
 <20261217214412.1857499-5-acassen@corp.free.fr>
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
Date: Fri, 18 Dec 2026 21:44:29 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net/mlx5e: TC and inbound IPsec policy/SA selector order
  mismatch
- [Medium] net/mlx5e: race calling mlx5e_tc_offload_class() before
  mlx5_esw_hold()
- [Medium] net/mlx5e: concurrent TC add/delete races on tc->t and
  postdecrypt rule
--

commit 37931b592c5343767c6d2a5fd4e8a060fdcaad00
Author: Alexandre Cassen <acassen@corp.free.fr>

net/mlx5e: TC, allow filters with IPsec tunnel mode packet offload

This commit splits the TC and accel mutual exclusion counters into exclusive
and coexisting classes so NIC TC filters without goto, ct, or mark actions =
can
coexist with IPsec tunnel mode packet offload SAs and policies.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c =
b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
> index 7e26758c128b3..a6798700b066d 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c

[ ... ]

> @@ -2589,13 +2589,24 @@ static bool accel_ipsec_should_block_tc(struct ml=
x5e_ipsec_sa_entry *sa_entry)
>  		sa_entry->attrs.dir =3D=3D XFRM_DEV_OFFLOAD_IN;
>  }
> =20
> +/* In SW, the inner packet of a tunnel mode SA goes back to TC ingress */
> +static enum mlx5_offload_class
> +accel_ipsec_offload_class(struct mlx5e_ipsec_sa_entry *sa_entry)
> +{
> +	return sa_entry->attrs.type =3D=3D XFRM_DEV_OFFLOAD_PACKET &&
> +	       sa_entry->attrs.mode =3D=3D XFRM_MODE_TUNNEL ?
> +	       MLX5_OFFLOAD_COEXIST : MLX5_OFFLOAD_EXCL;
> +}

[ ... ]

> @@ -2683,7 +2695,8 @@ int mlx5e_accel_ipsec_fs_add_pol(struct mlx5e_ipsec=
_pol_entry *pol_entry)
>  {
>  	int err;
> =20
> -	err =3D mlx5e_accel_block_tc_offload(pol_entry->ipsec->mdev);
> +	err =3D __mlx5e_accel_block_tc_offload(pol_entry->ipsec->mdev,
> +					     MLX5_OFFLOAD_COEXIST);

[Severity: Medium]
Does allowing inbound IPsec policies and SA selectors to coexist with NIC TC
filters reverse the evaluation order compared to software?

In software, xfrm_input() re-injects the decrypted inner packet via
gro_cells_receive() so TC ingress runs before __xfrm_policy_check() evaluat=
es
xfrm_selector_match() and inbound XFRM policies.  In hardware, decrypted
packets traverse rx->ft.sa_sel and rx->ft.pol before tc->postdecrypt.t.

mlx5e_accel_ipsec_fs_add_pol() marks all policies MLX5_OFFLOAD_COEXIST and
accel_ipsec_offload_class() does the same for tunnel SAs with
attrs.upspec.proto set, while mlx5e_tc_offload_class() permits actions like
mangle and redirect.

As a result, hardware can drop a decrypted packet on an inbound
XFRM_POLICY_BLOCK policy or SA selector before TC ingress sees it, or match
pre-mangle inner headers instead of post-mangle headers.

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/ne=
t/ethernet/mellanox/mlx5/core/en_tc.c
> index cc99d3d9fb7d7..5cde13e4802fa 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c

[ ... ]

> @@ -4951,8 +4954,30 @@ static bool is_tc_accel_check_needed(struct net_de=
vice *filter,
>  	return true;
>  }
> =20
> +/* goto, ct and mark write reg_b or the flow_tag. A ct match reads reg_c=
_2. */
> +static enum mlx5_offload_class
> +mlx5e_tc_offload_class(struct mlx5e_priv *priv, struct flow_cls_offload =
*f)
> +{
> +	struct flow_rule *rule =3D flow_cls_offload_flow_rule(f);
> +	struct flow_action_entry *act;
> +	int i;
> +
> +	if (!mlx5e_tc_postdecrypt_get_ft(priv->fs) ||
> +	    flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_CT))
> +		return MLX5_OFFLOAD_EXCL;
> +
> +	flow_action_for_each(i, act, &rule->action) {
> +		if (act->id =3D=3D FLOW_ACTION_GOTO || act->id =3D=3D FLOW_ACTION_CT ||
> +		    act->id =3D=3D FLOW_ACTION_MARK)
> +			return MLX5_OFFLOAD_EXCL;
> +	}
> +
> +	return MLX5_OFFLOAD_COEXIST;
> +}

[ ... ]

>  int mlx5e_configure_flower(struct net_device *dev, struct mlx5e_priv *pr=
iv,
>  			   struct flow_cls_offload *f, unsigned long flags)
>  {
> +	enum mlx5_offload_class class =3D mlx5e_tc_offload_class(priv, f);
>  	struct netlink_ext_ack *extack =3D f->common.extack;
>  	struct rhashtable *tc_ht =3D get_tc_ht(priv, flags);
>  	struct mlx5e_rep_priv *rpriv =3D priv->ppriv;
>  	struct mlx5e_tc_flow *flow;
>  	int err =3D 0;
> =20
>  	if (!mlx5_esw_hold(priv->mdev))
>  		return -EBUSY;

[Severity: Medium]
Can calling mlx5e_tc_offload_class() before mlx5_esw_hold() race with a
concurrent eswitch mode switch?

Because mlx5e_setup_tc() sets unlocked_driver_cb, mlx5e_configure_flower() =
can
run without rtnl_lock() while devlink changes eswitch mode and tears down t=
he
NIC profile:

CPU0                              CPU1
mlx5e_configure_flower()          mlx5_devlink_eswitch_mode_set()
                                    mlx5e_netdev_change_profile()
                                      mlx5e_nic_cleanup()
                                        mlx5e_fs_cleanup(priv->fs)
                                        priv->fs =3D NULL
  mlx5e_tc_offload_class()
    mlx5e_tc_postdecrypt_get_ft()
      mlx5e_fs_get_tc(priv->fs)   <-- use-after-free / NULL deref
  mlx5_esw_hold()

Even if the switch to switchdev finishes before mlx5_esw_hold(), CPU0 can
carry a stale MLX5_OFFLOAD_COEXIST class from NIC mode into a switchdev fil=
ter
where fs->tc is NULL and filters must be MLX5_OFFLOAD_EXCL.  Computing class
after mlx5_esw_hold() succeeds avoids both races.

[ ... ]

> @@ -5083,10 +5113,11 @@ int mlx5e_delete_flower(struct net_device *dev, s=
truct mlx5e_priv *priv,
>  	rhashtable_remove_fast(tc_ht, &flow->node, tc_ht_params);
>  	rcu_read_unlock();
> =20
> +	class =3D flow->offload_class;
>  	trace_mlx5e_delete_flower(f);
>  	mlx5e_flow_put(priv, flow);
> =20
> -	mlx5e_tc_unblock_accel_offload(dev, priv);
> +	mlx5e_tc_unblock_accel_offload(dev, priv, class);

[Severity: Medium]
Can concurrent unlocked TC filter deletion and addition leave
tc->postdecrypt.rule bypassing an active NIC TC filter?

With unlocked_driver_cb enabled, mlx5e_delete_flower() and
mlx5e_configure_flower() can run concurrently when the last existing filter
(Flow 1) is deleted while a new filter (Flow 2) is added:

CPU0 (delete Flow 1)              CPU1 (add Flow 2)
mlx5e_delete_flower()             mlx5e_configure_flower()
  rhashtable_remove_fast()
    (tc->ht.nelems -> 0)
                                    mlx5e_add_offloaded_nic_rule()
                                      mutex_lock(&tc->t_lock)
                                      tc->t !=3D NULL
                                      mutex_unlock(&tc->t_lock)
  mlx5e_tc_del_nic_flow()
    mutex_lock(&tc->t_lock)
    nelems =3D=3D 0 -> repoint
      postdecrypt.rule to TTC     <-- redirects away from chain 0
    tc->t =3D NULL
    mutex_unlock(&tc->t_lock)
                                    rhashtable_lookup_insert_fast()
                                      (tc->ht.nelems -> 1)

Flow 2 is now offloaded and present in tc_ht, yet tc->t is NULL and
tc->postdecrypt.rule forwards decrypted IPsec packets straight to TTC,
silently bypassing Flow 2 in hardware until another TC filter is added.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217214412.1857=
499-1-acassen@corp.free.fr?part=3D4
