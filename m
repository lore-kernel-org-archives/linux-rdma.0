Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798282974;
	b=tvbqMJjjOKm4hqyHiR6j2TTj1mMc8D509EIwkSkd8fSp1i1cVyG7H0TuK/PV8c0+4bdy
	 ic2s0P1I+wtKio1V2Ccyjd0Yun4mUVHkG/jGpwxjnMZI2Sz4JYuX7zNWshpBqDr8R/RGa
	 hUoDw+5oPxOqXfOLW5XAHFsc2SzWkgqIydhKw6lBXig/WaeDu26gaG+PrDUF3Ch1zEtlj
	 2+ExqqQVlZp6VWTM5Y0pOSG/kRWhTuOIz+7F/J6GL/PkMYAyWoT3pOE0LXG3EZSaQ4Z+a
	 8mgCbKFfAHcZYME/RwuGDW+F+yJi6vYOasgerQfTg6ko08Ye9esbszqamLvc9lzMYRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798282974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CJMd+li58P6ZA9n0Mn6mLAVgWv6I/ZhqFrTqH6Qq09w=;
	b=t143Mwr3R+UidVrx2cbkNblnle40ARaqWoXsLhgvChWKUX+xD42nwdqJ04tdDhWteLqh
	 LAqjvsUPlEQcXp/UllDdWTaizM8AYIvYuRtuhSwSoY8R8Av8b0EKp5A6jFVnNLmAe4r2c
	 OAoEZoQ2vsMRDmJvijlbcdoPphNe93GGOVKTVVBQ+u7jMo3WorTM8fOMAg/519MGpDwL0
	 MFvAiZKk3NZD6+LVKCygMLamO5IGUudojoKHrvQ2bU/ZG26b8Mf0FNb3wXV35tm8MhDBO
	 ocs+REbsz0L3bXuTJnadwsJFQUYHUPhs6B9SaPvpGBR15NIaLga/FY/Bva7+V2p+Siw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7S3pmaK;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEAA9606A31A
	for <linux-rdma@vger.kernel.org>; Sat, 26 Dec 2026 11:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEAA9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7S3pmaK
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3678f64d078so5211675eec.1
        for <linux-rdma@vger.kernel.org>; Sat, 26 Dec 2026 03:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798282973; x=1798887773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CJMd+li58P6ZA9n0Mn6mLAVgWv6I/ZhqFrTqH6Qq09w=;
        b=x7S3pmaK0ig9sRwxdOcIXA2I4F3L4G8+uTX/pV/K7+aqvrkG/jqxYzrFJ1WholtOq8
         9Da2u4o1pEylXY/ejFvzC8ygam4RmMV0tiP1I7znid3cvfrOaLPr/KvZYdO3QS1c+a3a
         lNsy/bK9CPLdVkB4WbwclDgld/Qj1kEdmxQwZdnkF05M0oKToEjbbD8+uKzWCpA1/wrV
         qVsL/4l9Fn7JjQ2GSI7SZKLf4A6FjURD7y10Iys8duw0MO1tvy2O9V8nF1lwAZCsaTKR
         nh3nkG9Z4qbr63BBjH7NGc3ka7ExWeCCb8QsujBgLrIjL+AqgHuIIkV4iTDPudQf/kii
         THaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798282973; x=1798887773;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CJMd+li58P6ZA9n0Mn6mLAVgWv6I/ZhqFrTqH6Qq09w=;
        b=qEZH8bsCNEX1ztawSNsuU9yCZWDhO9LbfEuXFjnc2dS/zxa/MdGX+WR9+m0g+S9wiL
         QAinGW+uvvt1582hPKWdf+PFby+O3an2GioV23ywpJ1KNHIENvGhmkB8tVN5jWaJquz/
         NTZTIQUwQd3A+8AVr9Ba7AbOjGI90MGCFVAZsXLnROwY+cS11EsxK98z+67Yz9CK5Man
         OT3OwFDDoKXwbtQf8Lk4vIkNGnE+/HiDl/mj5cbnfARDepsEVM7oclP+Z/BocgaIiZiN
         Kav4IdFfa/o5S9gxrTtWWpRQlZ6ECKmpfHuWfp0Uillt01Wwal7/LL8lcqvNQNIX21zQ
         1sFg==
X-Forwarded-Encrypted: i=1; AL+hErEXwk/T1cyqh9hu529Z+MgxjSKmA4XPKC2l7DELZEc52sy1VGWK/4MDaXoEHE2AyJ857ep7pH5Wgd7t@vger.kernel.org
X-Gm-Message-State: AB4q+uFtJzZuJCuJRNKRtwbl/v6aVSb4M5Oqexwn2xBDaAJRl0BWMsQa
	kSN0Z7B13HQ6GLdfTNea6lsit72OAIkQfLxOQvda3Y9o35Yq7aEcsiXY
X-Gm-Gg: AZFdTZfpVu8lvur9au3Qv2+jjSUYFLFh0Op8rOZNNGhmflJTNLkhaMTkJoeZllLSKAW
	OWoy5pp9EO6hMMQgKuDwaagEOIokYET8zEALkU/nmKFpikbonQ3InLUGk7oCidjtNTOHROF7sse
	SQbODApTtdMnS6qS2Esd5pP35YCV77O34165y/uKHmFH5mEARVYcu1+9MI9KFZpXmlJFInn0Gv3
	f9YbeK8X3Sn9X3WDg4BS94eweeb0K4Fp+RFjOZr6rMXSUU30hcnoIHzHz6qdl0aKFsdPOBvXa30
	TTM7YJtZRenlRLCrb5WD4TExiqZrTCrQfbVHVksDGee2w2Mh2cSnzJo+d6lB5bSP9el6H16hDrG
	QDHJwBKP4zBRB35oPPk7f9lOmzIIL0jPFp+qGjJfy/4Pu24utLZXtUCz98+nAfSBirXG9nc+xtD
	rjEKtMS/t/SAbsWs7C6D3OLxbLnu3l4862UYuGYfWGEka8ayTjVNcuohPt7XpQCuI7I2LnOcCvj
	E9Ts2nz0s9yf7kuY3C5HCLfknvu3O2DDgl76pS+uh8BkHgBAU82Sx0vU+M+n/lU70lqt3mW7wHO
	+v/YfLT1ZUUcFf3KuhsoaW9848bXIuhUW/4raS3rxux6b8D8WKAe9DD+kczFKcz1iLGqIOo/oxM
	Duw==
X-Received: by 2002:a05:7300:7309:b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-38b278cfd7emr20908359eec.21.1798282972686;
        Sat, 26 Dec 2026 03:02:52 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm20901863eec.22.2026.12.26.03.02.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 03:02:52 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+011761c424a36ac49794@syzkaller.appspotmail.com,
	syzbot+dc85416c4f95590b306a@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com,
	=?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
Subject: [PATCH v2] RDMA/mad: Wait for the CQ work before destroying the MAD QPs
Date: Sat, 26 Dec 2026 11:02:43 +0000
Message-ID: <20261226110243.3948476-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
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

When an RDMA device is removed, ib_mad_port_close() can free the MAD QPs
while a receive handler is still running. The handler then posts a
receive buffer on the freed QP:

  CQ work                         ib_mad_port_close()
  -------                         -------------------
  ib_mad_recv_done()
    agent_send_response()
                                  list_del_init(&port_priv->port_list)
                                  destroy_mad_qp()
    ib_mad_post_receive_mads()
      ib_post_recv()
                                  ib_free_cq()
                                    cancel_work_sync(&cq->work)

ib_free_cq() waits for the handler, but only after the QPs are gone. The
handler checks port_list, but only once, at its start. After that it can
sleep for about a second in agent_send_response(), because on RoCE it
has to look up the MAC address of the sender.

This was safe before commit d53e11fdf053 ("IB/mad: use CQ abstraction").
The handlers ran on port_priv->wq then, and ib_mad_port_close() destroys
that workqueue before the QPs.

syzbot reported this bug twice. In the first report, the QP is marked
invalid but not freed yet, and rxe_post_recv() warns about it. In the
second report, the QP is already freed. This one has a reproducer:

  BUG: KASAN: slab-use-after-free in ib_mad_post_receive_mads
  Workqueue: ib-comp-unb-wq ib_cq_poll_work

This cannot be fixed in rxe. The handler is MAD code, and the RDMA core
both runs it and frees the QP. Commit 770b7d96cfff ("IB/mad: Fix
use-after-free in ib mad completion handling") fixed the same kind of
bug in ib_mad_port_close() for the PD. That one was seen on mlx4.

Cancel the CQ work before the QPs are destroyed. cancel_work_sync()
waits for a handler that is still running. A handler that starts later
sees that the port is off the list and returns. Do the same in the error
path of ib_mad_port_open().

Fixes: d53e11fdf053 ("IB/mad: use CQ abstraction")
Reported-by: syzbot+011761c424a36ac49794@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=011761c424a36ac49794
Reported-by: syzbot+dc85416c4f95590b306a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=dc85416c4f95590b306a
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
Changes in v2:
- Rewrite the description. It now relies only on the existing code and
  on the syzbot reports. No code change.
- Explain in the description why the fix is in the MAD layer and not in
  rxe.
- Add the second syzbot report, which has a reproducer.
v1: https://lore.kernel.org/all/20261214170657.977974-1-zhangjiayi1014@gmail.com/

Tested in QEMU with syzbot's reproducer on v7.4-rc6, where mad.c is the
same as in rdma for-next:
  without this patch: the KASAN report above in 3 of 3 runs, each time
    at the first device removal
  with this patch:    3 runs, 60 device removals in total, no reports

One related race remains. agent_send_response() uses the port's MAD
agent without a reference, and ib_agent_port_close() unregisters it
before ib_mad_port_close() runs. The race exists without this patch and
needs a separate fix.

A similar patch was sent for the second syzbot report after v1:
https://lore.kernel.org/all/20261224205340.1878631-1-omermetekaya0@gmail.com/

AI tools assisted with the analysis, the code and the changelog.

 drivers/infiniband/core/mad.c |    4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/infiniband/core/mad.c b/drivers/infiniband/core/mad.c
index 8124e0b..79478b2 100644
--- a/drivers/infiniband/core/mad.c
+++ b/drivers/infiniband/core/mad.c
@@ -3306,6 +3306,8 @@ error9:
 	list_del_init(&port_priv->port_list);
 	spin_unlock_irqrestore(&ib_mad_port_list_lock, flags);
 
+	cancel_work_sync(&port_priv->cq->work);
+
 	destroy_workqueue(port_priv->wq);
 error8:
 	destroy_mad_qp(&port_priv->qp_info[1]);
@@ -3343,6 +3345,8 @@ static int ib_mad_port_close(struct ib_device *device, u32 port_num)
 	list_del_init(&port_priv->port_list);
 	spin_unlock_irqrestore(&ib_mad_port_list_lock, flags);
 
+	cancel_work_sync(&port_priv->cq->work);
+
 	destroy_workqueue(port_priv->wq);
 	destroy_mad_qp(&port_priv->qp_info[1]);
 	destroy_mad_qp(&port_priv->qp_info[0]);
-- 
2.53.0

