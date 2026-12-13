Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797175961;
	b=IiCvpust1/PkD110Chh1SISzkKt38cqlh/XHJy+3hO1TjnerpKc2Qx+XLMjzsrjQPVci
	 CrCmDOcj4dCv4p4LXKD8CgwPp0WdxfUQYhwWFBK+e3PgWtCxvE0ID6GC+jAK3pDYcNkHr
	 mT9aFsPUX1RUYmloa/1DS4oJyeM6+XkM9lrcPddvBgf6o1VO+cFM6NVpzgHimNEHdcvLE
	 THO/rjnXmqVvAnzd2BsMGCPzjsNqPr7OT09nK4dRV102KyyFB+HFS5eiXcfcbiOSUBWnQ
	 eejdpxTbBjAVVyhkMxiMMQCP1vLiBAJjKgOl3VHShYDxUzsPOa1IrwYEeabog9l2IDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175961;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yKlk1aHB3vegU/URMUde+cPrLZXjSv7VKWb2orBJKCU=;
	b=ug/+g76gxeWBwNM6cthZeHf0wnvvCDNw6DXKq6Unt4NoO25NqIVy3HpxECjzkpj1mRwO
	 O/x3n2JTzih+W7YWZMV0rRTxHl13s5yR+F7O98z5kME3l5cEtDeKflFAkZWCRzWkuQQcV
	 f+MCpwL3Ut44Cxpm97LJMDjFH8U4Y/bpzrcrHrm+onIzPZKVlVydnZNGqHPfZZ+gEPS0L
	 88T4zI7tR4iP8w8fS1x4COsLGXsHH2PczAyl5cG5VQXjAhgHJaFD5/3I8wWTEXPp+6z7s
	 AWuNyBbC6OhKMlH7AwTiwZSPb4WxO+PEqDioSMjWeZBfO6Jhm3O3OwWBJlaWMryxTmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d/+E9XaJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C609606A32D
	for <linux-rdma@vger.kernel.org>; Sun, 13 Dec 2026 15:32:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d/+E9XaJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E651F1F01562;
	Sun, 13 Dec 2026 15:32:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797175961;
	bh=yKlk1aHB3vegU/URMUde+cPrLZXjSv7VKWb2orBJKCU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=d/+E9XaJl+LzNAnR5Nb/hY2DBUbN2TeyXZ7jKgzpwix9BAOjw2CDAoCgloh/pB79v
	 EsqR86Ky1CCiKjw9vVBd9Acdhm88Jbi5YqEQ8zgKocMXBKNEDHmqlaO1G+U3AgyjhI
	 yQ/sKVJHZiruv84TVT/1u7PALfj7ZmDFqlY08GAGGMQvAGEyb4Rzjqm5VnT63fi0do
	 AcjXP/Ce+ICOfSfRWe/etWHsF0Olnbr63a9gq8K28rLq+Fo/w2OY0MMR0S+1ytJ4TH
	 qnKqU1XYHbIycmMmag6COkqzFPOHcvRTmqgO3vMIKmrvsgeL+QUMsfbEPoCAglqzS5
	 ar0khOj8ryhaA==
Message-ID: <sashiko-outbox-266893@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/1] RDMA/cma: Don't write the CMA header for AF_IB
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yoav Cohen" <yoav@nvidia.com>, linux-rdma@vger.kernel.org
In-Reply-To: <20261213152239.13928-2-yoav@nvidia.com>
References: <20261213152239.13928-1-yoav@nvidia.com>
 <20261213152239.13928-2-yoav@nvidia.com>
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
Date: Sun, 13 Dec 2026 15:32:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] RDMA/cma: AF_IB RX rejects non-zero private data after skipping
  CMA_VERSION
--

commit 3e48c0be8189301932c4da683b669d990c0b167b
Author: Yoav Cohen <yoav@nvidia.com>

RDMA/cma: Don't write the CMA header for AF_IB

This commit returns early from cma_format_hdr() when the address family is
AF_IB so it no longer overwrites the first byte of AF_IB private data with
CMA_VERSION.

> diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
> index 337a49d1acf72..0da1dbc3a987e 100644
> --- a/drivers/infiniband/core/cma.c
> +++ b/drivers/infiniband/core/cma.c
> @@ -4223,6 +4223,9 @@ static int cma_format_hdr(void *hdr, struct rdma_id=
_private *id_priv)
>  {
>  	struct cma_hdr *cma_hdr;
> =20
> +	if (cma_family(id_priv) =3D=3D AF_IB)
> +		return 0;
> +
>  	cma_hdr =3D hdr;
>  	cma_hdr->cma_version =3D CMA_VERSION;
>  	if (cma_family(id_priv) =3D=3D AF_INET) {

[Severity: High]
Will this cause AF_IB connections with a non-zero first byte of private data
to be rejected on the passive side?

On receive, cma_ib_req_handler() -> cma_ib_id_from_event() ->
cma_get_net_dev() -> cma_save_ip_info() unconditionally parses
ib_event->private_data as struct cma_hdr before looking up the listener:

drivers/infiniband/core/cma.c:cma_save_ip_info() {
	...
	hdr =3D ib_event->private_data;
	if (hdr->cma_version !=3D CMA_VERSION)
		return -EINVAL;
	...
}

drivers/infiniband/core/cma.c:cma_ib_id_from_event() {
	...
	*net_dev =3D cma_get_net_dev(ib_event, req);
	if (IS_ERR(*net_dev)) {
		if (PTR_ERR(*net_dev) =3D=3D -EAFNOSUPPORT) {
			/* Assuming the protocol is AF_IB */
			*net_dev =3D NULL;
		} else {
			return ERR_CAST(*net_dev);
		}
	}
	...
}

Previously, overwriting byte 0 with CMA_VERSION (0) let Linux-to-Linux AF_IB
requests pass the version check and fall back to AF_IB via -EAFNOSUPPORT.
With this patch, any non-zero first byte makes cma_save_ip_info() return
-EINVAL, so cma_ib_id_from_event() aborts and IB CM rejects the request
against both patched and unpatched Linux servers.

Parsing opaque AF_IB private data as struct cma_hdr before listener lookup
also misclassifies payloads whose first byte is 0 and upper nibble of byte 1
is 4 or 6 as IPv4 or IPv6 CMA headers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213152239.1392=
8-1-yoav@nvidia.com?part=3D1
