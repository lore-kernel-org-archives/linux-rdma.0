Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545177;
	b=q+QceH0rHUVu8ROiSoxridX3nIzD39fIKks9/dUnLFxzLVQa3MPLE2HfK4kAcHcOYGEC
	 UBmQk7uzN0Qu5mDphYMqGn5YwPu5VZ3YzAeDBcggC49V8nKBAtWyd7vS61/eugY1BDeMC
	 h6uwL+cOKkUu6FIuqxlULOm1B9T95LG8fqhSxgrWnmO80yUgV+vyXXcUUMMxQZzhr2TJM
	 L0OVslytjHmN6wzNDH0rMEprgRZdt6v+eKVsexrSduV8oZMSNOdG8t99kXGrIRi+Pa3xs
	 2OisLgkqdnYQwhKsNNCQMBFCmMUL5oBnvdR66TzJr5fbaMXyMGB7c5x+Cp+YdjFziYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545177;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ffW/bi4QvO1CWdUEurcufcZq+GdKS7F0lEjh+KEh2fQ=;
	b=1BR7m9Ru0cg4l5kmx7Qwk64ynNKRUdGoP2oYTTL95OMx636EourRHL5IN4dDDFUez/9F
	 5lBYgJktNh2DxGBbXE8rgYK3ul2NehBaAC2OeHF/98BcsK2puIXqTX3NIvj8ulrEMje/s
	 wl0ohYdplJWFmZKmfFVy8rDKWs4xIAR11IgYp5vUYnSKuobnaY5ftKhEUsyowO5t7AsPe
	 F+Ih7rMHl4AE94/pcebjWG/w5HFqcabfsYwb+NEDJRaI4e+rliIiRzll8jbwKjUB+0q4w
	 lv2b0Wx1oXShgedaVVmcekXNJ0SO1AhnCy/a/IkOKkeMQqkEd2Brutk2R53/mcrQ2EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpoHtESr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BEAF606A31F;
	Tue, 29 Dec 2026 11:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpoHtESr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C7611F000DC;
	Tue, 29 Dec 2026 11:52:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798545177;
	bh=ffW/bi4QvO1CWdUEurcufcZq+GdKS7F0lEjh+KEh2fQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bpoHtESrQxG6Jcq4F/RkYkjXCjrG+bQe6sL2UUY6K5dTZ+MT3+M8LK4O2CBu/FVln
	 wGK6JpZ94GlA36LxAu9/Y9mnC3I57aW5stE0MAbSxC8wW9gNzVp/9MWRqDXDSg1DBn
	 BD3LDVQhH7ttpn6Y7Efw9esuze9HDzuULP4wZyJoFvh6Xx5n2WUJP6JUK6TmOjC5ho
	 dKkISOk0GBkju64guRECGflVE8gToHaz6Q0nwW7WawH6cjSU5QD3j+MoUhiVVjMor3
	 J7Hag+3+Nl994TYkcm+ITprdQlJfGLJiodKTBu5NMaCi+AcO4OM5uh2StdOuNsCpbN
	 Rqh3IVDhAfkfA==
Subject: Re: [PATCH net V2 1/2] net/mlx5e: kTLS, Hold a dropped skb until its
 posted WQEs complete
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, borisp@nvidia.com, dtatulea@nvidia.com,
 eranbe@mellanox.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, rjethwani@everpuredata.com,
 saeedm@mellanox.com, saeedm@nvidia.com, shshitrit@nvidia.com,
 tariqt@mellanox.com, witu@nvidia.com
Date: Tue, 29 Dec 2026 11:52:55 +0000
Message-ID: <179854517582.2435140.7349771853284495121@kernel.org>
In-Reply-To: <20261228113918.1124862-2-tariqt@nvidia.com>
References: <20261228113918.1124862-2-tariqt@nvidia.com>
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

Critical: 0 · High: 1 (2) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete: a kTLS skb dropped by the MACsec or IPsec
  TX handler is still freed while its kTLS WQEs are pending.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the drop paths
  it modifies leave the kTLS sequence tracking out of step with the…
- [High] This problem wasn't introduced by this patch, but kTLS parameter
  WQEs flushed by an SQ error are treated as if they had executed.

--

net/mlx5e: kTLS, Hold a dropped skb until its posted WQEs complete

This commit keeps a dropped kTLS skb attached to a NOP posted after its
parameter and DUMP WQEs, and frees it when the NOP completes. This is meant
to keep the socket, and with it the TIS and DEK, alive until those WQEs have
executed.

Link: https://lore.kernel.org/netdev/20261022181751.1349984-1-rjethwani@purestorage.com/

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
Do the MACsec and IPsec TX drops need the same hold?

mlx5e_accel_tx_begin() in en_accel/en_accel.h runs the kTLS handler first.
That handler can post SET_STATIC_PARAMS, SET_PROGRESS_PARAMS and DUMP WQEs
and return true. The same skb then goes to the other handlers, which free it
directly on failure:

en_accel/macsec.c:mlx5e_macsec_handle_tx_skb() {
	...
	if (!fs_id)
		goto err_out;
	...
err_out:
	dev_kfree_skb_any(skb);
	return false;
}

en_accel/ipsec_rxtx.c:mlx5e_ipsec_handle_tx_skb() {
	...
drop:
	kfree_skb(skb);
	return false;
}

mlx5e_xmit() then only calls mlx5e_tx_flush(), which posts a NOP with no skb
attached.

One way to get there seems to be a kTLS socket offloaded on the mlx5 netdev
whose route later moves to an offloaded MACsec device on top of it. If the
SCI has no fs_id, for example because the TX SA is missing or inactive, the
skb is freed right after its kTLS WQEs were posted.

If that skb held the last reference to the socket, can mlx5e_ktls_del_tx()
then destroy the DEK and push the TIS back to the pool while those WQEs are
still pending? That looks like the case the commit message describes:

    freeing it can let the socket go while those WQEs are pending, so the
    TIS can be reused, or the DEK destroyed, before they execute.

The later commit in this series, "net/mlx5e: kTLS, Resync TX fully after its
WQEs were lost", doesn't change these handlers or mlx5e_accel_tx_begin().
These drops would therefore also miss the new resync mark, although
expected_seq was already advanced past the dropped skb.

Could the later handlers report failure without freeing the skb, and have the
caller drop it through mlx5e_tx_drop()?

> +	} else {
> +		dev_kfree_skb_any(skb);
> +	}
> +
> +	mlx5e_tx_flush(sq);
> +}
> +

[ ... ]

> @@ -471,9 +486,7 @@ mlx5e_sq_xmit_wqe(struct mlx5e_txqsq *sq, struct sk_buff *skb,
>  	return;
>  
>  err_drop:
> -	stats->dropped++;
> -	dev_kfree_skb_any(skb);
> -	mlx5e_tx_flush(sq);
> +	mlx5e_tx_drop(sq, skb);

[Severity: High]
This isn't a bug introduced by this patch, but can this drop leave the kTLS
sequence tracking out of step with the TIS state in the device?

mlx5e_ktls_handle_tx_skb() in en_accel/ktls_tx.c advances the expected
sequence before the SEND is known to be posted:

	priv_tx->expected_seq = seq + datalen;

If the SEND DMA mapping then fails in mlx5e_sq_xmit_wqe() or
mlx5e_sq_xmit_mpwqe(), only NOPs are posted and the TIS never consumes those
bytes. The next skb matches expected_seq and is sent without a resync.

A similar case exists in mlx5e_ktls_tx_handle_ooo():

	tx_post_resync_params(sq, priv_tx, info.rcd_sn);
	...
			if (tx_post_resync_dump(sq, f, priv_tx->tisn)) {
				page_ref_add(skb_frag_page(f), n - 1);
				goto err_out;
			}

If the DUMP mapping fails here, the posted params have already moved the TIS
to an earlier record, while expected_seq keeps its old value. The next
in-order skb is then not resynced either.

In both cases, would the NIC encrypt from a stale record state and send TLS
records that the peer cannot decrypt?

These paths are fixed later in this series by "net/mlx5e: kTLS, Resync TX
fully after its WQEs were lost".

>  }

[ ... ]

> @@ -815,6 +826,12 @@ static int mlx5e_poll_tx_cqes(struct mlx5e_txqsq *sq, int napi_budget)
>  			sqcc += wi->num_wqebbs;
>  
>  			if (likely(wi->skb)) {
> +				if (unlikely(!wi->num_bytes)) {
> +					/* Held by mlx5e_ktls_tx_hold_skb() */
> +					dev_kfree_skb_any(wi->skb);
> +					continue;
> +				}
> +

[Severity: High]
This is a pre-existing issue, but are kTLS parameter WQEs flushed by an SQ
error treated here as if they had executed?

mlx5e_poll_tx_cqes() retires the WQEs covered by an error CQE in the same way
as successful ones, and only schedules SQ recovery afterwards.
mlx5e_tx_reporter_err_cqe_recover() in en/reporter_tx.c then returns the SQ
to ready without reprogramming or invalidating any kTLS context.

By then mlx5e_ktls_tx_offload_test_and_clear_pending() has already cleared
the pending flag at post time:

	priv_tx->ctx_post_pending = false;

So after recovery an in-order skb gets no params at all.

A retransmission of the first record can also hit this check in
tx_post_resync_params(), because the cached rec_seq still matches:

	skip_static_post = !memcmp(rec_seq, &rn_be, rec_seq_sz);

In that case only the progress params are posted.

Can the TIS then be used without ever receiving the static params of this
connection (DEK index, salt, initial record number)? Since TIS objects are
recycled through the pool, it may still hold those of a previous connection.

This is fixed later in this series by "net/mlx5e: kTLS, Resync TX fully after
its WQEs were lost".

>  				mlx5e_tx_wi_dma_unmap(sq, wi, &dma_fifo_cc);
>  				mlx5e_consume_skb(sq, wi->skb, cqe, napi_budget);
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228113918.1124862-1-tariqt%40nvidia.com
