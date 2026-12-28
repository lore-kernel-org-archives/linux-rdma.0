Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457513;
	b=zGlqFKadIj8pMX73UEWW6LdVQkR4p08Md4iMZYY2tCB4Wo3DKFU9mxxW1r6YxLE4H2A1
	 Kfb8aVUy7tSyyxHkJM485GgLGZoANGFrXjsbbxGpbtdfNgObFLV+o4dwX26CILrwQgcKJ
	 4at39Gz8B5qiERzt+M3h8GHcIusEiL3SNUdEyq/n//LmpTUG5PHWl5yHADHYz166fg1el
	 8n6VjNsSCDQ9pfoh5B0Amm+98Sgc2fP8YuB+keFH5g8vo3qk3+Ke5r3QAH2MmrBoc2so1
	 FQOPzPxHKGdLgMN83F4o2HluE7tXgFRlnCGN6ouMJREqvWFINRTd7GFJLYEE6hIqpJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zGw1X8oIjV8XhVBynUSl1AUFIf9+rm4YgHR0jg5gi6o=;
	b=ZRQ61zx4cQzcV1KWs1xrXjnJUImJCdRZKXrylCCiZRAxoMgkQezcAh+21++G9vtQHJc5
	 9/y/PRosUBv7EvdoNIK0rpJj7M9NZE1GomAxVWrepggM3HRs0ACDEF4np/CJQg1ViPfR/
	 p1hPLLsbQ48pRYt2dOAQAgDi+hNWzJI+EOmwLc+9j7EULpdjlbRYEN9oXXRdPPEQOgnv6
	 IWpy09BzZk0tkAzpfz2ONKXdEQxL2h1/SbayVniUHhffXhWGgla2qXLTV9v8yN3WsLmlO
	 ElYdKblwbrdAg1KTLmZ0rcR8Qo2wd5/PDorbR5tszl0HinJFfA5TTm8/pB7FNxXvtPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="a/xmCIum";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F28606A697
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 11:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66F28606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a/xmCIum
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so38152615e9.2
        for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 03:31:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798457512; x=1799062312; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zGw1X8oIjV8XhVBynUSl1AUFIf9+rm4YgHR0jg5gi6o=;
        b=a/xmCIumtYIA0f6ePiS+3dXdOD05+DxVN3hWKIWoRvCxzFUH+EqnY5AsEcbAQzR43z
         MFkOk72gtknhQ6eb6TgmEc8KGcfqSVwIX/oQ+qITpaMFDzD2QbS3w5ItNuIharwMaKrS
         T2UHurY8pX76h18UU5ueSNnnrujgQKXZ2H1oyiazfgY97+Tpss2Yqzpy1JFLeGGSZ465
         bKy6ujG6Qu41QjkG003om2mhnfT9OIKv9hDbgEjQAnHHAzxTVUZAHmYGtvrrpEkNFLvs
         hU6Xn5eswE226Ftt02qzOGXfGpKZDQ7by2fQcCAsG1TAOMSPQXJlf8PUqdzOqenCEtrD
         wnKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798457512; x=1799062312;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zGw1X8oIjV8XhVBynUSl1AUFIf9+rm4YgHR0jg5gi6o=;
        b=eKbRID0WJdIlYR2GugCZSiOetaxxrviZ2OeL7RUIJiSgEmnxU9j4fvHndXcTN9CkYV
         qR8cWNkmsN/khkSVtUBquHI1dzfryUZptG0PAZvz76K98Vr4RHFF+q0AGAMkGsklD5i0
         afeVr7NVimY6WPw8hUT1HuU17uNWdjRqXmDaBUGKQFFPjXxYifQqtYZS9/L40X7OlNZj
         zH/JNYOtStbivETdmK6iVuPlCbhjhMX9NVxL8/0mX0SEfBOqwJ7eaxJDS0AgAjuiuwkv
         Wa8RNlUnTq6ZL2mEQlB1gmZvlplCYFdjcituyYpBkDx1FhDT9oA53B7geCObjzEvjg5T
         BPhA==
X-Forwarded-Encrypted: i=1; AL+hErGFIqjf9j4JeGTE2N/Hfcyu6yRyudReXSgjA+AA1q31YUBLq2rwB/yKQfpAJtT+U5GZYd9IF1HX5aEW@vger.kernel.org
X-Gm-Message-State: AB4q+uEUz+TOBfxEl8q1VfnHhRp0GI5laFPRQerCjItQmzUsiDmx8thI
	XqiOXOclrdR5V9PVBLJaQXTAiCh/Js2Hf76KaFX+ylN4TBmFgBnOADcY
X-Gm-Gg: AZFdTZexEoHuLFmfYyEfJvMwQ4qECJp8cFJFhEFvviLlmU3j1BA8fMUGZ1+/yO1C1En
	xwHAOAyv0OjibNCBicyPUwT9cMT6IXxBSzN/rp4x6P+y2blWHD4CwXvDJTXGoGIk550Xk7boRbp
	c2VMrj4VMVL3jumOgJ2nhqs2OXBNpzwCAY2+Iho3QkoMK92hCOOQUbTYbsH8kgbXD+1GgrZ6PhJ
	u5uo+2qeH7zfdvJxLZ6cZBVeNrr1fKdT0qmSgdZfEq/47fzezIzMoThInhulaGdbdKQnLjyxujm
	jVHFdOz1nQUPSiu6eBm68HrY6mC7G1YVSl1lsXtTFZ3WwtsA0uAfoaZoiyrlFnpq20H/3HbfblJ
	pM65G2eUDv3c5A5+3DbJ/eKmTL5zLVSS1XTwRz0kk6Fw4rfn6gg6UebssutBdP6GtTid7rp9vJt
	aIkw9soPX5hRCGCkXtWOQ9rGeidPCqASZbracFbwbOivl5dRY54FY1adqShRkbjX7k6gPNNRTsw
	Zs5Ws3WyvvRMwU5kEBlFEW1VJpSnaEbb/nj9IymmVOGhlTHJV5PVXMaGFv0vK/RIvj07KVhaPF5
	P0Y3g/J4Zae2E8jhqttVV7yXsCVh6iCANONxkZ/2BOTQ1uH3
X-Received: by 2002:a05:600c:8b74:b0:4bd:be32:98a2 with SMTP id 5b1f17b1804b1-4bdcf8924f0mr301163395e9.11.1798457511800;
        Mon, 28 Dec 2026 03:31:51 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm29523121f8f.2.2026.12.28.03.31.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:31:51 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Li RongQing <lirongqing@baidu.com>,
	Jiale Yao <yaojiale02@163.com>,
	Doug Ledford <dledford@redhat.com>,
	Ira Weiny <iweiny@kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	Sagi Grimberg <sagig@mellanox.com>,
	Hal Rosenstock <hal@mellanox.com>
Cc: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>,
	syzbot+dc85416c4f95590b306a@syzkaller.appspotmail.com,
	linux-rdma@vger.kernel.org
Subject: [PATCH v2] IB/mad: Stop the CQ work before destroying the MAD QPs
Date: Mon, 28 Dec 2026 14:31:09 +0300
Message-ID: <20261228113132.253552-1-omermetekaya0@gmail.com>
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

The completion handlers return early once the port is off
ib_mad_port_list, but nothing waits for a handler that has already passed
that check. ib_mad_port_close() can then destroy the QP, and the handler
uses it in ib_post_recv().

This was safe while completions ran on port_priv->wq, as destroying that
workqueue flushed them. They now run on ib_comp_unbound_wq.

Disable the CQ work after taking the port off the list. This waits for a
running handler and keeps new ones from starting. Do the same when opening
the port fails.

Fixes: d53e11fdf053 ("IB/mad: use CQ abstraction")
Reported-by: syzbot+dc85416c4f95590b306a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=dc85416c4f95590b306a
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
v2: use disable_work_sync(), as flush_work() can miss a starting work

 drivers/infiniband/core/mad.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/infiniband/core/mad.c b/drivers/infiniband/core/mad.c
index 8124e0b5a87d..f796ac75344d 100644
--- a/drivers/infiniband/core/mad.c
+++ b/drivers/infiniband/core/mad.c
@@ -3306,6 +3306,7 @@ static int ib_mad_port_open(struct ib_device *device,
 	list_del_init(&port_priv->port_list);
 	spin_unlock_irqrestore(&ib_mad_port_list_lock, flags);
 
+	disable_work_sync(&port_priv->cq->work);
 	destroy_workqueue(port_priv->wq);
 error8:
 	destroy_mad_qp(&port_priv->qp_info[1]);
@@ -3343,6 +3344,7 @@ static int ib_mad_port_close(struct ib_device *device, u32 port_num)
 	list_del_init(&port_priv->port_list);
 	spin_unlock_irqrestore(&ib_mad_port_list_lock, flags);
 
+	disable_work_sync(&port_priv->cq->work);
 	destroy_workqueue(port_priv->wq);
 	destroy_mad_qp(&port_priv->qp_info[1]);
 	destroy_mad_qp(&port_priv->qp_info[0]);
-- 
2.98.0

