Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785288;
	b=lHaQhnQbz+4X314UiquYwwQW7J0wHfq6oKJgfrJi6odWu9gGdxyR/2Txe2aDWE9ib67T
	 iNjK1dsS7uhcgrTHux2SoqLfVR76rJOwHPU2y6dtuUv7fLnwpH6NYwp0vzKW95HMXF50d
	 LCQU8sxkG0JiIThSJ2TYtmePjPjeT9/9mBwxH27/PgM907NJcs4/fUCekgGMuPJUuNBvP
	 BmhRy+wohn1gA/D0R42zXquPSg/gPE9Pcet+wfVQ0M2c9mNXo4Hqg5o6iJw4Fedcw6dxo
	 tWYp4tWO/+CdVL7dwbJN9xoNy6SRlJoMQ4aXblLTEPn4zLSk/bmwa6Onh8mn9bOJGmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aMIRUVjYorgU9OZGDfP2yVo5Goyv/hCf3d/B8+pmQNc=;
	b=C8HwCpuRMXYQ8td/e5twvVRemlFqMbFJSjEBnkkyPZktonuY4qBVxG1t/x/fY11R6Kuf
	 EZvYRYTuhHlYt9elJHMFmBWpqUijwL8Z6Kq19adOzBqha0Hm5HXJxewvUC38vBDLMVV0i
	 DYJAIb4BhlZbU7Y7yEmBebX/FBVclCBUMBjObLeEkBByy9gRvD2UIB5jC3Ksb6u+rSbkh
	 BCrWm3WUZbHT3Z4XFskJkJO/OnHpyGFvJEVD2Hv9dPd9g0niNgFOYaqh4PynYm8qhw4lQ
	 rVBR61xTYhoMXA1TPhoTA2VSEExssgJ5i7733YDC7n3haJTfW3hLYXfxS7QLcUR5tJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solveintelligence.com;
	spf=pass smtp.mailfrom=solveintelligence.com;
	dkim=pass header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=crCIre96;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55868606A339
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 03:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55868606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=crCIre96
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-49d05d51553so2379115e9.2
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 19:01:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=solveintelligence.com; s=google; t=1796785287; x=1797390087; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aMIRUVjYorgU9OZGDfP2yVo5Goyv/hCf3d/B8+pmQNc=;
        b=crCIre96cIrVAgcYvqqdZJOIb1nl4d45o7mN7R/6dxvmGwSYlbfTaUSqoLPRhG5Dul
         GWpewj6gj33Lte1CQn35h5/w4jvYFIYs39eq04b7YEb8T/Ys7TAuK2l6mGDyuT/5bgP6
         L1c2GFa0A5m6Dgl9VxgRvtSElIW/jk4yu2aq2uGdbm7OgnatrZb/X83wNndJDCO7Hz1x
         D9llgXSgc1RPudw2CrjNA7rl6jtThHjGngmLUQBFA76YOxRqjiI2++St6JpAkb6cQybA
         +rbQuZrQ7QE4MuYyahFESBJ1ukJylxoRyelOtm7h0FhlxHBNR7Jd25OrlbpGVOzHLBx0
         kYEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785287; x=1797390087;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aMIRUVjYorgU9OZGDfP2yVo5Goyv/hCf3d/B8+pmQNc=;
        b=iXZgZI2QbvBrGGvf1SWJn9dmDTL2w5C/mZDlC0zt/siUdQRFgRqrqwYkPvXZnfOIBt
         pq4/xN919rTAWytBrdUPx0myrYwMFAtR+n2ibKhmEy76dr5a2iveZ5g1PRXDY7iFh+0p
         TQbJIME3aUaVQ2cN2RfjtHDDkyXH3QaQcqxEJFcGY33hWzvoIREiV5WjTM5V4Qqd/iTE
         EcPDBdBVJuPyKR9scATlxZWE8eyk+WFB4Bv5bP65DDC2U2im37aMgNYcBvA2il6pwc/B
         2E6pKCQjzRyfCYgRDfTIC22vEFeYRjPtiQ34HGWsnR5hJNuGwFSUe2kDCW6fdvF9f88C
         eXNw==
X-Forwarded-Encrypted: i=1; AL+hErGfpDKNXmpb2Nc4IyrC2JTZLp/z2AL9PzZZVQLYqJbXkxHMxFTzKkFhseOifDY4Tqb0+c12lbsF0bu5@vger.kernel.org
X-Gm-Message-State: APuU4Z8ca8VlpliTgwvjzhURFMR72zukkX+zmyDoSJLp9G8NqXg5Swhx
	/SsoK02esdP7CLRK/XAkJNkFTg3IZzHGJUg0lRBklXQ/IESruFeoqq3Y0SgQXZiPJjXUJ8qyKF5
	wRcd/J0yqferE
X-Gm-Gg: AZFdTZeISJJHk+fqkNDhHELT5TshWmiZtFwfFgvBT9CdkVbtN860NcDjGGatfNwTbvl
	Zo/UVA8ElzPPqAYZ6a/68TbWiirPhefGf77AVJrOz1DqD7Q0X2z1n97F9qSULE63KySSm/enzzj
	lQ/+JiLGSJWSuc/95AHV4BeD4Nu5lITYVKYrVy4Jw0JE7U0bphh85iIdA4SYet1rll/QN+Ei4bQ
	OUW+TO3Qq1jQqMlqMYf6VDHfa19m4MeeoBcJnvrgmgSYNiASi/d5tLSOxN1GuZoJMKId2P2yz5x
	PovlyJid1VWjZKrCPMpXGfyRF1TMN8hv+DesusG5SywRTs/mupmrpUtQwhj/3cWs6jXs+8l3NYu
	b2O0S1OkQCWTdrK0LmdBxe5xnjBZlEY3Gw+N8YOz1UIkLIjlATdB6whOF57tNgFtNXIL5emCu7V
	r7DALlHX7WqlMazOqViITSqL04/Q9vkih6uMvFdHCu3u3OwlJcgcwk0jo2Sa7L4LpAvWI+3xxOa
	k5O67Ml6yBvPLWFdX2CmBwHvwxOf1s2tDsNRVeU/Kd0m/ld7ObOhM20rKSPgvcXi5+RNA8CRPnJ
	iX4IKVhElEm5OOMSyn7tip1tPEcmguEfkTwtkBGXE8zxlR+fAjI/MqL0iRkwN5nW7n+j3H/yzBo
	+ezz6uI9qC4jK8JKwsq1s4E486Zf3iYzjRrI7a5JUaaCxcrv80LP/gYuGq5BY0q539rSCi/UTcq
	iDKx/d9b8KqoVCkXSdNBgmh4KNkw==
X-Received: by 2002:a05:600c:3b18:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bc0ed14a7emr28560885e9.9.1796785286879;
        Tue, 08 Dec 2026 19:01:26 -0800 (PST)
Received: from localhost.localdomain ([213.86.244.133])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671642sm2846664f8f.26.2026.12.08.19.01.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 19:01:25 -0800 (PST)
From: =?UTF-8?q?Tom=C3=A1s=20Perestrelo?= <tomas@solveintelligence.com>
To: mkp@kernel.org,
	sagi@grimberg.me,
	jgg@ziepe.ca,
	leon@kernel.org
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	=?UTF-8?q?Tom=C3=A1s=20Perestrelo?= <tomas@solveintelligence.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] scsi: target: iscsi: keep the SendTargets key across Text continuations
Date: Wed,  9 Dec 2026 02:55:41 +0000
Message-ID: <20261209025542.89773-3-tomas@solveintelligence.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209025542.89773-1-tomas@solveintelligence.com>
References: <20261209025542.89773-1-tomas@solveintelligence.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iscsit_setup_text_cmd() frees cmd->text_in_ptr for every Text Request,
including the empty one that asks for the next part of a SendTargets
response, because iscsit_process_text_cmd() takes a missing text_in_ptr
as the sign of a continuation.  For SendTargets=<name> the TX thread
still needs that text to select the target, and
iscsit_build_sendtargets_response() passes the NULL pointer to
strchr():

  BUG: KASAN: null-ptr-deref in strchr+0x1c/0x7c
  Read of size 1 at addr 0000000000000000 by task iscsi_ttx/135
   strchr+0x1c/0x7c
   iscsit_build_sendtargets_response.constprop.0+0x10c/0x520
   iscsit_build_text_rsp+0x94/0x2c0
   iscsit_response_queue+0x330/0x8e0
   iscsi_target_tx_thread+0x1c8/0x2dc

An initiator that follows the protocol gets there when the portals of
the target it asks for do not fit into its MaxRecvDataSegmentLength.

Keep text_in_ptr and recognize a continuation by its Target Transfer
Tag.  isert_handle_text_cmd() stored its local pointer, which is NULL
for an empty request, unconditionally; only store it when the request
carries data.

Seen on 7.3.8 and on mainline a881f0a88e12 with a target that has 24
portals and an initiator using MaxRecvDataSegmentLength=512; with this
change the response arrives in three parts.  isert was tested over
soft-RoCE.  The analysis and this change were done with the help of an AI
assistant (Claude).

Fixes: e4f4e8016e68 ("iscsi/iser-target: Support multi-sequence sendtargets text response")
Cc: stable@vger.kernel.org
Signed-off-by: Tomás Perestrelo <tomas@solveintelligence.com>
---
 drivers/infiniband/ulp/isert/ib_isert.c |  6 +++---
 drivers/target/iscsi/iscsi_target.c     | 18 ++++++++++--------
 2 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/drivers/infiniband/ulp/isert/ib_isert.c b/drivers/infiniband/ulp/isert/ib_isert.c
index 222cf0cef..4a38c49f3 100644
--- a/drivers/infiniband/ulp/isert/ib_isert.c
+++ b/drivers/infiniband/ulp/isert/ib_isert.c
@@ -1214,10 +1214,10 @@ isert_handle_text_cmd(struct isert_conn *isert_conn, struct isert_cmd *isert_cmd
 		text_in = kzalloc(payload_length, GFP_KERNEL);
 		if (!text_in)
 			return -ENOMEM;
-	}
-	cmd->text_in_ptr = text_in;
 
-	memcpy(cmd->text_in_ptr, isert_get_data(rx_desc), payload_length);
+		memcpy(text_in, isert_get_data(rx_desc), payload_length);
+		cmd->text_in_ptr = text_in;
+	}
 
 	return iscsit_process_text_cmd(conn, cmd, hdr);
 }
diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index fa12b209f..06b8e3702 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -2165,8 +2165,6 @@ iscsit_setup_text_cmd(struct iscsit_conn *conn, struct iscsit_cmd *cmd,
 	cmd->cmd_sn		= be32_to_cpu(hdr->cmdsn);
 	cmd->exp_stat_sn	= be32_to_cpu(hdr->exp_statsn);
 	cmd->data_direction	= DMA_NONE;
-	kfree(cmd->text_in_ptr);
-	cmd->text_in_ptr	= NULL;
 
 	return 0;
 }
@@ -2179,15 +2177,19 @@ iscsit_process_text_cmd(struct iscsit_conn *conn, struct iscsit_cmd *cmd,
 	unsigned char *text_in = cmd->text_in_ptr, *text_ptr;
 	int cmdsn_ret;
 
-	if (!text_in) {
+	/*
+	 * An empty request with a valid Target Transfer Tag asks for the next
+	 * part of the response.  The command keeps its text_in_ptr, which
+	 * names the target a SendTargets=<name> request asked for.
+	 */
+	if (hdr->ttt != cpu_to_be32(0xFFFFFFFF)) {
 		cmd->targ_xfer_tag = be32_to_cpu(hdr->ttt);
-		if (cmd->targ_xfer_tag == 0xFFFFFFFF) {
-			pr_err("Unable to locate text_in buffer for sendtargets"
-			       " discovery\n");
-			goto reject;
-		}
 		goto empty_sendtargets;
 	}
+	if (!text_in) {
+		pr_err("Unable to locate text_in buffer for sendtargets discovery\n");
+		goto reject;
+	}
 	if (strncmp("SendTargets=", text_in, 12) != 0) {
 		pr_err("Received Text Data that is not"
 			" SendTargets, cannot continue.\n");
-- 
2.47.3

