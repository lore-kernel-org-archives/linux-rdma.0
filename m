Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145652;
	b=zDRBzdXqssnslTG3UJ0bZ0sWjwPOG79i1WE6kh7AGsJ1RQET4O1eNntiyiDIg71AAt5q
	 RqT2bm3AyemOLqNhwJku92gejyQ6/3CRS0IfgzcXK3fokauJqNFq9t1Z3cuNEY8aOowpJ
	 UwesEn2lvRkukP3l/pDUyoNsVa7oILdjjseI36GFpmbN+FWmsSWv6xmS2RWxR+y0nPWpP
	 6Gw+XuPg0SlG2FE1QRyDetUF1mTArEZxWzMw/eXIey0d9zQ4eldX/wmVyAfNyEjpGGO5P
	 CVwBDlwq351ZogVXu/WM1j8oEGM3xN+9NLOoSmf8qH3rAme6viwAr4glb9Lsga9gkLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7nJj7/n0/l5S3bGXVrDaYX3/84IP/xqnXHg5GLY1mNE=;
	b=bxHICVVorRWA5Ganif/MacfOjBJpFZeulMDZuBSIHIutRi/5j/J9i7sfIyyg/swAyKK2
	 xvQ/Ei3KwGp9c/P7/bMbTMgFkJuaYBo/Hgbs1epWL3U3W2Yvb5BxMLlnfxtgI+rL9rf8B
	 H6beVe64WCAq6K2pVqrp/gTvLcEB8+rwqCbuh+niUx+67p+fUc0iQs0n+hCkU3Hrbuehc
	 HWEUJxaSNw8DfKQa+hmso8G+ctlP7zv8TlTBgu3QZybAObTEeLmDeqjhbhAIj3TYfkgAM
	 7d/PeFTLT79AkkNntl2HaJvOf0Ue4Y3+YO+u3wpbeCPc70+D65c1uZc/RPzKlAqyfqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lDPg8IJK;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63CD6606A31A
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 20:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63CD6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lDPg8IJK
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so21609065e9.0
        for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 12:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798145651; x=1798750451; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7nJj7/n0/l5S3bGXVrDaYX3/84IP/xqnXHg5GLY1mNE=;
        b=lDPg8IJKlqeRtjR880w4xAGXJXwFDL+YPkp/I2wp3S/TbSJXYdHnu6XEFi70ALCxdb
         nq6qgXpbq2HnChhMb6dpGOesMm7yWUCUqcGDGCTc8gu7C0EAgRSA3SRcbviP9kC8pndj
         ovlG9/tgFooonVRMvxGEYHuVzvKiP6gwG5J0wt+ThroCpyMC2zC7veM+ZsbkLoicu2qh
         3HLG2MeJZV4vmZeypz+ZydloIn5HBmKI4d1bBcRjJ01Cev4V3dNHRuvITDJp1LIa/P5r
         Z0S79xb9DAqXROc9mnVdXYEWatFr5h31oBzFOySVQfb+k8yMyObkQCSV2uItnl29OMo5
         BxCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145651; x=1798750451;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7nJj7/n0/l5S3bGXVrDaYX3/84IP/xqnXHg5GLY1mNE=;
        b=D5Xb8BCcwUGQymSvc0ogfLGI44RU+SC1c19i3mDhgt1IGHE1LKUHocKTi399JTNbLQ
         +rW5Qi0qHSrWW4lRXdBZRK5DQmdraERMZYTpxOVjc3KvUSIb7u+PbcTR37+mFjfbYOrW
         2VuiydBgkKb4zPu6UNEzxF7mVdu0MiMcJQhjfVtAcmtkQFh6ZjPhwrm6Yq8H9BfMIsRP
         ye8GV+iR71D7t1gslZScyiy8DtL2DlLEfFBk58BLYxHNgg4YOrg6kZTvFcpkKJFcSdG7
         iJvAtHEvK30rZKv9SSWgdBaNihY7oUjw35ry9XiQiU3pZF5qSCYRfe2R4CkJKXBdf58O
         fzwA==
X-Forwarded-Encrypted: i=1; AL+hErHtxHsVC6ZeFug9EX5FBeHoDFJARJ/73djGhWds17n58H+/wVgUltgzT0a741tT+gvecEa51EvcaslW@vger.kernel.org
X-Gm-Message-State: AB4q+uGMH3UnCtURftuRoaH6ohB5HoJZhp/6e+Pa/cHABBQvPYQyej0j
	nApnmfG79+FJtQ84akOjCLNiuQuRlXLnZxXGoo32wctizH3QSqK0VDhj
X-Gm-Gg: AZFdTZc2bcwm3yGOixVjiN/DFIQUSLspF3bnHLb3XE/s7so7Czp597VKoNyGv7w/Z1R
	gquDFAwjhcDC6fb204NO/e0i4iWwVezrgOc6PCagk2w/UvMqTtOxZWTtzimh5SecYcJnRkbIgmS
	1UOglUN7rrf3jG9VTRWV3tPtbYycW2vJYtWBGMw/EcW5QJnVz9M9GUnqD0qC1jRTL0CCAgD8E4T
	C9yXRjqsp+rfWvvtWZgYK2kbr2LQGpBgAX1+Wnvn7Sw58IvIWto7FjbMWdf9BNMNLymb/b4eFIi
	t9KUeZNEURz1Tl3fI/44IlYf30FE6KHiltLzQMXSCjwDQTsLlHLyjPDn6feFzt7k739IhpIoEEZ
	icvVzid+KLiHdbAV2t6YLKH1nR1bseOrzJ6AXJO4tr6mtoxsa2RmRNaQFZReu+bEDMuSBG2HIUb
	VbdzDZxTdM9FPuXmGWAAMYyS4YKFqwblFrASeDuqPPXpGyEekhKL14Vcocn7Z8iaXUDI90lKrLV
	C2WOL4FQzczWQA/es94nXuWc319Pu7mq6tNkXusFMcWFsqRQ+klNbEypRduvWePUrD+mhP3ovZS
	tSzMPakImvgzFoj+UZOEhKhpyEiYGSsR9J13AxIk+l/KWAoSCg4OeCghCjp6Netsdx4P+Fdl
X-Received: by 2002:a05:600c:4e08:b0:4bd:8168:edab with SMTP id 5b1f17b1804b1-4bdcf891506mr165513505e9.6.1798145650695;
        Thu, 24 Dec 2026 12:54:10 -0800 (PST)
Received: from metepc ([46.197.185.164])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efae474099sm32792185f8f.1.2026.12.24.12.54.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:54:09 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Jiale Yao <yaojiale02@163.com>,
	Li RongQing <lirongqing@baidu.com>,
	=?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Ira Weiny <iweiny@kernel.org>,
	Doug Ledford <dledford@redhat.com>,
	Christoph Hellwig <hch@infradead.org>,
	Sagi Grimberg <sagig@mellanox.com>,
	Hal Rosenstock <hal@mellanox.com>
Cc: syzbot+dc85416c4f95590b306a@syzkaller.appspotmail.com,
	linux-rdma@vger.kernel.org
Subject: [PATCH] IB/mad: Flush the CQ work before destroying the MAD QPs
Date: Thu, 24 Dec 2026 23:53:19 +0300
Message-ID: <20261224205340.1878631-1-omermetekaya0@gmail.com>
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

The completion handlers return early once the port is off
ib_mad_port_list, but nothing waits for a handler that has already passed
that check. ib_mad_port_close() can then destroy the QP, and the handler
uses it in ib_post_recv().

This was safe while completions ran on port_priv->wq, as destroying that
workqueue flushed them. They now run on ib_comp_unbound_wq.

Flush the CQ work after taking the port off the list. Any later run sees
that and doesn't touch the QPs. Do the same when opening the port fails.

Fixes: d53e11fdf053 ("IB/mad: use CQ abstraction")
Reported-by: syzbot+dc85416c4f95590b306a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=dc85416c4f95590b306a
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 drivers/infiniband/core/mad.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/infiniband/core/mad.c b/drivers/infiniband/core/mad.c
index 8124e0b5a87d..928fc3207551 100644
--- a/drivers/infiniband/core/mad.c
+++ b/drivers/infiniband/core/mad.c
@@ -3306,6 +3306,7 @@ static int ib_mad_port_open(struct ib_device *device,
 	list_del_init(&port_priv->port_list);
 	spin_unlock_irqrestore(&ib_mad_port_list_lock, flags);
 
+	flush_work(&port_priv->cq->work);
 	destroy_workqueue(port_priv->wq);
 error8:
 	destroy_mad_qp(&port_priv->qp_info[1]);
@@ -3343,6 +3344,7 @@ static int ib_mad_port_close(struct ib_device *device, u32 port_num)
 	list_del_init(&port_priv->port_list);
 	spin_unlock_irqrestore(&ib_mad_port_list_lock, flags);
 
+	flush_work(&port_priv->cq->work);
 	destroy_workqueue(port_priv->wq);
 	destroy_mad_qp(&port_priv->qp_info[1]);
 	destroy_mad_qp(&port_priv->qp_info[0]);
-- 
2.56.1

