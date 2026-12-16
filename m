Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447473;
	b=oUXlFX2CK8gKlLwB71HIn6ZwtP8z1P46F/VCJkbYnZdeXi9K2yjbkH9fw4liVFjRwjOz
	 7vDWRM46tv3dbNWBtovxHmeBKrZFBKjk4R5yzIG/5IH8nKXfCOK2+lnFKuiOz3/1yynLY
	 WM8q7prqV3yltbsnAArCIammPWEGy5vLjW/3F7i2dXvBB2Ok/m54LtL84kDcFY41dN9Es
	 WTzrpE80DrHK8+tiuZWlwh3qL4z1J2U8CV5f/UJxFP17unRm5z9K63hV+UygjKc+OM4pJ
	 HV3MC0I2rLOIcIPSyHxpt9mjEubQviXFEDCoHvWupe5EeYc26VALtrELi/SRDKr1fPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447473;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vih+m2cjjCh1dBOYZU4SHL6qJGudBi0Lrj5Ht/1MqYg=;
	b=HMZPbi0cYDzWUZcxfbpC/ldH6K3+h3IMqexX6kjL2C5ZtyfMM10ETyWzVvFt6HYLalMq
	 LJ8aVDpG2Coql0QnwbaRIKDa2BDf79suTs1US7QR0UjanrDg6ukkFbIWWXCIf49KExKBm
	 NnIODwTOVPk4cVzpXRg2JwPw2KpEYNne/fhXEsJTeJ+WVSMxpz7za0RhVpRgQsUWogZA2
	 aEew1GoK/RY2Yc9SK+cNtDhnZ0G4IzLXkU6oLxc8YuA0Trzi1BPSE3VT7b7IX7dLXQr0Q
	 e/blncmB05QM6QT+1MBfEVtCwctueHoUcRIUFtQOU7uSV3zvJ1ZvVMJwTdU3B4xL+9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTvOpreL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 574CE606A327;
	Wed, 16 Dec 2026 18:57:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTvOpreL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32D7B1F00936;
	Wed, 16 Dec 2026 18:57:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447472;
	bh=vih+m2cjjCh1dBOYZU4SHL6qJGudBi0Lrj5Ht/1MqYg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GTvOpreLjl/7qPJj5yoogXE87lYb/C1wFpwN13JmCWUk43r2kCgBAeQb1zpm13iYb
	 UXO1I7xal24Sa4dYncPpEy+9IOSQThftcuaCKpXNIA1JxfQPI+0uccSW1DOIBtAxef
	 cKVpWvSB704PKzOABuHyvbfBJzazFvExDbSTSgDytdtO98ZN+kyGPTlmJ3wHLy0VnG
	 j8jolUqAi7UuoPC6Hr4BfVW12nOjj/AfvvatUX/0D7FHDKxNFQqHXBLjl7hvwXxG2u
	 AHUAKK4sctYwBbJdzR/V7NNowADlvENcu0wADrRao4Xkgn/RqfiWRDh+Yyzbf1S55C
	 lvsS2QI7OUwWw==
Subject: Re: [PATCH net-next 4/4] net/mlx5: SD, allocate vport metadata on
 E-switch enable
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, agoldberger@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, saeedm@nvidia.com,
 shayd@nvidia.com
Date: Wed, 16 Dec 2026 18:57:51 +0000
Message-ID: <179744747178.3136.4315804722635297978@kernel.org>
In-Reply-To: <20261214185738.523873-5-tariqt@nvidia.com>
References: <20261214185738.523873-5-tariqt@nvidia.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message describes a bug that users can hit: if the SD
  primary moves to switchdev while the secondary is still in legacy, the…

--

net/mlx5: SD, allocate vport metadata on E-switch enable

This patch removes the deferral of SD vport metadata init to SD shared
FDB activation. SD devices now allocate their metadata in
esw_offloads_enable() like any other device. This fixes dropped traffic
when the SD primary moves to switchdev while the secondary is still in
legacy mode.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c b/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
> index 22a8ddb644265..fc9b03a08ee01 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c

[ ... ]

> @@ -4288,14 +4221,9 @@ int esw_offloads_enable(struct mlx5_eswitch *esw)
>  	if (err)
>  		goto err_roce;
>  
> -	/* SD devices defer metadata init until SD is ready and
> -	 * mlx5_sd_pf_num_get() can return the correct pf_num.
> -	 */
> -	if (!mlx5_get_sd(esw->dev)) {
> -		err = esw_offloads_metadata_init(esw);
> -		if (err)
> -			goto err_metadata;
> -	}
> +	err = esw_offloads_metadata_init(esw);
> +	if (err)
> +		goto err_metadata;

[Severity: Low]
The commit message describes a bug that users can hit: the send-to-vport
rule is programmed with metadata 0 and traffic is dropped. There is no
Fixes: tag, though.

This patch removes three things that came from the same earlier commit:

- the mlx5_get_sd() guard in esw_offloads_enable()
- mlx5_esw_offloads_init_deferred_metadata()
- the deferred call in mlx5_sd_activate_shared_fdb()

They were all added by:

e3a02f3ecb13 ("net/mlx5: SD, defer vport metadata init until SD is ready")

So this patch effectively reverts that commit. Should it carry:

Fixes: e3a02f3ecb13 ("net/mlx5: SD, defer vport metadata init until SD is ready")

The commit message also says:

    pf_num is now valid from SD registration, which mlx5_load() does
    before the E-switch can move to switchdev.

That relies on two earlier patches in this series, which the commit
message does not name:

- "net/mlx5: SD, set up the group from mlx5_load()/mlx5_unload()"
- "net/mlx5: SD, derive pf_num from the SD devcom index"

Without those patches, mlx5_sd_pf_num_get() asserts the devcom lock and
returns -ENODEV while the SD devcom is not ready:

	mlx5_devcom_comp_assert_locked(sd->devcom);
	if (!mlx5_devcom_comp_is_ready(sd->devcom))
		return -ENODEV;

mlx5_esw_match_metadata_alloc() then returns 0:

	pf_num = mlx5_sd_pf_num_get(esw->dev);
	if (pf_num < 0 || pf_num > max_pf_num)
		return 0;

Suppose a stable tree that has e3a02f3ecb13 picks up only this patch. Would
SD devices then get metadata 0 from esw_offloads_enable()? Could the
commit message note the dependency, or could the prerequisite patches be
tagged for stable too?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214185738.523873-1-tariqt%40nvidia.com
