Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981548;
	b=z9OCUEAWdYycQ3vlc+Jv1uVpxPgIR5BQwRoG7oII+y+QWIp+7Spr39na0Vxiip5AI1mg
	 M/s8kdpOSzvmCIzjAZKRfRQhlRvQfUupSwhxWFYw1SeJgjYBBYCpXhjA2RQNWq/FPZ16i
	 rDk/Sa2HgLR3x1MP0cgZof2HJgAgmpXg8gSPIi/eicHYay7RXRVCJSD4J+x8X6CxTfD6e
	 MBOl4QEor5qIDuAc1QmUoC67dzikhHKmWpAbpzpTESSRXmToXJ8cNgq2fRW1uiAvf1Goz
	 yte2DnSVCNVQuwNIoiEM7Xn3oNrhQ//34ZBQX8QcTO20+Pyg5KHusiUGKBsuwUUNlsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981548;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=X036zXT5NNAjOXzBCNqLgHJ4w7NjwGGw+zr+Ux00c3k=;
	b=PKhWujUPFndOI54ecc5DuGal23pVWwMXh0E8Nw10wjjExL8vZkfwNK9GnmhFPJ24rgDE
	 p5UW9j9p4tJyrXneELoHiWu7fpKGZ8Rhus3mF43auuU81UA8FaN3+UGbB4MAibtWj4Sv7
	 5OSSZXo5gKUXuupzY3Q8FhDKxxQ7jT3GWaCSTnhECDFHuxMbKl/JkCsCY4I2Rhwj20ApH
	 W1l+wgGpGzc+d4LsEhIR80ui1eje6n8CG5+ppFtKmKp0CnF6Y19lEuCxTzC7M01rAioE1
	 B1waL6h4sOc+3BQBVs4gLa9g8+2YFHU1GziKoDOcE0t5/q5lmEa/g5+ZNpTQclpT8jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=A9T193Qc;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=hG6IUFBC;
	arc=none smtp.remote-ip=104.30.0.68
Received: from a-gi.cloudflare-email.net (a-gi.cloudflare-email.net [104.30.0.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5901606A327
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 09:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5901606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=A9T193Qc;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=hG6IUFBC
DKIM2-Signature: i=1; m=1; t=1796981547; d=talkjune.com; mf=PGIxYXVqNm1j
	NmJpdHNwNzNsc2czbmw2cG9jYTVxZWlxNnNwd2g3eGNycjZtanNuamJwcWFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LXJkbWFAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:Y6EJzc2eRnt1JKiaO8x6g8ZozbmLru3SgYXR73DscgWR52qJW57S
	j48ET6KTx41HcJl2EFU6cQ6/F5EwlbWz/d2YKL64kIg3IiCzQ3S/s8jgKIL4w2W5X7G01Pao
	HUKylVVZ4m6fd3MsXg3HWVWMr0qGzbci3p0ucqLtC+hs0w32Ru8uoid2fsUwgrUrKfxexSVl
	TtWeOHDyYtGh28GG0FyXmrhJFuawh8B2bnAR4jGtfYlfWkMGjDYL/OlUKLqqy5WSXkrQkWaL
	E3w6DPYV791USY0xtoao7jzuFQPRJmertUo7SeTeaaZtm5TnjNcqOQbbEwnYSIcPI68eNOYB
	kw==;
Message-Instance: m=1; h=sha256:U2yz4QNV+LVfBH3Q460PMVJxrOmNOfvW9GEyoFQZ
	MAA=:lEVHxYvbNZ1xfg0sOczwEINC/cZl2w5CXU8qiqWg5BY=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796981547; x=1797586347; bh=
	X036zXT5NNAjOXzBCNqLgHJ4w7NjwGGw+zr+Ux00c3k=; b=A9T193Qc6WGMqhGVDkQMc+4H7Wa
	1/J5viRFD4YrzqbEVzhopGxkjtOq5zEfAmxqW/ggQDKLbzmV0PsdxhuS1fPFVYHX+nmceNIWe5f
	Gx95uEkXxaI4HBcndl/UOEJGrx8bb7tZwCasserx0ifXFKWcRDlMC9tU5f5M6iqIy3YB7dC5ie1
	3lkCoJB170a50nuqj7QBeukD3yzzsaXW21OLcfSujlLHQ2wqzfd722R8zTdf91tn2UN37XFPKiK
	3WN+Q7dne9Ef4ZmQaTgjmAW4ghb0n+enTsI+tl/+Sivm+/81SGckSmpoUrMCKvhdfHvPqcoA+2B
	uN6MMAr/7bRbTag==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796981547; x=1797586347; bh=
	X036zXT5NNAjOXzBCNqLgHJ4w7NjwGGw+zr+Ux00c3k=; b=hG6IUFBCJZ2LbzwFYRJ98uVyllj
	Y3GhCsbNrJvUHcIqBsz6hOjyhLkkRli35WS6FEnwFTYduq9SfbUzDBp6dR7Bw7gYaSd0u2K3sMM
	BsExfWLTYpY0zkR+6b84W11UCT/qCSuWK2SW5X8GWGDy+0F729bfy6PvkuWCrjNRYCxlMNuHDF9
	C8SzN+am984FeVInb4qQIogFIj1hDrKXWIJpr/QiUS3RMFXC/LuuvRJduSI3RlaidRT0+D3NAtA
	g/SV3y95VwM0Y1vLx1n5mx7SDgk3Z5pz1TaA4VsPYAlP9Nx/mDY8liYQHM4MclGK5i0Sd2ITZK3
	7q+eWnB7hokEiPg==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <gHnUN3E8fESRXieaRIS32bg0oviaKyD8GSyB@talkjune.com>
Date: Fri, 11 Dec 2026 09:32:19 +0000
Subject: [PATCH v3 0/5] RDMA/rtrs-srv: bound what a client can make the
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
data read. Patch 5 reads the message type and the usr_len of a WRITE from
the chunk once. With init_on_alloc=3D1 patch 3 changes nothing; patch 4
still stops replies longer than the data read.

Changes in v3 (v2 is
https://lore.kernel.org/linux-rdma/AeNKJ93rUEoOmlxAbrw4ZjRHl8Zxomz2sPw7@tal=
kjune.com/):
- Thanks to the Sashiko review of v2
  (https://sashiko.dev/#/patchset/AeNKJ93rUEoOmlxAbrw4ZjRHl8Zxomz2sPw7@talk=
june.com),
  which pointed out that process_read() read desc[0] and usr_len from the
  chunk with plain loads, so that the compiler may load them again after
  they have been checked, and that process_write() has the same plain
  load of usr_len.
- Patch 1 reads desc[0].addr, .key and .len and usr_len with READ_ONCE()
  too, like it already did for sg_cnt and the flags, so that patch 4
  checks the length that is later used.
- New patch 5 does the same for usr_len in process_write() and for the
  message type in process_io_req(). It is hardening and has no test that
  fails without it, so it has no Fixes: and no Cc: stable.
- Patch 2 is rebased on the new patch 1; patches 3 and 4 are unchanged.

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
is closed after a rejected request; with v3 all 12 tests pass, and
valid requests at the end of a chunk still work. The READ_ONCE() changes
(patch 5 and part of patch 1) are not covered by a test that fails
without them. The tests write the chunk from the stand-in for the I/O
instead of through a second path. I have not tested with two real paths,
on RDMA hardware or with rxe, or on other architectures. The tests are
not part of the series; I can send them.

The IONOS "Misc patches for RTRS" series (Patchwork 1219713,
not-applicable) also changes process_read() and rdma_write_sg(). Its 8/9,
"Snapshot the READ request header instead of reusing it", is the same
idea as patch 1 here, and I used its field names for struct rtrs_srv_op.
If that series goes in first, patch 1 is only needed for its READ_ONCE()
reads of the header, which would go into that snapshot, and patches 2 and
4 need a small rebase on it (they conflict in process_read()), which I
can send. Patches 3 and 5 apply on top of its 4/9 and 8/9 as they are.

Found and written with an LLM coding assistant.

Mar Dominguez (5):
  RDMA/rtrs-srv: answer a READ from a copy of its request header
  RDMA/rtrs-srv: check that an I/O request header fits in its chunk
  RDMA/rtrs-srv: zero the chunks when allocating them
  RDMA/rtrs-srv: do not send more than the read data to the client
  RDMA/rtrs-srv: read the message type and usr_len of a request once

 drivers/infiniband/ulp/rtrs/rtrs-srv.c | 77 ++++++++++++++++++--------
 drivers/infiniband/ulp/rtrs/rtrs-srv.h | 10 +++-
 2 files changed, 64 insertions(+), 23 deletions(-)


base-commit: 2813277c2da4f8fd3d25520aa4d6191512b21f72
--=20
2.53.0


