Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796482542;
	b=jgBZEfRyvCjVu6EyUpPzHtATHo1IseyUCnIbQEvziRnJhpapVCD82AFyf3lwQiOZwY/+
	 4JkbHdbWfpRwIHpMTjrjQh/Pm4jgUUv7hZjOt60TtlVi50wZQKqGekzuPCD8w2NhHx55+
	 ceRwQ4kZ5ZB6MOCGEhSNAwXixTC9gxg/q8gV1c0J9f/cngUGHFx8uh/m0/DAexQ6iJYqP
	 p9chgViV3xRdE/j5GTkcnt/q4sKRSSPbrQ9ZTT9qWQAN8QRcfbgfsv/phGBeT2f9wVRXP
	 FCIJ3mRy6fD8xFvt6RUvTL+WdHvghRLH6bxPOtlhQCoUQNzfEni9mpgg9tvpL8XdWvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796482542;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=IcYtEmC0retAyXIcOaLuAsX9AhWbFixr4zf5twufQps=;
	b=yqvWsmyvQ3mOjpL69g0ka8kKXFu/zlnzAZ7du2EDNPcWML/QPLYPX/cKQN/U+e2DP5yh
	 N4iylz25PaswHDGj5OcVIzLtiWc6FZ3zOSzTmL+24patvdDHjIGWep+OjxftG3sEbgLpe
	 cco8zfa8HbBFs5g6sjxWgfkc/UKLuxoxTk2ZZvtJiPOHl5pQnMR/y2Yb27XGK3E8ZKvFZ
	 6wJ0mt3cFPD4XfImhNfZZEH3agpsjfoJgCd/pjGZyYuDXvTzzD78BfAomhpp5P6GOKY9Y
	 l11kYX3EbhAIFDYnXQuYmaaYK87MXP55Hmf0E+BnmTJwFAbZQKdAUY6Gcp3Or/QAT2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i7VAhBzt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A8C4606A32F
	for <linux-rdma@vger.kernel.org>; Sat,  5 Dec 2026 14:55:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i7VAhBzt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B26E81F0092B;
	Sat,  5 Dec 2026 14:55:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796482541;
	bh=IcYtEmC0retAyXIcOaLuAsX9AhWbFixr4zf5twufQps=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i7VAhBztz8kPA55OwGD6tAXWHaG3jF3R9UpOHTRxp0rgsOoytJTPHexFghWFmk6o7
	 BbGGw4e1INpETdsCJHUVA3qQ47HoHPuTGRcC5ub66SZh4w3JYY2t12XMyR/c06AXBP
	 AkBcgMmR0fIzZR5JPrsK8BLXYLjm9p/z04cKWGrNNqj/u/eGtlBoaIpIdpLkqEdN5D
	 /EgKf5pvS0ARmovQnDccJxS7B9K3v60LG6O8UK5noG9ADxo1EychazKRZQik8sLEEK
	 LzNFegnswPnCqYI/6wmJENHMa9U59UV+GiXH/oxOYllUkfyRBomFivtV1ccbX1i08X
	 CgYRuFqwzw+LA==
Message-ID: <sashiko-outbox-251666@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] RDMA/iwpm: reject a port-mapper reply meant for
 another request type
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Wade" <danjwade95@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261205144111.8366-2-danjwade95@gmail.com>
References: <20261205144111.8366-1-danjwade95@gmail.com>
 <20261205144111.8366-2-danjwade95@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 14:55:41 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] RDMA/iwpm: missing kernel-doc @nl_op entry for
  iwpm_get_nlmsg_request()
--

commit f2b6abe4027924cd727a004c636c95f6fb0f0a7b
Author: Daniel Wade <danjwade95@gmail.com>

RDMA/iwpm: reject a port-mapper reply meant for another request type

This commit records the expected netlink op on each iWARP port-mapper
request and rejects replies whose op does not match.

> diff --git a/drivers/infiniband/core/iwpm_util.h b/drivers/infiniband/cor=
e/iwpm_util.h
> index d6fc8402158a3..d612d0fc2c173 100644
> --- a/drivers/infiniband/core/iwpm_util.h
> +++ b/drivers/infiniband/core/iwpm_util.h

[ ... ]

> @@ -103,7 +104,8 @@ struct iwpm_admin_data {
>   * otherwise returns NULL
>   */
>  struct iwpm_nlmsg_request *iwpm_get_nlmsg_request(__u32 nlmsg_seq,
> -						u8 nl_client, gfp_t gfp);
> +						u16 nl_op, u8 nl_client,
> +						gfp_t gfp);

[Severity: Low]
Should the kernel-doc comment for iwpm_get_nlmsg_request() also document
the new @nl_op parameter?  Documentation/driver-api/infiniband.rst
includes drivers/infiniband/core/iwpm_util.h via kernel-doc, so omitting
@nl_op introduces a kernel-doc warning on documentation and W=3D1 builds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205144111.8366=
-1-danjwade95@gmail.com?part=3D2
