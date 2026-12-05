Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481694;
	b=vosWRIxq1Y+cEGA0IRLESJJ9K5cGC6H4Ww4pXY/nDTlepm3ykG79waK16EN2hy1chtfW
	 gEDJK+tzEAtXMNb27Jx8flJuOC4qTMolanYWZL1KhV63UjeV19KhJ98QekO5IApJbSg48
	 av91ZrZSMff14VvbWUPSJSo2KkCCWhUe+gB8udWoQTzrkCsfZAXDYg1CG2/ySnvFKPUna
	 mpsHn4+W71MOgHlZiATXlKfu1uSxBrGm2xU7hM+k6iWY9jvtm6Ykg8mwi9LYVUlKpxKV8
	 mrknvICkg8ofR1ICg1l6kdR+A3TJEqFlqSbx6d1HQN1jltLDunZZ/006NPZiPBretvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3YaQQwgPDR4LYF3xJUZQlzYRwF+jZ03d34yK4FW4rsI=;
	b=cSQhjT9yk1fCDDX/K8MqRxqJzE3DVnmoue5dvlqXSY9OqAwTiJbSD8S07qQR4NYcW10W
	 8A4cwxQrIVlRjibls0m3IAL/bnwlRNHEfwutTqSIEz2lehWoEjhJ+FWKm4gDs5KXHVpeL
	 /AyG/i5+WN012HLXJIpM+fHzEUnkZ+2RUeVero5CIKmENDX5e97scdluRuMYC5uV7bPI9
	 0QA5xKjfDeosJl4jJCCx766JKLl7cKa3yVZQY/naQjGA0tIP8XhTW2nx7jv9Jt6Jpjs5x
	 Tpckks5kmwI1t/slCwlDE60FmvruczfhVeZi+Wp0NeCRkmwoCcNmVzxOdhwuYFBrWsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GWOk/RZ7";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C88A606A688
	for <linux-rdma@vger.kernel.org>; Sat,  5 Dec 2026 14:41:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C88A606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GWOk/RZ7
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38431138772so2689031eec.1
        for <linux-rdma@vger.kernel.org>; Sat, 05 Dec 2026 06:41:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796481693; x=1797086493; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3YaQQwgPDR4LYF3xJUZQlzYRwF+jZ03d34yK4FW4rsI=;
        b=GWOk/RZ7MlSGmlzhfHCwZ38xMWl0mnsXSrb/3zEwFkwEbm+WK7YbVknKGXzoGbIVZD
         42A8TFGUi7K+I6yFDWY0PJkPjKthb7XpxEP8vsXlhY3+RZORm+v+r7k0B84S41UvdBbY
         pUjQKIK28jpRLQSJq11eT+5AC4x4qCsf8ii98i0zCg8v1AQkRThSkd8xa59S21NAyulo
         GEGF7P7I0vryZJhQSgBtzomdaP+CS+FpOMPL3OMctPlQKj0vHzzc5/9Utxe5EYEoV3aJ
         czhbfYBzVhQhe2L0/2WJ7FyZT/keY/53a9X3S1MkDpMeu9D3tmOYOILUd6JfVdQAi60q
         D0/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796481693; x=1797086493;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3YaQQwgPDR4LYF3xJUZQlzYRwF+jZ03d34yK4FW4rsI=;
        b=0XV4dXAT0yT3L/sFqH3BZ/6Vko7qNKy1/x2t0xfLPE0WFml6da1XtPg767d//7vICy
         C3/U9GYrGHtMeFMouh+5MUQTOQnzOypIvN2Tk9ja6bXzvh5Kzr+2XugD1xEjFmVDqVpA
         dG5R0XLFBx7gvSZGYKdwzyqmvgX76Cb8JLAOx2HWnmQ46BeBw+Z3WIC8Fqgjz8Udi8FS
         jQU9P+AyqDUy8fxBnW0Bzgwa2eSj3fcLCHNqdYzXjDy1hr+ZvuOmkPNhKtPWiHMFgTG7
         ZmG3P0vACfSTs3YNS0YZ7oGIAbBL5mBQuKlwkCePPnNiVgTUmMDiRwF+JEKyN2T3dlDE
         3C8w==
X-Forwarded-Encrypted: i=1; AL+hErEEaM1Z0/GjeNF9M1gJekEZXwoXVcS8vHM0mTbGR0iltm+D4wRhAP92QQmpKKwhyVmVKn8aDMVKMQWT@vger.kernel.org
X-Gm-Message-State: AB4q+uGbNPfGUVFfwJrZ5RReLyPq89OivnKRBxjrCv7r3MwV3G3mgIKx
	L6DPbVTDVXuh7QSUAmTaDz8bP0Q+y95AVRIH+49pw8ZYvVEDrJztvGzHfXC60ZyYX9Dv73LX
X-Gm-Gg: AZFdTZeuZ4KMMqcamiw1Hi0ozJtlfFzirgZs/QQF80Jv/+4PINYu7mDUwxUkJACYNls
	3qy1bSkpBInct5qv805Z08LPYJpCfnde8CxcBGyTtVCLk0vvepsVSSc+L70RVJgKaHWeiJHUtR5
	r8XyAkGCMq0QAQe2nOgCenxgpF9AjAiYKayOpqs+LEdtcvqrgj+c163uwTjsWBOuM/KERYIrXeU
	ZtsIJQv+CwycyGh31ukKI3PQlaXpvJ/15D2pNhYhQPtNJCQKSh8z74MPFux8hDJoKNZwjCV1aI2
	6RnzmkG8Me2eSxoi8hF7yPvIlq7mfO93y/3bAwnuWhUTR7tTUNl2duf19BK1+q2YIpm9mxirzab
	GbfD7bBzDx/O0dcO9xzFzKEWu8/SrJ+wHS1OBNPGoKgpKL07iX2FpQtc+cn4smjmIe+CEycYOIR
	ZNuxDdcoutABnegmOyHFV/acGGM+AB3r7+J3LA4uTHuGhk9D7BDBFPTK8p56pAItdxd1AaJtzNK
	mcjUZdk/OsOF5Q1+0kXne0XJiEcQS544eitbQEdOhqzEFgAjP9DC1Cfg8SFYP2A+PRaARt8pT7b
	BpGwr2mSfap2mxrxGYs9oBxlC7HMovi6exy1n6a0NKruX+fEcjQA8PbQPmoiFVWXg4N9rjfK1JP
	i9im7oEWUdhWVFX2Cl9Vq97Vot7xl2E4rKsmayeH3w32kgYEbahVzFWzpUJCKlySi+0xV2lBLj7
	353XH8Kqf0gmgn09oGOv+kfbAi4498BAYKpMqs6moVw+rUCicwLC7g8BZmW8cxhEzpZOYGpkJVS
	qxJ9FZLBsIgZF7fsQFjmCLfFr69UEELkyhkPvhG2r7nwTGoq84tuAw=
X-Received: by 2002:a05:693c:41d3:20b0:387:2e08:8085 with SMTP id 5a478bee46e88-387521f255bmr5713633eec.31.1796481693009;
        Sat, 05 Dec 2026 06:41:33 -0800 (PST)
Received: from localhost.localdomain (14-201-175-51.tpgi.com.au. [14.201.175.51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm20149926eec.20.2026.12.05.06.41.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:41:32 -0800 (PST)
From: Daniel Wade <danjwade95@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Jeffin Philip <jeffinphilip14@gmail.com>,
	Shuangpeng Bai <shuangpeng.kernel@gmail.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] RDMA/iwpm: reject a port-mapper reply meant for another request type
Date: Sun,  6 Dec 2026 01:11:11 +1030
Message-Id: <20261205144111.8366-2-danjwade95@gmail.com>
X-Mailer: git-send-email 2.39.0.windows.2
In-Reply-To: <20261205144111.8366-1-danjwade95@gmail.com>
References: <20261205144111.8366-1-danjwade95@gmail.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Requests are looked up by sequence number only, and req_buffer is a
void * that the two producers point at different types: a 48-byte
struct iwpm_dev_data from iwpm_register_pid(), a 516-byte struct
iwpm_sa_data from iwpm_add_mapping().

So an ADD_MAPPING reply to a REG_PID request copies 128 bytes to offset
128 of the 48-byte object, over another local of iw_cm_map(). The copy
only happens if the sockaddr family matches first. That family is read
from dev_name[]. So it takes a device whose name begins with those two
bytes, which needs CAP_NET_ADMIN to create.

Record the op each request expects and refuse a reply that does not
match.

Fixes: 30dc5e63d6a5 ("RDMA/core: Add support for iWARP Port Mapper user space service")
Signed-off-by: Daniel Wade <danjwade95@gmail.com>
---

Notes:
    Reproduced on the same kernel: an ADD_MAPPING reply to a REG_PID request is
    refused with "Request does not expect this reply" and the request then times
    out normally. The 1/2 test is unchanged by this patch.

 drivers/infiniband/core/iwpm_msg.c  | 24 ++++++++++++++++++++++--
 drivers/infiniband/core/iwpm_util.c |  4 +++-
 drivers/infiniband/core/iwpm_util.h |  4 +++-
 3 files changed, 28 insertions(+), 4 deletions(-)

diff --git a/drivers/infiniband/core/iwpm_msg.c b/drivers/infiniband/core/iwpm_msg.c
index d050aa0db30fb..1d77349db51e5 100644
--- a/drivers/infiniband/core/iwpm_msg.c
+++ b/drivers/infiniband/core/iwpm_msg.c
@@ -78,7 +78,9 @@ int iwpm_register_pid(struct iwpm_dev_data *pm_msg, u8 nl_client)
 		goto pid_query_error;
 	}
 	nlh->nlmsg_seq = iwpm_get_nlmsg_seq();
-	nlmsg_request = iwpm_get_nlmsg_request(nlh->nlmsg_seq, nl_client, GFP_KERNEL);
+	nlmsg_request = iwpm_get_nlmsg_request(nlh->nlmsg_seq,
+					       RDMA_NL_IWPM_REG_PID,
+					       nl_client, GFP_KERNEL);
 	if (!nlmsg_request) {
 		err_str = "Unable to allocate netlink request";
 		goto pid_query_error;
@@ -161,7 +163,9 @@ int iwpm_add_mapping(struct iwpm_sa_data *pm_msg, u8 nl_client)
 		goto add_mapping_error;
 	}
 	nlh->nlmsg_seq = iwpm_get_nlmsg_seq();
-	nlmsg_request = iwpm_get_nlmsg_request(nlh->nlmsg_seq, nl_client, GFP_KERNEL);
+	nlmsg_request = iwpm_get_nlmsg_request(nlh->nlmsg_seq,
+					       RDMA_NL_IWPM_ADD_MAPPING,
+					       nl_client, GFP_KERNEL);
 	if (!nlmsg_request) {
 		err_str = "Unable to allocate netlink request";
 		goto add_mapping_error;
@@ -246,6 +250,7 @@ int iwpm_add_and_query_mapping(struct iwpm_sa_data *pm_msg, u8 nl_client)
 	}
 	nlh->nlmsg_seq = iwpm_get_nlmsg_seq();
 	nlmsg_request = iwpm_get_nlmsg_request(nlh->nlmsg_seq,
+				RDMA_NL_IWPM_QUERY_MAPPING,
 				nl_client, GFP_KERNEL);
 	if (!nlmsg_request) {
 		err_str = "Unable to allocate netlink request";
@@ -404,6 +409,11 @@ int iwpm_register_pid_cb(struct sk_buff *skb, struct netlink_callback *cb)
 				 __func__, msg_seq);
 		return -EINVAL;
 	}
+	if (nlmsg_request->nl_op != RDMA_NL_IWPM_REG_PID) {
+		pr_info("%s: Request does not expect this reply\n", __func__);
+		kref_put(&nlmsg_request->kref, iwpm_free_nlmsg_request);
+		return -EINVAL;
+	}
 	pm_msg = nlmsg_request->req_buffer;
 	nl_client = nlmsg_request->nl_client;
 	dev_name = (char *)nla_data(nltb[IWPM_NLA_RREG_IBDEV_NAME]);
@@ -478,6 +488,11 @@ int iwpm_add_mapping_cb(struct sk_buff *skb, struct netlink_callback *cb)
 				 __func__, msg_seq);
 		return -EINVAL;
 	}
+	if (nlmsg_request->nl_op != RDMA_NL_IWPM_ADD_MAPPING) {
+		pr_info("%s: Request does not expect this reply\n", __func__);
+		kref_put(&nlmsg_request->kref, iwpm_free_nlmsg_request);
+		return -EINVAL;
+	}
 	pm_msg = nlmsg_request->req_buffer;
 	local_sockaddr = (struct sockaddr_storage *)
 			nla_data(nltb[IWPM_NLA_RMANAGE_ADDR]);
@@ -557,6 +572,11 @@ int iwpm_add_and_query_mapping_cb(struct sk_buff *skb,
 				 __func__, msg_seq);
 		return -EINVAL;
 	}
+	if (nlmsg_request->nl_op != RDMA_NL_IWPM_QUERY_MAPPING) {
+		pr_info("%s: Request does not expect this reply\n", __func__);
+		kref_put(&nlmsg_request->kref, iwpm_free_nlmsg_request);
+		return -EINVAL;
+	}
 	pm_msg = nlmsg_request->req_buffer;
 	local_sockaddr = (struct sockaddr_storage *)
 			nla_data(nltb[IWPM_NLA_RQUERY_LOCAL_ADDR]);
diff --git a/drivers/infiniband/core/iwpm_util.c b/drivers/infiniband/core/iwpm_util.c
index 639ea80373ea6..2b336e1781b33 100644
--- a/drivers/infiniband/core/iwpm_util.c
+++ b/drivers/infiniband/core/iwpm_util.c
@@ -305,7 +305,8 @@ int iwpm_get_remote_info(struct sockaddr_storage *mapped_loc_addr,
 }
 
 struct iwpm_nlmsg_request *iwpm_get_nlmsg_request(__u32 nlmsg_seq,
-					u8 nl_client, gfp_t gfp)
+					u16 nl_op, u8 nl_client,
+					gfp_t gfp)
 {
 	struct iwpm_nlmsg_request *nlmsg_request;
 	unsigned long flags;
@@ -316,6 +317,7 @@ struct iwpm_nlmsg_request *iwpm_get_nlmsg_request(__u32 nlmsg_seq,
 
 	kref_init(&nlmsg_request->kref);
 	nlmsg_request->nlmsg_seq = nlmsg_seq;
+	nlmsg_request->nl_op = nl_op;
 	nlmsg_request->nl_client = nl_client;
 	nlmsg_request->request_done = 0;
 	nlmsg_request->err_code = 0;
diff --git a/drivers/infiniband/core/iwpm_util.h b/drivers/infiniband/core/iwpm_util.h
index d6fc8402158a3..d612d0fc2c173 100644
--- a/drivers/infiniband/core/iwpm_util.h
+++ b/drivers/infiniband/core/iwpm_util.h
@@ -65,6 +65,7 @@ struct iwpm_nlmsg_request {
 	struct list_head    inprocess_list;
 	__u32               nlmsg_seq;
 	void                *req_buffer;
+	u16                 nl_op;
 	u8	            nl_client;
 	u8                  request_done;
 	u16                 err_code;
@@ -103,7 +104,8 @@ struct iwpm_admin_data {
  * otherwise returns NULL
  */
 struct iwpm_nlmsg_request *iwpm_get_nlmsg_request(__u32 nlmsg_seq,
-						u8 nl_client, gfp_t gfp);
+						u16 nl_op, u8 nl_client,
+						gfp_t gfp);
 
 /**
  * iwpm_free_nlmsg_request - Deallocate netlink message request
