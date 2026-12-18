Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591632;
	b=UsJlUgA45y89CM+VlY57G18yG+24zhZiLFkfOuZz94SpjozXSKa/w7+hb8tT4sUXGeMW
	 VjQZmJ74Wjmmxn2UVCdTRvndVC3SJKPpoI52aFvia1AVsMEJ351zlk3IZFc9iGBWzE6+h
	 uDy/pYf0ZyM0LlHYMhNZDKBlZoSxSIgJjqy41M7w2crbQdLHPlIQjNN2/EBws5WmMC4mx
	 b+pXReikVd5YTegNOk+DdDgYl37vcmKLt1p6lx04nvr9sOqgt64eCyvWy+Do9vU3i/qLv
	 WXhGxFpTE1YOx7CQ3JaIo13LO6Mk2EFCGOM0odYD2bjtagk3S2D+CPsn8WHpvwqa4Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591632;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2H3a1XP8C+9XFyXQXz/h4F7xezYzUmjxSrqU0+IImXE=;
	b=3nMj+L0Kg16pNM5xO8qnU8YbyOirxBJBYT4fGF7QNZ2m1wGf13PugSP3fOGmq2Bnx2l2
	 eNzo5msfpFZji5fonYJP4CW/QDMsoQC/CF6qruAHeUKlk41o+Qb1H0IGJQ8oHbuP6TFtn
	 0TqwCfS/2W64P/ysvtqhfAIwvLb4meJ4f5u5AoObct7DrpNFgZcOqMOE/UkTeTCxTjQ9y
	 v5PPA9E2MCZHA0+8sDC8AiaOPFWvMwUDQGQkHIa0TTNwBaT2IjNFWeP2foIec78fsvh9l
	 V+bX58SbekLRre2yaslA5MtQNjllPb2SFdh/rijkNZ5/jbyyePVrwTOJ7LdvrJSmPQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZVjWZcK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47ABC606A32F
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 11:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZVjWZcK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D70871F000D9;
	Fri, 18 Dec 2026 11:00:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591632;
	bh=2H3a1XP8C+9XFyXQXz/h4F7xezYzUmjxSrqU0+IImXE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eZVjWZcKiBy6jb33kXF2UpBxg2u8UrGHgneGdA/LBcsbLhDiJAd1doVyj57TjYhNe
	 EfdhdC3qoaYpHZu+E7AfMw8okGgRk258Hp9GiR0twhb+Ph9lKfcbTPYrack4MSYkNz
	 5sirXv16ispQBtbU5kl49faI7xjZtg1IzDmdQ4NQhKO2ra1zGNMeOAQ89ajVdqxi62
	 s2BnVMscp2OALnQcWK9IVbFGzpDhwwQbPr8Q7gmzKIWGEHulBjfgmpr8MNohNpz6Tt
	 +ttCRhakjFbI5p4c7sfwwkCVHrSKLhSj/UD+ZcZIgkawJNXfiEoqFGsyQey2Wk92pz
	 UTFetjm9QvHQQ==
Message-ID: <sashiko-outbox-277391@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 2/2] net/mlx5e: TC, Use the NIC CT context when
 deleting a CT action
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wanhui Fu" <fuwh1120@163.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217105932.3833168-3-fuwh1120@163.com>
References: <20261217105932.3833168-1-fuwh1120@163.com>
 <20261217105932.3833168-3-fuwh1120@163.com>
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
Date: Fri, 18 Dec 2026 11:00:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net/mlx5e: NULL deref in mlx5e_tc_action_miss_mapping_put() on
  mode switch
- [High] net/mlx5e: slab OOB in mlx5_tc_rule_delete() during NIC CT
  entry flush
--

commit 36fb5995efa17c9a931d92fd9ce4ac5cdb1035b4
Author: Wanhui Fu <fuwh1120@163.com>

net/mlx5e: TC, Use the NIC CT context when deleting a CT action

This commit passes tc->ct instead of get_ct_priv(flow->priv) to
mlx5_tc_ct_delete_flow() in mlx5e_tc_del_nic_flow() so that NIC CT
teardown during a legacy-to-switchdev mode switch uses the NIC CT context.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/ne=
t/ethernet/mellanox/mlx5/core/en_tc.c
> index 7810de566564b..ea4cfa791162c 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> @@ -1457,7 +1457,7 @@ static void mlx5e_tc_del_nic_flow(struct mlx5e_priv=
 *priv,
> =20
>  	free_flow_post_acts(flow);
>  	mlx5_tc_ct_match_del(tc->ct, &attr->ct_attr);
> -	mlx5_tc_ct_delete_flow(get_ct_priv(flow->priv), attr);
> +	mlx5_tc_ct_delete_flow(tc->ct, attr);

[Severity: High]
Does mlx5e_tc_action_miss_mapping_put() still hit a NULL pointer dereference
during this legacy-to-switchdev teardown?

Now that mlx5_tc_ct_delete_flow(tc->ct, attr) enters
__mlx5_tc_ct_delete_flow(), it calls mlx5e_tc_action_miss_mapping_put()
while is_mdev_switchdev_mode(priv->mdev) is already true.  Because the NIC
flow was offloaded in legacy mode, attr->act_id_restore_rule is NULL, so
mlx5_del_flow_rules(attr->act_id_restore_rule) dereferences NULL.

mlx5e_get_priv_obj_mapping() also checks is_mdev_switchdev_mode() and
returns esw->offloads.reg_c0_obj_pool instead of tc->mapping, leaking the
mapping entry in tc->mapping.  Should mlx5e_tc_action_miss_mapping_put()
dispatch on ct_priv->ns_type rather than the live eswitch mode?

[Severity: High]
Can mlx5_tc_rule_delete() also cause a slab out-of-bounds read when
__mlx5_tc_ct_delete_flow() flushes offloaded NIC CT entries?

When the last NIC flow in a CT zone is removed during the mode switch,
mlx5_tc_ct_del_ft_cb() flushes entries through mlx5_ct_fs_dmfs_ct_rule_del()
and mlx5_tc_rule_delete().  Because is_mdev_switchdev_mode(priv->mdev) is
true, mlx5_tc_rule_delete() calls mlx5_eswitch_del_offloaded_rule().

__mlx5_eswitch_del_rule() then reads attr->esw_attr as the much larger
struct mlx5_esw_flow_attr past the end of the struct mlx5_nic_flow_attr
allocation, which can dereference out-of-bounds pointers in
mlx5_eswitch_termtbl_put() and underflow esw->offloads.num_flows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217105932.3833=
168-1-fuwh1120@163.com?part=3D2
