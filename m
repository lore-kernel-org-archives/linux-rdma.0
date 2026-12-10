Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890819;
	b=5q4TkEKE67gCCD/MsvqqDyMlYUcHOQxG/X+H6zJ4opHN7uP8wbfYPd0rTndx2khappMd
	 qsRVAtzPP8lf0IsjwWYu3+e6VFANXZ6mMluMkvX0r6cGHnZDuROpCAzphPCW48fbkSeOu
	 jTHtn5TtP6FL6RwBwU9NwpTr2dIupaG6/52WQXS86U/7Fp/mDvbBvr7gVhcqZSuNlYDEv
	 UAbVMfyd9GojOXfyUhSqIs85DrrZdOzEjyMotJ0ctJfPrsoZlQhDf4QW53skZyu2p1fLU
	 74AevJi2LuF0VSQdbGOLRTknGvBCPAIItDtSEla8j3nLChMxy+ERrilYkk8flavMSpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890819;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=k+gOypo+oeCfUkCTswUDFMnZLwxDEeQOxXUDk/a4Wc8=;
	b=kaQUfd4g0Rb74so7UPhr6QUDMsgx0vSpHqpDQmpju3hHezTA3vmfv49cknXj2beI0MpC
	 LYvOICQioj68WGfB7TkQ/mo0ddlTYhJP93+O8H0A/gut82mMJ9TL0DB1qmKdbgQPjsKzg
	 LEU33wx0tmH6sXhSBF7F3byrfPbuCCTmDJRaFCAiQqiQ+ydPZM0RG9tUulYpIo4IS2/nV
	 hAeK6nnc9AYlB6rmgE+H+5O54RfFknd/uQmT7Uwh/Tqf8rz0QZH2clTquM0TmHf3s3nZp
	 A4A4+alC9x5sgXQ4N9CYSlXKCyXC4Ar6OWKcLgxHIrAFO1g6XNAX/dLlbbteLgUtiOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=XfXhUb2Z;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=ZmJuDIoU;
	arc=none smtp.remote-ip=104.30.0.229
Received: from a-ccj.cloudflare-email.net (a-ccj.cloudflare-email.net [104.30.0.229])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49537606A31A
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 08:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49537606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=XfXhUb2Z;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=ZmJuDIoU
DKIM2-Signature: i=1; m=1; t=1796890817; d=talkjune.com; mf=PGIxYXVqNTdu
	dG5hYmUyNGNwb2pvbmUydTdrazRta3pxcnN1aGN5eHhic2JocG1sY2p5M2FAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LXJkbWFAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:hzs1JXoVdyElmJ8WWXoCGsrMywxpEFTDGcl7ytHg32rHBfMXUCoi
	RpnEbMed5VmcOsJ8zYAVOk4/ukn6IbJo0Wm0PiKB2X+eJVIoqCwIXO8WtcH4VRAWT3MA9Ovl
	tnmR6GWLFhLvzRX+Q5aQ+XuaOlWbMevbjThn37qg+B+5Wpa3zPJKvau58ma2BVz4NZUhKRFn
	6tFWsYPhHj6uVIez6aZ+LsX4IwB7GSniSf+/kIzYuKQecJNmuki8Ia3q9UuMTd+zt3JYFOdB
	1nSxKMpRyYaaSqXbenURntym6IVrtXYfQ+wSbwK7Nc2N63+FRptRZN2pIDQYHTYwXd1xDWQa
	WA==;
Message-Instance: m=1; h=sha256:SyNGJPf28by0YkOCFBhVVaQPkj6BPzCCmDV0Lw92
	aQY=:XFtWhyD/Xb+y4BcoHhB1+ipeClw+sLugSDL8JutK4yk=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796890817; x=1797495617; bh=
	k+gOypo+oeCfUkCTswUDFMnZLwxDEeQOxXUDk/a4Wc8=; b=XfXhUb2ZJ2RqugefudTAw1gn5Mx
	MfOtnD9WVt7RO2/S7GRE2K9vnnJhNmseFWCpXEi0qbE/O0d45191ldzFGBMuadOoOs8dDqMlod8
	T8ng8NYn323HUN0pfFMzfj3rf2BrMcYd+Isv3EZ9sYqA1cpjaq9l5DspbVgwYs0CLb2afhr1Dwr
	AXMX9B2ct34fGibqAwIBHi4tPwWhD7pNFN3t4/+jSxIhmT2PQxjCgpyTUfNUn9MINxCU+lkTM5v
	Zh2dSy617RPcIjSRM956bVoEgGXSpl184ZwL23DwaIG9tA7I7lpqVbTmsINQMVEdrXhZ0EgGV6Y
	HjnltfuIh0llWkQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796890817; x=1797495617; bh=
	k+gOypo+oeCfUkCTswUDFMnZLwxDEeQOxXUDk/a4Wc8=; b=ZmJuDIoUCrzI6BT4OqpYwR1TfoM
	7np8Hy2q8jv1YX95YGIsUHFgs7BZU3JVsfbX02bW+/PHbDwVW1lMkjet+XrgoCJI7K4xcX+sVQ+
	iEKReqxBGFFsRbkxrqIVRceCf6vZ5mjo/16QxRRiric2bxBv/T0/HzxSJvNOQqGPnySPhPyILHk
	I1CwZXL+f51euTncb4+8SHvGry8nD1rezRmITQWY+Ao419NVX0DwX9obZmO9ZD6ZlUdVNpkOYdD
	lL0dsvVD2P/t+35vaoc1FY8nTa382XVOuvVbYlNt0FGu1ZqLmDMTvX0RS+pNm12r62pWBgNDfrp
	bQxF593DG32g7OA==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <AeNKJ93rUEoOmlxAbrw4ZjRHl8Zxomz2sPw7@talkjune.com>
Date: Thu, 10 Dec 2026 08:20:12 +0000
Subject: [PATCH v2 0/4] RDMA/rtrs-srv: bound what a client can make the
 server read and send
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
may ask for a reply of any length up to the chunk size, the chunks are
allocated without zeroing, and the READ header is read back from the
chunk, which the client can still write, when the request is answered.
A client can therefore make the server read up to 16 bytes behind a
chunk, and send back the part of a chunk that its request did not write,
which with init_on_alloc=3D0 holds data the pages had before.

Patch 1 makes the server answer a READ from a copy of its header. Patch 2
checks that the request header fits in the chunk. Patch 3 allocates the
chunks zeroed. Patch 4 rejects a READ whose descriptor is longer than the
data read. With init_on_alloc=3D1 patch 3 changes nothing; patch 4 still
stops replies longer than the data read.

Changes in v2 (v1 is
https://lore.kernel.org/linux-rdma/ADQwIcKbGOIdusHYunhWcRwvX5hHsbq2Nj8H@tal=
kjune.com/):
- Thanks to the Sashiko review of v1
  (https://sashiko.dev/#/patchset/ADQwIcKbGOIdusHYunhWcRwvX5hHsbq2Nj8H@talk=
june.com),
  which found two problems in it.
- The checks in v1 patches 1 and 3 looked at the READ header in the
  chunk, but the answer was built from the chunk again, and the client
  can write the chunk while the I/O is in flight (through the MR that
  another path of the session has on the same chunks; with
  always_invalidate=3DN through any path). It could set sg_cnt to 1 after
  the check and make rdma_write_sg() read a descriptor behind the chunk,
  or grow desc[0].len after the check. New patch 1 copies sg_cnt, the
  invalidate flag and desc[0] into struct rtrs_srv_op when the request is
  accepted and removes rd_msg; the checks of patches 2 and 4 look at the
  copy.
- The two new rejections in process_read() did not close the path. With
  always_invalidate that left the MR of the chunk invalidated with no
  answer coming, and a descriptor longer than max_chunk_size used to
  close the path through rdma_write_sg(). They close the path now, like
  the check in process_io_req(). The older returns in process_read() for
  sg_cnt > 1 and usr_len > off still do not; I left them alone as they
  are not part of this fix, and can change them too if you prefer.
- v1 patch 2 is unchanged and is now patch 3.

Sashiko's AI reviews of other people's June patches already described
the original defects, and I found no fix posted since. The unzeroed
chunks and the long descriptor are in its review of Zhenhao Wan's
"RDMA/rtrs-srv: Bound RDMA-Write length to chunk size in rdma_write_sg"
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
(2813277c2da4); rtrs-srv.c is the same in mainline (07aa4b02beee).
Before the series the tests fail with KASAN reports for the header
reads, an RDMA write built from the next page, a 131072-byte reply to a
512-byte READ and chunks full of old data. v1 still fails the two new
tests that rewrite the header of a request in flight (a KASAN report in
rdma_write_sg(), and a 131072-byte reply) and the checks that the path
is closed after a rejected request; with v2 all 12 tests pass, and
valid requests at the end of a chunk still work. The tests write the
chunk from the stand-in for the I/O instead of through a second path. I
have not tested with two real paths, on RDMA hardware or with rxe, or on
other architectures. The tests are not part of the series; I can send
them.

The IONOS "Misc patches for RTRS" series (Patchwork 1219713,
not-applicable) also changes process_read() and rdma_write_sg(). Its 8/9,
"Snapshot the READ request header instead of reusing it", is the same
idea as patch 1 here, and I used its field names for struct rtrs_srv_op.
If that series goes in first, patch 1 is not needed, and patches 2 and 4
need a small rebase on it (they conflict in process_read()), which I can
send.

Found and written with an LLM coding assistant.

Mar Dominguez (4):
  RDMA/rtrs-srv: answer a READ from a copy of its request header
  RDMA/rtrs-srv: check that an I/O request header fits in its chunk
  RDMA/rtrs-srv: zero the chunks when allocating them
  RDMA/rtrs-srv: do not send more than the read data to the client

 drivers/infiniband/ulp/rtrs/rtrs-srv.c | 68 +++++++++++++++++++-------
 drivers/infiniband/ulp/rtrs/rtrs-srv.h | 10 +++-
 2 files changed, 58 insertions(+), 20 deletions(-)


base-commit: 2813277c2da4f8fd3d25520aa4d6191512b21f72
--=20
2.53.0


