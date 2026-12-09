Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821874;
	b=jQfQtiwdVGk/yLHm9ghg0mjGP7eJpSzdF5b75PR7r1QkGbV1Ly8Dye7zpkgOU56HwCzw
	 o/1ZkC7EtJvgGHVMgJ88ovmBNqxK2cZDeyG4T5hBQPVfUVI3GK5VPnQ9CKhhAwixjtjL3
	 Og7uMQ/QJhyx3CPIrYS/jzTSjylZy0IkHtXtyRLOFJVw/Kz816IlChJaBR2I5WZoM6L1F
	 K359IxeVePbKVU1jrZdlNElECBxU/gPOk86WQ/TB/Yy+VmpcYSFSuXrkXP9EUC9XKNv5G
	 xyuR0ZYi4koT8rEeGOuk+TCEAJmzURNt5T5jUjW4gzzEoVljtfmRIaHuErbDgRmiqOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5sTBnEYd2/IT9/V2GNPA/t2VysO1X2th9taI19IoYJM=;
	b=5Db+eq/thnn5zGFjE7ND3gVKXn0Bs0ee9Y6kHpq3bsf6npGtNoAN26wyIAt7HSxdMXXC
	 52t0Oca63fZUH/u9xKDv/CBQkq6ewLTJ+6ivBXDKc3oEXKlDJqE9rCTw4JaHATwh/0Vkc
	 NIjK7m3MWcWISxH7mOCMt6uyztmZP3EcG8Keu6gVuFSbqk6b4mk+l4Z3FHd0zmg471EKm
	 TW4p4EK/6g3BXLQC7mrY/qmlSDBL9s5C/adIj6oP9G977nGsF+lDPrIyBNI6Vs2PvnOqq
	 9FbwJ8NHZI5Q/2aQJ47CiJzKATzHYOZMhRH8r57IMaOZTG35PPPyO8HDC13w2NaTr4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qj2sP5Hx;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6407B606A689
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 13:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6407B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qj2sP5Hx
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso7733835e9.3
        for <linux-rdma@vger.kernel.org>; Wed, 09 Dec 2026 05:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796821871; x=1797426671; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5sTBnEYd2/IT9/V2GNPA/t2VysO1X2th9taI19IoYJM=;
        b=qj2sP5HxoZGLDnJLrRnVD+lIfbrouNE9jFYKOdKXAXKrb7v3374JGCGgZH83oto+DX
         lrGe30qADyiYsu5Y/jB0eczhzR4weHUI2Vy6UjK2OA6wM6CPlhR02Qf3bV373vsqLS3D
         A69LvS9SJYXsTO/8T2gZBZ1y8RfwzU56rluKnls0TnGDnYEZ68GybwHAwDINf1vBSWBQ
         DqkQu/50u7sfTq85NC1btssNtRMVaRx8jYbP8/H3Y1+EY5x+1GFVEb+BbRE3++lzRiu4
         H5squyVCY+QbWPCVp7HNuBfmSZV31Bs7W2UO48EJqKxh3FjZvQm7LZkE1oo80AWhUFmM
         DB+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821871; x=1797426671;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5sTBnEYd2/IT9/V2GNPA/t2VysO1X2th9taI19IoYJM=;
        b=kYU0q8w0DjcfQSRGirTCZy6Wq+WKdqqKXetht35uJuuJYsax56X1g+gujtTSXxKeM2
         7jQRzFZtauZITWi7ePgDc4RFbU+376HHmmbN1kVIKqG11YvN6636mv0Eqtc2avIalA98
         YNNv3CICRJ/2xC2cbiVuDlF62rKkCns0MNkV58qAjgEpPH7FsMap+TZek7RK7TGXhpBY
         kIdyqVvIPWpmV4f4X8glZj7cx6N/wwHhky7Ea/qDZmZ94Hf6xXt2yyrOhe82bhWiMlVZ
         34mB36o/ORp97T1/pBz3jhRgL6mq+bVRMhnDCDW53RCFgKrppGa6TgCuVmP3ofqlRSe+
         eEiw==
X-Forwarded-Encrypted: i=1; AL+hErHplzS8sZ/KjzCh5oTRU8s44euQVG6eE+jQrZM/JgjQocIUML3C1p1mckEV2k7+hSr1Vyy5qhlgjrV8@vger.kernel.org
X-Gm-Message-State: APuU4Z+agheCS1RZhOUkRm9vSsn6LLzM7J3ow7R2px3AOuBbSLEIvoZY
	cSqO9XsJ+6cvLYu3/2Tzux/Ctdg7a7r48upttJYFDpMnPWedCXWDcoYtHqMrWALKJlw=
X-Gm-Gg: AZFdTZe9fgoolCuUSczcLMPfnmqUCio7osMt8lKOi44fE/Td2Sj/AJQq9RSmgTl4S1s
	R3pDWpeqMjWINaWh+0sV3qUwuLICUHB7rz3iOdru9kp//nerNipRL/BF9ASF6gFMPVe3+0BMBed
	Se1UIoPTGnTYbwA2mCg74VKzzruwcVpP+J45j+Ql+/HzpJLGZkp6KbPLRIhYYo59ePXVev00bX9
	8f/snBr5COAJCy9tcpQwNOnTc/uUDqu3B6deqQ4yGaunzf9LkBDQP6QnHg6GRcWKfN8YeccU8sU
	MSb3GA10jhGuRrAekLrjJY6QAgLG2T8h58csgbiEgCYMbNBfzIbrpBq9EYwzI8va4eJRgdNRXkD
	a/Dy73kzf+SLiCbSNblL/asbE/WocYXRMWPw3eeyEd4+BVjRj7pUXLQYRIz9c2/RmWJiCic7p24
	CfQU1lp6KXgDq4uvhq5XQp0EqRtuqoYh+hM5NTJ3y23VrDXjMA6tdzwFwR3bCCT3njTK0k+0OgE
	9JA5E0eYpgq4xTQirf439YWKGCyDZ0fA7Kwwbi9hI8oCpqgDkktSddVq6W5ViyqaGMJaywrwrBG
	mNh/srXr4VHyIFzLECEDoWFLJCU=
X-Received: by 2002:a05:600c:3f0d:b0:4bb:76f6:d23a with SMTP id 5b1f17b1804b1-4bc0ed3d1b5mr51048105e9.21.1796821870655;
        Wed, 09 Dec 2026 05:11:10 -0800 (PST)
Received: from metepc ([46.197.185.3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d90bb9sm29997745e9.5.2026.12.09.05.11.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:11:10 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Moni Shoua <monis@mellanox.com>,
	Kamal Heib <kamalh@mellanox.com>,
	Amir Vadai <amirv@mellanox.com>,
	Doug Ledford <dledford@redhat.com>,
	Haggai Eran <haggaie@mellanox.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiayuan Chen <mrpre@163.com>,
	syzbot+96410bbea3c2f06f292f@syzkaller.appspotmail.com,
	=?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
Subject: [PATCH v2] RDMA/rxe: hold req_pkts lock in get_req() to fix data race
Date: Wed,  9 Dec 2026 16:10:07 +0300
Message-ID: <20261209131052.1265957-1-omermetekaya0@gmail.com>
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

get_req() calls skb_peek() on qp->req_pkts without holding the queue
lock while rxe_resp_queue_pkt() concurrently calls skb_queue_tail() on
the same queue. As skb_peek()'s documentation requires, callers must
hold the appropriate lock. Fix by holding req_pkts.lock around the
skb_peek() call.

  BUG: KCSAN: data-race in rxe_receiver / skb_queue_tail

  write (task 578, cpu 0):
   skb_queue_tail+0x80/0xa0 net/core/skbuff.c:4128
   rxe_resp_queue_pkt+0x3e/0x70 drivers/infiniband/sw/rxe/rxe_resp.c:53

  read (task 65, cpu 1):
   skb_peek include/linux/skbuff.h:2179
   get_req drivers/infiniband/sw/rxe/rxe_resp.c:62

Fixes: 8700e3e7c485 ("Soft RoCE driver")
Reported-by: syzbot+96410bbea3c2f06f292f@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=96410bbea3c2f06f292f
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
v2: Hold the queue lock in get_req() instead of adding READ_ONCE() to
    skb_peek()

 drivers/infiniband/sw/rxe/rxe_resp.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/sw/rxe/rxe_resp.c b/drivers/infiniband/sw/rxe/rxe_resp.c
index 02b16e2b49b8..776b46bf4aa1 100644
--- a/drivers/infiniband/sw/rxe/rxe_resp.c
+++ b/drivers/infiniband/sw/rxe/rxe_resp.c
@@ -58,13 +58,17 @@ static inline enum resp_states get_req(struct rxe_qp *qp,
 				       struct rxe_pkt_info **pkt_p)
 {
 	struct sk_buff *skb;
+	unsigned long flags;
 
+	spin_lock_irqsave(&qp->req_pkts.lock, flags);
 	skb = skb_peek(&qp->req_pkts);
+	if (skb)
+		*pkt_p = SKB_TO_PKT(skb);
+	spin_unlock_irqrestore(&qp->req_pkts.lock, flags);
+
 	if (!skb)
 		return RESPST_EXIT;
 
-	*pkt_p = SKB_TO_PKT(skb);
-
 	return (qp->resp.res) ? RESPST_READ_REPLY : RESPST_CHK_PSN;
 }
 
-- 
2.56.1

