Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241423;
	b=VmcwkM+zKF5sp3ApyOtNuA9eozwC2LclTUjMneowIK/2ANMCxf+XwjOF57YYPC0D5s4k
	 WPGGFztdkqRXHLWQhzRxF8w4XkguwMKI18TLTFfoHaoqOG7ElmbLpqxglRq/KSTGHCahM
	 ClD56Mum99rL4s8IKFqFxVynbxcUYq/rpegZqwxCbLEIjQPmut1HfeRn+tBNKyFxgOkhr
	 fXt849slBH7MhLMMEfCrFwzONSprq4qAWOFoBsPqYxFkXQqH4WUjOcUDU4n+0HsxaT0/B
	 q5n/IAR2uW2ys8t9F4EvBoiLUajt/+GNrtZbq+jzX1C0RqTWqUnTIl5rUOGJcds0uUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241423;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uAQ3J/YT0kXrqkxCOm5PK83062Nx1/gqrTsZzPBdSX8=;
	b=oK9yPKO8f0efuzrux13eUdKtn2M6i+Y4XSqUf3f/cpRKpMWkEYkW9WlDtKYg69LKlwMo
	 IBbAiV+Ga4DVPsT1wfROXr7lVMOxOEA1YLAgeWY9QUSJpZw4W03Swr3W4vaDDCB5w1voh
	 1AUh+Jh8FRG4ActjyfMDBCWBNyKLcjS8iSPnsF9wpkVxdDIEk+uMAmwS2pl5QjaESnP6X
	 rcYzmtlep7pNky30+tcKE0Q6zU0G6ZneG8JZVqKoBoawQIVK6A7N8Lph4c7z7/x2hf4iC
	 MWdf1RcVeSOWObPIZtP+i0GChQtWEN2X1Qh2bNlqRmnzz+mJU/9cZkb8YWQugfDWJXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=N6RSr7aX;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=brXtgBpe;
	arc=none smtp.remote-ip=104.30.0.203
Received: from a-cad.cloudflare-email.net (a-cad.cloudflare-email.net [104.30.0.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330A4606A329
	for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 09:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 330A4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=N6RSr7aX;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=brXtgBpe
DKIM2-Signature: i=1; m=1; t=1797241423; d=talkjune.com; mf=PGIxYXVrYnFp
	cnZqam93YnAydTZnbzZnbndtbGR6amV5czVrMm02Mm91am96NDRtbHRuNGFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LXJkbWFAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:K8BW0ODS48/e4Z3iMDLseueeYRCmIS1uEOXMCBcyzhry1UDZG0rj
	hEFyxYYCqRZpR2EXFuiI1OhL4Kw4CW7rmpT/76nPvRyTBaXXrEiwO+BhS7twFueCw6nVUI8k
	FXxtWzcJOH4BhRpBoQ3BoVUtC0A88x/GNmlxynm26FZHxa8UBiAbrcacCLWDtOhWq7HoxZFp
	9wncPAOPTIO32AaLRZoe4OHCSUDKMgBoKt4+LizVnCd+CPc31snDCwEJtQ/nHSkldls/LSoS
	7Lohn5AA6x75nkkDHUD1Sk2DTZhcEWhU3Ql3Kpo6laOJjxtCqdXCGbVKvOdhiqD5fJkxjay+
	8Q==;
Message-Instance: m=1; h=sha256:6bOZJDmsTnRvvBrhDX2fLmUt3Xb0TL0Fbnu1Db1X
	K10=:7f4L9Ig6ZBNsBJM8V9k55W97N2+U0nKPLcXpnQSRCGc=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1797241423; x=1797846223; bh=
	uAQ3J/YT0kXrqkxCOm5PK83062Nx1/gqrTsZzPBdSX8=; b=N6RSr7aXkF6BSLs8c/bcukYyXmA
	M4dnou12aqV2wPd42xK1C7d5xt+HGe6firkY24ONk+u61kc0b67UOyX5wyzPqubd2AmY/Dh0aat
	I1+Mnpxipu116/dTqC9KWBql31tnJRJx1kTI16mNy9rAsjVNEMKd6wdZ3/aCH/mrffz2Xge0qZn
	BMpn1XD2S48FgReWkgYLNK0PmyEsd4R+wtyVKqgX9OMHZ3BKyhh5b+iiVkcmH4dXMtxM8QDXm78
	+udkp++mAhkjHadBkovHMiAyofjgHjVXShXQpm7RvzrT4TLYDScRouEmVaQ85pq11QMlO+Vva5i
	tDYshSw8gJFdf7Q==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1797241423; x=1797846223; bh=
	uAQ3J/YT0kXrqkxCOm5PK83062Nx1/gqrTsZzPBdSX8=; b=brXtgBpesshpjCPUAOA3AExQUOi
	FxzE6fYUK8+Ilu7gjZvtcTiylxYBxqJdngetg1zrD5Bw9ycNylw6N8EoD4SwJfD7D377PN/clV1
	Y6or44T1GIdLRItGiXLyJvAAU2yLIJ8dns7PtbWy1stWx5+kf2aoA4iS7iDmpA0nQY74Z7Da9YP
	sxgwDY2d17B1JbKRjalGEGrCBCtlyz1hGw/IhkF6mhXikSjkIvu+rvGdaM9hpksUqUcG3DXInVS
	RSGEokuQ4mH+02NIrlj4Qh76xKa0kliPn2es+viLq0nlMXM6J8C+5GUazqzWSCcdTEwQLevs2Bj
	c6bHTFP/LKvFiMw==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <3iBBH62KYrFKf9tXYmDidzW9ebnzb9pv1viO@talkjune.com>
Date: Mon, 14 Dec 2026 09:43:40 +0000
Subject: [PATCH v4 2/5] RDMA/rtrs-srv: check that an I/O request header fits
 in its chunk
To: "Md. Haris Iqbal" <haris.iqbal@ionos.com>, "Jack Wang" <jinpu.wang@ionos.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Leon Romanovsky" <leon@kernel.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <zmpgofQkCOtOIrcT7sR8l11xAqG8ktqrwjRI@talkjune.com>
References: <zmpgofQkCOtOIrcT7sR8l11xAqG8ktqrwjRI@talkjune.com>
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

rtrs_srv_rdma_done() takes the offset of an I/O request header in the
chunk from the immediate data sent by the client and only checks it
against the chunk size:

	if (msg_id >=3D srv->queue_depth || off >=3D max_chunk_size)

so the header may start in the last byte of the chunk. From there
process_io_req() reads the 2-byte message type, process_write() the
4-byte struct rtrs_msg_rdma_write and process_read() the 8-byte struct
rtrs_msg_rdma_read, and for a READ with one descriptor process_read()
copies the 16-byte desc[0] behind it. All of these reads can run past
the end of srv->chunks[msg_id] into the page that follows it, and a
descriptor read from there supplies the remote address, rkey and length
of the RDMA write, or the rkey of the SEND_WITH_INV, that the server
sends back to the client.

Check that the message type fits at the offset in rtrs_srv_rdma_done(),
that the header of that type fits in process_io_req(), and that the
descriptor of a READ fits in process_read(), each before anything of it
is read. A request that fails a check closes the path: with
always_invalidate the MR of the chunk is already invalidated by the time
process_read() runs, so no answer would follow.

A KUnit test with a stand-in ib_device (x86_64, KASAN, the page after
the chunk poisoned, hence "use-after-free") sends a request whose type
starts in the last byte of the chunk (the kt_* frames are the test's):

  BUG: KASAN: use-after-free in process_io_req+0xc8/0x830
  Read of size 2 at addr ffff88800261ffff by task kunit_try_catch/46

  Call Trace:
   <TASK>
   dump_stack_lvl+0x3f/0x50
   print_report+0xcd/0x620
   kasan_report+0xd9/0x110
   process_io_req+0xc8/0x830
   kt_post_send+0x287/0x2f0
   rtrs_srv_rdma_done+0x2a8/0x650
   kt_send_io_req.constprop.0+0xbe/0x140
   kt_hdr_tail_kasan+0x18c/0x280
   kunit_try_run_case+0x129/0x290
   kunit_generic_run_threadfn_adapter+0x3e/0x60
   kthread+0x1a5/0x1f0
   ret_from_fork+0x264/0x3a0
   ret_from_fork_asm+0x19/0x30
   </TASK>

With the header of a READ 8 bytes before the end of the chunk, the
RDMA write the server posts goes to remote address 0xffff888012345678
with rkey 0xdeadbeef, values the test had put in the next page. With this
patch both requests are rejected and the path is closed.

Not tested on RDMA hardware or with rxe, and only on x86_64.

Sashiko's AI reviews of two earlier rtrs-srv patches had already
pointed out that nothing checks that the header fits in the chunk:

Link: https://sashiko.dev/#/patchset/20260608134802.5019-1-aurelien@hackers=
.camp
Link: https://sashiko.dev/#/patchset/20260617-rtrs-srv-usr-len-underflow-v1=
-1-942e6414150a@gmail.com

Found and written with an LLM coding assistant.

Fixes: 9cb837480424 ("RDMA/rtrs: server: main functionality")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
 drivers/infiniband/ulp/rtrs/rtrs-srv.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/ulp/rtrs/rtrs-srv.c b/drivers/infiniband/ul=
p/rtrs/rtrs-srv.c
index b6acd6e68b..20c6ba1549 100644
--- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
+++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
@@ -1070,6 +1070,12 @@ static void process_read(struct rtrs_srv_con *con,
 			    "Processing read request failed, invalid message\n");
 		return;
 	}
+	if (struct_size(msg, desc, sg_cnt) > max_chunk_size - off) {
+		rtrs_err_rl(s,
+			    "Processing read request failed, descriptor does not fit in the chu=
nk\n");
+		close_path(srv_path);
+		return;
+	}
 	if (sg_cnt) {
 		memcpy(&desc, &msg->desc[0], sizeof(desc));
 		/* Keep the compiler from reloading desc from the chunk. */
@@ -1186,9 +1192,13 @@ static void process_io_req(struct rtrs_srv_con *con,=
 void *msg,
=20
 	switch (type) {
 	case RTRS_MSG_WRITE:
+		if (max_chunk_size - off < sizeof(struct rtrs_msg_rdma_write))
+			goto err_size;
 		process_write(con, msg, id, off);
 		break;
 	case RTRS_MSG_READ:
+		if (max_chunk_size - off < sizeof(struct rtrs_msg_rdma_read))
+			goto err_size;
 		process_read(con, msg, id, off);
 		break;
 	default:
@@ -1200,6 +1210,10 @@ static void process_io_req(struct rtrs_srv_con *con,=
 void *msg,
=20
 	return;
=20
+err_size:
+	rtrs_err(s,
+		 "Processing I/O request failed, message type 0x%02x does not fit at off=
set %u\n",
+		 type, off);
 err:
 	close_path(srv_path);
 }
@@ -1307,7 +1321,8 @@ static void rtrs_srv_rdma_done(struct ib_cq *cq, stru=
ct ib_wc *wc)
=20
 			msg_id =3D imm_payload >> srv_path->mem_bits;
 			off =3D imm_payload & ((1 << srv_path->mem_bits) - 1);
-			if (msg_id >=3D srv->queue_depth || off >=3D max_chunk_size) {
+			if (msg_id >=3D srv->queue_depth ||
+			    off > max_chunk_size - sizeof(struct rtrs_msg_rdma_hdr)) {
 				rtrs_err(s, "Wrong msg_id %u, off %u\n",
 					  msg_id, off);
 				close_path(srv_path);
--=20
2.53.0


