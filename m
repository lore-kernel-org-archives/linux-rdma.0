Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981860;
	b=q44XKaccr+XLf/VTeu+/WA679xocY32i+qf40G5SwGP43PSyxILVsOFNjlpB0h9Z2pVQ
	 5X2c3Hx4EHqUXe5ctkqLTcwRMzh3MuB52xe0m+Zi1AVZ7YoK8qxZmwo21TkaPqRoh2Vc3
	 BR/ZYzz7VdU4wlUhKlfjMYhnejSGZZg6sciVaZvAnQs+aXA2X6Yat17/kAkS0TtSDHjDz
	 5EZPYWHS0Y+Ov8I1/vuxtpurLgwIK0ZCfBsES76mzNsdIKuPgJkyzWEPBjjsaS6Jz5MH+
	 QpUuUTiZN7UGnpg+3fL4DyTvqGVP1KCNbAevMTamLgowInNvQgDWbKq7klXvJWBELAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981860;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0x4Wmz6pnJFOOc07SXfer7wtsRiMdNCkn/u9qMB1vhY=;
	b=Em04RK419QjEBbfs9tdNeAtai7/iatRIAexsT3EDGGXiMPToTcidiQgd9rTQfuff8WmA
	 eF8FUlOQLPswLtKsa486sL5+oT1jsWNcbg2QzkrYGLsviR7MwbG1C7ou3cQ+/nb+3iudk
	 6PDpFtzcoZ4pPPyIbdZo2heX6OxCAzpfSGpKtNjDZm+tJewekHokJBOG7gIVtMJ2RQAGd
	 wPZ4fibXNbn2WfDoTlvPdqhxqBHCAQSljj5XcAdB6WZcNIcW1HuUN9dDlxudgEZS9VfAf
	 lW7xAYgLPz8pnzaP+eQtj1GR0rLqAIfEQD7lwQnqeZZdIivY6mr2O+lcf1Y9xAjyTSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=YUk3hOch;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=c9Q5+dvD;
	arc=none smtp.remote-ip=104.30.0.229
Received: from a-ccj.cloudflare-email.net (a-ccj.cloudflare-email.net [104.30.0.229])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C4F3606A692
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 09:37:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C4F3606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=YUk3hOch;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=c9Q5+dvD
DKIM2-Signature: i=1; m=1; t=1796981857; d=talkjune.com; mf=PGIxYXVqNjYz
	b2RxamJ4b2t3aGs3cjdsdnpkbHJqcnphMmh1cXY1bDZpcm0zbDdnYmZ4bXFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LXJkbWFAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:F4mJk8ICaZneqht0t19ErjZYvOoFxzZr+h9wDaMhZcchXFwRBPVu
	ypdoNMQPwG1iOeajMFilQRM5EfMsrJrvMzQlfawYhj0xO9a4JVm+PGg3y7VmCfLheECEw5GD
	gP4rpYy0Keyo4K1eJQDwfEj1D7ZUipaBv3kWpXZ0/CWhFsoUkHDsdyabw4F1nLx8RGOiTROJ
	P5yzk42pNG7ONrlCVK/OyKEOObYl4HBHoQV7ExcNzYXOEcbmEgWcnfrCpOncOlfo+zFov9oP
	12+5pHziL4llcZjjZ5SjPLTOIIIZa1i0c4fj1ikXyYdk6pQp/GBTW0meWZCoGNDNffS3vvnf
	4Q==;
Message-Instance: m=1; h=sha256:ae3M9T2wQnxxYfYMcByjISk2GnL0RwADx/zNK2Es
	mgw=:y28m4mkjohS+D6h508v+9qDRRIO91QFcb0NKtbGr0LI=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796981857; x=1797586657; bh=
	0x4Wmz6pnJFOOc07SXfer7wtsRiMdNCkn/u9qMB1vhY=; b=YUk3hOch01lDOiyfUgMTaj9Sab4
	cQzotM10KFY96bgzgd9yy2S4SSqZSebi9UVidPlouo29XUDbhWU659jTKXyKCpXWc3oZzLv/gNo
	nf+ZZdIWmbg+AQi0gdxL9qoRszL7++sBJo+Zge5vxUO9QaAI9flLSdZL1aP7XAhUfGZVDw0nTC3
	Z2bG45s6RBCuFFsp65eOeXt0kFFSzRHCS8m3jcivWquQDyNOqDREQbg34SYVBIZnnEMGq27QdOE
	X9i9INQxyEWtOayvEpP/sPKSqn//6GIi0EeKr7olwXwcRRNZMcXH9IQ4hUnOxCBS8V8tf6Iq6X3
	Do1i0mFPny4k+Sg==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796981857; x=1797586657; bh=
	0x4Wmz6pnJFOOc07SXfer7wtsRiMdNCkn/u9qMB1vhY=; b=c9Q5+dvDcASUjtLhco6Fmtv5qMS
	kEud2fRi1o99OkZHSFbazNzDze7ddgv+D6Rc0kw96I5/IkQiQ3n+qL86jDFSOTpdO21agJfUzTq
	goGrGaJGSRxa+Q4GSZnBPvdD4ZYLn5wDH3o2ZqBQp64K2dh5+rii8USmK09wz3AeE3/VT7gNUY9
	tx63fqJdbPk9yR9tBy9FpTNRQbsJhrXeS2RB4BrJrnGZhDPaYxCc3d3EMHyYGEGxTP/Dwt8KOKW
	HXwYO/Psnwr7ywheOYwl8iBIxNXK1dEdu+gQRcFRT9a/nOySuU4ML/LWeCDXvpef2gqNNotMxNk
	eyVVoLNCol7APEQ==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <LcMJD6ZeWGuc53TkhYVHdx0kJUtZ8fHmVxXH@talkjune.com>
Date: Fri, 11 Dec 2026 09:37:27 +0000
Subject: [PATCH v3 2/5] RDMA/rtrs-srv: check that an I/O request header fits
 in its chunk
To: "Md. Haris Iqbal" <haris.iqbal@ionos.com>, "Jack Wang" <jinpu.wang@ionos.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Leon Romanovsky" <leon@kernel.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <gHnUN3E8fESRXieaRIS32bg0oviaKyD8GSyB@talkjune.com>
References: <gHnUN3E8fESRXieaRIS32bg0oviaKyD8GSyB@talkjune.com>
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
index 8fdd1ec300..46d3d53169 100644
--- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
+++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
@@ -1064,6 +1064,12 @@ static void process_read(struct rtrs_srv_con *con,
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
 		desc.addr =3D READ_ONCE(msg->desc[0].addr);
 		desc.key =3D READ_ONCE(msg->desc[0].key);
@@ -1180,9 +1186,13 @@ static void process_io_req(struct rtrs_srv_con *con,=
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
@@ -1194,6 +1204,10 @@ static void process_io_req(struct rtrs_srv_con *con,=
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
@@ -1301,7 +1315,8 @@ static void rtrs_srv_rdma_done(struct ib_cq *cq, stru=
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


