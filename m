Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461752;
	b=tCBSo5aBzqBa1TCzBAWlXi1Cg/6DOR3an8myYhw8pSh624gpplUG+rNVrO6dchlhRzie
	 X3Qp2gxm+4St6aHW6o8Ul2hvqEtN3kEtBwZ0+9gVxsU4MWK0h/QlP6FBTCpb35Hkb+/1y
	 SyA8uNg78WBffXhnviK8R7gQieymw0Zd2zr2OPHEF5qo2r4O5AN2LLEhtPPWLYAlUee/b
	 tdb7ZWvxeOer9Iv0JE2BhNZfBgfA/RgnXi4+febnWn9Nh9h6TjDli+yleNtrS3XcjAd09
	 geHWsdsa87jASJl/Mq9EjCEQpyoBlvyx+SsZ16K1ZvZ4HHzUC+yl7KrOi/LYHfsZsiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461752;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pnmcdUlUCL+89Xm9oFmaZlCDV+V8ssOpOuCniU38xD8=;
	b=tzpjOsQjWdwmwUWHox4LukC6di9SQ9cYcNzVe/xLymP7Qch4mtfLpxB/JbC2R9aS7sEL
	 NeY2H3He390SRamzs+EWsA6N5UU4blZlcPl/Y9roRLy/7qo95mvMU+U1u+4X0QyQoAx/3
	 kur8+XkIYoFXju2AQB4iojTSbes5FPXiCjuDAp3Hx05xDU55+J2z9sneD5+FyIAH9DID7
	 LZZTg45ZfzsKc9Hh1FmcrF2/PJ5hOnL8R2x+wnGcCN9om3NsW4dqZdtfpkpj/etrP9MFN
	 JJRPTba7JfcgJ4UDyqdNajTLCrLIsP5GdqvBsKj3Ku3jee6weJTAyXeLr5HqyGziATQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfpZ6wjP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E25D606A31D;
	Wed, 16 Dec 2026 22:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfpZ6wjP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB05A1F00936;
	Wed, 16 Dec 2026 22:55:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797461752;
	bh=pnmcdUlUCL+89Xm9oFmaZlCDV+V8ssOpOuCniU38xD8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OfpZ6wjPtqlP4k3T0lQsApPZkW8wu14XhyQe0Af5nEoQbqQCGllaYPNtcNUP1OFax
	 ULC2PujxA9TGVitm81A/fN1csZr8e/XMGpmLwIbkHw0AYWaeZbudCbAp9PtuiVCYgp
	 JF/lcgvecx7gGeaRhUHYTT+WccI7QQgKB6z/AwXxQlCkQz0+aeJYxGR8Ba9joqb5g2
	 dt54ZH9RkSQTqgRSrpuXlGs6GmBbH8MnCPRy9lQTWpJhlipzkEy3OVmBC/elHhnTtB
	 kksDML/6Y7PiMyVuK8mw/5I+txc/W6I8d9OtTLt1gXM+sD33uXTtMpdJFer1UI3blK
	 ryk54tpsYLskg==
Subject: Re: [PATCH net-next 4/4] net/mlx5e: TC, allow postdecrypt_chain with
 IPsec packet offload
From: netdev-bot+sashiko@kernel.org
To: acassen@corp.free.fr
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 jhs@mojatatu.com, jiri@resnulli.us, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, willemb@google.com, cratiu@nvidia.com, jianbol@nvidia.com,
 borisp@nvidia.com, sd@queasysnail.net, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, linux-doc@vger.kernel.org
Date: Wed, 16 Dec 2026 22:55:50 +0000
Message-ID: <179746175025.3136.16726975774868261767@kernel.org>
In-Reply-To: <20261214195423.1399212-5-acassen@corp.free.fr>
References: <20261214195423.1399212-5-acassen@corp.free.fr>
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

- [Medium] net/mlx5e: leak of esw->mode_user_count on suspend in
  _mlx5e_tc_del_flow()

--

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> @@ -5041,7 +5056,7 @@ int mlx5e_configure_flower(struct net_device *dev, struct mlx5e_priv *priv,
>  	if (!mlx5_esw_hold(priv->mdev))
>  		return -EBUSY;
>  
> -	err = mlx5e_tc_block_accel_offload(dev, priv);
> +	err = mlx5e_tc_block_accel_offload(dev, priv, f);
>  	if (err)
>  		goto esw_release;
>  

[Severity: Medium]
A postdecrypt_chain filter takes mlx5_esw_get(priv->mdev, true) here.
That reference is only dropped on the error paths of
mlx5e_configure_flower() and in mlx5e_delete_flower(). It is never
dropped when the flow is torn down any other way.

On PCI suspend, mlx5_suspend() -> mlx5_unload_one(dev, true) reaches
mlx5e_detach_netdev() without unregistering the netdev, so cls_flower
still holds the filter. mlx5e_tc_nic_cleanup() then destroys the
remaining flows through rhashtable_free_and_destroy() with
_mlx5e_tc_del_flow(). That only calls mlx5e_tc_del_flow() and kfree();
it never calls mlx5_esw_put().

On resume the same mlx5_eswitch is reused. esw_create_legacy_table()
and esw_offloads_steering_init() reset esw->user_count, but nothing
resets esw->mode_user_count. mlx5e_tc_nic_init() also creates a new,
empty tc->ht. When the user later deletes the surviving filter,
mlx5e_delete_flower() misses the cookie and returns -EINVAL from the
errout path, so mlx5_esw_put() is skipped there too.

esw->mode_user_count then stays non-zero for good, and every
mlx5_devlink_eswitch_mode_set() fails with -EBUSY ("E-Switch is
busy") until the driver is reloaded. It needs admin privileges, but
it is deterministic: one offloaded postdecrypt_chain filter across a
suspend/resume cycle is enough.

The counter comes from an earlier patch in this series, so the
baseline is not affected. It becomes reachable once
postdecrypt_chain filters can be offloaded next to IPsec packet
offload. Which fix do you prefer: dropping the mode reference for
postdecrypt flows in the nic cleanup path, or resetting
mode_user_count together with user_count when the eswitch is
re-enabled?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214195423.1399212-1-acassen%40corp.free.fr
