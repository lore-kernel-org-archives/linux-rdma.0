Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745343;
	b=WmM0QY6S5mPY8G4TnGdjhBsYAAs1gxw80Sp1OUsCk3mHMi9tZ5ixPG1y+SITlEfE6xC1
	 Y330ENGS3+V3rP9K9WrAUTBkfA8C6UVTwpHiREsi8/DxDFzkloslf9QFx3rfLRdqxypnC
	 yScuQ1okK4wbflSubntUE5NUulOcMRGcn3mohS6C9y3ZdceeaIGdfuFCKLVDgSPRaffj5
	 YAjHHOPJTadRqUCLwtLP0frCEH2p0KjqgVhKF8Rr5tSFCyr7JmWkQJpnR63nx8TcXPxhq
	 qHq0vYPBZ7ZZO8x3K/QmmVe5w6R3lGNpjWoz7QEKZYxVADjbOa4OZYtxXhkeO/gugwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745343;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=eIMFL/uD+OCsvjZmxorZmlosNwtkfv59V5SXCh2sgwg=;
	b=JBr3beGOGYLiW5/vD91aPSIG/9aGSyqoCGIiseARMC6TQ/W78mWd3ZtAaRF1AgxFL7U2
	 lFhZzU4YIOmesqQVc9PYHjnrFNlylwspsiLBe9c1twg01T6dnUMSy75XXrM9s0rIpEmbP
	 dBqLNYqj3KVHvz3fWPuDaNbTQZ6TvoAZ3FIxDYaqUMhZLUlMlsUQ0h13xC49A7DNz3D/b
	 jtwLo6Y8mNUqNCnZbCm8+xDUPFr4gID+/VDCKgeJM2x7d2UtRkZribL5gHanP5+kjdkE0
	 xpsvPJByyc+LD/ktjiO7ZRM4d/ykpsVNJf8/ZZLhsFnuHGbW5IRVmqs5rsjVjEMxj8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQTxfG2k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D7DE606A31F;
	Thu, 31 Dec 2026 19:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQTxfG2k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3E221F000C4;
	Thu, 31 Dec 2026 19:29:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798745342;
	bh=eIMFL/uD+OCsvjZmxorZmlosNwtkfv59V5SXCh2sgwg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dQTxfG2kWzuyBSRRrldFzPrhPrT8Zv/VkicBA2rcWZ8On2OkCcOPIn3U7F/cpb1Rp
	 OsYUILG/wYnK/UHl/lAyZZJyayhXdlcANA30TKBYhHoAjYs5segfU1UZhYfnproR5P
	 jS3CmXx1qjQ/WWytKUEoarud+diKeeLaTnSmyYeDNxZ9W1gDnuZ7ilvHQ+BfmhBb0z
	 GhxEWb6/3+w1jn4tBJXaB/m1HMDQ6nHiYV1WnSyzisBScjvAw/VOpriuLnwv8h2hYl
	 axhbLUqRTn9kGyDMc+KLmkoyttwLoJtKE8mr7mBYuETqZ/hRWGL1tGt3P3IwGKjOIJ
	 OxSAME6Ek9ppQ==
Subject: Re: [PATCH net V3 1/2] net/mlx5e: kTLS, Hold a dropped skb until its
 posted WQEs complete
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, borisp@nvidia.com, cratiu@nvidia.com, dtatulea@nvidia.com,
 eranbe@mellanox.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, rjethwani@everpuredata.com,
 saeedm@mellanox.com, saeedm@nvidia.com, shshitrit@nvidia.com,
 tariqt@mellanox.com, witu@nvidia.com
Date: Thu, 31 Dec 2026 19:29:01 +0000
Message-ID: <179874534132.2435140.4949124018322151448@kernel.org>
In-Reply-To: <20261230190246.2054998-2-tariqt@nvidia.com>
References: <20261230190246.2054998-2-tariqt@nvidia.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

Unanswered issues:
- [High] The fix is incomplete.

Pre-existing issues:
- [High] Retained only because requires_validation is set; the baseline
  decision is false because a later patch in this series fixes the…

--

net/mlx5e: kTLS, Hold a dropped skb until its posted WQEs complete

This commit attaches a dropped kTLS skb to a NOP posted after its kTLS WQEs
and frees the skb when the NOP completes. This keeps the socket, and so the
TIS and DEK, alive until those WQEs have executed. The SEND DMA mapping error
paths are moved to a new helper, mlx5e_tx_drop().

Link: https://lore.kernel.org/netdev/20261022181751.1349984-1-rjethwani@purestorage.com/

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c
> index 29769fc99c4b3..9b97b06ebe37a 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c

[ ... ]

> @@ -890,7 +904,8 @@ bool mlx5e_ktls_handle_tx_skb(struct net_device *netdev, struct mlx5e_txqsq *sq,
>  	return true;
>  
>  err_out:
> -	dev_kfree_skb_any(skb);
> +	/* Parameter and DUMP WQEs may have been posted for the skb. */
> +	mlx5e_ktls_tx_hold_skb(sq, skb);
>  	return false;
>  }

[Severity: High]
Can an skb still be freed with its kTLS WQEs pending when the drop happens in
the IPsec or MACsec TX handler?

mlx5e_ktls_handle_tx_skb() can post parameter and DUMP WQEs and then return
true. mlx5e_accel_tx_begin() goes on to run the later handlers on the same
skb:

drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h:mlx5e_accel_tx_begin() {
    ...
		if (unlikely(!mlx5e_ipsec_handle_tx_skb(dev, skb, &state->ipsec)))
			return false;
    ...
		if (unlikely(!mlx5e_macsec_handle_tx_skb(priv->macsec, skb)))
			return false;
    ...
}

On failure, both handlers free the skb directly instead of going through
mlx5e_ktls_tx_hold_skb():

drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.c:mlx5e_ipsec_handle_tx_skb() {
    ...
drop:
	kfree_skb(skb);
	return false;
}

drivers/net/ethernet/mellanox/mlx5/core/en_accel/macsec.c:mlx5e_macsec_handle_tx_skb() {
    ...
err_out:
	dev_kfree_skb_any(skb);
	return false;
}

mlx5e_xmit() then only calls mlx5e_tx_flush(), and that NOP carries no skb.

If the skb held the last socket reference, tls_device_sk_destruct() queues
the TX context destruction, and mlx5e_ktls_del_tx() does not wait for
outstanding WQEs:

	mlx5_ktls_destroy_key(priv->tls->dek_pool, priv_tx->dek);
	pool_push(pool, priv_tx);

Isn't this the case the commit message describes, where "the TIS can be
reused, or the DEK destroyed, before they execute"?

This comes from reading the code and has not been reproduced. It needs device
kTLS combined with IPsec or MACsec offload, plus a failure in the later
handler. Two examples:

  - MACsec: an already offloaded socket is rerouted through an offloaded
    macsec device on the same port, and
    mlx5_macsec_fs_get_fs_id_from_hashtable() returns 0 for the SCI.

  - IPsec crypto offload: mlx5e_ipsec_remove_trailer() fails, for example
    when pskb_trim() cannot reallocate the head of a cloned skb.

The next patch in the series, "net/mlx5e: kTLS, Resync TX fully after its
WQEs were lost", does not touch these handlers either, so these drops also
miss its MLX5E_KTLS_TX_RESYNC marking.

Could the later handlers report failure without freeing the skb, and
mlx5e_xmit() dispose of it through mlx5e_tx_drop()? Alternatively, could
those error paths hold kTLS skbs themselves?

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c
> index bf433401ee6cb..502fde064dbc9 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c
> @@ -369,6 +369,21 @@ static void mlx5e_tx_flush(struct mlx5e_txqsq *sq)
>  	mlx5e_notify_hw(&sq->wq, sq->pc, sq->uar_map, &wqe->ctrl);
>  }
>  
> +static void mlx5e_tx_drop(struct mlx5e_txqsq *sq, struct sk_buff *skb)
> +{
> +	sq->stats->dropped++;
> +
> +	if (IS_ENABLED(CONFIG_MLX5_EN_TLS) &&
> +	    tls_is_skb_tx_device_offloaded(skb)) {
> +		/* kTLS WQEs may have been posted for the skb. */
> +		mlx5e_ktls_tx_hold_skb(sq, skb);

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but does
anything force a TLS resync after a kTLS skb is dropped here?

By the time mlx5e_sq_xmit_wqe() or mlx5e_sq_xmit_mpwqe() fails to map the
SEND, mlx5e_ktls_handle_tx_skb() in en_accel/ktls_tx.c has already advanced
the software position:

	priv_tx->expected_seq = seq + datalen;

The device never processes that payload, so expected_seq is ahead of the TIS
state in hardware.

A DUMP mapping failure in mlx5e_ktls_tx_handle_ooo() gives a similar
mismatch. The resync params have already moved the TIS:

	tx_post_resync_params(sq, priv_tx, info.rcd_sn);

The function then returns MLX5E_KTLS_SYNC_FAIL, and expected_seq keeps its
old value.

At this commit, the only resync trigger is:

	if (unlikely(priv_tx->expected_seq != seq)) {

In both cases, would the next skb that matches expected_seq be sent without a
resync and encrypted from the wrong record state, so that the peer fails to
decrypt it?

The next patch in the series, "net/mlx5e: kTLS, Resync TX fully after its
WQEs were lost", resolves both of these cases by setting
MLX5E_KTLS_TX_RESYNC.

> +	} else {
> +		dev_kfree_skb_any(skb);
> +	}
> +
> +	mlx5e_tx_flush(sq);
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230190246.2054998-1-tariqt%40nvidia.com
