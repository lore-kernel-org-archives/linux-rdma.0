Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798685625;
	b=W99uZxyoBI31yPsYVEIBn3F6D0oLZcqT7h0+g6QLcXzLydQ2m0IDNDl1my7LeKxag04q
	 TJwPxEuMj8kGSkr7WRLavx7nMvdtojTF8UxD0BlbaLt6KPeVHvX7/W157zNXF2HqDpi0i
	 nKVN9ZMTrFdIVzaOviymETu8mltKRg6UhJJa6ObhqmCKzcQO51fOjRHmwRKINgZqFF7xa
	 Rc/dxqCG8Ea3BnUul2lAe74C8P4vfuwx6+NUjCyj80C+HwL9yLEUoyvNVJ9JrUUq7uo79
	 xO0YeA1kC6U3suw8VbNMjaCCIWsGaF7Atf3k+g81TvINVp2f4MFL+4jZaSnRzpagXgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798685625;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Message-Id:References:In-Reply-To:Subject:Cc:To:From:
	 Date;
	bh=aYVoPM9oydHLpdELCq+foAPNvQ8HiM9IcFgeY8QXy6M=;
	b=3RtVIFVLWDloTXRMZ3rcH5gsHodc7fwEbBfdKbWKucejiSzFbYko45FlRJ2wz8ZEvXrr
	 jVQqe+1pztqJU5dJidpl82KMOR/2W3KjTJwD7xpcfntXC7YSKihDOQDig3nLuM6GmMa7A
	 vCxOIGdehNweKynjl4TgegegMe2YQTUa18IVCbbuX1wV/q/XhD3xyDm4zKLGHEKx82VVc
	 W+OwGHw51ni/CRVWd+NI0kcKB/JoHa49DkvJH15WelBhMydh0aVyga1mrE8SbwK2fSoWX
	 8RAkv8WnNvegpndWdj6KXrdL98oT2Xl+HMzRg9X0qQc1XTOghw2h6ee5vCJWXwE79Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="G/kTNb8H";
	arc=none smtp.remote-ip=91.218.175.236
Received: from out-236.mta0.migadu.com (out-236.mta0.migadu.com [91.218.175.236])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D01E606A683
	for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 02:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D01E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=G/kTNb8H
X-Envelope-To: linux-rdma@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jIkW+77qotpXQsPachtTJmwf6SvJvirsjz+qHXUjiK8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798685622; v=1; x=1799290422;
 b=G/kTNb8HQsM22TZiHyd9CnRcv07GinGPOak+Lo2jeuMs6LMpDWsaF0i035C23TJZlpDnK2aI
 cnTU5KxjHwbJx42P0LbmaQ7IijXRrrk7tPdL79yGz7qmA1QvrsbTUzMJ97wefP/Aia2em/Fi4CP
 uWfO3BhPlcmBP2uildO/pH6k=
X-Envelope-To: linux-rdma@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 673c0b611f5d28da;
	Thu, 31 Dec 2026 02:53:42 +0000
X-Mizu-Trace-ID: 673c0b611f5d28da
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=utf-8
Message-Id: <DNYKU7CGOLHL.1CC6K31WKGT4V@alps1.migadu.com>
References: <9f7deda5-d509-450b-8ebe-64b9b4475545@nvidia.com>
In-Reply-To: <9f7deda5-d509-450b-8ebe-64b9b4475545@nvidia.com>
Subject: Re: [PATCH net] net/mlx5e: kTLS, Prevent RX offload from using
 removed channels
Cc: <netdev@vger.kernel.org>, <linux-rdma@vger.kernel.org>, "Tariq Toukan"
 <tariqt@mellanox.com>
To: "Tariq Toukan" <tariqt@nvidia.com>
From: <gang.yan@linux.dev>
Date: Thu, 31 Dec 2026 02:53:41 +0000



On 2026/12/31 02:00, Tariq Toukan wrote:
> Hi Gang,
>=20
> Thanks for the data point and for the patches.
>=20
Hi, Tariq,

Thanks for your feedback.

>  > The stream never recovers.
>=20
> Right, and my commit message misses this effect. The TIR of the
> context stays on the direct RQT of its queue, and after the reduction
> nothing moves that RQT off the drop RQ.
>=20
>  > The device does not need the channel the packets happen to arrive on.
>=20
> Correct. The binding to a queue is the driver's: the TIR of the
> context is built on the direct RQT of that queue, and its params and
> resync WQEs go through the async ICOSQ of the same channel. RSS is
> not involved, so the indirection table needs no blocking.
>=20
>  > +	return priv->channels.c[priv_rx->rxq % priv->channels.num];
>=20
> channels.num is zero while the channels are closed, see
> mlx5e_close_channels_post_sync(), and the resync paths can run then.
> The lookup is also still not synchronized with a channels switch, and
> mlx5e_ktls_add_rx() folds against params.num_channels but then
> indexes priv->channels.c[] directly. I would keep the lookup of my
> patch (under RCU, with the MLX5E_STATE_CHANNELS_ACTIVE check) and
> fold inside it.

Yes, agreed.

>=20
>  > +	unsigned int rq_ix =3D ix % mlx5e_channels_get_num(chs);
>=20
> mlx5e_rx_res_xsk_update() redirects only the RQT of ix. The RQTs
> folded into ix stay on the regular RQ, which
> mlx5e_xsk_enable_locked() then deactivates and flushes, so a folded
> stream stalls again. They need the same redirect.
>=20

Thanks for pointing this out.

>  > Does this direction looks more acceptable?
>=20
> Yes, I prefer it to refusing the change. It also removes the re-check
> in the preactivate hook, the one Sashiko's last comment is about.
>=20
> I am doing further investigation and testing, and will post V2.
>=20

That sounds great to me.

It looks like this will be split into several smaller patches. If some
of them remain substantially based on my original work and do not require
major changes, would you mind  leaving my tag in them?  Please feel free to
decide whether to keep me as the author, add Co-developed-by, or add
Suggested-by.

Thanks
Gang

> Thanks,
> Tariq
>=20
