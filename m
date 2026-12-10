Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886917;
	b=3WliSV19KF0KmxZ/wZvKm5PelCNP9km0sqh4dzm3SphckOefe2gT0D2lWs0vCxB2g8cD
	 nXD2pC5lzMhFIdnUQ7RuPAy0nndvdPSuCCTUorTTJW7QQ9bVkJClfHzSjlbD0WFMgf4XN
	 Wsc5HuqNUFe6YEYeSZGMkCyxOYYXonzaEOlrY+B2nvm/CSymMsZxiUyuBf3J2+xqh1J1N
	 yoZrLz0hjTcpAKR1Nt1UpWluJMeMaz06VJAR5deaWYRl25t2aDpEduP/Izpj3tmnadw9E
	 eS8gQN9PMEGO4b7eRmkdeCyWjyvCSRKNjcbBJAAtEtHGSYhd2+WYI2AAOaZeTg1BhWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886917;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QEPlCVIFD5VLFHLKu8l9h2F8/psOT8XgN/VT2bA0Vi8=;
	b=tW+j36ewxMOGaoWxeI3i5eJjV4XS7G3G7vGoj6Y51Vr3MV1Hc5YQUuODSnW29JkQPXn3
	 nOEKakZSUAfaKeZLmPuuBWXMvdy6cNEM93tpAXjKkIY8RpOveXKJcdowN0uoLFTKspUph
	 Gx60us1t8RjfshFltDoba1q3oEzjr3nJUI9n//xwXB+h//inHQWwMuXbA3v4WM5QIpeAN
	 tJap2/jnoF7gV8ZodjmsqaalPFFw+0/j/vkgni8v6xy/IS6PNSNmlIodedrkgk9bhAEBx
	 PEIz7J4lQfMVx7KXlQwNBDuMhP4Skbncn2pgT2AFsato+3dDxCVqVpveAf2Y6k4xJBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=BQpP8FbT;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=JTFgypDt;
	arc=none smtp.remote-ip=104.30.0.229
Received: from a-ccj.cloudflare-email.net (a-ccj.cloudflare-email.net [104.30.0.229])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C3E606A327
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 07:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34C3E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=BQpP8FbT;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=JTFgypDt
DKIM2-Signature: i=1; m=1; t=1796886916; d=talkjune.com; mf=PGIxYXVqNWxy
	dGRkbTdhd2p5d2RzMzJ3Njc2ZTZtc25pdzJsdXlsMzRoeXhkaXBkcTVzcnFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LXJkbWFAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:RGR+sRoDTjOZwvUcbxvIZQvUWjnar1X0E/3sStoa6VYrXOb9J3C1
	mVS4WIbKpg4s4PyYa7ez+h/lNcKnwuwvZHBmzacz76a1XxcoKJYbmXQghvmMwDXerGeIQ3L0
	517OE1uP//8F8ZwQvUK+E7+1DG3Q+Zvznjz0mywMIaHyOMj5H9H41b9QEkQomLVvbO/X3TdS
	pIt/QEvxZdJx+VUl+b8HZUrVyQyFf3i4Yu3UR/q0O0bI4weuYB4xL7OfvDQlt686jY9kSDBn
	DC7SJAY6e6xrBBvUfbwCOv0Cc4pPpBEY3PLCl26PQ9MN4gk7BbsIrfQu8aJ244PKCNotCUH7
	Mw==;
Message-Instance: m=1; h=sha256:D/ml0T2bSQs4gqNgemk7xE7YlZ40exWvvlxlWfZJ
	XQ0=:1cueyQCvvU4taKiK9Eslc46yGEQxEXFxlOoPgdes99c=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796886916; x=1797491716; bh=
	QEPlCVIFD5VLFHLKu8l9h2F8/psOT8XgN/VT2bA0Vi8=; b=BQpP8FbTM2fnCLa8QKk999bMV0k
	UY3P88Jgb3VNFKFI4HEJGu2t+Xhc0OChZVlRpwKAqz01FAPygKtjI/xUUKTOOOLPlvW2hlPcBKY
	bslEMJmXaLxWWN6UyX+H0w/7+O6ngIR53sX4GDvVk/Ardts3bxR3lh7SZxUu6LrSj3voOD0bMlq
	eUrZ0F4WpqFuN/u8XBxKaO+kvoXBW1C9Hca9s1cP0BWCtwswxVXw0zX6R5nGImQkhR5WNGkiGLv
	Clg10msSyEp9SheO/8RzgS09itLRNOZwSCXORFte1PXg7LZarA9/PVWU6/P979tTxoVOosLMvV5
	CXQyNcl23Wq+K1Q==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796886916; x=1797491716; bh=
	QEPlCVIFD5VLFHLKu8l9h2F8/psOT8XgN/VT2bA0Vi8=; b=JTFgypDtAgyb/WOonX7Ts0XlkXh
	N4AHOfngKkSZxL/obQ6m7scWBvP+2dITlmtV9y8Cl+Hjsl4d2yX8eItw6l6cDIFrnXpKugEUApT
	zZpiN8MShrY/xgSpNJ4AQAtui2tCqaGUxHZWdYIhiWugm64h2OKyOZPMIomdIhJCXAv+TbEX5qV
	QEWeJXY0FkPU79CgeknLGzbLPSmXoBa1adMe3FXgfPD/uweOAFElQ2CgagfvHFHk5C0crOAE7ol
	UhwF2xDrviUtVNki9IYTlX3BZ+CLgVz29HuqWOkeAiDY5CDdhrYSVpZmscqy/FpT9/B/fK4jc3s
	emw3DKcPV9nfQpw==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <ADQwIcKbGOIdusHYunhWcRwvX5hHsbq2Nj8H@talkjune.com>
Date: Thu, 10 Dec 2026 07:15:10 +0000
Subject: [PATCH 0/3] RDMA/rtrs-srv: bound what a client can make the server
 read and send
To: "Md. Haris Iqbal" <haris.iqbal@ionos.com>, "Jack Wang" <jinpu.wang@ionos.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Leon Romanovsky" <leon@kernel.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

rtrs_srv_rdma_done() accepts any header offset inside a chunk, a READ
may ask for a reply of any length up to the chunk size, and the chunks
are allocated without zeroing. A client can therefore make the server
read up to 16 bytes behind a chunk, and send back the part of a chunk
that its request did not write, which with init_on_alloc=3D0 holds data
the pages had before.

Patch 1 checks that the request header fits in the chunk. Patch 2
allocates the chunks zeroed. Patch 3 rejects a READ whose descriptor is
longer than the data read. With init_on_alloc=3D1 patch 2 changes
nothing; patch 3 still stops replies longer than the data read.

Sashiko's AI reviews of other people's June patches already described
both defects, and I found no fix posted since. The unzeroed chunks and
the long descriptor are in its review of Zhenhao Wan's "RDMA/rtrs-srv:
Bound RDMA-Write length to chunk size in rdma_write_sg"
(https://sashiko.dev/#/patchset/20260612-master-v1-1-70cde5c6fdc9@gmail.com=
),
the header past the end of the chunk in its reviews of Aurelien
Desbrieres' "RDMA/rtrs-srv: Fix integer underflow in process_read and
process_write"
(https://sashiko.dev/#/patchset/20260608134802.5019-1-aurelien@hackers.camp)
and of Zhenhao Wan's usr_len patch
(https://sashiko.dev/#/patchset/20260617-rtrs-srv-usr-len-underflow-v1-1-94=
2e6414150a@gmail.com).

Tested with KUnit tests that include the unmodified rtrs-srv.c and use a
stand-in ib_device (x86_64, KASAN, init_on_alloc=3D0), on rdma for-next
(6e7e8305f4d2); rtrs-srv.c is the same in mainline (007722b8211f). Before
the series the tests fail with KASAN reports for the header reads, an
RDMA write built from the next page, a 131072-byte reply to a 512-byte
READ and chunks full of old data; with it they pass, and valid requests
at the end of a chunk still work. I have not tested on RDMA hardware or
with rxe, or on other architectures. The tests are not part of the
series; I can send them.

Haris Iqbal's "Misc patches for RTRS" series (Patchwork 1219713) also
changes process_read() and rdma_write_sg(). Patches 1 and 2 still apply
on top of its 4/9 and 8/9; patch 3 needs a small rebase there, which I
can send if that series goes in first.

Found and written with an LLM coding assistant.

Mar Dominguez (3):
  RDMA/rtrs-srv: check that an I/O request header fits in its chunk
  RDMA/rtrs-srv: zero the chunks when allocating them
  RDMA/rtrs-srv: do not send more than the read data to the client

 drivers/infiniband/ulp/rtrs/rtrs-srv.c | 28 +++++++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)


base-commit: 6e7e8305f4d2abbb7e6207d1590645c0b0d915f4
--=20
2.53.0


