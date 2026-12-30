Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798600960;
	b=zWry1wIVGOqBMp+ePEF+i01F96CoP1CJtWkJ7GY6+gjIP9WfymW+y/nc1qfOJe/Z/RFz
	 1VSBvxV7B0TCngCcqordMquk13X7hwoWLNR0VAGyo2O1lr/bVpAUF9AtLn5tSHYmmuwk4
	 ZZZi4WRFbHNjyDxe+W2PjNlIr4a2z02kfnDEl9b5DIouVZlggWvUYP2oo/mcwVD13YkNx
	 6Xtopc2qvyaW577p1TrdZI4SvU2BdWzA+KpKsWfApaRNqEAEyB8MDbFF2rlkIFlR9BalC
	 5nMuFjKR7WpAEplEU0QVvSCqZI6OHRuilRn2bMEZVkdj/qofbSP75eMYATMF2/DeSGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798600960;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uGio5Tobe2uSZgMyomgg6Q+UVqqYDPoAVTmmeMSXPw8=;
	b=FUERBaKUYl5xJt9Fd7Pwenh/8XYF66SXxAlU9KYGLAd4GWTfUBFF+23Diq9FoZYtaJL5
	 o3Q6nHlhiBmNeOb0kKkc6yzFdTmxT/SZjVNLYxHLvWGF+gLZXTVwcLM7sAvIFDSd7+VXw
	 OOaWNyV46a/R8dyZCRHJQgIGMGWsEESpNTvIBDtaiHkZQTVCy0d/NrSSVGX2YmZ5sd7AI
	 aKo0MpzJxfoXYUiUB9Ury8aaSLj0T2r2dP2vJE34QwrHKW9g1Gpg62NOFLaoujam6CXHt
	 AxnQyQ5u2dyhhR1hGoAwdYdXFgOh7yxs5hS1IeIJDr70Syiuflh43VEX8VczLMaF6Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TZkCPggl;
	arc=none smtp.remote-ip=95.215.58.195
Received: from out-195.mta1.migadu.com (out-195.mta1.migadu.com [95.215.58.195])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B2E5606A682
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 03:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B2E5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TZkCPggl
X-Envelope-To: linux-rdma@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zQZy6Sit9kX1o0/iSHXoP/XcKsPpf+2wRnBMy2CMyHI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798600957; v=1; x=1799205757;
 b=TZkCPgglX0baGk8udoT3+HXlXa7Xe8OEE5lPhlBj0op/qKVc6kfn354bIq/S9IdRaVs9+a3P
 fm0aoTL8hZmeTf0qLOfzFS5PM3o4XR7GO7iq7L5wbw4u9Wxa9ewalDFa1nVUjqHv978tnpSFGaf
 cbPPVnXES1B9FJb6xWpknoI0=
X-Envelope-To: linux-rdma@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3c356e4881ae483a;
	Wed, 30 Dec 2026 03:22:37 +0000
X-Mizu-Trace-ID: 3c356e4881ae483a
X-Migadu-Flow: FLOW_OUT
Date: Wed, 30 Dec 2026 11:24:30 +0800
From: Gang Yan <gang.yan@linux.dev>
To: Jakub Kicinski <kuba@kernel.org>, Tariq Toukan <tariqt@nvidia.com>
Cc: Tariq Toukan <tariqt@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Boris Pismenny <borisp@nvidia.com>, bpf@vger.kernel.org,
	Daniel Borkmann <daniel@iogearbox.net>,
	Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org,
	Mark Bloch <mbloch@nvidia.com>,
	Nils Juenemann <nils.juenemann@gmail.com>,
	Nimrod Oren <noren@nvidia.com>,
	Saeed Mahameed <saeedm@mellanox.com>,
	Saeed Mahameed <saeedm@nvidia.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Tariq Toukan <tariqt@mellanox.com>, William Tu <witu@nvidia.com>
Subject: Re: [PATCH net] net/mlx5e: kTLS, Prevent RX offload from using
 removed channels
Message-ID: <20261230032430.GA50203@yangang-pc>
References: <20261218060934.2262413-1-tariqt@nvidia.com>
 <20261226150808.3597bbc8@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261226150808.3597bbc8@kernel.org>

> On Sat, Dec 26, 2026 at 03:08:08PM -0800, Jakub Kicinski wrote:
> On Fri, 18 Dec 2026 08:09:34 +0200 Tariq Toukan wrote:
> > mlx5e_ktls_add_rx() takes the RX queue of the socket from
> > sk_rx_queue_get(), and uses it to index priv->channels.c[] and to set
> > up the TIR of the offload. The resync paths later index
> > priv->channels.c[] with the same stored queue. The queue is never
> > checked against the current number of channels:
> 
> This fix looks highly unusual, could you spare a paragraph and explain
> what the internal/device requirements are? I'm guessing the device
> requires us to use the channel on which the packets are flowing?
> This should be moot after a restart?
> Are you also blocking RSS indir table changes?
>
Hi, Tariq, Jakub, 

We hit the same problem on ConnectX-7 from a different angle, so let me
add a data point, answer these, and describe a fix that does not have
to refuse ethtool -L.

[1] What we see

Two ports of a ConnectX-7 looped back, 63 combined channels, kTLS RX
offload enabled, a long lived connection with TLS 1.2 / AES-GCM-128:

  # 1. the stream is offloaded and is received on rx40
  ethtool -S eth0 | grep -E 'rx[0-9]+_tls'
  # 2. take that channel away
  ethtool -L eth0 combined 16

The stream never recovers.  rx_bytes stays at zero, the sender RTO
backs off to 6.4 s with 120 unacked segments, and the only counter that
moves is rx_if_down_packets (+125).  No tls error counter is bumped, so
nothing tells the user why.  A control stream whose recorded queue is
below 16 keeps flowing through the same reduction, which is what makes
this look like a driver bug rather than a link problem.

The reason is in the RQT bookkeeping: channels_deactivate() points all
63 direct RQTs at the drop RQ, and channels_activate() only re-attaches
[0, 16).  The TIR of an offloaded socket is built on the direct RQT of
its recorded queue and outlives the channel, so its packets keep
matching the flow table rule and keep landing in the drop RQ.  Nothing
re-attaches that RQT unless the channel count grows back past it, and
since no packet reaches the stack any more, the recorded queue is never
updated either.

[2] On the device requirements

The device does not need the channel the packets happen to arrive on.
For kTLS RX, mlx5e installs one flow table rule per offloaded socket
(mlx5e_accel_fs_add_sk()) whose destination is that socket's TIR, and
the TIR is built on the direct RQT of the recorded queue.  Packets
reach their RQ through that rule and not through RSS, so the driver is
free to point the direct RQT at any live RQ.

So no, an RSS indir table change does not need to be blocked: it moves
packets between RQs that all still exist.  And yes, this is moot for a
connection established after the change.  It only affects connections
that survive the reduction, which for long lived TLS connections is the
case that matters.

[3] A fix that folds instead of refusing

Two patches, 26 insertions and 11 deletions in total.  Rather than
attach them, here they are inline.

The first keeps the recorded queue index in range in the three places
that index priv->channels.c[]:

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_rx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_rx.c
index bca45679e201..78720befc7a6 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_rx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_rx.c
@@ -323,6 +323,13 @@ resync_post_get_progress_params(struct mlx5e_icosq *sq,
 	return err;
 }
 
+static struct mlx5e_channel *
+mlx5e_ktls_rx_channel(struct mlx5e_priv *priv,
+		      struct mlx5e_ktls_offload_context_rx *priv_rx)
+{
+	return priv->channels.c[priv_rx->rxq % priv->channels.num];
+}
+
 /* Function is called with elevated refcount.
  * It decreases it only if no WQE is posted.
  */
@@ -343,7 +350,7 @@ static void resync_handle_work(struct work_struct *work)
 		return;
 	}
 
-	c = resync->priv->channels.c[priv_rx->rxq];
+	c = mlx5e_ktls_rx_channel(resync->priv, priv_rx);
 	sq = c->async_icosq;
 
 	if (resync_post_get_progress_params(sq, priv_rx)) {
@@ -568,7 +575,7 @@ void mlx5e_ktls_rx_resync(struct net_device *netdev, struct sock *sk,
 	resync->seq = seq;
 
 	priv = netdev_priv(netdev);
-	c = priv->channels.c[priv_rx->rxq];
+	c = mlx5e_ktls_rx_channel(priv, priv_rx);
 
 	resync_handle_seq_match(priv_rx, c);
 }
@@ -620,12 +627,15 @@ void mlx5e_ktls_handle_ctx_completion(struct mlx5e_icosq_wqe_info *wi)
 	queue_work(rule->priv->tls->rx_wq, &rule->work);
 }
 
-static int mlx5e_ktls_sk_get_rxq(struct sock *sk)
+static int mlx5e_ktls_sk_get_rxq(struct mlx5e_priv *priv, struct sock *sk)
 {
+	int nch = priv->channels.params.num_channels;
 	int rxq = sk_rx_queue_get(sk);
 
 	if (unlikely(rxq == -1))
 		rxq = 0;
+	else if (unlikely(rxq >= nch))
+		rxq %= nch;
 
 	return rxq;
 }
@@ -673,7 +683,7 @@ int mlx5e_ktls_add_rx(struct net_device *netdev, struct sock *sk,
 	INIT_LIST_HEAD(&priv_rx->list);
 	spin_lock_init(&priv_rx->lock);
 
-	rxq = mlx5e_ktls_sk_get_rxq(sk);
+	rxq = mlx5e_ktls_sk_get_rxq(priv, sk);
 	priv_rx->rxq = rxq;
 	priv_rx->sk = sk;
 

The second keeps the direct RQTs of the removed channels attached to
the RQ of the channel they fold into.  Those RQTs are created for
max_nch at probe time and are never destroyed, so this costs only
MODIFY_RQT commands, and only on a device whose channel count really
was reduced:

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c b/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c
index e940635f5dcb..5f2c88ed5662 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c
@@ -19,6 +19,7 @@ struct mlx5e_rx_res {
 	u32 *rss_rqns;
 	u32 *rss_vhca_ids;
 	unsigned int rss_nch;
+	unsigned int direct_nch;
 
 	struct {
 		struct mlx5e_rqt direct_rqt;
@@ -577,8 +578,9 @@ static void mlx5e_rx_res_channel_activate_direct(struct mlx5e_rx_res *res,
 						 struct mlx5e_channels *chs,
 						 unsigned int ix)
 {
-	u32 *vhca_id = get_vhca_ids(res, ix);
-	u32 rqn = res->rss_rqns[ix];
+	unsigned int rq_ix = ix % mlx5e_channels_get_num(chs);
+	u32 *vhca_id = get_vhca_ids(res, rq_ix);
+	u32 rqn = res->rss_rqns[rq_ix];
 	int err;
 
 	err = mlx5e_rqt_redirect_direct(&res->channels[ix].direct_rqt, rqn, vhca_id);
@@ -602,11 +604,9 @@ static void mlx5e_rx_res_channel_deactivate_direct(struct mlx5e_rx_res *res,
 
 void mlx5e_rx_res_channels_activate(struct mlx5e_rx_res *res, struct mlx5e_channels *chs)
 {
-	unsigned int nch, ix;
+	unsigned int ix;
 	int err;
 
-	nch = mlx5e_channels_get_num(chs);
-
 	for (ix = 0; ix < chs->num; ix++) {
 		u32 *vhca_id = get_vhca_ids(res, ix);
 
@@ -619,9 +619,14 @@ void mlx5e_rx_res_channels_activate(struct mlx5e_rx_res *res, struct mlx5e_chann
 
 	mlx5e_rx_res_rss_enable(res);
 
-	for (ix = 0; ix < nch; ix++)
+	for (ix = 0; ix < chs->num; ix++)
 		mlx5e_rx_res_channel_activate_direct(res, chs, ix);
 
+	for (ix = chs->num; ix < res->direct_nch; ix++)
+		mlx5e_rx_res_channel_activate_direct(res, chs, ix);
+
+	res->direct_nch = max(res->direct_nch, chs->num);
+
 	if (res->features & MLX5E_RX_RES_FEATURE_PTP) {
 		u32 rqn;
 
@@ -643,7 +648,7 @@ void mlx5e_rx_res_channels_deactivate(struct mlx5e_rx_res *res)
 
 	mlx5e_rx_res_rss_disable(res);
 
-	for (ix = 0; ix < res->rss_nch; ix++)
+	for (ix = 0; ix < res->direct_nch; ix++)
 		mlx5e_rx_res_channel_deactivate_direct(res, ix);
 
 	if (res->features & MLX5E_RX_RES_FEATURE_PTP) {

With it, a stream received on rx34 keeps flowing at 118-141 MB/s
through a 63 -> 16 reduction and lands on rx2, with rto unchanged at
201 ms; a second stream on rx47 lands on rx15.  Opening TLS_RX after
the reduction, on a socket recorded on rx53, lands on rx5 and passes a
200 MB CRC check.  Two consecutive reductions (63 -> 16 -> 8) keep
folding rx41 to rx9 and then to rx1.

[4] The question

Does this direction looks more acceptable?

Looking forward for your reply.

Thanks
Gang


> Other than that sashiko's last comment seems legit.
> -- 
> pw-bot: cr
