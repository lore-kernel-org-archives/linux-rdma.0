Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743832;
	b=FI/L8vwkY2SViRGDxhiMrRx4S8bXyEU+tF9zLpyJRSTmfsLt5wHqt2+MlCyPOfVn4I7t
	 z8/6wRmFFsKis+u938rs4HU7RrDo9ozidpCMs8BBqup8JSDM/XwFfzWa3pLePIqgIBILl
	 F6FJrCFC3P5E3VtstpwLWkDPqAhxWk9K1670xJZKCdaJLcuvq4VTZzHK/Dsuzv8tJf0sh
	 TJ/9WIY5CpgCz1KoiKOiY40D5N9og1nlLQLblSC3U7SgEdBEkClM+AZymvPCYjRw3LUCZ
	 yWhyyt5p0/pU0EQAzPLruhdsZmaOnOE5+kXkiGtlS+6V6UNDvUfP3otD89T7g8AHIaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743832;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qFQeufx7j5uhfZ4Ch18WDC9taaekwgA/XQlGJZgA+jM=;
	b=nNfUoL9dIy/j0LiBOhWp4mOj6v7jpCBVL86djmbaEjUOFahUewlkT8XiaQH6KAtqTdHu
	 /RWGOX11Wge7ZRbsQVX6EulsJB4ibALYGPV8DfwMJjskIsFdgEyukbcRdMq6x+xHxbU/o
	 0WLTFhtD25UpfVKidgPeSSLyDDVrAuqH11izjMN4OK1jYPvZ2DduvTi6g0XXEmjIZC05n
	 cZfkP+B/ovSs+WOV0g2t8dFjbulkZYnWs6IRQRqYWRaLzULPGO5lwqZjQLDge1MsvGaEW
	 56+dvcBSitaiDqBPF0NgGhPUUdXhqoVaWT2qEOF8w0FBhEe5NbQy6yMTmDbYQlQTRrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0QcK710;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F30606A31F
	for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 19:03:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0QcK710
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94BF71F000C4;
	Thu, 31 Dec 2026 19:03:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798743831;
	bh=qFQeufx7j5uhfZ4Ch18WDC9taaekwgA/XQlGJZgA+jM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n0QcK710E4R8ho6GEBc9+OKJY4/f1uL44h0b93ppwPy5xPdlZmsPZuOMsbMXJeWvx
	 qv52GrzOWeqckDWfxHKXoBip0JbNecKTtpYnACnYyQOXXYyDB2+MkmDil+x9NChtLf
	 VpqjduQyMpxWnwgsctcJ3kbgwrjvUqunVspDRvAA6NrMX49bV5WEl1i8V8giKoXSuD
	 OBA8kGd/F0k+NiwG1UmuIbyIbdkMw5B2T0avU1WsMqbL0Gjkn5w62CtnpUiE2q36Bh
	 flsMqHgy53VlZtw//u781J7eW28od+b1ym3mJ2EpY5qt5gjEp8mHuGOwBe6/+Psyjn
	 hpk4/F9aRPdbQ==
Message-ID: <sashiko-outbox-294165@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net V3 2/2] net/mlx5e: kTLS, Resync TX fully after its
 WQEs were lost
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261230190246.2054998-3-tariqt@nvidia.com>
References: <20261230190246.2054998-1-tariqt@nvidia.com>
 <20261230190246.2054998-3-tariqt@nvidia.com>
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
Date: Thu, 31 Dec 2026 19:03:51 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] net/mlx5e: SQ stop_room overrun from double kTLS param WQE
  posting
- [High] net/mlx5e: late kTLS lost marking in mlx5e_free_txqsq_descs()
  on HTB teardown
- [Medium] net/mlx5e: MPWQE skb_fifo paths miss kTLS lost-WQE marking
- [Medium] net/mlx5e: mlx5e_accel_tx_begin() drops kTLS skb without
  resync or hold
--

commit 4ff7370f3d17dc8c6ee21e8cb4442caecc5ad433
Author: Tariq Toukan <tariqt@nvidia.com>

net/mlx5e: kTLS, Resync TX fully after its WQEs were lost

This commit adds a MLX5E_KTLS_TX_RESYNC flag to force a full kTLS TX
resync, including static parameters, when a packet is dropped, fails
with an error CQE, or is discarded during SQ teardown.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c b=
/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c
> index 9b97b06ebe37a..cdeaea8003b30 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c

[ ... ]

> @@ -872,11 +899,20 @@ bool mlx5e_ktls_handle_tx_skb(struct net_device *ne=
tdev, struct mlx5e_txqsq *sq,
>  		mlx5e_ktls_tx_post_param_wqes(sq, priv_tx, false, false);
> =20
>  	seq =3D ntohl(tcp_hdr(skb)->seq);
> -	if (unlikely(priv_tx->expected_seq !=3D seq)) {
> +	ooo =3D priv_tx->expected_seq !=3D seq;
> +	/* A loss reported during the resync marks it again. */
> +	resync =3D test_bit(MLX5E_KTLS_TX_RESYNC, &priv_tx->flags) &&
> +		 test_and_clear_bit(MLX5E_KTLS_TX_RESYNC, &priv_tx->flags);
> +	if (unlikely(ooo || resync)) {
>  		enum mlx5e_ktls_sync_retval ret =3D
> -			mlx5e_ktls_tx_handle_ooo(priv_tx, sq, datalen, seq);
> -
> -		stats->tls_ooo++;
> +			mlx5e_ktls_tx_resync(priv_tx, sq, datalen, seq,
> +					     resync);
> +
> +		if (ooo)
> +			stats->tls_ooo++;
> +		/* Not resynced, keep the mark. */
> +		if (unlikely(resync && ret !=3D MLX5E_KTLS_SYNC_DONE))
> +			set_bit(MLX5E_KTLS_TX_RESYNC, &priv_tx->flags);
> =20
>  		switch (ret) {
>  		case MLX5E_KTLS_SYNC_DONE:

[Severity: High]
Can this post two full sets of kTLS parameter WQEs in one transmit and
exceed sq->stop_room?

A zero-payload TCP packet (such as a pure ACK) on a newly offloaded kTLS
socket returns early from mlx5e_ktls_handle_tx_skb() without clearing
ctx_post_pending.  If that packet is lost, mlx5e_ktls_tx_handle_lost()
sets MLX5E_KTLS_TX_RESYNC while ctx_post_pending is still true.

When the first TLS data packet arrives, ctx_post_pending posts static
params, progress params, and a fence NOP, and mlx5e_ktls_tx_resync() with
force_static =3D true immediately posts a second full set even when rec_seq
matches.  mlx5e_ktls_get_stop_room() only budgets for one set, so this
can overrun the cyclic SQ ring and overwrite live WQEs and wqe_info
entries.

Passing force_static =3D resync || pending to mlx5e_ktls_tx_resync() and
skipping the initial mlx5e_ktls_tx_post_param_wqes() call when resyncing
would keep WQE usage within sq->stop_room.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c b/drivers/ne=
t/ethernet/mellanox/mlx5/core/en_tx.c
> index 502fde064dbc9..f9ed253183f46 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c
> @@ -376,6 +376,7 @@ static void mlx5e_tx_drop(struct mlx5e_txqsq *sq, str=
uct sk_buff *skb)
>  	if (IS_ENABLED(CONFIG_MLX5_EN_TLS) &&
>  	    tls_is_skb_tx_device_offloaded(skb)) {
>  		/* kTLS WQEs may have been posted for the skb. */
> +		mlx5e_ktls_tx_handle_lost(sq, skb);
>  		mlx5e_ktls_tx_hold_skb(sq, skb);
>  	} else {
>  		dev_kfree_skb_any(skb);

[Severity: Medium]
What happens if a later offload handler in mlx5e_accel_tx_begin() drops
the skb after mlx5e_ktls_handle_tx_skb() has already run?

In mlx5e_accel_tx_begin(), mlx5e_ktls_handle_tx_skb() runs before
mlx5e_ipsec_handle_tx_skb() and mlx5e_macsec_handle_tx_skb().  If a kTLS
packet also hits MACsec offload (for example via an offloaded MACsec upper
device without an active TX SA rule) or IPsec crypto offload and that
later handler drops it, it frees the skb directly and mlx5e_xmit() only
calls mlx5e_tx_flush(sq), bypassing mlx5e_tx_drop().

Because ctx_post_pending and MLX5E_KTLS_TX_RESYNC were already cleared
and priv_tx->expected_seq was advanced, the next in-order skb skips
resync and encrypts with stale TIS state.  Freeing the skb before the
flushed kTLS WQEs complete also lets tls_device_sk_destruct() destroy the
DEK and return priv_tx to tx_pool while hardware is still executing them.

Moving the kTLS block to the end of mlx5e_accel_tx_begin() or routing
those drops through mlx5e_tx_drop() would close this gap.

[ ... ]

> @@ -826,6 +828,10 @@ static int mlx5e_poll_tx_cqes(struct mlx5e_txqsq *sq=
, int napi_budget)
>  			sqcc +=3D wi->num_wqebbs;
> =20
>  			if (likely(wi->skb)) {
> +				if (unlikely(err_cqe))
> +					mlx5e_ktls_tx_try_handle_lost(sq,
> +								      wi->skb);
> +
>  				if (unlikely(!wi->num_bytes)) {
>  					/* Held by mlx5e_ktls_tx_hold_skb() */
>  					dev_kfree_skb_any(wi->skb);

[Severity: Medium]
Do the MPWQE skb_fifo paths in mlx5e_poll_tx_cqes() and
mlx5e_free_txqsq_descs() miss calling mlx5e_ktls_tx_try_handle_lost()?

If the first payload skb after mlx5e_ktls_add_tx() is a linear, non-GSO
pre-TLS plaintext retransmission (!skb->decrypted) with xmit_more set,
mlx5e_ktls_handle_tx_skb() clears ctx_post_pending and posts the initial
parameter WQEs (recorded with wi->skb =3D=3D NULL), then returns
MLX5E_KTLS_SYNC_SKIP_NO_DATA with state->tls_tisn =3D=3D 0 so mlx5e_xmit()
queues the skb in an MPWQE on sq->db.skb_fifo.

If an error CQE or SQ teardown then discards those WQEs, neither
mlx5e_tx_wi_consume_fifo_skbs() nor mlx5e_tx_wi_kfree_fifo_skbs() marks
MLX5E_KTLS_TX_RESYNC.  The first real TLS data skb sees ctx_post_pending
and resync both false, encrypting with stale state or the previous user's
DEK left in the recycled TIS.

[ ... ]

> @@ -935,6 +941,8 @@ void mlx5e_free_txqsq_descs(struct mlx5e_txqsq *sq)
>  		sqcc +=3D wi->num_wqebbs;
> =20
>  		if (likely(wi->skb)) {
> +			/* Destroyed with the SQ, not executed. */
> +			mlx5e_ktls_tx_try_handle_lost(sq, wi->skb);
>  			mlx5e_tx_wi_dma_unmap(sq, wi, &dma_fifo_cc);
>  			dev_kfree_skb_any(wi->skb);

[Severity: High]
Can marking MLX5E_KTLS_TX_RESYNC in mlx5e_free_txqsq_descs() happen too
late during HTB QoS SQ teardown?

CPU0 (HTB teardown)               CPU1 (xmit)
mlx5e_htb_leaf_to_inner()
  WRITE_ONCE(node->qid,
             MLX5E_QOS_QID_INNER)
                                  mlx5e_select_queue()
                                    picks active regular SQ
  mlx5e_deactivate_qos_sq()
    synchronize_net()
                                  mlx5e_ktls_handle_tx_skb(skb_B)
                                    ooo =3D=3D false, resync =3D=3D false
                                    transmits on regular SQ  <-- stale TIS
  mlx5e_close_qos_sq()
    synchronize_rcu()
    mlx5e_destroy_sq()
    mlx5e_free_txqsq_descs()
      mlx5e_ktls_tx_try_handle_lost(skb_A)

mlx5e_htb_leaf_to_inner(), mlx5e_htb_leaf_del(), mlx5e_htb_leaf_del_last(),
and mlx5e_htb_root_del() redirect traffic to active regular SQs before
deactivating and closing the QoS SQ.  While skb_A is still pending on the
closing QoS SQ with priv_tx->expected_seq already past it, the next
in-order skb_B transmits on a regular SQ during the synchronize_net() and
synchronize_rcu() window without resyncing, encrypting with stale record
state or a previous user's DEK.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230190246.2054=
998-1-tariqt@nvidia.com?part=3D2
