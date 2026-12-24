Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145687;
	b=eI12GZmHbaPNMs9n1szCj2wvIhjVkKyGpwmKT9jiQPDBjd/7gYV55tmv6aQmDcUabkKH
	 nSWSOsEOHbtiyF/gxx6bSY59BWSGJKyp42eZ0DcSW1TK2JaJCbwSGy8Afng0vKaR1YEB4
	 hvLRExD7JLOexqylFySXSunZhjY6wbX7Tpr2bVCuq1UMplQCUkDhYzIaUY5tBjSF5CnrL
	 qaqOxMGAyKPrwUtv9zWZAopHG7ayZLJuiZIH8kMpv6a+x3fZvYg63KUhc0s3YpCJhYm2Q
	 iNbdEhrMGvTjvtL7v8PzR9KXPeKfVXQ7gxA92KTC6imnOKVa1uo133jP1MZrDDZ73EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vx8cdlivcauJ5JTBjreR0H8Bz1QJcLJUGcFGDiJ44lk=;
	b=LZODm1/4F2U378CeMIOLLcWUHyTlNb+OD98lvag2c4KhV0wkaouMiusBHF2ZgwDNaE3/
	 Whp1KeppykEvP6ChEWzfnNjXdjWYgVdiqexi0Ideld3oBOGBz8mYyOEvMxg85r4R2drzl
	 GP2babP4Cz615v3F9LyUbfnG6+UxMTws2iuaDlKPrEyJPe7oLCfdeD8KWDN9xwfKd90Cs
	 KLveBacSzgPZiaBeiDddqGZDS9H5YVuREVcn/MmRNiMOt51uD9aZGiCns9y3vszQT4bux
	 01xapT1eGWUeLf4lauVe4b/obiZaOUXPcscub+D4VYJ8KFB2cA+uLRWMDSLJbDqhiww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="HUXpNl/P";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF67606A31A
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 20:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAF67606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HUXpNl/P
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso1813097f8f.2
        for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 12:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798145685; x=1798750485; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vx8cdlivcauJ5JTBjreR0H8Bz1QJcLJUGcFGDiJ44lk=;
        b=HUXpNl/PmLK+WvrJA5bYBmDWOiSi5jbKB4BKhHLMNzbqH0zqoOFhaqv7lRQT6eyl2P
         NEUEu46r8vKjPicbteNcTk++ba4oNWXrDOBxRAtqYnSoYxlBrfKzV5XoHa5TxybwPydc
         pt6uYmd8icVkXY74fFUBkwJGWChPcPYq3jduDEIw8apaTG3KNT+jIpD2VjYJdTw1FDF3
         wMqCLzXNdgoSs9exDOmizorj4wKScremh5ez4wOaZ4L+PoT8Ssbbu6ZOp7BOv9BldAWZ
         MJLrlhQSkLvHXjQGerbGjUruang7+m0Q23qSOy2mI9c+edaPA8nciFZBalBN3m6iEJwV
         dpdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145685; x=1798750485;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vx8cdlivcauJ5JTBjreR0H8Bz1QJcLJUGcFGDiJ44lk=;
        b=rh5OgmU4HYh0sNAaeGLxkn0mGho5QwlXbvcXA0VP3NK7g1z4BDrL7aRxXK3r8XdmE+
         +FlNe/I7DwSu3crfTO3Gg/8P/LlidFCd/eR6kD11A0yNPQVty2eyiBCvRTCYTBEoKIFA
         HZhtVmax5wcnrv2v3F1YsgGFS3dHdwa7P0793ZB+qa/D7QSIafJdsT7ogywqt28n8nWK
         hBwXPpvRDwMfYoBLbcfrRPB378GXgE5oP3d9hIpwVtvLMnynXI8Ue7PEA4X/tijU0rYx
         /3heEBmLlEQ8mFrs2H6NkQCLuuoAb+oJJ0JCBrBQx3OmhmwJLJx5bO08sjQjQEDVgVk0
         WWSw==
X-Gm-Message-State: AB4q+uEuEDaMjMSBm0eyBmfhGGd/x0hSUPxRyFDAIyGXZ8EJYDYxDznx
	sMT00XdHm5p/cSCaCZJEAcQgTNXYCGPBSNx2n2ta2z7vOZxxwnSk257d
X-Gm-Gg: AZFdTZcW1fZ1IYuTHC0BJKIUqVFrjqO8Ez+7UwLkk/Cy+eTRZLKXH4YcB94LIEhC529
	Gs7M7eGVjSCk+q1NMw6zF/GvuWzX1cCN8pH/hwi2yM1vnGCZh4P5ZC3zlfPSOPglwZnnyeMoW3t
	rct33CTnU/NNHQYQReMuKDTRPfAxOoIJ0yyxhLH5RQxjMIgiSz68YpD9dwB5XnxPElqBxIjr42f
	eKMXBN3axdtJEdXSBVCFZxkteKeAHNncbGlZTGD17qeU52KFf1zuYJw4mz8dbAp8jEZi+o3IYqX
	BZZi+E84xvtbHTgNUMWQU+GmGtk6LZJFPwPIKCks0DXYS53WGuBwq7jSufbbA8FsonEIRvxREtA
	x5AyuEAq3pI3JT3bPawid1T/199uhPjevgtjjg/o10xF97rGLWKEH2lPb6LupyxTCbn02x0SDHu
	XBtPmX1+lc5AZ7MqydtwLgpF+tEufUsJyW9tN/lL2ywm94bd5knBkbGjwVZfBJHajC27D/D5Ro1
	AePlzgjb+e3EZXjhiDs6V4msq3OEORPpySyPUlbORTJRETwgzQ9aj9ce2/DUDYT9NcHnLFu8hdS
	B4TulyTE4Wdx4uxxCZ63+gRoTL/wQHXYh00x5Nhw7KDQwSJQLJAZCdUgQsAxu9pXsAIYeJo=
X-Received: by 2002:adf:f00f:0:b0:4ef:debc:4030 with SMTP id ffacd0b85a97d-4effb7a5b2bmr13170079f8f.7.1798145684949;
        Thu, 24 Dec 2026 12:54:44 -0800 (PST)
Received: from metepc ([46.197.185.164])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm36038778f8f.12.2026.12.24.12.54.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:54:44 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	=?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>,
	Doug Ledford <dledford@redhat.com>,
	Christoph Hellwig <hch@infradead.org>,
	Ira Weiny <iweiny@kernel.org>,
	Hal Rosenstock <hal@mellanox.com>,
	Sagi Grimberg <sagig@mellanox.com>
Cc: linux-rdma@vger.kernel.org
Subject: [PATCH] IB/mad: Wait for agent_send_response() before freeing the agents
Date: Thu, 24 Dec 2026 23:54:10 +0300
Message-ID: <20261224205426.1878905-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.56.1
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

agent_send_response() looks up the port agent and then uses it without a
reference, sleeping in ib_create_ah_from_wc() in between.
ib_agent_port_close() can unregister and free the agent in that time.

agent_send_response() is only called by the receive completion handler, so
flush the CQ work after taking the agent port off the list.

Fixes: d53e11fdf053 ("IB/mad: use CQ abstraction")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 drivers/infiniband/core/agent.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/infiniband/core/agent.c b/drivers/infiniband/core/agent.c
index 7847ede210bf..7a5fe4b61c7f 100644
--- a/drivers/infiniband/core/agent.c
+++ b/drivers/infiniband/core/agent.c
@@ -222,6 +222,11 @@ int ib_agent_port_close(struct ib_device *device, int port_num)
 	list_del(&port_priv->port_list);
 	spin_unlock_irqrestore(&ib_agent_port_list_lock, flags);
 
+	if (port_priv->agent[1])
+		flush_work(&port_priv->agent[1]->qp->recv_cq->work);
+	if (port_priv->agent[0])
+		flush_work(&port_priv->agent[0]->qp->recv_cq->work);
+
 	if (port_priv->agent[1])
 		ib_unregister_mad_agent(port_priv->agent[1]);
 	if (port_priv->agent[0])
-- 
2.56.1

