Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447468;
	b=nZ94lb7yxxDH88L+nvtJFFb5sAQ2neeKb2Zq3kqtyNMvaj7neesxbszu35DNc7eYCnRe
	 NZ9nBxxUEs7cepa7MWt6WSOSCLv4AqWS/LFEe9g2F2gavi/OzSMVWvbs5s2nNARJXsRUL
	 9OfknLTP4Q8PZ2vap4jILA+Wr7Gi4BNs5HaOjRMfeA6McV/TWqZmAjIzwHXRr810ojT09
	 0j2hBXKLiqtPlX0jGK6AoqohqkYbSTFWai4YpppuprJCJ8iQvCN3Rh2ZAhWUSj+0W/p6a
	 uYMaNZ1hhzinaa1p55p0mKJfJfjacL2lbN8e+VCdY7zmLRqslui39nUF9FNcJWWQTCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447468;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Y5fhrhSe7WP2jlz+j/xZct0ZX2LIHarnH44l/7JBUPk=;
	b=UcA2nII8H9VMdX21+xEdqHTrGMnsj5D5BEj87mwzRSgXE5GhGwKOADIymnxpcPrdBzch
	 FGdIHLmdvvOsWIoKl4dq/YAKwPj6EGf9p3RbnXN5pFpnK+1QSyfA56KnwP2Kp7K1bg2Wx
	 Y7ksgm6eqmZO51CKKdi2efxwSVhIP0NF15dDYGeRjKPSSYC8/pvBGqdkHJq4pYhk3LZw1
	 9TW4QzVugtydWdFTRZdhO87uTw5u1vOwO8w5YvAdRcL8t8pLUU45yypefUPADbplqEslF
	 g0KodFNX7qGd+738MW8egL3OVWkd0yzPpop3sf1wXt4dct8SaSYKHNmoRSLyp7NiBDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLk4LhZJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD2D3606A321;
	Wed, 16 Dec 2026 18:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLk4LhZJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6B8C1F00936;
	Wed, 16 Dec 2026 18:57:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447468;
	bh=Y5fhrhSe7WP2jlz+j/xZct0ZX2LIHarnH44l/7JBUPk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=KLk4LhZJkQthPb3mcCSGnA0ooxSSFWqtGIcfft5yn+7vsnw6Xt9+GNxgOaX9pRbLI
	 QtwuSRwAq+LjsVwmbBadNCyO26Gl/a62BEcDQMC1ISy2yBfRo+Vcm7KcOWbx2pon/w
	 gk2O5r4r9hKRV2iuG4jJraeBeTa2CBFFD9QJwPeIWjWOSQp0Qa5Mq6KhOxIU5d348H
	 WaJgCxIsI+aiqPoZnzzB/jW0tXLIm1i8NdFz6r4X8VVJUfWoM/YlA3yT5dtwaiPKYo
	 OGMJN3rUMGNQFvhCZpPxYQ2ECIFxQ0/5tHO769i1QHMPlUuvxMkDkKvg8JhSSZ5nQq
	 RK9gYOW8ra4hQ==
Subject: Re: [PATCH net-next 1/4] net/mlx5: SD, track the eth binding and adev
 per device
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, agoldberger@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, saeedm@nvidia.com,
 shayd@nvidia.com
Date: Wed, 16 Dec 2026 18:57:47 +0000
Message-ID: <179744746747.3136.465865396988092727@kernel.org>
In-Reply-To: <20261214185738.523873-2-tariqt@nvidia.com>
References: <20261214185738.523873-2-tariqt@nvidia.com>
X-sashiko-severity: High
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

Critical: 0 · High: 1 (2) · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Concurrent eth probes of the SD primary P and secondary S can
  both run _mlx5e_probe() on P's eth adev.
- [Low] This patch fixes a real NULL pointer dereference but has no
  Fixes: tag and never says the old code oopses.

Pre-existing issues:
- [High] Readiness means only 'every member eth_bound', not 'the combined
  netdev exists'.
- [High] mlx5_sd_get_adev() reads `primary_adev =
  mlx5_get_sd(primary)->eth_adev` under the SD devcom, takes a…

--

net/mlx5: SD, track the eth binding and adev per device

This patch adds per-device eth_bound and eth_adev tracking to the SD
state. The mlx5e probe/remove/suspend/resume paths set it through
mlx5_sd_eth_bind() and mlx5_sd_eth_unbind(). mlx5_sd_get_adev() now
requires every group member to be bound, and takes the primary's eth adev
from the SD state instead of from primary->priv.adev[idx].

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> index 8be8810659596..213f15d285327 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c

[ ... ]

> @@ -7081,8 +7083,9 @@ static int mlx5e_probe(struct auxiliary_device *adev,
>  	err = mlx5_sd_init(mdev);
>  	if (err)
>  		return err;
> +	mlx5_sd_eth_bind(mdev, adev);
>  
> -	actual_adev = mlx5_sd_get_adev(mdev, adev, edev->idx);
> +	actual_adev = mlx5_sd_get_adev(mdev, adev);
>  	if (actual_adev) {
>  		err = _mlx5e_probe(actual_adev);
>  		if (err)

[Severity: High]
Can concurrent eth probes of the primary P and the secondary S both run
_mlx5e_probe() on P's eth adev?

mlx5_sd_eth_bind() and mlx5_sd_get_adev() run in separate SD devcom
critical sections. The only thing serialising each member's probe is its
own device_lock. If both members are bound before P calls
mlx5_sd_get_adev():

P: mlx5e_probe()  [driver core holds device_lock(P adev)]
   mlx5_sd_eth_bind(P)
   mlx5_sd_get_adev(P) -> all bound, dev == primary, returns P adev
   _mlx5e_probe(P adev)

S: mlx5e_probe()
   mlx5_sd_eth_bind(S)
   mlx5_sd_get_adev(S)
     primary_adev = mlx5_get_sd(primary)->eth_adev;
     device_lock(&primary_adev->dev);   <- waits for P's probe

When P's probe finishes, eth_bound is still true for both members. The
re-check in mlx5_sd_get_adev(S) therefore passes:

	ready = mlx5_sd_eth_ready(dev);

and mlx5e_probe(S) calls _mlx5e_probe(P adev) a second time.

_mlx5e_resume() checks netif_device_present(), but _mlx5e_probe() has no
equivalent guard. The second call:

- creates a new devlink/mlx5e_dev and overwrites drvdata through
  auxiliary_set_drvdata()
- re-runs mlx5e_create_mdev_resources() for every SD member, on top of the
  mdev->mlx5e_res state the first netdev is still using
- registers a second netdev and overwrites the uplink netdev

A later _mlx5e_remove() tears down only the instance that drvdata points
to. The first netdev then stays registered over destroyed mdev resources.
If the second probe fails partway, its error path frees the new mlx5e_dev
while drvdata still points to it.

The commit message describes this exact scenario ("A secondary probing at
the same time, e.g. with async probe, can find the group ready ..."). The
NULL dereference is gone, but S now waits on P's device lock and then
repeats the combined probe. The re-check comment covers only the case where
the primary has completed remove.

This can happen with async probe, with concurrent sysfs bind of the two
eth adevs, or with concurrent devlink reload/rescan of both PFs. The
follow-up "net/mlx5: SD, set up the group from mlx5_load()/mlx5_unload()"
keeps the same bind/get_adev structure.

Could the choice of which member creates the combined netdev be made
atomically, for example by having the bind report that it completed the
group? Alternatively, could the re-check detect that the combined netdev
already exists?

[ ... ]

> @@ -7142,10 +7146,11 @@ static void mlx5e_remove(struct auxiliary_device *adev)
>  	struct mlx5_core_dev *mdev = edev->mdev;
>  	struct auxiliary_device *actual_adev;
>  
> -	actual_adev = mlx5_sd_get_adev(mdev, adev, edev->idx);
> +	actual_adev = mlx5_sd_get_adev(mdev, adev);
>  	if (actual_adev)
>  		_mlx5e_remove(actual_adev);

[Severity: High]
This isn't a bug introduced by this patch, but can mlx5e_remove() call
_mlx5e_remove() on a primary adev that was never combined-probed?

mlx5_sd_eth_ready() checks only that every member is eth_bound. It does
not check that the combined netdev exists. Consider:

P: mlx5e_probe() while S is unbound
   mlx5_sd_get_adev(P) returns NULL, _mlx5e_probe() never runs,
   drvdata(P adev) stays NULL

S: mlx5e_probe()
   mlx5_sd_eth_bind(S)                  <- group is now ready
   mlx5_sd_get_adev(S)
     device_lock(&primary_adev->dev)    <- blocks

P: unbind  [driver core holds device_lock(P adev)]
   mlx5e_remove(P)
     mlx5_sd_get_adev(P) -> all bound, dev == primary, returns P adev
     _mlx5e_remove(P adev)
       mlx5e_dev = auxiliary_get_drvdata(adev);   <- NULL
       netdev = mlx5e_dev->netdev;

mlx5e_suspend() has the same problem through
_mlx5e_suspend(actual_adev, false), which also dereferences drvdata
without a check. mlx5_detach_device() does not take P's device_lock, so
the suspend path does not serialise against S's probe at all.

The baseline devcom readiness check had the same window, and the code is
unchanged at the end of the series.

>  
> +	mlx5_sd_eth_unbind(mdev);
>  	mlx5_sd_cleanup(mdev);
>  	if (actual_adev)
>  		mlx5_sd_put_adev(actual_adev, adev);
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c b/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
> index f843efbca660c..39cd0777adb1c 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c

[ ... ]

> @@ -919,48 +921,96 @@ void mlx5_sd_cleanup(struct mlx5_core_dev *dev)

[ ... ]

>  	primary = mlx5_sd_get_primary(dev);
> -	if (!primary || dev == primary) {
> +	if (dev == primary) {
>  		mlx5_devcom_comp_unlock(sd->devcom);
>  		return adev;
>  	}
>  
> -	primary_adev = primary->priv.adev[idx];
> -	get_device(&primary_adev->adev.dev);
> +	primary_adev = mlx5_get_sd(primary)->eth_adev;
> +	get_device(&primary_adev->dev);

[Severity: Low]
This change appears to fix a real NULL pointer dereference. The removed
code did:

	primary_adev = primary->priv.adev[idx];
	get_device(&primary_adev->adev.dev);
	...
	device_lock(&primary_adev->adev.dev);

priv->adev[i] is assigned only after add_adev() returns in
mlx5_rescan_drivers_locked()/mlx5_attach_device():

	priv->adev[i] = add_adev(dev, i);

add_adev() runs the primary's synchronous eth probe inside
auxiliary_device_add(). A secondary probing concurrently, for example
during devlink reloads of both PFs, can therefore see a NULL slot. Since
adev and dev are both at offset 0, device_lock() dereferences NULL->mutex.

The code came from d466ddda5500 ("net/mlx5e: SD, Fix race condition in
secondary device probe/remove"), which carries Fixes: 381978d28317.

Should this have a Fixes tag, such as:

  Fixes: d466ddda5500 ("net/mlx5e: SD, Fix race condition in secondary device probe/remove")

Could the fix also be split from the eth_bound readiness change? That
change exists only to support the follow-up "net/mlx5: SD, set up the
group from mlx5_load()/mlx5_unload()". The subject reads as preparation
and does not mention the oops, so stable backporters may not pick it up.

>  	mlx5_devcom_comp_unlock(sd->devcom);
>  
> -	device_lock(&primary_adev->adev.dev);
> +	device_lock(&primary_adev->dev);
>  	/* Primary may have completed remove between dropping devcom and
>  	 * acquiring device_lock; recheck.
>  	 */
> -	if (!mlx5_devcom_comp_is_ready(sd->devcom)) {
> -		device_unlock(&primary_adev->adev.dev);
> -		put_device(&primary_adev->adev.dev);
> +	mlx5_devcom_comp_lock(sd->devcom);
> +	ready = mlx5_sd_eth_ready(dev);
> +	mlx5_devcom_comp_unlock(sd->devcom);
> +	if (!ready) {
> +		device_unlock(&primary_adev->dev);
> +		put_device(&primary_adev->dev);
>  		return NULL;
>  	}
> -	return &primary_adev->adev;
> +	return primary_adev;

[Severity: High]
This is a pre-existing issue, but can primary_adev be stale by the time
the re-check passes?

primary_adev is read under the SD devcom, and the lock is then dropped
across the sleeping device_lock(). The re-check asks only whether every
member is still bound. It does not check that
mlx5_get_sd(primary)->eth_adev is still primary_adev:

S: mlx5e_remove(S)
   mlx5_sd_get_adev(S)
     primary_adev = A (P's eth adev), get_device(A)
     device_lock(&A->dev)                 <- blocks

P: devlink reload_down
   mlx5_detach_device(suspend=false) -> del_adev(A)
     mlx5e_remove(P) destroys the combined netdev,
     mlx5_sd_eth_unbind(P)
     A is deleted, only S's reference keeps it in memory
   reload_up -> add_adev() -> new adev B
     mlx5e_probe(B): mlx5_sd_eth_bind(P, B), combined netdev on B

S: acquires device_lock(&A->dev)
   mlx5_sd_eth_ready(S) -> true (P and S are both bound)
   returns A
   _mlx5e_remove(A) -> NULL drvdata dereference

If S was probing or resuming instead, it would build a second combined
netdev on the deleted A, over B's mdevs.

The re-check already re-takes the devcom. Would comparing
mlx5_get_sd(mlx5_sd_get_primary(dev))->eth_adev with primary_adev there
close this window?

The baseline priv.adev[idx] lookup had the same readiness-only re-check,
and the code is unchanged at the end of the series.

>  }
>  
>  #ifdef CONFIG_MLX5_ESWITCH

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214185738.523873-1-tariqt%40nvidia.com
