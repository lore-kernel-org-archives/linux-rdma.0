Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447472;
	b=twnn0x/LOxdObS629epgtzuduQrTv0je4TgIr8ZeGgIlgP3ZoCBTab0cUVPH86HZLUBj
	 9yiejGwbQMcDGllfK9/Hcwo6DobxI52nTmsYfjp8HdkEXDLZEHAK5BRwYq6VR+Q7DztEm
	 wc/lszsvPHl40x50bXgGKjP3ccwOEoLw1f6fiLvB0R1af0IsDmUS1QkeIKB+QHRwLxAaa
	 9Tlil4sezRwk3u045g0qRHKJ/HKsZ35KGz+LoEp1McPppH42BcbNmo4GhKfIzorGifmac
	 vzXMy3kNb2P7FW/bW/GcsQLeu0IR8R4I9bFaqbTCoh8v3+UtT0aau7wRzHdQq5GWGxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447472;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rNhy5iMdneivwv0yQ5e24HqASl8z3UPyYsyGIWnExkU=;
	b=kl6vw8El3KxQPAVmiYJ3KIh3IHa8cyjR+cPb+NMfVbeWiUrquAJ+PvLyu0GF6il2Mamy
	 bv30Y9yn+qS0wAsFwWVz+1iAKct0VDQxNY7Cw3qkg2s4Q0zVEFRDmwfMzCv0PrFiZvV3t
	 b2j1TYzRCesMKEk1rcuNd6FF+0QCFMk3JPHTcKIMUWGP9b874MN9rJ766zklp2YraD9O4
	 uT0+zvhhFXi3VuTme9ZZmpzgiPBAOGC7+q36pak4nFrQWYUD/7tNli/LWVownN41+oBJx
	 u1vu8MfwrR1uu06W1Wk7rmpkEpx4Yl1G5fCdtshvhciwl0Xia8+4x8PXo3oawkKxh5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eID/uJeo";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8DDF606A324;
	Wed, 16 Dec 2026 18:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eID/uJeo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3C311F01565;
	Wed, 16 Dec 2026 18:57:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447471;
	bh=rNhy5iMdneivwv0yQ5e24HqASl8z3UPyYsyGIWnExkU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eID/uJeoDlyFu3UNAVPQuHshyDMDeR9ZivN1swFqXfmL70+2/ELr1KpiHuFMQkMs6
	 EyKsNGIUU39J5b48353CEVyRczZP+dnuyeAbf1DyPv6RKpCncBg+f2KUq6wzkJAhgR
	 heg2bU3kB1tcfFHpFUuAWeLWm6KgTwdR+i8xJOx5qxdAz0yPEhwEvEt0y+iCj2Q9N9
	 TbnPEVDCJeL7OVHxAlGaTORyjUb3uHdyZOqVZMHkxXKQ4kGyaEZncceWYaNozFdV63
	 TRJqm+CjUABDuW95q/moOGm4WQTlIurOWLfvO1suMb5v2Mh4Vwejlz45Np0AEk8+lE
	 VoSMvQw09zr2w==
Subject:
 Re: [PATCH net-next 3/4] net/mlx5: SD, derive pf_num from the SD devcom index
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, agoldberger@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, saeedm@nvidia.com,
 shayd@nvidia.com
Date: Wed, 16 Dec 2026 18:57:50 +0000
Message-ID: <179744747043.3136.17636752443841345696@kernel.org>
In-Reply-To: <20261214185738.523873-4-tariqt@nvidia.com>
References: <20261214185738.523873-4-tariqt@nvidia.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Strides are still mixed after the patch.
- [Low] The commit fixes a real bug, but it has no Fixes: tag.

--

net/mlx5: SD, derive pf_num from the SD devcom index

With this commit, devcom gives each component member the lowest free IDA
index when it registers. mlx5_sd_pf_num_get() uses that index as the SD
group position, so it no longer needs the SD devcom lock or a ready group.
SD members also move to a fixed MLX5_SD_MAX_GROUP_SZ stride, and PFs that
firmware reports as an SD group of size 1 (sd_single) get the same stride.

> The strides also mix. Non-SD devices use dev_index as is. On BlueField-4
> Socket-Direct with HIDE_SECOND_PORT, port 1 has a two-PF SD group and
> port 2 a single PF. The SD secondary gets pf_num 0 * 2 + 1 = 1, and so
> does the single PF. Once MPESW shares one FDB, vports of both devices
> get identical metadata.

[Severity: Low]

This fixes duplicate vport metadata in a shared FDB, but the patch has no
Fixes: tag. Should it have one?

The mixed stride in mlx5_sd_pf_num_get() came from:

a1bfe9f1da83 ("net/mlx5: SD, expend vport metadata for SD secondary devices")

The colliding PFs first shared one MPESW FDB after:

de464720489c ("net/mlx5: LAG, add MPESW over SD LAG support")

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c b/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
> index 37e2a05fac23c..76424cb767d1c 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
> @@ -95,21 +95,16 @@ int mlx5_sd_pf_num_get(struct mlx5_core_dev *dev)
>  {
>  	struct mlx5_sd *sd = mlx5_get_sd(dev);
>  	int pf_num = mlx5_get_dev_index(dev);
> -	struct mlx5_core_dev *pos;
> -	int i;
> +	int idx;
>  
>  	if (!sd)
> -		return pf_num;
> +		return dev->sd_single ? pf_num * MLX5_SD_MAX_GROUP_SZ : pf_num;
>  
> -	mlx5_devcom_comp_assert_locked(sd->devcom);
> -	if (!mlx5_devcom_comp_is_ready(sd->devcom))
> -		return -ENODEV;
> -
> -	mlx5_sd_for_each_dev(i, mlx5_sd_get_primary(dev), pos)
> -		if (pos == dev)
> -			break;
> +	idx = mlx5_devcom_comp_get_index(sd->devcom);
> +	if (idx < 0 || idx >= sd->group_size)
> +		return -EINVAL;
>  
> -	return pf_num * sd->group_size + i;
> +	return pf_num * MLX5_SD_MAX_GROUP_SZ + idx;

[Severity: Medium]

Are the strides still mixed after this change? The MLX5_SD_MAX_GROUP_SZ
stride is used only for SD members and for PFs with dev->sd_single set.
Every other PF still gets plain mlx5_get_dev_index().

sd_init() sets sd_single only after the PF and eth checks, and only when
group_size is explicitly 1:

    dev->sd_single = sd_group && group_size == 1;

So sd_single stays false in several cases:

  - sd_init() returns early because eth is disabled
  - sd_group == 0
  - group_size == U8_MAX and the mpir cap is missing
  - mlx5_query_sd() returns !sdm
  - mlx5_sd_caps_supported() fails

mlx5_load() calls mlx5_lag_add_mdev() whether or not mlx5_sd_init() set
up SD. Such a PF can therefore still be in the same ldev as SD-strided PFs
and share an MPESW FDB with them.

Can two collisions still happen in that setup?

The first one is the case from the commit message. A plain PF with
dev_index 1 gets pf_num 1, the same as the SD secondary on dev_index 0
(0 * 2 + 1).

The second one is new with this patch. An sd_single PF with dev_index k
now gets 2k. A plain PF with dev_index 2k also gets 2k, for example with
native_port_num 3 or through the PCI_FUNC() fallback in
mlx5_get_dev_index(). These two did not collide before.

mlx5_esw_match_metadata_alloc() puts pf_num in the upper bits of the vport
metadata:

    id = (pf_num << ESW_VPORT_BITS) | id;

Once mlx5_lag_enable_mpesw()->mlx5_mpesw_metadata_set() shares one FDB,
the vports of both PFs would get identical source metadata.

The code doesn't show whether firmware ever reports such a mixed setup
within one ASIC. Could one stride be used for every PF that can share an
FDB with an SD-strided PF, instead of special-casing sd_single?

>  }
>  
>  struct mlx5_core_dev *

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214185738.523873-1-tariqt%40nvidia.com
