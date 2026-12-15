Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296063;
	b=Rfzj8LUl0ATFF7AmM8WTWCoxuD3x01XbpXgzlmEQUGQL1ooLz91jLsp2GaPM95ZXto6z
	 aWuqALhYlyUJ9UvJc38h1Qa9HzwAd6/ywN/Iqre/vVzTda6wcIDEepD1628abnJ/PNjLD
	 cOD+p9u6nwXfZ4nZc8Eu0V00FAa1tl9jBoKfqD1b/MuTDCq/jBjBTAssQNk84CP2F+uCo
	 aYa3hsUCpLmce2B0kJ90328oLermGxF18LPjuL5CyonecwjNzcpcLDxgvMODGUd7GzVSh
	 ZrWoK7Uy2RHoDxFlTen8Rl6ZH1TnV/z+UUCkrNP3pDw6i/qBpTglbgmP075rnon9hqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296063;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=TOTDqJ3zXu19n4cT2y7D6jMfo595P+e/eQ2ezOLU+/Y=;
	b=Etpy5cGAV/hcjaZJqMqzxfyLcEwusYcWOwnSQCKF/cZm0utrL2s9E7Z074uvld12QBaw
	 BVtmFwSE/0gWgNsKKP46iUnNnsVunm08UQE/9EMzrxoLZxeEOTeYnjcMezzvy8IXODjiU
	 RRgbhwBtAyhDkIcBj2xyCPdBk1UPgRA22r07sRslHs/ckToAqbkDAcABNuyFm8INiWxhs
	 l2Cggg2QgRvb0mHhxkKsg4pWqSu5Anft0kSpWrJQczrFTxW/S4JHXfra04e19kNGzaDs6
	 uvTXTex5kmzQ+YwzGA1CA6lFFkJhR6mwAiE5pPwlAoxSXwEL3MkOuiCn9Nlzrq4Qo2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngCSvf1H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E70A1606A31D;
	Tue, 15 Dec 2026 00:54:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngCSvf1H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92D941F00936;
	Tue, 15 Dec 2026 00:54:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797296062;
	bh=TOTDqJ3zXu19n4cT2y7D6jMfo595P+e/eQ2ezOLU+/Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ngCSvf1H55AITEt3mDehryfdVPhj0GRW4Re5xPLe57klYA4uoTGpnCxKqAT6Li0k3
	 MrVbzhT8MWljIZ6ZxVR7PFR28wd1zVhb9m8AmkhfO4xypQPPaPz4H2OSXGBm/QC2mW
	 urLTWCKCuGDsheYXQRGXFmHweWjBmWPrdPZOIdFpmsALe5IivGQSZetxrf3XfRYLCT
	 jZUxveN7crovEyn4UUgVsZkzr+rF34Tqc+yXABawYFejv/ftZPNiBCIIxbKZmWvdUz
	 agmEjs4WxNZEaZHv5fYWR8JEWeZ5yrITgLgShaLGQJK01SqOY3BZ3Fkaym5OI5tf6N
	 rlkq3YDFcauVQ==
Subject:
 Re: [PATCH net] net/smc: bound the wire-controlled producer cursor to the RMB
From: netdev-bot+sashiko@kernel.org
To: hexlabsecurity@proton.me
Cc: edumazet@kernel.org, davem@davemloft.net, dust.li@linux.alibaba.com,
 willemb@google.com, pabeni@redhat.com, alibuda@linux.alibaba.com,
 mjambigi@linux.ibm.com, kuba@kernel.org, sidraya@linux.ibm.com,
 ubraun@linux.ibm.com, tonylu@linux.alibaba.com, hidayath@linux.ibm.com,
 guangguan.wang@linux.alibaba.com, raspl@linux.ibm.com, netdev@vger.kernel.org,
 guwen@linux.alibaba.com, horms@kernel.org, linux-rdma@vger.kernel.org,
 linux-kernel@vger.kernel.org, wenjia@linux.ibm.com,
 linux-s390@vger.kernel.org
Date: Tue, 15 Dec 2026 00:54:21 +0000
Message-ID: <179729606110.3136.639712466620901973@kernel.org>
In-Reply-To: <20261212-b4-disp-a52c9954-v1-1-b71830deda05@proton.me>
References: <20261212-b4-disp-a52c9954-v1-1-b71830deda05@proton.me>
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

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.

--

net/smc: bound the wire-controlled producer cursor to the RMB

This patch limits the producer cursor count received from the peer to
rmb_desc->len. For SMC-R this is done in smc_cdc_cursor_to_host(), and
for SMC-D in smcd_cdc_msg_to_host(). The aim is to stop
smc_cdc_handle_urg_data_arrival() from using a wire-controlled count as a
raw index past the end of the RMB.

> diff --git a/net/smc/smc_cdc.h b/net/smc/smc_cdc.h
> index 696cc11f2303b..4d630a3051184 100644
> --- a/net/smc/smc_cdc.h
> +++ b/net/smc/smc_cdc.h

[ ... ]

> @@ -235,6 +236,12 @@ static inline void smc_cdc_cursor_to_host(union smc_host_cursor *local,
>  	if ((old.wrap == temp.wrap) &&
>  	    (old.count > temp.count))
>  		return;
> +	/* The urgent path uses the producer count as a raw index into our
> +	 * RMB, so bound it. max_count == 0 leaves the consumer cursor alone:
> +	 * it indexes the peer's RMB, which can be larger than ours.
> +	 */
> +	if (max_count && temp.count > max_count)
> +		temp.count = max_count;
>  	smc_curs_copy(local, &temp, conn);
>  }

[ ... ]

> @@ -260,6 +268,9 @@ static inline void smcd_cdc_msg_to_host(struct smc_host_cdc_msg *local,
>  
>  	temp.wrap = peer->prod.wrap;
>  	temp.count = peer->prod.count;
> +	/* as in smc_cdc_cursor_to_host(): bound prod, not cons */
> +	if (temp.count > conn->rmb_desc->len)
> +		temp.count = conn->rmb_desc->len;
>  	smc_curs_copy(&local->prod, &temp, conn);

[Severity: High]

Both hunks bound prod.count, but prod.wrap still comes from the peer
without a check. Can a peer that moves the wrap forward still make recv()
and splice() read past the end of the RMB?

On SMC-R, smc_cdc_cursor_to_host() rejects only an older nonzero wrap, or
the same wrap with a smaller count. A forward jump in the wrap is accepted.

On SMC-D, smcd_cdc_msg_to_host() copies peer->prod.wrap as written, with
no monotonicity check.

When the wraps differ, smc_curs_diff() returns:

	if (old->wrap != new->wrap)
		return max_t(int, 0,
			     ((size - old->count) + new->count));

With new->count clamped to len, this can still approach 2 * len.
smc_cdc_msg_recv_action() then adds the result to bytes_to_rcv with no
ceiling:

	diff_prod = smc_curs_diff(conn->rmb_desc->len, &prod_old,
				  &conn->local_rx_ctrl.prod);
	if (diff_prod) {
		...
		atomic_add(diff_prod, &conn->bytes_to_rcv);
		/* guarantee 0 <= bytes_to_rcv <= rmb_desc->len */

Repeated messages with wrap + 1, wrap + 2, and so on keep increasing it.

In smc_rx_recvmsg(), readable comes from smc_rx_data_available(), which is
just bytes_to_rcv - peeked. copylen is min(read_remaining, readable).

The first chunk is limited to rmb_desc->len - cons.count. The second chunk
has no limit:

	chunk_len = copylen - chunk_len; /* remainder */
	chunk_len_sum += chunk_len;
	chunk_off = 0; /* modulo offset in recv ring buffer */

So memcpy_to_msg() or smc_rx_splice() would read past
rcvbuf_base + rmb_desc->len.

After such a read, smc_curs_add() subtracts size only once, so cons.count
can stay >= len. On the next pass, rmb_desc->len - cons.count underflows,
and chunk_off = cons.count is out of bounds too.

The notes below the --- line say this directly: "producer cursors forged
one wrap ahead push bytes_to_rcv past the RMB and recv() or splice() reads
past it. This patch alone does not close those reads; v9 2/6 is the patch
for them."

That text will not be in the merged commit. The subject says "bound the
wire-controlled producer cursor to the RMB", and the patch carries
Cc: stable.

Could the wrap, diff_prod or bytes_to_rcv be bounded here as well? A
tighter count clamp, such as len - 1, would not close the over-read.

If that belongs in a separate patch, could the commit message say that
only the urgent-path index in smc_cdc_handle_urg_data_arrival() is fixed?
It could also name the recv()/splice() over-read that is still reachable.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212-b4-disp-a52c9954-v1-1-b71830deda05%40proton.me
