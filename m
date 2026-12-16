Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416583;
	b=SSQ/+j6NDq/dt8IfVWV4lwl53XK6vALOKtocKNnpCIt0CxTBGi+l7DfkNX/0tABkXsS1
	 udiTnlJhRS/Qthbn9T/zErqWw+p9DAcX4vJ1HUodN02frM9UWxUzO5HlulaIyBOdRrQGw
	 JHTXXmmsWIxRBc2scC6YOQit0+Pn/6kSa7oGRr8UUF3ArsQb4ICckHc7cXIlJm5iHzBRb
	 satwdIqBUKlbY7dWHLID9xnOrprrBln78p2HmIaXeHF2NKB0IgQoYD1OdbJKPsiA8dv8S
	 88GGqv0YZ7JdBg+EU/kLD8mIYoIp0wjbc7HUHpEaUHJA3e7OQP13ROQOuweWZQbK5rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416583;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UvfLdTl95Mpf7FaWzPP/aZXJe2Kw2Qzg/NBAsXn7vjw=;
	b=E826k3D5YT0PVI3+DLEZiNOXydcayv8FbI807d5tRwe8Q8fpffqHQ9+6lKl7GjodUJLf
	 28/nL/ZvQ2h3h6sMIZVu0+IHBQ2fewBHkOJXb3vpqhxTyRhlDX34/1CdJZyLPl5nXgSb1
	 KcfdUaK+UDvBalRmaeDiHJAr9LuErtV7RJeIAP4TXkn/GkXMc5bCsF12a7x8PzWm50l7R
	 LNhKDXB0XCmVpQNKm+GHDu4qrZE/Q0NpO158MwZu4m/T4HuRz6aLqObMSC1GJFKGcuUxx
	 r9UybDSmYpITaSVPSUXNLrF4NspyXISNOtiLYliQRAHDxQQ8NlZGvO+Srjl5vRdRPJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRZYRAgg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC1D606A31F;
	Wed, 16 Dec 2026 10:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRZYRAgg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F5E91F01562;
	Wed, 16 Dec 2026 10:23:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416583;
	bh=UvfLdTl95Mpf7FaWzPP/aZXJe2Kw2Qzg/NBAsXn7vjw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LRZYRAggSqpg8L+HQrOlLRyqkgbvqlwIpIPE5JLxY7B8vCN6ZqWXZ9XTpaadeb5XR
	 qmi3KkQQGOvUv4mXlRcf3HqS//hpP1Y6k7OwZZxb4vul04UqGEFw5iwq735hSWRDx0
	 avejHtdtLTDDGAwQJw9WopYRnJx8+2bIiqleqBtppQof0Ih0xwflJMzM7tAdJ/zRz3
	 vgFjk6Dc6BXJT3PjVsLMbpsFSSiB2pMIlK2iJ+sWTN+vkYCm7KnZU/vaNWBozhXoBq
	 cAkYYHIVTxDmSOD/Qt/XzgDQoEeZsaayTeHlh8K10Vag9Xn0lPVwbWJSPMngkshtOz
	 Xi8YaeJxxP/WA==
Message-ID: <sashiko-outbox-272739@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v16 2/4] net: mana: give each HWC message slot
 its own completion state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Hu" <weh@linux.microsoft.com>
Cc: linux-rdma@vger.kernel.org, linux-hyperv@vger.kernel.org
In-Reply-To: <hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.2@linux.microsoft.com>
References: <hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.0@linux.microsoft.com>
 <hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.2@linux.microsoft.com>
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
Date: Wed, 16 Dec 2026 10:23:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: mana: channel-wide spinlock held across hardirq DMA copy
  in HWC
--

commit b9ee7d577b820c276affda0fc40f42eed3a39fab
Author: Long Li <longli@microsoft.com>

net: mana: give each HWC message slot its own completion state

This commit adds per-slot completion state and reference counting to struct
hwc_caller_ctx, serialized with inflight_msg_res.lock, in preparation for
concurrent HWC requests.

> diff --git a/drivers/net/ethernet/microsoft/mana/hw_channel.c b/drivers/n=
et/ethernet/microsoft/mana/hw_channel.c
> index 1286e8751d52f..5fe853d04f362 100644
> --- a/drivers/net/ethernet/microsoft/mana/hw_channel.c
> +++ b/drivers/net/ethernet/microsoft/mana/hw_channel.c

[ ... ]

> @@ -80,32 +99,59 @@ static void mana_hwc_handle_resp(struct hw_channel_co=
ntext *hwc, u32 resp_len,
>  				 struct hwc_work_request *rx_req, u16 msg_id)
>  {
>  	const struct gdma_resp_hdr *resp_msg =3D rx_req->buf_va;
> +	struct gdma_resource *r =3D &hwc->inflight_msg_res;
> +	const struct gdma_resp_hdr *out;
>  	struct hwc_caller_ctx *ctx;
> +	bool do_complete =3D false;
> +	bool do_release =3D false;
> +	unsigned long flags;
>  	int err;
> =20
> -	if (!test_bit(msg_id, hwc->inflight_msg_res.map)) {
> +	spin_lock_irqsave(&r->lock, flags);
> +
> +	if (msg_id >=3D r->size || !test_bit(msg_id, r->map)) {
> +		spin_unlock_irqrestore(&r->lock, flags);
>  		dev_err(hwc->dev, "hwc_rx: invalid msg_id =3D %u\n", msg_id);
>  		mana_hwc_post_rx_wqe(hwc->rxq, rx_req);
>  		return;
>  	}
> =20
>  	ctx =3D hwc->caller_ctx + msg_id;
> -	err =3D mana_hwc_verify_resp_msg(ctx, resp_msg, resp_len);
> -	if (err)
> -		goto out;
> +	if (!ctx->resp_pending) {
> +		spin_unlock_irqrestore(&r->lock, flags);
> +		dev_err(hwc->dev, "hwc_rx: unexpected reply for msg_id =3D %u\n",
> +			msg_id);
> +		mana_hwc_post_rx_wqe(hwc->rxq, rx_req);
> +		return;
> +	}
> =20
> -	ctx->status_code =3D resp_msg->status;
> +	ctx->resp_pending =3D false;
> +	do_release =3D true;
> =20
> -	memcpy(ctx->output_buf, resp_msg, resp_len);
> -out:
> -	ctx->error =3D err;
> +	if (!ctx->responded) {
> +		ctx->responded =3D true;
> +		err =3D mana_hwc_verify_resp_msg(ctx, resp_msg, resp_len);
> +		if (!err) {
> +			memcpy(ctx->output_buf, resp_msg, resp_len);
> +			out =3D ctx->output_buf;
> +			ctx->status_code =3D out->status;
> +		}
> +		ctx->error =3D err;
> +		do_complete =3D true;
> +	}
> +
> +	spin_unlock_irqrestore(&r->lock, flags);
> =20
>  	/* Must post rx wqe before complete(), otherwise the next rx may
>  	 * hit no_wqe error.
>  	 */
>  	mana_hwc_post_rx_wqe(hwc->rxq, rx_req);
> =20
> -	complete(&ctx->comp_event);
> +	if (do_complete)
> +		complete(&ctx->comp_event);
> +
> +	if (do_release)
> +		hwc_ctx_put(hwc, ctx);
>  }

[Severity: Medium]
Should inflight_msg_res.lock be held across the DMA response memcpy() in
mana_hwc_handle_resp()?

mana_gd_intr() runs in hardirq context, so holding the single channel-wide
inflight_msg_res.lock across a copy of up to 4096 bytes from DMA-coherent
memory increases hardirq latency and forces concurrent HWC senders (for
example multi-threaded RDMA MR registration) to spin with IRQs disabled.

In addition, mana_hwc_send_request() re-acquires inflight_msg_res.lock right
after mana_hwc_get_msg_index() already locked it and cleared the same field=
s.
Calling complete() before hwc_ctx_put() can also make the hardirq re-acquire
inflight_msg_res.lock in mana_hwc_put_msg_index() if the sender puts first.

Moving per-slot state synchronization to a per-slot spinlock in struct
hwc_caller_ctx, while keeping inflight_msg_res.lock for bitmap management
only, would avoid serializing unrelated slots.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/hwc-v16.5fbcc46c021=
fbab95eb9a0844e9c7f63.0@linux.microsoft.com?part=3D2
