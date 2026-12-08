Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708893;
	b=IXMn+o7qhs4NDggvYb9/8Z3GWsyLA9dUPM/kQqXUhHThw9xG+x++l5yeDmwYF2iKl2d4
	 sKF7PsqQZJughUNOB9RJGt3vTMX8CnDZW8TjtbUHIqisJ4QIcwyl4+L/uCssXvxhusG9U
	 tTeq5bMqORyC3GZIAuF/Cn/KYkW5vr3gC7I696hx4pn8Y2y9UP0BM4K0euT30vMJTvcEI
	 8ea1xewa4OOpk3MTUfMZ811nasLYG+GETGUUm32pdqCMLqJuZgHowbgQSYC3+/ISAI3qU
	 qPkXyre24kabOA6ZREzO9Y52fypZMXwOX9PLjPPM1ldqvZ4OvjOYFH1LYsRGHhIlxIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708893;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MrO4QNEDjZKk3kVFXumt5oDgh2v1RdmOVCJ/gRrf0zk=;
	b=hCtIenVX5HNVt5H4eGoV9GPoXbjMEdKZwDLKd1rIuQZ0cSkIYZwLpFDW7P5lijGqoU3h
	 xEIMMe6xrLuLL6Gct2RNUn4FOCoJA77gmLc5OAMtSwqKVra85/Lqfi70wMRt5HiQ2Q/Sr
	 Pf6ECaCOogacJdch+yGQ3pkk2ZIZmOhpfNs3V7SvQKKQYsPxhgdzDRQf/R5bIUk6XqkZq
	 3W1z+A7YLXjXjDSUnytJiNaw0a60NWe4MAP2eeN70qU5mfqfpjKtSdPj+zxzf0TYweISS
	 rH4em05HjaEwO+bYf8RciFmS4Vwyf+Vs9AWvW2s8RNesou5Ac0DZH3sabc5LwNSWQTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbz4lvZ3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B3DE606A31D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 05:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbz4lvZ3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EE671F0092B;
	Tue,  8 Dec 2026 05:48:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796708892;
	bh=MrO4QNEDjZKk3kVFXumt5oDgh2v1RdmOVCJ/gRrf0zk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lbz4lvZ3PIG9giA7q6K1+yIdaUqEslJeDeUcRT5IOpxeSkcRC//86QesxWSlmZ8AT
	 UvRElOSksnAfUFypothNSRjbeLiCOWgW1aoKYmdYbYClatAIo2WyQYjQlKlrd4S8dN
	 LErO+S0Hy+976yD9jIZLW0t3xaDtqIF+zjYnYGQbLtMSv2Qi0MBD/Osd18MKkr37cb
	 4kz+PMOPe5V8ZglhTLfTtB60QcrTsxyoBzCOTQknVutgn/XINDtIm76LLYkS6bqtyA
	 JGsdrSoY5/t6q8Nc/vItZSxZ6i50rOGGjZJQVcn2ZBEpqugft3+LwyhFIAMgaQroFX
	 PRrx+S6tgkRLg==
Message-ID: <sashiko-outbox-255826@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/rxe: Fix lost send task wakeup when throttling on
 in-flight skbs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiayi Zhang" <zhangjiayi1014@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261208053802.1580462-1-zhangjiayi1014@gmail.com>
References: <20261208053802.1580462-1-zhangjiayi1014@gmail.com>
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
Date: Tue, 08 Dec 2026 05:48:12 +0000

> When more than RXE_INFLIGHT_SKBS_PER_QP_HIGH skbs of a QP are in flight,
> rxe_requester() sets qp->need_req_skb and stops. rxe_skb_tx_dtor()
> schedules the send task again once the count drops below
> RXE_INFLIGHT_SKBS_PER_QP_LOW, but only if it sees need_req_skb set.
>=20
> The requester reads skb_out before it sets the flag. If every in-flight
> skb is freed between the two, each destructor sees need_req_skb =3D=3D 0
> and does not schedule the send task. The requester then sets the flag
> and stops, and no skb is left whose destructor could wake it:
>=20
>   rxe_requester()                  rxe_skb_tx_dtor(), for each skb
>   atomic_read(&qp->skb_out) =3D=3D 65
>                                    atomic_dec_return(&qp->skb_out)
>                                    need_req_skb =3D=3D 0: no wakeup
>   qp->need_req_skb =3D 1
> [ ... ]
>=20
> Fixes: 8700e3e7c485 ("Soft RoCE driver")
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208053802.1580=
462-1-zhangjiayi1014@gmail.com?part=3D1
