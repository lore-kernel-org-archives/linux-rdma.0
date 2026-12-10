Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918984;
	b=ffNd6NVbFH1XYaw8xG69MIwW46GKfIwfO0PVjlZkGLwGTRJMDLjlVB9KY3nVl9DS69gN
	 gu5qTi8/wPAm7Nml0qwhDb5F2xqHmYqOTJRuATxtrk66fA7UqSgF78I6PodHIfDO2ATOw
	 qYh0cvRZvzjs8Czb1wQj1nDfC30GQB4vL8KXDWNMbbjvz17w8MLlgQo6dt5DHOmrDHP67
	 EoaUx1zK/jN/L1HMS1UCt2OdBMiYwg8eDmYM1NKUdEz+gDjCE9ZrrzGQjGxDtQnXLz0qv
	 +ABRkQXx/fiK53TwU9V2//3w14wHJeEqSJMkCFEtoNRu7HNdC1kFek69TKMeS4GJErQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918984;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yvXQVlpW1zJriN2X4a5s9IV5KCCORBDONKMM9IVBsMU=;
	b=02SVo/ELCFGbVsnL2yb/YPDRWXe0gWRaqP3J4GGvfaoJI181Knb//96WeEeKoaqV1A62
	 rFk+3vJKmnhASC30Gkgi8oiThwNW40WlW3mO9xlhZPIhKhQcefOQwVgC/yxcn/E/N3F01
	 iHQ+Uwp41lovpwOJr86zrhEjmHM9PW6i3tkZMEPWhmf8AgbeLtEP8X2CMyb8+540koXTK
	 +hrI+/7KJnZ/tdtRWk15shOQS9Ks9kthAreLzBkkkGi9oOAMU+NZWrfYpPTQGd7fx5FQt
	 o+UKbdyj/egfSn+nh+8gHxqJj4pK6ArkHjy1XnnknDE/KiodsmSpKD9PtaoRL8lU7Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DxSSytq3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E69F606A31A
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 16:09:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DxSSytq3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E44A71F00936;
	Thu, 10 Dec 2026 16:09:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918984;
	bh=yvXQVlpW1zJriN2X4a5s9IV5KCCORBDONKMM9IVBsMU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DxSSytq3Tn2EUAqVqvu8PSZ5P7KulptbZ90S1W4adNlTeUGzP0cZz4M8Og7hiDaZI
	 p0CLzonrSBKzcGE9lQO/Wq4gb3sgFxm2cGQ0HnCk5n6j5X38ns/d+J+WY+oqZrstZs
	 gBjs3McZRcDsR96xTk/wWryiLhaBA43lY01fmL/6i7Akl8Rj4grPu133AIQ1645p74
	 0BET4UBVe6578EHvBQDjB0cu73McZE9etEn86frDdEYqZsmQZfLCCyD1tm/+tqZI46
	 QgEsIznanEZnjJ8Q/wrj94cpZGmdGFZQTsNua3kNAIWynhXVyt0Ml4cPIuJAHu/hxL
	 8r5CnJSHShLpg==
Message-ID: <sashiko-outbox-261555@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 6/6] docs: networking: describe GTP-U TEID
 partitioning in TC queue filtering
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261209160921.274900-7-acassen@corp.free.fr>
References: <20261209160921.274900-1-acassen@corp.free.fr>
 <20261209160921.274900-7-acassen@corp.free.fr>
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
Date: Thu, 10 Dec 2026 16:09:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] docs: networking: off-by-one channel count wording for 0-based
  RX queues
--

commit 17704c99186d3abc367cec768199546f7d807ff0
Author: Alexandre Cassen <acassen@corp.free.fr>

docs: networking: describe GTP-U TEID partitioning in TC queue filtering

This commit documents GTP-U TEID partitioning with TC flower filters in
tc-queue-filters.rst, including the UDP destination port requirement and
mlx5 behavior when reducing the channel count.

> diff --git a/Documentation/networking/tc-queue-filters.rst b/Documentatio=
n/networking/tc-queue-filters.rst
> index 6b417092276f6..c664dda417546 100644
> --- a/Documentation/networking/tc-queue-filters.rst
> +++ b/Documentation/networking/tc-queue-filters.rst
> @@ -35,3 +35,20 @@ queues and/or a single queue are supported as below:
[ ... ]
> +  # GTP-U TEIDs whose two top bits are 01 go to queue 1
> +  tc filter add dev eth0 ingress protocol ip flower skip_sw \
> +      ip_proto udp dst_port 2152 gtpu_teid 0x40000000/0xc0000000 \
> +      action skbedit queue_mapping 1 skip_sw
> +
> +The gtpu_teid key requires UDP destination port 2152.
> +
> +Reducing the number of channels below the queue of a filter drops the
> +traffic of that filter on mlx5 devices until the channel returns.

[Severity: Low]
Should this say "to or below" instead of "below" since RX queue indices
are 0-based?

mlx5e_rx_res_channels_activate() only reactivates direct RQTs for
indices 0 through nch - 1, leaving channel nch redirected to
res->drop_rqn.  For the queue_mapping 1 example above, reducing the
channel count to 1 already drops matching traffic (and 0 is rejected).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209160921.2749=
00-1-acassen@corp.free.fr?part=3D6
