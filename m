Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987643;
	b=INqcPcjDLxHZJFnkam9ZngWeh3wT4wQPWe6yBafSXSjcw7Hex/qjs+OaIPPotdkCx/FR
	 h6H+OZ3SrLu08hWZg2MYCF8N7izggANjAB3xNtV7oNaDJGAQuAaBL/Z33E556sKCbZf5V
	 fkLt3ogngrT3uh+NHByWKhiGqxnpWkDD0u2taqUR2B5fFK43UB9uT/pTn/wo0+9EZNwZV
	 mkXDl2UinQWg11kDnB1YxLZusVb24iG+9vwN5im4JN5ioQZH96sf5qufKS77yFrLYlkUk
	 MH8FgjV9kbD8QI8T2vQRyE8nUa2z8/WchZAhczECJU/aRw3DYO9zxWGgjDO89x1EfZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987643;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8Lfv2+hMb5n1JaBRyP6drKDZJitfEdECSv8cw1ln/yA=;
	b=ARgxRvOIV2aHHlgL94eSZNR1mxdOoMOkqePgQmMS4/GenNXGeIQu2F9LZkW6LxNJJKVL
	 zZmmZBqK7Hldz1CBO1brkocyY/j8lMAerBeVyOLDHMAefbyexO1v+IfDxgqnmO5DvbUJ0
	 D6K10O7D3+rCgHNk2to+PhtJx57bMwTy9dK4ietCS53Xc43+IR6PNJluA/bXVngIUQMpu
	 uWKrYYsaVxKddBcXN4BVlKUVdLQKlsrIY38DZMGEYCCJ8/c4PxNSaJ1TovX06FWYCHfvS
	 9ev7nxOUPAKG2IDiVUSnxYty3XnyNB1STTTjRLf6TSCmmF/9nsXKo0BillTOOZ3N1Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDXOZdiZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46A40606A31D
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 11:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDXOZdiZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E8AC1F0092B;
	Fri, 11 Dec 2026 11:14:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987643;
	bh=8Lfv2+hMb5n1JaBRyP6drKDZJitfEdECSv8cw1ln/yA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=VDXOZdiZc6Knq/CZGvSNn0P88qItbR1jgO1tz/ElfQCTL0LC8hfEkq+EPJ3dQmDdQ
	 tVM2o5mbLr1OY9ObmU5IufRGszLmUv8au3He9AER3rfF50H3BdB1HIflQoIZMvmv1U
	 Lez1YMmJ4GcOBAnGF68v+L3I1XGsausd5JTsFmxzI/vyi0F13D2s5TnlWVXndeaoLI
	 gfiLrWG1SgjDVB4nZrLpVF0TCrhWdZD5jGR35qswOPxVjATJrXBU2OfDOuU85/OMwJ
	 cxEaEwWv1M/5sS8BLj1Y+6o0fnxaj55v7pgluGuRaMMDV0jziycU1q9zJwTPoZw62c
	 r32pm1/GSQFRw==
Message-ID: <sashiko-outbox-263236@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/5] RDMA/rtrs-srv: read the message type and usr_len
 of a request once
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mar Dominguez" <mar@talkjune.com>, linux-rdma@vger.kernel.org
In-Reply-To: <AsDlfqoKXJ04NI07cQ1cBpkv1OwSVRh6FYkE@talkjune.com>
References: <gHnUN3E8fESRXieaRIS32bg0oviaKyD8GSyB@talkjune.com>
 <AsDlfqoKXJ04NI07cQ1cBpkv1OwSVRh6FYkE@talkjune.com>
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
Date: Fri, 11 Dec 2026 11:14:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Critical] RDMA/rtrs-srv: unaligned READ_ONCE() in process_io_req()
  and process_write()
--

commit 7ddb54383601c046ce2c853486bc4e6e2d4fabb3
Author: Mar Dominguez <mar@talkjune.com>

RDMA/rtrs-srv: read the message type and usr_len of a request once

This commit changes process_write() and process_io_req() to load
req->usr_len and hdr->type using READ_ONCE() so the compiler cannot reload
them from the client-writable chunk after validation.

> diff --git a/drivers/infiniband/ulp/rtrs/rtrs-srv.c b/drivers/infiniband/=
ulp/rtrs/rtrs-srv.c
> index 0980682cfadf6..b48bbd80e2215 100644
> --- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
> +++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
> @@ -1141,7 +1141,7 @@ static void process_write(struct rtrs_srv_con *con,
>  			     rtrs_srv_state_str(srv_path->state));
>  		return;
>  	}
> -	usr_len =3D le16_to_cpu(req->usr_len);
> +	usr_len =3D le16_to_cpu(READ_ONCE(req->usr_len));
>  	if (usr_len > off) {
>  		pr_debug("rtrs-srv: Invalid usr_len %zu > off %u\n", usr_len, off);
>  		return;
> @@ -1189,7 +1189,7 @@ static void process_io_req(struct rtrs_srv_con *con=
, void *msg,
>  				   srv_path->dma_addr[id],
>  				   max_chunk_size, DMA_BIDIRECTIONAL);
>  	hdr =3D msg;
> -	type =3D le16_to_cpu(hdr->type);
> +	type =3D le16_to_cpu(READ_ONCE(hdr->type));
> =20
>  	switch (type) {
>  	case RTRS_MSG_WRITE:

[Severity: Critical]
Can these READ_ONCE() loads trigger a kernel alignment fault on arm64 when a
remote client sends an unaligned offset?

In rtrs_srv_rdma_done(), off is taken from the RDMA immediate payload and
only checked against max_chunk_size - sizeof(struct rtrs_msg_rdma_hdr)
without any alignment check before forming msg as
page_address(srv->chunks[msg_id]) + off.

On arm64 with CONFIG_LTO=3Dy, 2-byte READ_ONCE() emits ldarh/ldaprh instead=
 of
a plain load.  Those instructions fault on odd addresses and still fault on
16-byte-boundary crossings (such as off =3D 15 for hdr->type) even with
FEAT_LSE2.

Because do_alignment_fault() calls do_bad_area() on kernel faults rather th=
an
fixing them up, a remote peer can crash the server with a single
RTRS_IO_REQ_IMM packet.

Commit "RDMA/rtrs-srv: answer a READ from a copy of its request header"
earlier in this series has the same issue with 2-, 4-, and 8-byte READ_ONCE=
()
loads in process_read().

Either validate off alignment in rtrs_srv_rdma_done() if the protocol
requires aligned headers, or load the header fields with an unaligned-safe
single-read helper.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/gHnUN3E8fESRXieaRIS=
32bg0oviaKyD8GSyB@talkjune.com?part=3D5
