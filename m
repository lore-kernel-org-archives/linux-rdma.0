Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457679;
	b=VG46qHtoVDKVRKcQ6kiup4m0e37mx5wjmP1vPDQtrFQHHJPUJ0aos2Z14kXtoxR8D+ZS
	 hpxlfRco5b5X9FJxYEKZsWnOvnKDb2wiLxUIN3k3IfTvHHg6zYWCEShVmwSUbl11Comz7
	 S4iLF6hcy2K7OMDiC94FPErnbQwQKyWL8XwrF+Tx7oIkfQXTOmJ7MuslzFKQxGIK7FW0J
	 5CVdPViphjWnTiwAq+R0xwDcjB1+o0DtCE9QxdiEe33WJqI050re6CBYU8l1dmNFzp/gD
	 xhRztdHaZRf7pLWMRA5E477vo7roAyYApRpKwEgpqyzP0lLqpfCeQjR4cTwZp54OAZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lnGHNY9Nku12Wa2ypHbvk2YFnQakJ9l/OGaWjbKOutA=;
	b=u+zs6P9SDJjz46OH9v/vX9wEJbbkHSLBDmWCzJIV3PG1S5KUftrMfEetpKeFxgDCNrWp
	 k7yxYmegzoAtLtGoGaXfjOZCyfdkvsNblWqkaPCKCwns9xqwfeqzs+mt0C/k82nbel+e/
	 Rg66F6ENG/GFJ2L/SxgNy/t95fDuHH8043IYtXStk12NGKk/oU030a5bpSE7Tbz0G638E
	 7+hzkZL2JnGVL38H0PxjRsSsVjuhRda8raN9q1q/6+1sVgoF33ddJM3CsNaeucwNAoK7k
	 T5Up9uPUxmZ8txeovKjna+lN7XdBCft+aU58eE8pWvMwKhN0iPAOzNgHKyVejPa5Wgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyIqanxI;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB81606A31F
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 11:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DB81606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyIqanxI
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so36534415e9.0
        for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 03:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798457678; x=1799062478; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lnGHNY9Nku12Wa2ypHbvk2YFnQakJ9l/OGaWjbKOutA=;
        b=QyIqanxId38QPqJCkt/D19M1p8wvYGxiLajJOulmYY9WcPQK6j5nL9hGRpF4iIwmFa
         LSpbRGX/M8tJ/TX6Dl5n2hUDlH2GzrgXKKUUojG6SkfAPJnYp53SDX//QNdHmhnR4cg9
         M8lhRlb+nGE45w7NjddBJlPI2WfK8YUc0UTBOY5r6wg7gEG5x3+ocwDWpS76Zo3XMHBf
         BIXvYX04woiorQC3Qa2qwOQl8PHuY1fWieyujiCb37of63kIEszVhlGgK/OttfwG7O6+
         J34kFGNFa9YGKu1bsNopKSNn5nNUrM5qZntuxN+yQhLlNMLc4+3pF0/yAehV5jm2lo83
         GoJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798457678; x=1799062478;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lnGHNY9Nku12Wa2ypHbvk2YFnQakJ9l/OGaWjbKOutA=;
        b=tAo3OrgswwM5hh/pghpXULRbAqaNanyQP+C/UaILOApivEmCZMcDcl2rxExBsKyK8+
         yUUV4rzokMxY1uNzRkzl/OiyIw15guLa0G9wyMCtHA8iKbmCd6GrtRxxcsK8RixsNVIc
         AWK6W2K7doCWaWksEBQHw2LvdZex2oNwhNRTqpxnG3ncJoy0S7FgFot1ai87ypEMVeUH
         RMafrcGBSppFR834Qj81jZPt4xgNKFfTSECPfFghSY7+GTFZgMijFnuUsoMxnYJ9NsHB
         0gFmPQKU9y6grg+0HZi9qpjwL1+GN2A60veQS5rmE+K3TPyys91b9yIKbrR/QhoXIocp
         nzxg==
X-Forwarded-Encrypted: i=1; AL+hErHtbbUgvU+4S4mVjJPrlPyrzy96VpsHEXyA4vL3u0peatz+/55O1dvm3OOtFj2+4Tuw4hMfYn0RkQok@vger.kernel.org
X-Gm-Message-State: AB4q+uHRvhAWTFRynr3TUUibpA1vdD+aeECKS1xCeNlHbKYrzVRD8Iva
	K4FYGyxPblWeyjl6HAd9HqJ4ipS5BcBedb48gzlerw0ue71joFwAwmw/
X-Gm-Gg: AZFdTZfaLXO40NnlRzyiSuAzVPCelIi2wC6ZAvJwhYbdm5s4YtG+8Y0xtUC/JEyTsgN
	1fUa9mq+sJJgbRjzYrnqnS0ZODIH8KRARv8Xx6jrMjGvvC8nM2+6mnO4yX8G7OwgRUBzMrNv3cz
	orF+3rpAytWO9HaAazpydKqQHnr0JMuRqhy/oR00B885i0TREMVu59xZpRTJjk60CrBClcgyc3+
	/Gy55QLtvjEmBbSBJLcKIl5z6VenmKtxOKSDhvAiGA8kR+tZiSixvSGs5J5hbamMGcTgkO5ENWd
	Wqr9zE3yG94mksksmwObDam3KzO32bCotzewd/4E1UY3mV5Jz+KMWFKhmkPzGJZ7VqpLnGUsAV4
	sCiAMncedQFScYmrnyIkuZyCzE6XRZtkLDvXZQhTsHUkVrhgFRulBF+ol7oq5O7CGoo7/iVp6Tx
	CkyJg6lJkSKHEyVhNuhN6b9W1zY4mdRVF6athTj/x48eR0wHuGzlrn8re+NUqrRxuRoNrvBBNKu
	Zu8XDRLFoHwjxIs90DsvTFOWHvbZZadVsDJSEOS0DgRkI4MFSeI+sD7Bg49YB8ueamXLKEtm9fB
	pM8wB6t3mODvJQtG+YmhnhZrOnrot9vYURScbnhKpx9dWVtf
X-Received: by 2002:a05:600c:c83:b0:4bd:a3fe:3ee with SMTP id 5b1f17b1804b1-4bdcf8ba123mr314300385e9.5.1798457677584;
        Mon, 28 Dec 2026 03:34:37 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm844524605e9.2.2026.12.28.03.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:34:37 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Sagi Grimberg <sagig@mellanox.com>,
	Ira Weiny <iweiny@kernel.org>,
	Hal Rosenstock <hal@mellanox.com>,
	Doug Ledford <dledford@redhat.com>,
	Christoph Hellwig <hch@infradead.org>
Cc: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>,
	linux-rdma@vger.kernel.org
Subject: [PATCH v2] IB/mad: Wait for agent_send_response() before freeing the agents
Date: Mon, 28 Dec 2026 14:33:26 +0300
Message-ID: <20261228113410.254235-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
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

agent_send_response() looks up the agent port and then uses it without a
reference, sleeping in ib_create_ah_from_wc() in between.
ib_agent_port_close() can unregister and free the agents in that time.

Take a reference on the agent port during the lookup and wait for it to be
dropped before unregistering the agents.

Fixes: d53e11fdf053 ("IB/mad: use CQ abstraction")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
v2: count references instead of flushing the CQ work

 drivers/infiniband/core/agent.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/core/agent.c b/drivers/infiniband/core/agent.c
index 7847ede210bf..28d8c7030ebc 100644
--- a/drivers/infiniband/core/agent.c
+++ b/drivers/infiniband/core/agent.c
@@ -48,6 +48,8 @@
 struct ib_agent_port_private {
 	struct list_head port_list;
 	struct ib_mad_agent *agent[2];
+	refcount_t refcount;
+	struct completion comp;
 };
 
 static DEFINE_SPINLOCK(ib_agent_port_list_lock);
@@ -83,10 +85,18 @@ ib_get_agent_port(const struct ib_device *device, int port_num)
 
 	spin_lock_irqsave(&ib_agent_port_list_lock, flags);
 	entry = __ib_get_agent_port(device, port_num);
+	if (entry)
+		refcount_inc(&entry->refcount);
 	spin_unlock_irqrestore(&ib_agent_port_list_lock, flags);
 	return entry;
 }
 
+static void ib_put_agent_port(struct ib_agent_port_private *port_priv)
+{
+	if (refcount_dec_and_test(&port_priv->refcount))
+		complete(&port_priv->comp);
+}
+
 void agent_send_response(const struct ib_mad_hdr *mad_hdr, const struct ib_grh *grh,
 			 const struct ib_wc *wc, const struct ib_device *device,
 			 int port_num, int qpn, size_t resp_mad_len, bool opa)
@@ -111,7 +121,7 @@ void agent_send_response(const struct ib_mad_hdr *mad_hdr, const struct ib_grh *
 	ah = ib_create_ah_from_wc(agent->qp->pd, wc, grh, port_num);
 	if (IS_ERR(ah)) {
 		dev_err(&device->dev, "ib_create_ah_from_wc error %pe\n", ah);
-		return;
+		goto out;
 	}
 
 	if (opa && mad_hdr->base_version != OPA_MGMT_BASE_VERSION)
@@ -141,11 +151,13 @@ void agent_send_response(const struct ib_mad_hdr *mad_hdr, const struct ib_grh *
 		dev_err(&device->dev, "ib_post_send_mad error\n");
 		goto err2;
 	}
-	return;
+	goto out;
 err2:
 	ib_free_send_mad(send_buf);
 err1:
 	rdma_destroy_ah(ah, RDMA_DESTROY_AH_SLEEPABLE);
+out:
+	ib_put_agent_port(port_priv);
 }
 
 static void agent_send_handler(struct ib_mad_agent *mad_agent,
@@ -168,6 +180,9 @@ int ib_agent_port_open(struct ib_device *device, int port_num)
 		goto error1;
 	}
 
+	refcount_set(&port_priv->refcount, 1);
+	init_completion(&port_priv->comp);
+
 	if (rdma_cap_ib_smi(device, port_num)) {
 		/* Obtain send only MAD agent for SMI QP */
 		port_priv->agent[0] = ib_register_mad_agent(device, port_num,
@@ -222,6 +237,9 @@ int ib_agent_port_close(struct ib_device *device, int port_num)
 	list_del(&port_priv->port_list);
 	spin_unlock_irqrestore(&ib_agent_port_list_lock, flags);
 
+	ib_put_agent_port(port_priv);
+	wait_for_completion(&port_priv->comp);
+
 	if (port_priv->agent[1])
 		ib_unregister_mad_agent(port_priv->agent[1]);
 	if (port_priv->agent[0])
-- 
2.98.0

