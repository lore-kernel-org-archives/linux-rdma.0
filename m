Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890972;
	b=jLcYZI9Uyr0UbBtdBX7hn6paMv6elQRSia0OdtWC+LwCKug50+IHxcluRctPmj9r+xwp
	 zmeyAn1NSvsIvTvZogFR8E2gnFL5V8+csBylGvf96+DWsMZ+HJNpVMUx7ElbJtQJFv9dn
	 w9C6JzVYCdO6cpw8bK5INNOeeStdetNeGJHaL4d4TdlUgkGO6t6qnv1FtzjS5XuSwZ95O
	 bldM2HZar6fZrlFlG6BG2vl+aNaYZ9Kp303hLWyJgicNP/HWkiLS/Oh+xPGJm/XrLQWgt
	 55kymvP2BzBReM5yDlNnYKphiQEJLUadEWaBSxAXJLorWs+ecFRbCkmmctEkrHl6JcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890972;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=z6XYR/0CMsuAUw9lml0tj4/VofyZLtPtqFk9u/6Q8k8=;
	b=vS1TP2w7VP/cpitdqL1tkBo88oq+Qm9mBQeH++9CWjkWHRV6G7a/WHZ2JCWVzMJ9Oy93
	 cZL30ejq0JTOKPIftpvUigSlfVJSBifexq/ZudMwLE2fdgw2QfbqVe1G/wn/xwxr2Zjlw
	 UKqXx/o1+J/TJE0F42huerb0qMSC2iEwAT5NjNGz1eKAMMyMGU6HnEoU+/9+nmzprrexv
	 Kk/5g/19LdPBrQih4X9yaGfQ0MPOZWaV8noMS3lZN8/FfbyjNWADStaA8GLzk/EUINaOr
	 4+x2HwaiAn8DFsK+bZ6DBZLQ97+pLXGa0kk14o4D1BmQ4LW/4HRaru4gJEyCf6JWJBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=XNmRzY4r;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=IsFA90Cx;
	arc=none smtp.remote-ip=104.30.0.203
Received: from a-cad.cloudflare-email.net (a-cad.cloudflare-email.net [104.30.0.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EDA9606A325
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 08:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EDA9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=XNmRzY4r;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=IsFA90Cx
DKIM2-Signature: i=1; m=1; t=1796890972; d=talkjune.com; mf=PGIxYXVqNWo3
	dzdmemxucnluNzNqdWlkdmVsYnUyb3dlYWs2Y2t5NjI0cGEzZ3hvemY3M3FAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LXJkbWFAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:IPQjea5FXrl+803ecTBFT2gr55OIr1xI7vmAx56yAeS1GSl1hDY4
	ef6ndTl2B2fqits5693MNtrdP10i5JEYFKfg/O6BnjIg8qg4BcMZj1UvNlRrsrwtcBUyr7pj
	3DAQ9lJBeVbkB6ErFfZom/dGBo4xCVnHwQHgXtdXTe3yFsx0nJGmmE0DseZNopih2UBxR5XH
	Ake8jxJzQO1N07VVvttcfTeTbtsNqhvuvGHar5eAEka5uwcPafLhq2q5ogfseNqc2B+M0PAk
	BoFIsGiRPF331+iFv2LzPOjNsBPdvp6+jO7tuTc/XQKmXQtir8Sc/RzwcU6AXEy2PjH/NinD
	GA==;
Message-Instance: m=1; h=sha256:J+I29wBID7fKKexuAfyPNFQUOGb4DDER5oP8bZXo
	0j8=:cuqHm+kqniJr3L8LmlJOzptH0zbNUHA1Pe7q0INtc/Q=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796890972; x=1797495772; bh=
	z6XYR/0CMsuAUw9lml0tj4/VofyZLtPtqFk9u/6Q8k8=; b=XNmRzY4rZSKhfw7mv0fyntKZzq4
	kSMSjEqYrg8G3iJWzyLQxhpbOeludYy0lmxpx029uyXiLmYkT3umziN2gi/AL0oz6abstsADEGJ
	oHC4UTWNL0y9vajZZKU/jK55SZ1wBjQtRskAzEz69ju+i2w/d9a+cGZKigbcC3ZFxxUR3xKNrq4
	2U0VVOANzOe8Vvy9sYps4UVwikgEZAhPvArngCiGGpE7rLy43TYglSKBb2qZvfetJpYMz6Wa4F8
	P187uYaH27HfpQ1J74l9kCAADv6Brs9f3yZvQw94Y7ygfawhQ3Xm8qSu0Ugdsb0X/RgrULiJBgn
	/bWW+JhUjZRS0Tw==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796890972; x=1797495772; bh=
	z6XYR/0CMsuAUw9lml0tj4/VofyZLtPtqFk9u/6Q8k8=; b=IsFA90CxuRZZBhK9HRpzoyV+x25
	r1v5k0IZDc0zoxxdC2BqR0gbHEdhPcng6xt7mFpgAMa8FIKZjrjxOd3DYnkwkiFQDsnXfWtTqxM
	dHTNPeCVPGryKUUCoauIpDiKS/NaLZxqPpmie7tqJ0PfKupj3AGz/7J4Pu3dZqZ65jF6E9oSvY2
	7CIowW3rqiUXsO8tTDIP6NhsNhsea4j6QufbpU/RKWvuHz3CrxrgwVmTjh+Mx6mcNvjDeMelptp
	jIQY3UcGRRO/uNubsCH2/HYtpTxocz7ZntteRTagAnzHnvNeBNE0sBzmkTO/iZeQpexBGGAPb7N
	GyjjLPuM9qu2F+A==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <QK9l2zEBd6dga9JQmXqkKn5gpqql5nDBw7t8@talkjune.com>
Date: Thu, 10 Dec 2026 08:22:49 +0000
Subject: [PATCH v2 1/4] RDMA/rtrs-srv: answer a READ from a copy of its
 request header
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

process_read() checks the READ request header in srv->chunks[buf_id],
stores a pointer to it in id->rd_msg and passes the request on. When the
I/O is done, rtrs_srv_resp_rdma(), rdma_write_sg() and send_io_resp_imm()
read sg_cnt, the invalidate flag and desc[0] through that pointer again.

The client can write to the chunk in the meantime. Every path of a
session registers the same srv->chunks in an MR of its own that allows
remote writes, rtrs_srv_rdma_done() invalidates only the MR of the path
the request arrived on, and with always_invalidate=3DN no MR is
invalidated at all. A response can therefore be built from a header that
is not the one that was checked, and a check of the header in the chunk
can be bypassed by changing the header after it.

Copy sg_cnt, the invalidate flag and, for sg_cnt =3D=3D 1, desc[0] into
struct rtrs_srv_op when the request is accepted, and use only the copy
from then on. rd_msg is not needed any more and is removed. sg_cnt is
now compared after le16_to_cpu(); before, the raw value was compared
with 0 and 1, which only differs on big-endian.

A KUnit test with a stand-in ib_device (x86_64, KASAN, the page after the
chunk poisoned, hence "use-after-free") accepts a READ with sg_cnt 0
whose header ends at the end of the chunk, sets sg_cnt to 1 in the chunk
while the I/O is in flight, as a write through the MR of another path
would, and then answers the request. Before this patch (the kt_* frames
are the test's):

  BUG: KASAN: use-after-free in rdma_write_sg+0x1cb/0x7f0
  Read of size 4 at addr ffff8880026e000c by task kunit_try_catch/56

  Call Trace:
   <TASK>
   dump_stack_lvl+0x3f/0x50
   print_report+0xcd/0x620
   kasan_report+0xd9/0x110
   rdma_write_sg+0x1cb/0x7f0
   rtrs_srv_resp_rdma+0x201/0x380
   kt_send_io_req.constprop.0+0x12a/0x140
   kt_read_sg_cnt_flip+0x157/0x570
   kunit_try_run_case+0x129/0x290
   kunit_generic_run_threadfn_adapter+0x3e/0x60
   kthread+0x1a5/0x1f0
   ret_from_fork+0x264/0x3a0
   ret_from_fork_asm+0x19/0x30
   </TASK>

A second test accepts a valid 512-byte READ and grows desc[0].len to
131072 in the chunk while the I/O is in flight: the server posted an RDMA
write of 131072 bytes, 130520 of them bytes the request had not written.
With this patch the server answers with the header it accepted, and both
tests pass. The tests write the chunk from the stand-in for the I/O. Not
tested with two real paths, on RDMA hardware or with rxe, and only on
x86_64.

Found and written with an LLM coding assistant.

Fixes: 9cb837480424 ("RDMA/rtrs: server: main functionality")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
 drivers/infiniband/ulp/rtrs/rtrs-srv.c | 40 +++++++++++++++-----------
 drivers/infiniband/ulp/rtrs/rtrs-srv.h | 10 ++++++-
 2 files changed, 33 insertions(+), 17 deletions(-)

diff --git a/drivers/infiniband/ulp/rtrs/rtrs-srv.c b/drivers/infiniband/ul=
p/rtrs/rtrs-srv.c
index 5314599d2..b38f88879 100644
--- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
+++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
@@ -210,8 +210,8 @@ static int rdma_write_sg(struct rtrs_srv_op *id)
 	struct ib_sge *plist;
 	struct ib_sge list;
=20
-	sg_cnt =3D le16_to_cpu(id->rd_msg->sg_cnt);
-	need_inval =3D le16_to_cpu(id->rd_msg->flags) & RTRS_MSG_NEED_INVAL_F;
+	sg_cnt =3D id->sg_cnt;
+	need_inval =3D id->need_inval;
 	if (sg_cnt !=3D 1)
 		return -EINVAL;
=20
@@ -220,7 +220,7 @@ static int rdma_write_sg(struct rtrs_srv_op *id)
 	wr		=3D &id->tx_wr;
 	plist		=3D &id->tx_sg;
 	plist->addr	=3D dma_addr + offset;
-	plist->length	=3D le32_to_cpu(id->rd_msg->desc[0].len);
+	plist->length	=3D le32_to_cpu(id->desc.len);
=20
 	/* WR will fail with length error
 	 * if this is 0
@@ -236,8 +236,8 @@ static int rdma_write_sg(struct rtrs_srv_op *id)
=20
 	wr->wr.sg_list	=3D plist;
 	wr->wr.num_sge	=3D 1;
-	wr->remote_addr	=3D le64_to_cpu(id->rd_msg->desc[0].addr);
-	wr->rkey	=3D le32_to_cpu(id->rd_msg->desc[0].key);
+	wr->remote_addr	=3D le64_to_cpu(id->desc.addr);
+	wr->rkey	=3D le32_to_cpu(id->desc.key);
=20
 	wr->wr.opcode =3D IB_WR_RDMA_WRITE;
 	wr->wr.wr_cqe   =3D &io_comp_cqe;
@@ -347,15 +347,10 @@ static int send_io_resp_imm(struct rtrs_srv_con *con,=
 struct rtrs_srv_op *id,
 	int err;
=20
 	if (id->dir =3D=3D READ) {
-		struct rtrs_msg_rdma_read *rd_msg =3D id->rd_msg;
-		size_t sg_cnt;
-
-		need_inval =3D le16_to_cpu(rd_msg->flags) &
-				RTRS_MSG_NEED_INVAL_F;
-		sg_cnt =3D le16_to_cpu(rd_msg->sg_cnt);
+		need_inval =3D id->need_inval;
=20
 		if (need_inval) {
-			if (sg_cnt) {
+			if (id->sg_cnt) {
 				inv_wr.wr_cqe   =3D &io_comp_cqe;
 				inv_wr.sg_list =3D NULL;
 				inv_wr.num_sge =3D 0;
@@ -363,7 +358,7 @@ static int send_io_resp_imm(struct rtrs_srv_con *con, s=
truct rtrs_srv_op *id,
 				inv_wr.send_flags =3D 0;
 				/* Only one key is actually used */
 				inv_wr.ex.invalidate_rkey =3D
-					le32_to_cpu(rd_msg->desc[0].key);
+					le32_to_cpu(id->desc.key);
 			} else {
 				WARN_ON_ONCE(1);
 				need_inval =3D false;
@@ -512,7 +507,7 @@ bool rtrs_srv_resp_rdma(struct rtrs_srv_op *id, int sta=
tus)
 		return false;
 	}
=20
-	if (status || id->dir =3D=3D WRITE || !id->rd_msg->sg_cnt)
+	if (status || id->dir =3D=3D WRITE || !id->sg_cnt)
 		err =3D send_io_resp_imm(con, id, status);
 	else
 		err =3D rdma_write_sg(id);
@@ -1044,8 +1039,11 @@ static void process_read(struct rtrs_srv_con *con,
 	struct rtrs_srv_sess *srv =3D srv_path->srv;
 	struct rtrs_srv_ctx *ctx =3D srv->ctx;
 	struct rtrs_srv_op *id;
+	struct rtrs_sg_desc desc =3D {};
=20
 	size_t usr_len, data_len;
+	bool need_inval;
+	u16 sg_cnt;
 	void *data;
 	int ret;
=20
@@ -1055,11 +1053,19 @@ static void process_read(struct rtrs_srv_con *con,
 			     rtrs_srv_state_str(srv_path->state));
 		return;
 	}
-	if (msg->sg_cnt !=3D 1 && msg->sg_cnt !=3D 0) {
+	/*
+	 * The client can rewrite the chunk until we have answered, so read
+	 * each field of the header once and work on that copy from here on.
+	 */
+	sg_cnt =3D le16_to_cpu(READ_ONCE(msg->sg_cnt));
+	need_inval =3D le16_to_cpu(READ_ONCE(msg->flags)) & RTRS_MSG_NEED_INVAL_F;
+	if (sg_cnt > 1) {
 		rtrs_err_rl(s,
 			    "Processing read request failed, invalid message\n");
 		return;
 	}
+	if (sg_cnt)
+		desc =3D msg->desc[0];
 	usr_len =3D le16_to_cpu(msg->usr_len);
 	if (usr_len > off) {
 		pr_debug("rtrs-srv: Invalid usr_len %zu > off %u\n", usr_len, off);
@@ -1071,7 +1077,9 @@ static void process_read(struct rtrs_srv_con *con,
 	id->con		=3D con;
 	id->dir		=3D READ;
 	id->msg_id	=3D buf_id;
-	id->rd_msg	=3D msg;
+	id->sg_cnt	=3D sg_cnt;
+	id->need_inval	=3D need_inval;
+	id->desc	=3D desc;
 	data_len =3D off - usr_len;
 	data =3D page_address(srv->chunks[buf_id]);
 	ret =3D ctx->ops.rdma_ev(srv->priv, id, data, data_len,
diff --git a/drivers/infiniband/ulp/rtrs/rtrs-srv.h b/drivers/infiniband/ul=
p/rtrs/rtrs-srv.h
index 3d3687652..a6c9ba26e 100644
--- a/drivers/infiniband/ulp/rtrs/rtrs-srv.h
+++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.h
@@ -52,7 +52,15 @@ struct rtrs_srv_op {
 	struct rtrs_srv_con		*con;
 	u32				msg_id;
 	u8				dir;
-	struct rtrs_msg_rdma_read	*rd_msg;
+	/*
+	 * Snapshot of the READ request header, taken in process_read() after
+	 * it has been checked.  The chunk it came from stays writable by the
+	 * client while the I/O runs, so the completion path must use this copy
+	 * and never read srv->chunks[msg_id] back.
+	 */
+	bool				need_inval;
+	u16				sg_cnt;
+	struct rtrs_sg_desc		desc;
 	struct ib_rdma_wr		tx_wr;
 	struct ib_sge			tx_sg;
 	struct list_head		wait_list;
--=20
2.53.0


