Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891562;
	b=OiYl2Rjb/xaTEfySxkS/6nMz8EPwpwHbHNXGlbVdXaTSx+gx9k0Q0V/8c1qjzpNBv4ja
	 lbs6wLBb4sWZ+b7sHNkW7U0WXCBdWH9Ys0bYd79fBvrhCh2W08/VM503LEkxb265encJf
	 5dfhm7vIY+PDLFBG1D8FpuiOKEN5/aEXsIsvwL/jlEvO3rdlTI87x/2+pNZUwibNC6hLl
	 z/s05agZbknoqJjv0TfJowq3b3oH0haOA2dx1L+4ppdslryNaew9UiEx2+patsAvxc+5c
	 n6gH8qYF6YEwkouYyTYEEEegblsbuUiEg463+I1Waoa70DXOC0DT4JLpXbyvRGV2x6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891562;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rHge4kzu8BibY9gssBhtgDNbmrInraDndCdPs//wDHA=;
	b=ga8fKe6Zh12VamKNLqYxCn78Rylo2v0n8tfjddetd5jn+goazJ0mYcVAbb+S7rz0h/eu
	 Bd4tE7wfSslnDGs35TQ+24Vl4s7sT7WwORxzltx7ohigRNwe0GIfMNp+6TnkRMOdNgnNo
	 gAjMhMIM6AtOWPHrTJ/fKS2IMjE1JcLw9JaMkfXGriFuK8bFWC24PBQ31MCA8S8w5CNlS
	 +oUZ+dTj+ajRWTB0SktaC0hoKagF+yXIvzPLvphGqIHnFHgTX5u8jCFGgKwtpmdZ/UBft
	 l8Hvt+wyJAL1qOBTt2uGtUjKt1fwdJ2ybRWqQdBIBi/a7Mha0n1IJDsJGzFrNr9Qb5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EYmhezLj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D049606A330;
	Mon, 21 Dec 2026 22:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EYmhezLj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB1DE1F000D9;
	Mon, 21 Dec 2026 22:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797891561;
	bh=rHge4kzu8BibY9gssBhtgDNbmrInraDndCdPs//wDHA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EYmhezLjV8b4B+TdT1cWkzlnybPQboN3X3G0A53QGoTZFuCNEubvuWUT3yR0uXO5I
	 v5CUH4yTfBmgJE9dHJG7vhZYeJM1xAHxSVnAuYPzGOxd4fUIejTGD+QPtdbNQ9PQUg
	 9+29REXzXqY+7EHw29Y+6rlU6ixWC/TBka9DhRzRniufB2QId+3qdYmsPClGeHBOD7
	 y6QACXLFxkH2014h+0LcB5Dr2Y0kFWAJxutrPNVcmIyaYrnz4O0bKqkG7AxskC4jda
	 5eEbeMNx4PDtHdVpvuEw7K7eWAq11DVTRSmfACcrdiQVwiEpNqJ5EamwWL/DBB3utd
	 SIjB0pQ1KO9MA==
Subject: Re: [PATCH net-next v2 3/4] net/mlx5e: IPsec, check the eswitch users
 only in switchdev mode
From: netdev-bot+sashiko@kernel.org
To: acassen@corp.free.fr
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 jhs@mojatatu.com, jiri@resnulli.us, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, willemb@google.com, cratiu@nvidia.com, jianbol@nvidia.com,
 borisp@nvidia.com, sd@queasysnail.net, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org
Date: Mon, 21 Dec 2026 22:19:20 +0000
Message-ID: <179789156037.3133.9057078884575210600@kernel.org>
In-Reply-To: <20261217214412.1857499-4-acassen@corp.free.fr>
References: <20261217214412.1857499-4-acassen@corp.free.fr>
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

- [Low] The comment in mlx5_eswitch_block_mode()
  (drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c:4494) says…

--

net/mlx5e: IPsec, check the eswitch users only in switchdev mode

This patch changes rx_get() and tx_get() to pass ipsec->is_uplink_rep as
the check_users argument to mlx5_eswitch_block_mode(). With this change
the eswitch user count is checked only in switchdev mode. In NIC mode
the offload_block counters keep TC and IPsec offload mutually exclusive.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
> index 9fdaece133d9f..7e26758c128b3 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
> @@ -1138,7 +1138,7 @@ static int rx_get(struct mlx5_core_dev *mdev, struct mlx5e_ipsec *ipsec,
>  	if (rx->ft.refcnt)
>  		goto skip;
>  
> -	err = mlx5_eswitch_block_mode(mdev, true);
> +	err = mlx5_eswitch_block_mode(mdev, ipsec->is_uplink_rep);

[Severity: Low]
This isn't a bug, but does the comment in mlx5_eswitch_block_mode() still
match its callers after this change?

drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c:mlx5_eswitch_block_mode() {
    ...
	/* Temporary reservations may reuse tables while TC users exist. */
	if (check_users)
		err = mlx5_esw_try_lock(esw);
	else
		err = mlx5_esw_lock(esw);
    ...
}

Before this patch, the only callers passing false were
mlx5e_xfrm_add_state() and mlx5e_xfrm_add_policy(). Both are short
reservations that call mlx5_eswitch_unblock_mode() before they return,
which fits the comment.

In NIC mode, rx_get() and the same change in tx_get() now also pass
false. These are not temporary reservations that reuse existing tables.
Each is the long-lived num_block_mode reference taken just before
rx_create()/tx_create() builds new flow tables. The last rx_put() or
tx_put() releases it after rx_destroy()/tx_destroy().

In NIC mode this also replaces the non-blocking mlx5_esw_try_lock() with
the blocking mlx5_esw_lock(). The comment does not mention that either.

The reason for skipping the check in NIC mode is that the offload_block
counters already handle TC/IPsec exclusion. That is only in the commit
message, not in the tree.

Could the comment in mlx5_eswitch_block_mode() be updated to cover this
case? Without that, a later reader could switch rx_get()/tx_get() back
to true, or add new check_users=false callers on the same assumption.

The later patches in this series do not appear to touch the comment or
these callers.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217214412.1857499-1-acassen%40corp.free.fr
