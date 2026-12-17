Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797533372;
	b=BZuFZPVz52S2oOIALMQUNRV7cvv0c+Wnh98AL5Kw7/MGny9+0z5JoArKGFm8OzKzsxRQ
	 sC8fbxzMyP+FGb2QIUY9uVVu/yVlJutsLbn1tbsrhSX5sbIwObPrn51xSFZ2gToMff0OL
	 8212iR5VoxGbUxNA9CF5m7X3Ni0uldbcsOkDc+31ksidaagH990bSdlo5NHdrAMA4/3HN
	 wbnYdO4Jlum6Hu64Vl9/wp3kYaIhtElc0rWWEFE9cWgCTDDZMXOqyYwOx+6YZYOc6UUXI
	 eTOMuHL1Wxpc3At35eJlhr4Aout90DliUJ/vQxslAwVYyY3cfvPo03u+zcjwfvLAUHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533372;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Tc0iPKVA8ObOP38dTu7Ak2hTOKs7nGmkv9F9gNari6Y=;
	b=CSuzUcTEjSYxahfsyJHg0sadCru+Iztjb38oNGoT3j+JoCQpzpo63pZXY446kK4EIFcK
	 OnXA7YBs5aKSn23i1MKPCNzBOdOj4pzjVqj3EsnuCmgPtR3/2bS/EG6xApKOZvTg28oQK
	 m94j56fdiyiVVXVLKCguCfMAVDsSJVA5f6ufL97qKWgJchGINyFcYI8xAbZy7wb+OQxR9
	 4Oo1C1ZWy6d9PbnGpSjrKAm25sPCZMFDYVhZZwMzL0ufNEUEAJfD0WbOGMQroJR1kGIh2
	 QZxU8Ag7xy0+2wJcqXXQfkaYvINosXkpU6gACLZLUld8TCQ6bNk2iSIi5SKM5TSDwag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dnCBRRa2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A9E606F3CE;
	Thu, 17 Dec 2026 18:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dnCBRRa2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797533371;
	b=zvQRZd+EnIuIU01gsrTGBJ75OsY2bhJAJFEC+1UiQ+jjikcboluM2hKXgnB616l8cYc9
	 bLDE7HzOmtSUnXrYDlsTaOAGyKxmD3G2h/eOeyEcfhEHGd7okWxXgqgl6BzzZt+Sbtstv
	 4rbd7zTDyt65tZYwqhy4pV5WeFeBWdEuqbHLLT5WIZRoOCg7kyyiGAjZD+VlQudTrH7M5
	 /pdXrO+sitg3pXvFmcfaMmVIog4a6REe1KCXuAUSOUoL/pPdyWt2eetOV2+tVIGKvQe8h
	 WDIGdyaEvO+9MALOBKwbDnlJF4JiY1hI5c/Ju7bAXmPxB9UqQn11fOoZcMq7LzaR8Ig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533371;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Tc0iPKVA8ObOP38dTu7Ak2hTOKs7nGmkv9F9gNari6Y=;
	b=xyuwdi6HjhMxPApFx5K4+VoUMwcqaPlNN18yQYY9TSD6mjxheQyf8jOVB2Sd9NKdP+8b
	 L1X6GaIBDmvLcTfdE3JCzN6kxJXtqKkzUqCRet7OxbqUgXFB+yhDq2vxF8ebigK9izIAV
	 mENOTKrdPOxKdLNjKD30t10EjaMWEdShHElt6kvHSp1t1M9LBvnYAEBBmyO3Kbjw690Lt
	 +0nIz4waPan+y1gjSXsfVdnDI5m/ye5blMoBLJ7XlpiaVxKkaGCe3O3dHdIsgecV/pWmx
	 RIQPKaK241UDuUIGjWT+AaLpgz931dxggLn/2rjSpBeuhtGDMer+sLAdaOzc97ks4Ng==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 87D8E1F000DA;
	Thu, 17 Dec 2026 18:49:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533371;
	bh=Tc0iPKVA8ObOP38dTu7Ak2hTOKs7nGmkv9F9gNari6Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dnCBRRa2qT5zWx5cCelluVqpZHoUTCFadCmLrncd6wRjZdZO50Rb8Bs5UIw4RrV29
	 c9Hn3tNb58UL3tJOeyyPst21XdU4FKdSy97ebOllUSkeJ1XKgqQvyHKEBBc03OeVYM
	 34nHXSYC7ms2ftUmDNCSchOVp5LgfnHKJ7RzNlpsjLxfsxnprUBMS4XOrWgGXpPyh1
	 8KcRnANVEUJNuQqliH4Um3ehJfdZdJV0cxIBXZ7ZhKZXcQqostwUt2/bfKLb5dgQTS
	 9QNFjSpzLoEJUVGHaAhq/5A6m0jeSg4GFaJYhHBRnt2is0vYR2fzmBwD9VCuwv9UPK
	 R1yV5Jrht4Nnw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8A98041239;
	Thu, 17 Dec 2026 18:49:22 +0000 (UTC)
From: Eric Davis via B4 Relay <devnull+eric.davis.broadcom.com@kernel.org>
Date: Thu, 17 Dec 2026 10:49:11 -0800
Subject: [PATCH rdma-next v4 13/14] RDMA/core: 64-bit memory keys
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-uet-ib-core-v4-13-e4e3e9075b44@broadcom.com>
References: <20261217-uet-ib-core-v4-0-e4e3e9075b44@broadcom.com>
In-Reply-To: <20261217-uet-ib-core-v4-0-e4e3e9075b44@broadcom.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: Michael Margolin <mrgolin@amazon.com>, linux-rdma@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Eric Davis <eric.davis@broadcom.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797533358; l=4870;
 i=eric.davis@broadcom.com; s=20261014; h=from:subject:message-id;
 bh=zxcq8RQM5LoMEeHLREihkm9aC9H+FQxUVFubJo6QjD0=;
 b=gLJZ+FjLAaiZjkpVmk6YSnXGe/4W2GpuPFSJCJgFUoUfdIKxvgL7bhPRVjZFXjRQuSMHKNQ5G
 PWB02MxGpBzCvUBZE7CqiHdfC6OFARs3ng8b7CTRQBQsaqb/0yZ07hF
X-Developer-Key: i=eric.davis@broadcom.com; a=ed25519;
 pk=uy3oCTOYBipIPjryXGMynBmtPvbO6qN2FOrduzpiI4A=
X-Endpoint-Received: by B4 Relay for eric.davis@broadcom.com/20261014 with
 auth_id=1186
X-Original-From: Eric Davis <eric.davis@broadcom.com>
Reply-To: eric.davis@broadcom.com
Content-Transfer-Encoding: 7bit

From: Eric Davis <eric.davis@broadcom.com>

A device whose keys are wider than 32 bits has no way to name a region
through lkey and rkey. Carry the wide pair on the region and return it
from registration when userspace asks for it.

The attributes are optional in both directions, so a kernel that does not
know them ignores the request, and a region without a wide key answers
zero.

Signed-off-by: Eric Davis <eric.davis@broadcom.com>
---
 drivers/infiniband/core/uverbs_std_types_mr.c | 40 +++++++++++++++++++++++++--
 include/rdma/ib_verbs.h                       |  6 ++++
 include/uapi/rdma/ib_user_ioctl_cmds.h        |  4 +++
 3 files changed, 48 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/core/uverbs_std_types_mr.c b/drivers/infiniband/core/uverbs_std_types_mr.c
index 265e74dc4d28..a285455f7f80 100644
--- a/drivers/infiniband/core/uverbs_std_types_mr.c
+++ b/drivers/infiniband/core/uverbs_std_types_mr.c
@@ -184,6 +184,16 @@ static int UVERBS_HANDLER(UVERBS_METHOD_QUERY_MR)(
 
 	ret = uverbs_copy_to(attrs, UVERBS_ATTR_QUERY_MR_RESP_IOVA,
 			     &mr->iova, sizeof(mr->iova));
+	if (IS_UVERBS_COPY_ERR(ret))
+		return ret;
+
+	ret = uverbs_copy_to(attrs, UVERBS_ATTR_QUERY_MR_RESP_LKEY64,
+			     &mr->lkey64, sizeof(mr->lkey64));
+	if (IS_UVERBS_COPY_ERR(ret))
+		return ret;
+
+	ret = uverbs_copy_to(attrs, UVERBS_ATTR_QUERY_MR_RESP_RKEY64,
+			     &mr->rkey64, sizeof(mr->rkey64));
 
 	return IS_UVERBS_COPY_ERR(ret) ? ret : 0;
 }
@@ -276,7 +286,10 @@ static int UVERBS_HANDLER(UVERBS_METHOD_REG_DMABUF_MR)(
 	return ret;
 }
 
-/* Attributes that an extended MR registration uses. */
+/* Attributes that an extended MR registration uses. The wide key
+ * responses are not in the list, as an ordinary registration can return
+ * them too.
+ */
 static const u16 reg_mr_ext_attrs[] = {
 	UVERBS_ATTR_REG_MR_FLAGS,
 	UVERBS_ATTR_REG_MR_JKEY_HANDLE,
@@ -559,7 +572,18 @@ static int UVERBS_HANDLER(UVERBS_METHOD_REG_MR)(
 
 	ret = uverbs_copy_to(attrs, UVERBS_ATTR_REG_MR_RESP_RKEY,
 			     &mr->rkey, sizeof(mr->rkey));
-	return ret;
+	if (ret)
+		return ret;
+
+	ret = uverbs_copy_to(attrs, UVERBS_ATTR_REG_MR_RESP_LKEY64,
+			     &mr->lkey64, sizeof(mr->lkey64));
+	if (IS_UVERBS_COPY_ERR(ret))
+		return ret;
+
+	ret = uverbs_copy_to(attrs, UVERBS_ATTR_REG_MR_RESP_RKEY64,
+			     &mr->rkey64, sizeof(mr->rkey64));
+
+	return IS_UVERBS_COPY_ERR(ret) ? ret : 0;
 }
 
 DECLARE_UVERBS_NAMED_METHOD(
@@ -595,6 +619,12 @@ DECLARE_UVERBS_NAMED_METHOD(
 			    UVERBS_ATTR_TYPE(u64),
 			    UA_MANDATORY),
 	UVERBS_ATTR_PTR_OUT(UVERBS_ATTR_QUERY_MR_RESP_IOVA,
+			    UVERBS_ATTR_TYPE(u64),
+			    UA_OPTIONAL),
+	UVERBS_ATTR_PTR_OUT(UVERBS_ATTR_QUERY_MR_RESP_LKEY64,
+			    UVERBS_ATTR_TYPE(u64),
+			    UA_OPTIONAL),
+	UVERBS_ATTR_PTR_OUT(UVERBS_ATTR_QUERY_MR_RESP_RKEY64,
 			    UVERBS_ATTR_TYPE(u64),
 			    UA_OPTIONAL));
 
@@ -712,6 +742,12 @@ DECLARE_UVERBS_NAMED_METHOD(
 	UVERBS_ATTR_PTR_IN(UVERBS_ATTR_REG_MR_REQ_RKEY64,
 			   UVERBS_ATTR_TYPE(u64),
 			   UA_OPTIONAL),
+	UVERBS_ATTR_PTR_OUT(UVERBS_ATTR_REG_MR_RESP_LKEY64,
+			    UVERBS_ATTR_TYPE(u64),
+			    UA_OPTIONAL),
+	UVERBS_ATTR_PTR_OUT(UVERBS_ATTR_REG_MR_RESP_RKEY64,
+			    UVERBS_ATTR_TYPE(u64),
+			    UA_OPTIONAL),
 	UVERBS_ATTR_UHW());
 
 DECLARE_UVERBS_NAMED_METHOD_DESTROY(
diff --git a/include/rdma/ib_verbs.h b/include/rdma/ib_verbs.h
index 6f664c28b8ae..b9d426938418 100644
--- a/include/rdma/ib_verbs.h
+++ b/include/rdma/ib_verbs.h
@@ -2085,6 +2085,12 @@ struct ib_mr {
 		struct list_head	qp_entry;	/* FR */
 	};
 
+	/* 64b keys, set by a driver reporting IB_DEVICE_KEY64, else zero. The
+	 * driver sets them on every registration path, rereg_user_mr included,
+	 * where it also keeps a caller-chosen rkey or fails.
+	 */
+	u64		   lkey64;
+	u64		   rkey64;
 	/* the job this region is restricted to, NULL if it is unrestricted */
 	struct ib_jkey	  *jkey;
 	/* the region this one was derived from, NULL if registered fresh */
diff --git a/include/uapi/rdma/ib_user_ioctl_cmds.h b/include/uapi/rdma/ib_user_ioctl_cmds.h
index 0b3a8d5b63da..5afb010a61af 100644
--- a/include/uapi/rdma/ib_user_ioctl_cmds.h
+++ b/include/uapi/rdma/ib_user_ioctl_cmds.h
@@ -348,6 +348,8 @@ enum uverbs_attrs_query_mr_cmd_attr_ids {
 	UVERBS_ATTR_QUERY_MR_RESP_RKEY,
 	UVERBS_ATTR_QUERY_MR_RESP_LENGTH,
 	UVERBS_ATTR_QUERY_MR_RESP_IOVA,
+	UVERBS_ATTR_QUERY_MR_RESP_LKEY64,
+	UVERBS_ATTR_QUERY_MR_RESP_RKEY64,
 };
 
 enum uverbs_attrs_reg_dmabuf_mr_cmd_attr_ids {
@@ -379,6 +381,8 @@ enum uverbs_attrs_reg_mr_cmd_attr_ids {
 	UVERBS_ATTR_REG_MR_PARENT_MR_HANDLE,
 	UVERBS_ATTR_REG_MR_DERIVE_CNT,
 	UVERBS_ATTR_REG_MR_REQ_RKEY64,
+	UVERBS_ATTR_REG_MR_RESP_LKEY64,
+	UVERBS_ATTR_REG_MR_RESP_RKEY64,
 };
 
 enum uverbs_attrs_create_counters_cmd_attr_ids {

-- 
2.56.1


