Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442438;
	b=4bM+lFmu3XhuM7HTJa/4+8VyONChLpV53KTzPU6nPFOso45KXQFhHBTf9twW9b9QogZD
	 Cxjjeh/c9SorASxaENJx+YWD/lgPQUP7ieVgB96JhOVHbB2F+/TemT1QzDWLb8dUIFmS0
	 frsTGlfl7mtqf9NKl+EnnWcFWIYOPqGfgp/V+6lhspVYDQMhznCbcYePbxpMriFblIzbA
	 JWNuH4tTn/E0jzfm/YuwBOnr6h0JdGqhDE8uSQ93vBnP4rfjMXPVtraw72HlmWNg/VhnV
	 ODWE9hgi+MnBmR9coKauN4xpT94n3j3fUwv90QHhFMLv4RzO2nKyA/03lh7SnuuyyCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442438;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=W639eAAdByyFTvbPMb/Tp3M8ESZqFgt2dOiwgTJRH+M=;
	b=YtGCoQyeLXqfCzEAiPgqGECCzjiOrMO8MrdjFtck6GjmmQRIA8hG2EFmbehAsqymonkB
	 2ONBIligON0v4ARRScdRoOWH8CHdwP0/r0SGufWFKRYN8Tvf3o1Fg/+cn7zCIxIVlWoTc
	 9kTbJPxOg6O88D1lHcPIhQJ3Zydk7cIEl8NiPvNs6QL5NZO0H00NomLQ/J3IluW/k5Sg6
	 TlF4YCwmyI8ALju2s4IPO37MW6USFuzavD3V2GusRp6JEQM3Ek7Em4iUvHKAT5V1ntv1d
	 FhBFZJkDRkGindHlgijXkF1kMRDZpI2EwsdTIwX3VPMM6RKqvCMJtDDc4zjupAM1BGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvpZYMRN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7A3606A68C;
	Mon, 28 Dec 2026 07:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvpZYMRN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 115F81F000DB;
	Mon, 28 Dec 2026 07:20:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798442438;
	bh=W639eAAdByyFTvbPMb/Tp3M8ESZqFgt2dOiwgTJRH+M=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gvpZYMRNIvuAt1pHnXWmpma6h4beHQNh4j4NeieJOmal1RQbFd/nZD5W8wTIXWPVg
	 TOKZ1pBuFEXnNqvHy7+0arclbww9U/H2YmOZPG2ARV1yjlNykNCI24z7qJauvkd9+/
	 MWGfGZjyi77BMSxUz4W4HNcnDcadoep8jYDApkQV+FXukkVkfKS5FIK6bDdy7pvDrC
	 z8P4q4bu1EqzTw75jpa/PBiNSK0XnMK1fdeiQq7u8YB/chleweUQYysXBdEpkWE3Rs
	 tCU7hsYNgiZMX7tomnAFsudUVeyBkSUABDCGTjR/bZg0WoLgSe7eiQ/m1rKRQx8/n+
	 44rDqEwbPaidA==
Subject: Re: [PATCH net 3/4] net/smc: keep RDMA writes inside the send buffer
 and peer RMBE
From: netdev-bot+sashiko@kernel.org
To: mjambigi@linux.ibm.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, alibuda@linux.alibaba.com,
 dust.li@linux.alibaba.com, sidraya@linux.ibm.com, hidayath@linux.ibm.com,
 pasic@linux.ibm.com, horms@kernel.org, tonylu@linux.alibaba.com,
 guwen@linux.alibaba.com, netdev@vger.kernel.org, linux-s390@vger.kernel.org,
 linux-rdma@vger.kernel.org, stable@vger.kernel.org
Date: Mon, 28 Dec 2026 07:20:36 +0000
Message-ID: <179844243658.179043.11936287436515117242@kernel.org>
In-Reply-To: <20261224070622.31858-9-mjambigi@linux.ibm.com>
References: <20261224070622.31858-9-mjambigi@linux.ibm.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 (3) · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net/smc: smc_tx_sendmsg() clamps negative writespace to full
  sndbuf
- [Low] The commit message says the first source SGE of the second
  destination chunk in smcr_tx_rdma_writes() 'can run past the send…
- [Low] The new comment in smc_tx_rdma_writes()
  (net/smc/smc_tx.c:510-512) justifies the clamp to peer_rmbe_size by…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  peer_rmbe_space, which smc_tx_rdma_writes() uses as its send window,…
- [High] This problem wasn't introduced by this patch, but after an SMC-R
  link failover smcr_tx_rdma_writes() (net/smc/smc_tx.c:378-379) has the…
- [High] This problem wasn't introduced by this patch, but
  __smc_buf_create() (net/smc/smc_core.c:2503) clears is_dma_need_sync…

--

net/smc: keep RDMA writes inside the send buffer and peer RMBE

This patch sizes the source of the second destination chunk in
smcr_tx_rdma_writes() from the running source offset instead of the initial
send cursor. It also limits smc_tx_rdma_writes() to one RMBE per call and
always ends the first destination chunk at the RMBE boundary, regardless of
the cursor wraps.

> The RDMA write path must not rely on cursor wraps alone to keep writes
> inside the negotiated buffers. In smcr_tx_rdma_writes(), the first
> source SGE of the second destination chunk is sized from the send cursor
> as it was before the first chunk, so that SGE can run past the send
> buffer.

[Severity: Low]
This isn't a bug in the code, but could the commit message say what is
required for this SGE in smcr_tx_rdma_writes() (net/smc/smc_tx.c) to run past
the send buffer?

With paired, in-range SMC-R cursors and peer_rmbe_space <= peer_rmbe_size,
the old calculation appears to stay in bounds:

- Both SMC-R buffer sizes come from smc_uncompress_bufsize(), so they are
  powers of two and the smaller one divides the larger one.

- smc_tx_advance_cursors() moves sent and prod by the same length, so the two
  cursors stay congruent modulo the smaller size.

- The second chunk starts at an RMBE boundary. At that point src_off is
  either 0, or a multiple of the RMBE size with at least one RMBE left in the
  send buffer.

The overrun seems to need an inflated window, or cursors already damaged by a
failover.

The earlier patch in this series, "net/smc: validate the peer consumer cursor
in CDC messages", already blocks the inflated window and out-of-range forged
consumer cursors in smc_cdc_msg_recv_action() (net/smc/smc_cdc.c):

	if (!smc_curs_valid_advance(conn->peer_rmbe_size, &cons_old,
				    &rx_ctrl.cons) ||
	...
	smc_atomic_add_bounded(&conn->peer_rmbe_space,
			       diff_cons,
			       conn->peer_rmbe_size);

Would it make sense to state these preconditions and the dependency on that
patch, so stable backporters don't conclude that ordinary SMC-R traffic reads
past the send buffer?

> diff --git a/net/smc/smc_tx.c b/net/smc/smc_tx.c
> index 5db15ae92d8ce..87088cc76fcec 100644
> --- a/net/smc/smc_tx.c
> +++ b/net/smc/smc_tx.c
> @@ -379,7 +379,6 @@ static int smcr_tx_rdma_writes(struct smc_connection *conn, size_t len,
>  		sg_dma_address(conn->sndbuf_desc->sgt[link->link_idx].sgl);

[Severity: High]
This isn't a bug introduced by this patch, but can the RNIC read stale data
through this mapping after an SMC-R link failover?

smcr_tx_rdma_writes() (net/smc/smc_tx.c) takes the source address from the
current link's own DMA mapping. The send path only syncs the link that was
active when the data was copied in:

net/smc/smc_core.c:smc_sndbuf_sync_sg_for_device() {
	...
	smc_ib_sync_sg_for_device(conn->lnk, conn->sndbuf_desc, DMA_TO_DEVICE);
}

On failover, smc_switch_conns() changes conn->lnk, and smc_switch_cursor()
rewinds the send cursor and queues tx_work:

	smc_curs_copy(&conn->tx_curs_sent, &conn->tx_curs_fin, conn);

The retransmission then goes through the new link's mapping, and nothing in
the switch or retransmit path seems to sync that mapping for the data being
resent.

If the mapping needs syncing, for example with swiotlb bounce buffers, would
the RNIC send stale bytes that the following CDC message then presents as
valid data?

The gap still seems to be there at the end of the series.

[Severity: High]
This is a pre-existing issue, but are DMA syncs lost for this send buffer
when it was reused from the link group's buffer pool?

__smc_buf_create() (net/smc/smc_core.c) clears the sync mask on reuse, while
the buffer's DMA mapping is still live:

	buf_desc = smc_buf_get_slot(lock, buf_list);
	if (buf_desc) {
		buf_desc->is_dma_need_sync = 0;

smcr_buf_map_link() then returns early for the mapped buffer:

	if (buf_desc->is_map_ib[lnk->link_idx])
		return 0;

so it never reaches the only code that sets the mask again:

	buf_desc->is_dma_need_sync |=
		smc_ib_is_sg_need_sync(lnk, buf_desc) << lnk->link_idx;

After that, smc_sndbuf_sync_sg_for_device() and smc_rmb_sync_sg_for_cpu()
both return early because the mask is 0.

On systems where dma_need_sync() is true for the mapping, can
smcr_tx_rdma_writes() have the RNIC send old bounce buffer contents,
including data from the previous connection that used the buffer?

Reused RMBs look affected in the same way, with the CPU reading received data
without a sync. Ordinary buffer reuse by a second connection is enough to get
here, no failover is needed, and the problem remains at the end of the
series.

>  	u64 virt_addr = (uintptr_t)conn->sndbuf_desc->cpu_addr;
>  	int src_len_sum = src_len, dst_len_sum = dst_len;
> -	int sent_count = src_off;

[ ... ]

> @@ -505,31 +503,24 @@ static int smc_tx_rdma_writes(struct smc_connection *conn,
>  		return 0;
>  	}
>  	smc_curs_copy(&prod, &conn->local_tx_ctrl.prod, conn);
> -	smc_curs_copy(&cons, &conn->local_rx_ctrl.cons, conn);
>  
>  	/* if usable snd_wnd closes ask peer to advertise once it opens again */
>  	pflags = &conn->local_tx_ctrl.prod_flags;
>  	pflags->write_blocked = (to_send >= rmbespace);
> -	/* cf. usable snd_wnd */
> -	len = min(to_send, rmbespace);
> +	/* cf. usable snd_wnd. The window follows the peer's consumer cursor,
> +	 * which comes off the wire: write at most one RMBE per call.
> +	 */

[Severity: Low]
This isn't a bug, but could this comment in smc_tx_rdma_writes()
(net/smc/smc_tx.c) describe the clamp as defensive and say where the bound is
enforced?

As written, it suggests that peer_rmbe_space can exceed one RMBE. In this
tree every writer keeps it at or below peer_rmbe_size.
smc_cdc_msg_recv_action() validates the wire cursor before using it and then
credits the window with an explicit upper bound:

	smc_atomic_add_bounded(&conn->peer_rmbe_space,
			       diff_cons,
			       conn->peer_rmbe_size);

The existing comment in smc_tx_advance_cursors() also documents the
invariant:

	/* guarantee 0 <= peer_rmbe_space <= peer_rmbe_size */

> +	len = min_t(size_t, to_send, rmbespace);
> +	len = min_t(size_t, len, conn->peer_rmbe_size);

[Severity: High]
This isn't a bug introduced by this patch, but can the rmbespace value used
here in smc_tx_rdma_writes() (net/smc/smc_tx.c) be too large when an SMC-R
link failover races with CDC receive?

smc_cdc_msg_recv_action() publishes the new consumer cursor first and credits
peer_rmbe_space later, without holding send_lock across the two steps.
smc_switch_cursor() recomputes peer_rmbe_space from that same cursor while
holding only send_lock:

CPU0 smc_cdc_msg_recv_action()
	smc_curs_copy(&conn->local_rx_ctrl.cons, &rx_ctrl.cons, conn);

CPU1 smc_switch_conns()->smc_switch_cursor()
	smc_curs_copy(&conn->local_tx_ctrl.prod, &fin, conn);
	...
	/* already reflects the new cons */
	atomic_set(&smc->conn.peer_rmbe_space, smc_write_space(conn));

CPU0 smc_cdc_msg_recv_action()
	/* prod is still ahead of cons, so caught_up is false */
	smc_atomic_add_bounded(&conn->peer_rmbe_space,
			       diff_cons,
			       conn->peer_rmbe_size);

Does this count diff_cons twice?

For example, take a 64K RMBE, cons moving from 0 to 20K, and fin at 60K. The
real free space is 24K, but the window becomes 44K. With 44K to send, 20K of
data the peer has not read yet would be overwritten.

The new clamp to peer_rmbe_size keeps the write inside the RMBE, but it
doesn't stop the write from passing the peer's consumer cursor. The race
appears to remain at the end of the series.

[ ... ]

> @@ -425,8 +424,7 @@ static int smcr_tx_rdma_writes(struct smc_connection *conn, size_t len,
>  		dst_off = 0; /* modulo offset in RMBE ring buffer */
>  		dst_len = len - dst_len; /* remainder */
>  		dst_len_sum += dst_len;
> -		src_len = min_t(int, dst_len, conn->sndbuf_desc->len -
> -				sent_count);
> +		src_len = min_t(int, dst_len, conn->sndbuf_desc->len - src_off);
>  		src_len_sum = src_len;
>  	}
>  	return 0;

[Severity: Medium]
This isn't a bug introduced by this patch, but does smc_tx_sendmsg()
(net/smc/smc_tx.c) handle a negative sndbuf_space the wrong way round?

The earlier patch in this series, "net/smc: validate the peer consumer
cursor in CDC messages", added this clamp:

	if (writespace < 0 || writespace > conn->sndbuf_desc->len)
		writespace = conn->sndbuf_desc->len;

A negative value means the send buffer is over-committed, but here it is
treated as a completely empty buffer. The check earlier in the loop
doesn't catch it either, since it only tests for zero:

	if (!atomic_read(&conn->sndbuf_space) || conn->urg_tx_pend) {

So with sndbuf_space < 0, smc_tx_sendmsg() skips smc_tx_wait() and can
copy up to sndbuf_desc->len bytes over data that is unsent or still in
flight. The copy stays inside the send buffer, but the peer can receive
corrupted stream data. The following

	atomic_sub(copylen, &conn->sndbuf_space);

then makes the counter more negative, so later iterations don't block
either.

This looks hard to reach in practice. At this point in the series
smc_cdc_tx_handler() and smc_switch_cursor() still credit sndbuf_space
with a plain atomic_add(), and the next patch converts those to
smc_atomic_add_bounded(). The clamp itself is unchanged at the end of
the series, though, so if the accounting ever does go wrong, the guard
turns that into data corruption instead of containing it.

Should a negative value be treated as no space instead, with the sender
waiting when sndbuf_space <= 0? The other zero/non-zero tests of
sndbuf_space in this file, including the wait conditions in
smc_tx_wait(), would probably need the same change, otherwise the wait
would return immediately on a negative value.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224070622.31858-6-mjambigi%40linux.ibm.com
