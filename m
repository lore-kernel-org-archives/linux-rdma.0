Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728017;
	b=jbsidV9XZQdG4yJxN8cUOCau1cWD/MIzyo/vfUDss2MA4cUCrji4JxxTAJ2DO5+tWZUi
	 6mM6OtRchWl3viIw/6ZCxMfpqfOGxzKZBwHh1i4PJ2RMRhImCJ/U21rWixdu4v7XywPuH
	 hwYFx95IC239vXO5rI8/iQ63LNbt/Pen2AzosBvtBCqCgV8iecdHStx6ZLb8m4sPMvLFE
	 OEuZ90RB4XxAEYfhKJJ5MKfPww1DbGqbKpdcIL/AkvLv9vqGA7NU+AmwHs5l8V+4rijDN
	 Xb66EZVPZPl5LjcPCvPYW5EVUQTiDaxpb3nTqW4bT6IwKuUkSsaDhvjtmA+fNTO43MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728017;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9MF6B/WaYTywpI5U0a3odGyVtdJblhvzbDHmiNORxSo=;
	b=pUBGnU7iwe7Rng6M6v36JB/6aJ9FErcUyzkNWpcB2CjYXY4qQm7JuZscUuOy6dUj/5ZF
	 3ntoXgEq1bEYDyvbkBtrNjq4jhtWw2q5qQytoEkMExB0laRBogsBg2svF/29kaGTaFQKA
	 ZyZ6b0w2QM4eLzXtUTBq4oKafNet0GvlAwoF5MEvqSQkAf0bWGLTjUhVPZLJncneBosEN
	 0dA/olX2lpfRTJRxUjupTe+clbAn/hHajkpCUD5Ir1LZwACwVp+YPCATX3JUtl5GQoYw5
	 2hsNFvK2Ajy0Leb/2wrRwiZlcW7XRMpRTl7Tv9M3Ps4LrT5Z7T8DCoAQEKGDZbAUJmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHqVodAG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA25606A332;
	Sun, 20 Dec 2026 00:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHqVodAG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90BF31F000DA;
	Sun, 20 Dec 2026 00:53:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728017;
	bh=9MF6B/WaYTywpI5U0a3odGyVtdJblhvzbDHmiNORxSo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SHqVodAGYK7wSjOdnaPzt2qd8AwCgzTikKMdQP78ao01L6bije3h/GtW25jVRAIaa
	 Zn/A50Jrq4cnAR+mcHdmJ9lQVonvjrvZlgNyf6NitmOd0q3KZlEI+Iab9Fm9uFLSvg
	 xAk2l+fVVhI92cswiU2Ly8jrH0W03B4p86YAxmF2Pgt+atkUyyC4GZgN/E+sthTESU
	 1vuRyWVWm6cyEMYS1p5QL1lJj8RvOyqc2SIhq4R3NZ67UukgXpgYF0qQSE+DTQ1pr3
	 3LQd1jk3VFX/3qEH84Csl65D9yXicop5V2laP9dzZ4ExO2dFxCQE5nxoEXRMF4/jxk
	 jV8d3/dy7/LHw==
Subject: Re: [PATCH net-next v2] net/mlx5e: Hash aRFS-steered packets like RSS
From: netdev-bot+sashiko@kernel.org
To: mkhalfella@purestorage.com
Cc: saeedm@nvidia.com, tariqt@nvidia.com, leon@kernel.org, mbloch@nvidia.com,
 ychemla@nvidia.com, netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com
Date: Sun, 20 Dec 2026 00:53:36 +0000
Message-ID: <179772801613.3147.8369413498959001775@kernel.org>
In-Reply-To: <20261218220314.1472481-1-mkhalfella@purestorage.com>
References: <20261218220314.1472481-1-mkhalfella@purestorage.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] When rss[0]'s hash settings change, the RSS indirect TIRs and
  the new aRFS TIRs are reprogrammed in separate steps.

--

net/mlx5e: Hash aRFS-steered packets like RSS

This patch adds aRFS TIRs per channel and per traffic type. Each one points
at the channel's direct RQT but hashes with the default RSS context's
parameters, so aRFS-steered packets get the same skb->hash as on the RSS
path. aRFS rules now use these TIRs, which are updated whenever the RSS
key, hash function, symmetric setting, hash fields or LRO change.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c b/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c
> index 8520394705448..9c9c53f05ffa3 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c

[ ... ]

> +/* Re-apply rss[0]'s hash function, key and fields for traffic type @tt to
> + * that type's aRFS TIR on all channels. No-op if @tt has no aRFS TIRs.
> + */
> +static int mlx5e_rx_res_arfs_tirs_update_hash(struct mlx5e_rx_res *res,
> +					      enum mlx5_traffic_types tt)
> +{

[ ... ]

> +	mlx5e_rx_res_arfs_build_rss(res, builder, tt);
> +
> +	for (ix = 0; ix < res->max_nch; ix++) {
> +		struct mlx5e_tir *tir = &res->channels[ix].arfs_tir[tt];
> +
> +		err = mlx5e_tir_modify(tir, builder);
> +		if (err) {
> +			mlx5_core_warn(res->mdev,
> +				       "Failed to update hash of aRFS TIR %#x for channel %u, tt %d: err = %d\n",
> +				       mlx5e_tir_get_tirn(tir), ix, tt, err);
> +			final_err = final_err ? : err;
> +		}
> +	}
> +
> +	mlx5e_tir_builder_free(builder);
> +	return final_err;
> +}

[ ... ]

> @@ -261,8 +332,17 @@ int mlx5e_rx_res_rss_set_rxfh(struct mlx5e_rx_res *res, u32 rss_idx,
>  	if (!rss)
>  		return -ENOENT;
>  
> -	return mlx5e_rss_set_rxfh(rss, indir, key, hfunc, symmetric,
> -				  res->rss_rqns, vhca_ids, res->rss_nch);
> +	err = mlx5e_rss_set_rxfh(rss, indir, key, hfunc, symmetric,
> +				 res->rss_rqns, vhca_ids, res->rss_nch);
> +	if (err || rss_idx != 0 || !(key || hfunc || symmetric))
> +		return err;
> +
> +	/* aRFS TIRs hash like rss[0]; keep them in sync. */
> +	for (tt = 0; tt < MLX5E_RX_RES_NUM_ARFS_TT; tt++) {
> +		err = mlx5e_rx_res_arfs_tirs_update_hash(res, tt);
> +		final_err = final_err ? : err;
> +	}
> +	return final_err;
>  }

[Severity: Medium]
If one of the two update steps fails, can the RSS TIRs and the aRFS TIRs
end up hashing differently? Neither step is rolled back when the other one
fails.

First case: mlx5e_rss_set_rxfh() in en/rss.c changes rss->hash and then
ignores the return value of the RSS TIR update:

drivers/net/ethernet/mellanox/mlx5/core/en/rss.c:mlx5e_rss_set_rxfh() {
    ...
	if (changed_hash)
		mlx5e_rss_update_tirs(rss);
    ...
}

mlx5e_rx_res_arfs_tirs_update_hash() then builds the hash from the software
copy, mlx5e_rss_get_hash(res->rss[0]). Suppose MODIFY_TIR failed for one of
the RSS TIRs. The aRFS TIRs for that traffic type get the new
key/hfunc/symmetric setting, but the RSS TIR keeps the old one. A warning is
printed and ethtool sees success.

Wouldn't that bring back the skb->hash mismatch this patch is trying to
remove?

Second case: mlx5e_rx_res_arfs_tirs_update_hash() fails, either in the
builder allocation or in MODIFY_TIR on some channel. The error goes back to
ethtool, but rss->hash, the RSS TIRs and the indirection table (if indir
was passed too) all keep the new values.

The per-channel loop also continues after a failure. Some channels' aRFS
TIRs can end up with the new hash while others keep the old one.

mlx5e_rx_res_rss_set_hash_fields() has the same problem:

	err = mlx5e_rss_set_hash_fields(rss, tt, rx_hash_fields);
	if (err || rss_idx != 0)
		return err;

	/* aRFS TIRs hash like rss[0]; keep them in sync. */
	return mlx5e_rx_res_arfs_tirs_update_hash(res, tt);

mlx5e_rss_set_hash_fields() reverts rss->rx_hash_fields[tt] when its own
TIR update fails. Here, an aRFS failure returns an error and leaves the new
fields in place.

When set_rxfh returns an error, the ethtool core does not update
dev->ethtool->rss_indir_user_size. A user indirection table may still have
been applied. Could mlx5e_rx_res_rss_update_num_channels() then reset it to
uniform on a later channel count change?

Would it make sense to roll back rss[0] and the aRFS TIRs that were already
modified when the aRFS update fails? Another option is to use the
warn-and-continue policy that mlx5e_rss_set_rxfh() already applies to the
hash TIR updates, and document that choice.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218220314.1472481-1-mkhalfella%40purestorage.com
