Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745345;
	b=beZoUHEQvtQdOtuH9dNmXTnP8oVMovUsczFWSamw6W/f88aLf9sNnRBNmrDE7DAkFCj0
	 oCvcghXFS516Z3698rDvgMtAGz+lo3dm/4WTnsV6pibkn39yZHuZf7sK2w6aOxeKqTcow
	 4L5ve2aA4fL1bs64aHRySHi2uEz6m1AhqTxEonhJxhAK/FRbbrxv4r/EOJtNyB4CKzlr+
	 xmoAeCOw/OyUHVvHhyG34uPOSrYZa3sfyeYq4+CvgBS8wJTk949he3UxrC3XT/VgBzVqc
	 Y4wUN7foO+FFP4XWdodMbKq4A+acodIXLBU+Dj2BLZWYXOt8vuf8yjn+Wx4/+NZwzpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745345;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=AKXJJfFfevqKnypsET4l+lNSYfV3Z0Mo1ZuLWTo2Y9Q=;
	b=L5h5h3TCM+uVivOHkra1ec2KGOZ6+g793XfH2cqel4xQ9PeWGqZbr+pViQLT8DYWgl5M
	 CMFhuxcQe8VCEAFpxRlTkvl1rdTGi6Kf21/o5DHT+zc2o/rm+DyR6YXMLKRq9QiSpmAEg
	 vdK450PEi0XYdb6ntbe+R5JOyocT/QSkoMOb48B0+alXvWL4ZjVKdt6lFuylKb3koJs6x
	 wrrALfgJZG/vhv12E0Fg7jnPeeWdEUxjMwWz2mRuaYOoSSPaAK7c2JeNdCV34F98G61Cz
	 KhEshejblU0FEeJVSWoTwOmCNjUB0jY01jiGZpW5HS4KDJF0AAdxFCafbkPWD2dNGLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnWeEAQ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC9FA606A692;
	Thu, 31 Dec 2026 19:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnWeEAQ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E44D1F000C4;
	Thu, 31 Dec 2026 19:29:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798745344;
	bh=AKXJJfFfevqKnypsET4l+lNSYfV3Z0Mo1ZuLWTo2Y9Q=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GnWeEAQ5EGO85ObbGohrvFvHKzhVgOcHWLLmMqQRTMsXSm7RGGxC4N2EyA9hyfc0w
	 JM3wZriE3pbyb5djX8ldGI81cRHo1WDNqhnz6tyW6z3kfVSREHxNspfCJIkTTUfa0H
	 /+61Z23Bg5lL70KD35MGzin4eI8VpGrBne7NXqeHNp8AOLUYvCOakazWt68/cLyhxV
	 wXl1LvDR65Qw3j4Nf5mLdGCFREWDOESXLWipQw6CJTTHhauIA2vMJ2RQUMPV6SihE8
	 8vdN9YeaotX4qH2kBLYWqLgThqf6ij5SwXrb/YDX8V/Ec2ygAMQOwp60TbA3w31Z/h
	 UJGnw5IIuJzUA==
Subject: Re: [PATCH net V3 2/2] net/mlx5e: kTLS, Resync TX fully after its
 WQEs were lost
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, borisp@nvidia.com, cratiu@nvidia.com, dtatulea@nvidia.com,
 eranbe@mellanox.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, rjethwani@everpuredata.com,
 saeedm@mellanox.com, saeedm@nvidia.com, shshitrit@nvidia.com,
 tariqt@mellanox.com, witu@nvidia.com
Date: Thu, 31 Dec 2026 19:29:03 +0000
Message-ID: <179874534311.2435140.8007213850315368144@kernel.org>
In-Reply-To: <20261230190246.2054998-3-tariqt@nvidia.com>
References: <20261230190246.2054998-3-tariqt@nvidia.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 2 · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] The atomic MLX5E_KTLS_TX_RESYNC bit does not order a resync
  against another skb of the same connection being sent on a different…

Unanswered issues:
- [High] Lost kTLS parameter WQEs are not recorded when the skb that
  triggered them was sent through an MPWQE.
- [High] The loss mark can be set too late when a kTLS connection moves
  to another SQ before its old SQ is freed.
- [Medium] Drops inside mlx5e_accel_tx_begin() that happen after the kTLS
  handler succeeded are not recorded as losses.
- [Low] The patch makes the documented meaning of
  tx_tls_drop_no_sync_data inaccurate for in-order packets.

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but the mlx5
  counter documentation advertises tx[i]_tls_resync_bytes ('Number of…

--

net/mlx5e: kTLS, Resync TX fully after its WQEs were lost

This commit marks a kTLS TX connection when an skb is dropped after it was
handled, when its WQEs complete with an error CQE, or when its SQ is freed
with them pending. The next skb of a marked connection then does a full
resync, posting the static params even if rec_seq matches.

Closes: https://lore.kernel.org/netdev/CAKaoeS1hj9XuM7ojLBCjGA=EXc2M-b+eRjC2Sk=8L_8XYeJ18w@mail.gmail.com/

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c
> index 9b97b06ebe37a..cdeaea8003b30 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c

[ ... ]

> @@ -786,7 +794,7 @@ mlx5e_ktls_tx_handle_ooo(struct mlx5e_ktls_offload_context_tx *priv_tx,
>  		 */
>  		return ret;
>  
> -	tx_post_resync_params(sq, priv_tx, info.rcd_sn);
> +	tx_post_resync_params(sq, priv_tx, info.rcd_sn, force_static);

[Severity: Low]
This is a pre-existing issue, but should mlx5e_ktls_tx_resync() in ktls_tx.c
account the resynchronized bytes in tls_resync_bytes here?

The mlx5 counters.rst documents tx[i]_tls_resync_bytes as "Number of TLS
bytes requested to be resynchronized in order to be decrypted". The field is
declared in struct mlx5e_sq_stats, and en_stats.c aggregates and exports it,
but nothing in the mlx5 driver increments it.

tx_sync_info_get() already computes the value:

	info->sync_len = tcp_seq - tls_record_start_seq(record);

Both out-of-order resyncs and the new loss-triggered resyncs of a mid-record
skb leave the counter at zero.

>  
>  	for (i = 0; i < info.nr_frags; i++) {
>  		unsigned int orig_fsz, frag_offset = 0, n = 0;

[ ... ]

> @@ -872,11 +899,20 @@ bool mlx5e_ktls_handle_tx_skb(struct net_device *netdev, struct mlx5e_txqsq *sq,
>  		mlx5e_ktls_tx_post_param_wqes(sq, priv_tx, false, false);
>  
>  	seq = ntohl(tcp_hdr(skb)->seq);
> -	if (unlikely(priv_tx->expected_seq != seq)) {
> +	ooo = priv_tx->expected_seq != seq;
> +	/* A loss reported during the resync marks it again. */
> +	resync = test_bit(MLX5E_KTLS_TX_RESYNC, &priv_tx->flags) &&
> +		 test_and_clear_bit(MLX5E_KTLS_TX_RESYNC, &priv_tx->flags);

[Severity: Medium]
Can another skb of the same connection, sent on a different TX queue, miss
the resync once mlx5e_ktls_handle_tx_skb() in ktls_tx.c clears the bit here?

The bit is cleared before mlx5e_ktls_tx_resync() posts the recovery params,
and expected_seq is only updated at the end of the function.
ndo_start_xmit is serialized per TX queue, not per connection.

mlx5e_select_queue() can pick different queues for one connection, based on
the DSCP or VLAN priority of the packet, or on skb->priority with HTB
offload. If that happens after a reported loss:

CPU0, retransmission on SQ A
  test_and_clear_bit(MLX5E_KTLS_TX_RESYNC)
  expected_seq still holds its old value

CPU1, next in-order skb on SQ B
  expected_seq == seq, bit is clear
  no resync, SEND is posted

CPU0
  mlx5e_ktls_tx_resync() posts the params and DUMP WQEs on SQ A

The SEND from SQ B could then reach the device before the recovery WQEs of
SQ A, or after they moved the TIS to the retransmitted record. In both cases
it would be encrypted with the wrong TIS state.

expected_seq was already unsynchronized across SQs before this patch, so a
similar window existed for ordinary out-of-order resyncs. The commit message
does say that "The next skb resyncs it fully", though.

Is there a guarantee that a connection never uses two SQs at once, or does
this need synchronization covering the queue change and the resync?

> +	if (unlikely(ooo || resync)) {
>  		enum mlx5e_ktls_sync_retval ret =
> -			mlx5e_ktls_tx_handle_ooo(priv_tx, sq, datalen, seq);
> -
> -		stats->tls_ooo++;
> +			mlx5e_ktls_tx_resync(priv_tx, sq, datalen, seq,
> +					     resync);
> +
> +		if (ooo)
> +			stats->tls_ooo++;

[Severity: Low]
Does the documentation of tx_tls_drop_no_sync_data still match
mlx5e_ktls_handle_tx_skb() in ktls_tx.c after this change?

Documentation/networking/tls-offload.rst describes the counter as packets
dropped "because they arrived out of order and associated record could not
be found".

If an in-order skb on a marked connection starts mid-record and
tx_post_resync_dump() fails its DMA mapping, mlx5e_ktls_tx_resync() returns
MLX5E_KTLS_SYNC_FAIL. tls_ooo is then skipped, but tls_drop_no_sync_data is
still incremented, although the skb was in order and its record was found.

Successful loss-triggered resyncs also raise tls_dump_packets and
tls_dump_bytes with no matching tls_ooo, and have no counter of their own.

Could the documentation be updated, or loss-triggered resyncs be counted
separately?

> +		/* Not resynced, keep the mark. */
> +		if (unlikely(resync && ret != MLX5E_KTLS_SYNC_DONE))
> +			set_bit(MLX5E_KTLS_TX_RESYNC, &priv_tx->flags);
>  
>  		switch (ret) {
>  		case MLX5E_KTLS_SYNC_DONE:

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c
> index 502fde064dbc9..f9ed253183f46 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c
> @@ -376,6 +376,7 @@ static void mlx5e_tx_drop(struct mlx5e_txqsq *sq, struct sk_buff *skb)
>  	if (IS_ENABLED(CONFIG_MLX5_EN_TLS) &&
>  	    tls_is_skb_tx_device_offloaded(skb)) {
>  		/* kTLS WQEs may have been posted for the skb. */
> +		mlx5e_ktls_tx_handle_lost(sq, skb);

[Severity: Medium]
What marks the connection when the skb is dropped inside
mlx5e_accel_tx_begin() in en_accel.h, after the kTLS handler succeeded?

mlx5e_accel_tx_begin() calls mlx5e_ktls_handle_tx_skb() first. On success it
has advanced expected_seq, and it may have posted params and DUMP WQEs and
cleared ctx_post_pending or MLX5E_KTLS_TX_RESYNC.

The later IPsec and MACsec handlers can still free the skb and return false:

mlx5e_ipsec_handle_tx_skb() {
    ...
drop:
	kfree_skb(skb);
	return false;
}

mlx5e_macsec_handle_tx_skb() {
    ...
err_out:
	dev_kfree_skb_any(skb);
	return false;
}

mlx5e_xmit() then only flushes, so mlx5e_tx_drop() and this new call are not
reached:

	if (unlikely(!mlx5e_accel_tx_begin(dev, sq, skb, &accel))) {
		...
		mlx5e_tx_flush(sq);
		return NETDEV_TX_OK;
	}

If the next in-order skb reaches the TIS, it would match expected_seq, skip
the resync and be encrypted with a stale record state. mlx5e_ktls_tx_hold_skb()
is skipped too, so the socket reference of the skb can go away while kTLS
WQEs posted for it are outstanding.

This needs an skb that is both kTLS offloaded and subject to IPsec or MACsec
offload. No working configuration was demonstrated, but nothing in
mlx5e_accel_tx_begin() excludes the combination.

Can it be ruled out? If not, could the connection be marked and the skb held
when a later handler fails, or could those handlers run before kTLS commits
its state?

>  		mlx5e_ktls_tx_hold_skb(sq, skb);
>  	} else {
>  		dev_kfree_skb_any(skb);

[ ... ]

> @@ -826,6 +828,10 @@ static int mlx5e_poll_tx_cqes(struct mlx5e_txqsq *sq, int napi_budget)
>  			sqcc += wi->num_wqebbs;
>  
>  			if (likely(wi->skb)) {
> +				if (unlikely(err_cqe))
> +					mlx5e_ktls_tx_try_handle_lost(sq,
> +								      wi->skb);
> +

[Severity: High]
Can the first params of a pooled TIS be lost without setting
MLX5E_KTLS_TX_RESYNC, if the skb that triggered them was sent through an
MPWQE?

In en_tx.c, mlx5e_poll_tx_cqes() and mlx5e_free_txqsq_descs() report the loss
only in their wi->skb branches. mlx5e_tx_mpwqe_session_complete() records the
descriptor with a NULL skb:

	*wi = (struct mlx5e_tx_wqe_info) {
		.skb = NULL,
		...
		.num_fifo_pkts = session->pkt_count,
	};

so those skbs take the wi->num_fifo_pkts branches, which do not mark
anything.

A kTLS skb looks able to get there when the first payload skb after
mlx5e_ktls_add_tx() is a retransmission of pre-offload data:

mlx5e_ktls_handle_tx_skb()
  clears ctx_post_pending, posts the static and progress params
  mlx5e_ktls_tx_resync()
    tx_sync_info_get() returns MLX5E_KTLS_SYNC_SKIP_NO_DATA
  returns true, tls_tisn is 0 and expected_seq is unchanged

With tls_tisn 0 and min inline mode none, attr.ihs is 0. If the skb is
linear, for example with SG disabled, and xmit_more is set,
mlx5e_tx_skb_supports_mpwqe() accepts it.

If an SQ error or close then discards these WQEs, and no other kTLS skb of
the connection is lost with them, the first real TLS record would see:

  seq == expected_seq
  MLX5E_KTLS_TX_RESYNC clear
  ctx_post_pending == false

No params would be posted, and the record would be encrypted with whatever
the recycled TIS holds, including the DEK of the previous user.

Could both loops also mark the connection for FIFO skbs, or could the mark be
set when params are posted for an skb that is then bypassed?

>  				if (unlikely(!wi->num_bytes)) {
>  					/* Held by mlx5e_ktls_tx_hold_skb() */
>  					dev_kfree_skb_any(wi->skb);

[ ... ]

> @@ -935,6 +941,8 @@ void mlx5e_free_txqsq_descs(struct mlx5e_txqsq *sq)
>  		sqcc += wi->num_wqebbs;
>  
>  		if (likely(wi->skb)) {
> +			/* Destroyed with the SQ, not executed. */
> +			mlx5e_ktls_tx_try_handle_lost(sq, wi->skb);

[Severity: High]
Is this mark set too late if the connection has already moved to another SQ
by the time mlx5e_free_txqsq_descs() in en_tx.c runs?

On HTB offload changes, traffic is redirected to regular TXQs first, and the
old QoS SQ is closed afterwards without being drained. For example:

drivers/net/ethernet/mellanox/mlx5/core/en/htb.c:mlx5e_htb_leaf_to_inner() {
    ...
	WRITE_ONCE(node->qid, MLX5E_QOS_QID_INNER);

	if (test_bit(MLX5E_STATE_OPENED, &priv->state)) {
		mlx5e_deactivate_qos_sq(priv, qid);
		mlx5e_close_qos_sq(priv, qid);
	}
    ...
}

mlx5e_htb_leaf_del_last() and the moved-node part of mlx5e_htb_leaf_del()
use the same order.

If a class is changed while a kTLS skb is pending on the QoS SQ, can this
happen?

1. skb A (seq S, length L), possibly with the first static params, is
   pending on the QoS SQ. expected_seq is already S+L.

2. mlx5e_close_txqsq() calls mlx5e_destroy_sq(), so the WQEs of A never
   execute.

3. skb B of the same socket, seq S+L, is sent on a regular TXQ. It matches
   expected_seq and sees MLX5E_KTLS_TX_RESYNC clear, so it is not resynced.

4. mlx5e_close_txqsq() calls mlx5e_free_txqsq_descs(), which sets the bit
   after B was already posted.

B would then be encrypted with a stale record state, or with the DEK of the
previous user if the first static params were lost. The window spans
synchronize_net(), synchronize_rcu() and a firmware command.

An error CQE has the same shape if the socket switches SQs before NAPI
processes the CQE.

Could the pending skbs of the old SQ be marked or drained before traffic is
redirected, or could a full resync be forced when a connection changes SQ?

>  			mlx5e_tx_wi_dma_unmap(sq, wi, &dma_fifo_cc);
>  			dev_kfree_skb_any(wi->skb);
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230190246.2054998-1-tariqt%40nvidia.com
