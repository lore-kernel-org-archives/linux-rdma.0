Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891132;
	b=x0rvFtsEVzK8A0m1iw207/NWC9aIZROi6ihT7PukIkgWc77qrEUINjTj3V4D6jbluO7g
	 LNQP80Zvw50cg6nTe6lO1l3aHNQ1WxxD3+xQiriKlYX9ynpFjKi9Pe/KuVekTL1612VHJ
	 lsPg/H/GbjwKgvjBqT/KSrY1afvYZkNCxJAWNIcX8pZoIHKvza7cdHkqZ3fy42D5gbai0
	 d0K7jNZmp3lsd/CvGdYttIqBO1j32dRU9jr3za+wZ5uoahtHoY163DFxaRs/phnH83s8c
	 uhFpt9Ya2fSzXx3YB79NBSN6NJz79Fe8NDSgGgaMPm3gfhn9eqIWXdew3ILFklDDB+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891132;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=aOI8I7d7WWZogFWUOyVoKrmAmioxs/w/tbmju7P5bFU=;
	b=pZPrVJTovKvTt0pw62Tk6AEcUldZ6Luq8tSLbG5GQZ4PEHja28w71fVrreicwRYShwdt
	 PfGPt1AL1SqPraeC6fBzP4xSJTcZkyYXs5brapqxL8nPlJD5sFXojCmJ6hgkMrj0+gWd8
	 pw3JqLwYpBzdSny6Uk3fDxQn9VzXPScsEFyFmvbZ3HrmtbAaFNLNJrptJ4Ovt5wU6weky
	 iRbNb3f2ZcYLBvonoEOKKuD3c5WxXzALnYenjYTb9jFs+ZMBnj7Q4Cd/EPXu2aaH6y1EG
	 3j/YziUsmzXyfe9jeDch/pzlWWJb9NkFQWDIyJLumUVzV0Sdg/ezvXuc4YyYAJJlOKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=SCU5GI0l;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=XPRIfseC;
	arc=none smtp.remote-ip=104.30.0.68
Received: from a-gi.cloudflare-email.net (a-gi.cloudflare-email.net [104.30.0.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F805606A325
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 08:25:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F805606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=SCU5GI0l;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=XPRIfseC
DKIM2-Signature: i=1; m=1; t=1796891131; d=talkjune.com; mf=PGIxYXVqNWFp
	ZWJlNnp6Z2xvbnBxYXlnZG1jbTNpYXJ1c2ZlbnFpeHN3d3VxNHE0ZWZkY2FAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LXJkbWFAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:Jg/x4/RSjoF9O1qCEe0XHGwCIZdoVh/APN4M5LbT2sC7N3qNs5a0
	SVvKOx86V0XB7x3ZhwD1AWosFbELgdbvfymE9llZCeM6MtVN93vGnG+nyQKXT/MqR772gc8k
	0SUuQnlmv3Z7nEr0Ujz+GSWLPLEhcwiwFWZa27U4ZrM/NutZyHx1G+unGH4D7qPI3enU3+/H
	EUCpZAGwWoYHP4QqzQuxdcQ695ZxcvVi/SSuAnJLRzqZ7314YnY8nOOKM5YeK3uIb4yOvwuq
	DuTwWUUAJr/9ktLj+1R46+E/qlPCM2AqznWVL5aPE+ht9TqsQSl1lCZvohVYkbleCYdTyiHp
	Uw==;
Message-Instance: m=1; h=sha256:+ao0GffV5cQhP+waOOHv70upFn/2WFjJeXPw0M9p
	3ak=:b4s3A9HscJUvADXVDlvdc7lKDtNttekoIw3DNL67x0A=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796891131; x=1797495931; bh=
	aOI8I7d7WWZogFWUOyVoKrmAmioxs/w/tbmju7P5bFU=; b=SCU5GI0l1DpJvQOnn0KOOdwHxRA
	hCqIlHAl8bRByi/6BowQclqHxPS+aei8X+KFNBTuArxZxzzh3Nwos/d3TBUHgKHG6bJ7NenFnUS
	RbCn/U3yolLwJr6nF/gxc50Iat2zqGMC7ebjwe6y75qDTRKeVLA3piU7Yvt3B3oVtl5KYbtRCN/
	EX5b0cAFwOYx4nDRhI0ygdBNBu1x9WIw95+Cp1iAk+Birp3fiqGaI1G6bvILgeMgHjSR4YE6l/6
	IFXVwt8rKIUHO15iDKeVr/7Lg1kAOiuNnR1o2DXAmVV0FPERo2peVEF5UssepMFhOYJCBTWYtND
	qO+gVAZLYNy9Pug==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796891131; x=1797495931; bh=
	aOI8I7d7WWZogFWUOyVoKrmAmioxs/w/tbmju7P5bFU=; b=XPRIfseCVOypdzrjufNAQAl3Nzb
	v2HcrQbNWOjMb0+4dOUOwIll1pbHbFOKPjAWFTV41jFkAQMxIrl5CojnWZt2JHfiwHPoUACFqIz
	P3qj3EMGBDzwds/5AmBiFpxv3cxUC11BWe/YZLFWLHsDtnuFGcWVwqWVgTMp2J9fKjKU1xhNGlv
	iF88O3GHpAMks5oum5j6i5vm/grbxO7LN5+cm257uzi8j6Kj8SWQoDiT60KdItLbHLo2HgzgUbX
	rgwu+V6Kl+6w+JCJbGlUou23fzBszFT6cspesSxzm8Wk8WILdqPhLl8w8/5iHD+RCt39R3zPL1c
	fG7LK874X4Y72ng==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <9amR82Q1xrR7ue3P1hWTw28SxwSuowMS6Ke7@talkjune.com>
Date: Thu, 10 Dec 2026 08:25:28 +0000
Subject: [PATCH v2 2/4] RDMA/rtrs-srv: check that an I/O request header fits
 in its chunk
To: "Md. Haris Iqbal" <haris.iqbal@ionos.com>, "Jack Wang" <jinpu.wang@ionos.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Leon Romanovsky" <leon@kernel.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <AeNKJ93rUEoOmlxAbrw4ZjRHl8Zxomz2sPw7@talkjune.com>
References: <AeNKJ93rUEoOmlxAbrw4ZjRHl8Zxomz2sPw7@talkjune.com>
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
index b38f88879..100db932e 100644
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
 	if (sg_cnt)
 		desc =3D msg->desc[0];
 	usr_len =3D le16_to_cpu(msg->usr_len);
@@ -1177,9 +1183,13 @@ static void process_io_req(struct rtrs_srv_con *con,=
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
@@ -1191,6 +1201,10 @@ static void process_io_req(struct rtrs_srv_con *con,=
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
@@ -1298,7 +1312,8 @@ static void rtrs_srv_rdma_done(struct ib_cq *cq, stru=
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


