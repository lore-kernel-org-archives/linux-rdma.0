Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984605;
	b=AGJGeSP88CdjlziO5XSt75Byiz0/4Qhhu1+AORfi6/FeuRUWZJBYJx1bWPbUZMtZi1oL
	 h9/giIFTf6S7F7NylPHyoAjzkFwTPRX+Pw7194oK+2XlYYw2ofahVYRURI0SAsbh7Rflh
	 DQEViwvVvqW4ls9E9rTlsHgoWTl6ubj6+mCr/H0hB38/L5G631sz7z0opiabCf3KBr1l6
	 9pNZFUj70FOK7Y7q0azUaeoKmcNcr3LEDO5qRE2JepDAj67/PGfUGQNqeLr6EB/ZDeIoy
	 lVIBbCbJSUxugr2vCWi4+jRYPuyU/YzvLoz/D61cVYxd6KHHW13iOD2oKFrDG6EdNqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984605;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SpEvIc/gbD3wnqNtUpu8hIyvCC8AOYTt+jwvPiAGGU0=;
	b=fJCIebJ00nOj2Pqqgve6DzFaoj7n/MvQr0BSTrGmdlhaHSWQz0Xf1OlgIdTFb5IVFzbg
	 4uzy07eZnvuLzUr8PrcpEn2z2sDkN9RTjT/rbalMog9ldc6esxQLEgp+R/4ABc7qe5EfQ
	 2/eif4vRhR1W05S6CnMFV0w4BfRxWmwGrrJKzsGFNcHn/WGp+xaMrCojo59uKXIskrTAj
	 0JxV7AGz5V+KwEgUYOrw/5zv8GmxOQA1RI83AsvfMK1nqqpap9rC8EEL07b3AdwpYXoL4
	 LbWDojfq52ZaRhZlxrRNd+IhOXGSckHjkcjQAxkw7QcLo/ebtpbSzm071IFcocdGXng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4rt0DIT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B56606A31D
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 10:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4rt0DIT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80BE41F0093B;
	Fri, 11 Dec 2026 10:23:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984605;
	bh=SpEvIc/gbD3wnqNtUpu8hIyvCC8AOYTt+jwvPiAGGU0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=n4rt0DITcEj99Her8mjQGhyQUWKuB3ktG3jMVF8ewRl1ETtuRCBFyPnO5ekTt5eMp
	 VHnGdQv786iEKqMzx81fnUASNN1jHWo7yuUCOgP0hVLfb54eS9nT5kLn9ga+WtNk9I
	 CMxk81x+nH029vpMtcHhbC3v3xRLyE31Od8P3fu4IsRNX3RL1uCG71WRbIuGSB+eQa
	 gqcDZ0H3+Gn+3cDRUBB+cCiNdY6EaLufghDBdN1kquBt8AI4dZD7axDTkeTp4i7BfZ
	 csqCaUPBT85hGItFatpy0spybl3iYm4dLeoa0sna87eAsOxtmw6UWYZp1j5W2RLKHU
	 33F6ebGc1LdUQ==
Message-ID: <sashiko-outbox-263079@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/5] RDMA/rtrs-srv: answer a READ from a copy of its
 request header
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mar Dominguez" <mar@talkjune.com>, linux-rdma@vger.kernel.org
In-Reply-To: <dO37JApqgQNwJXVuMAcBbHyxTs6frWJbeI1c@talkjune.com>
References: <gHnUN3E8fESRXieaRIS32bg0oviaKyD8GSyB@talkjune.com>
 <dO37JApqgQNwJXVuMAcBbHyxTs6frWJbeI1c@talkjune.com>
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
Date: Fri, 11 Dec 2026 10:23:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] RDMA/rtrs-srv: unaligned READ_ONCE() in process_read() faults
  on arm64 LTO
--

commit bf8a587f9016dd319ba02bfa07837e3631feebdd
Author: Mar Dominguez <mar@talkjune.com>

RDMA/rtrs-srv: answer a READ from a copy of its request header

This commit copies the READ request header fields into struct rtrs_srv_op
in process_read() using READ_ONCE() and removes id->rd_msg so the
completion path does not re-read the client-writable chunk.

> diff --git a/drivers/infiniband/ulp/rtrs/rtrs-srv.c b/drivers/infiniband/=
ulp/rtrs/rtrs-srv.c
> index 5314599d29fe1..8fdd1ec3001ef 100644
> --- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
> +++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c

[ ... ]

> @@ -1055,12 +1053,23 @@ static void process_read(struct rtrs_srv_con *con,
>  			     rtrs_srv_state_str(srv_path->state));
>  		return;
>  	}
> -	if (msg->sg_cnt !=3D 1 && msg->sg_cnt !=3D 0) {
> +	/*
> +	 * The client can rewrite the chunk until we have answered, so read
> +	 * each field of the header once and work on that copy from here on.
> +	 */
> +	sg_cnt =3D le16_to_cpu(READ_ONCE(msg->sg_cnt));
> +	need_inval =3D le16_to_cpu(READ_ONCE(msg->flags)) & RTRS_MSG_NEED_INVAL=
_F;
> +	if (sg_cnt > 1) {
>  		rtrs_err_rl(s,
>  			    "Processing read request failed, invalid message\n");
>  		return;
>  	}
> -	usr_len =3D le16_to_cpu(msg->usr_len);
> +	if (sg_cnt) {
> +		desc.addr =3D READ_ONCE(msg->desc[0].addr);
> +		desc.key =3D READ_ONCE(msg->desc[0].key);
> +		desc.len =3D READ_ONCE(msg->desc[0].len);
> +	}
> +	usr_len =3D le16_to_cpu(READ_ONCE(msg->usr_len));

[Severity: High]
Can these READ_ONCE() loads on msg cause an alignment fault on arm64
CONFIG_LTO=3Dy kernels?

rtrs_srv_rdma_done() extracts the byte offset off from the remote RDMA
immediate payload without checking alignment before passing
page_address(srv->chunks[msg_id]) + off as msg.

On arm64 with CONFIG_LTO=3Dy, READ_ONCE() emits ldar/ldapr instructions that
require natural alignment and trigger an unhandled kernel alignment fault
in do_alignment_fault().  A connected peer sending RTRS_IO_REQ_IMM with an
unaligned offset such as off =3D 1 can crash the server in CQ context.

Validating that off is aligned before dereferencing msg, or copying the
header bytes with memcpy() and a barrier() instead of READ_ONCE() on the
unaligned pointer, would avoid the fault.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/gHnUN3E8fESRXieaRIS=
32bg0oviaKyD8GSyB@talkjune.com?part=3D1
