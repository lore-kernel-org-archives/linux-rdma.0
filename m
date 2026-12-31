Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798757867;
	b=o8zkElInQE7WUkaPrv02YBtMAjtWleFF9j2392aRy5WovUXQ7GJvXt5fLji16Qpi0ALS
	 J4PFduUnwry0I+ijnXLuYjI/klIeWhfXRzsDrJU0VaJ5ypFiCzSprhUZPFpqjPr2T+XZr
	 V8rn8bLzY25ZW/8tYpSQnNPmO1neKQDdhZH7PUWh13q45Vc8762/sgcwRRC8e6CV+Kpof
	 S4NDulYPfcoHHpaojhCSVPyrX1XveLcv4LwlXDMZ75LECXwXmAH+TlQ83TdMa6VaC20w/
	 e1P7D3uUeicklOylLDvEZZFgsEKBjZgnUtFtH4HkncXqp6I5K/FupqUVwxOGEgycXag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798757867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6aZ85qjwyynpz5YV4A0cfY7CpOjoCBbxoOwKlb4yeFc=;
	b=ZzWh57P3N5FGdHQiGwstOJWuSO4YRgl6fudEKXo+wU8P0D2x1n52UqPyFBD7taN23Ta9
	 7iEgCZqn0z8538u/ycdYEl4a1Ov+kTbwX3EnZuH9P2sZ5CSzthDHqxEBKVWrM/CBQhgGn
	 KGjHGQ0uB8+TSQI75tjCl9v5qU1lpzvvr+RAMXExjUHRyzqHdotBNOK+x9Q58llYoeSkh
	 ROydNJEJJ4GHpg/j+9udKcjXzUmZw2+gA7EnqE7WUBVRkJrpdbKgmmWdJeFxkyI+OPJDP
	 50RAWfVIPGMRgnBa1f/WDtsIAo5Whek7OtFvhdPkMnB628MUDIsBNLTPCRRFR5kiHRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="APqQmty/";
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2319F606A31F
	for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 22:57:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2319F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APqQmty/
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso5227278b3a.1
        for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 14:57:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798757865; x=1799362665; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6aZ85qjwyynpz5YV4A0cfY7CpOjoCBbxoOwKlb4yeFc=;
        b=APqQmty/L8ltNAe5bbmt+6oTdIBoeLyZnN0g1LGRTQhnIn6fIO6fxWjAHvbDyyxvth
         33gwDb5EiHaX/6N+IfOBOjuWgrfbY2Bw8ga60Sp2RE9IkE6s+oEugLP/j+XfmEgOkRU8
         /iod48vNfJ//siAysyAreo129RB6Dz66ylvhCzCk1/VlaLbhIMCGIJpNXuOQIwuRpYf6
         2FKWkKzp8y7w+j/AfKnNXKUWv7uy7Jblqz2oh6VPhfpfXvY+tuFLaHkr3XGJbFCbGbJk
         kPQKZdXwd5i0zgx48+F9SbtqvSvh1Gu9L7r6FdnZR3Kcmp+CUJc5uD9fS4P/OZ36pvvM
         RwQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798757865; x=1799362665;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6aZ85qjwyynpz5YV4A0cfY7CpOjoCBbxoOwKlb4yeFc=;
        b=OMTkxZ9C4L2oICANKyhXIY4qQ27E/F2p8NLPrmHYWj3HuUnrwUbVfVDl3V4LH4M4RL
         5tSPOs5PjeHLbMinKQ26IXWqDVc6LEbJ9kCgreqyjUfio46WSOPaedIyeCl75+gSE3gi
         AQc8bUYH0LAfdkF0w5azLT4+OrqcAhYosyd5XinZbTrhlz4i8BIIFlrZCS7qlTLJpCkx
         f+0CMnkeBnIPixLiBZIRwvk1NSLY30rqL3djafwUDjnZr0Dx5gAapfw33nLlMEduAm4k
         X4bxQyZWZHMkOnBLMQSg3V3/uAi9XFHo0GhzwtFMxwYiHooNc9/VR3mBQI7sguZDJKYp
         KEVA==
X-Forwarded-Encrypted: i=1; AL+hErGazr1i56zjydaK5MZhQeg8IQJg5F4zbKsbTwE8aqL4ndl0EZeRi2E9qhfxyijzbYFcpinQpWYsn1sH@vger.kernel.org
X-Gm-Message-State: AB4q+uE3HHvNnCtQOF/CC65d0LZaedQMKI7oeEtQU0PBA7MCjbVhDNkF
	qAxkN4lXxpPOyx7li+aWZCTBdEZI2LqivXqM3JHrO+vLpgE+UefOkasEdgifP1pJPXc=
X-Gm-Gg: AZFdTZe+wtpc7Zcm4eYbr3Ahp00nZ4lgcxT2OHBCzzH6etgxqBnLRR8oL4YyJ28bRnH
	lvh6dztPPlfDVLjZETMdENcXYupUJ4a6zbiKz3YaUuUsANjnLw5mTEUuNGR0HHn6Vh/8Fjk2/0T
	PR/wQJgXyIk9X5xXNG/5toOisnErSUnB1z6tqjX20q7XorYO6M3plwy64lil7wGMy9nftoaNgrB
	eXQYcxyjWamNanRdwwj4qoxXKTQVO9tkW42bd6sH2cBlSoGOjJC/aO6eMH0bzaH+VidtyMOy/Zr
	XOySIn7WKGHwonSr0Ie1im5Ea6aq1pldRxEtlqNB+sT67Ifgk/GzIvS2oVoU+2PNGxyrFuQ4G/Z
	fOc4LTAFORF2xSqOrqop7fY5xppxn4RxcmpbpsEhu9BA5uR9aVGC+ueGLNI0wxR7I0R8kLZEnzu
	aU1A2RRbMdWS7fkZFk71w+NcqyNFFdzgE4rQzUn05zw4BZkspjKfhBdx5anzUMXKlrmFZggmt0w
	SGYMrKNScuXL4fSISwMh0Uck3c2t8womwTd9N9KVaZ6DTS9+dVHPJ7FqD9UPlQCJrnuBcdQwXVB
	OpWnwxTN8NzJEDuRjjulLkC/miH6FEBEQ/ZW8t2uiCtDZfz9E4uaUnA0n2i//HOORQAPjLZ5Nlj
	w8QOCIySvkCwX7PsD+AT9CwVdw2qx6TjjwKt6lCuCJTPkcD8XwO/gULZ5ZY3isaCHcJUhQbavZl
	Txxcw=
X-Received: by 2002:a05:6a00:4307:b0:8df:fc99:5018 with SMTP id d2e1a72fcca58-8f274c04a15mr17906545b3a.1.1798757865337;
        Thu, 31 Dec 2026 14:57:45 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626801bsm27652159b3a.31.2026.12.31.14.57.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 14:57:44 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: xiongweimin <xiongweimin@kylinos.cn>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <yifan.feng@bytedance.com>
Subject: [PATCH rdma-next] RDMA/rxe: Do not flush the QPs when the netdev is only set down
Date: Thu, 31 Dec 2026 14:57:40 -0800
Message-Id: <20261231225740.64644-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

From: Yifan Feng <yifan.feng@bytedance.com>

Since commit 19881618ffa4 ("RDMA/rxe: Hold netdev reference for
transmit skbs") rxe_notify() moves every QP of the device to the error
state on NETDEV_GOING_DOWN.  That event is also sent for a plain
"ip link set veth1 down", and nothing takes the QPs out of the error
state when the netdev comes up again.  One of them is the GSI QP of
the MAD layer, so the RDMA CM can no longer use the device:

  # ip link set veth1 down; ip link set veth1 up
  # rdma res show qp link rxe1
  link rxe1/1 lqpn 1 type GSI state ERR sq-psn 0 comm [ib_core]

rping to and from this host then gets no answer until the rxe device
is deleted and added again.

The flush is there to start draining the QPs before the netdev
disappears.  Do it only when the netdev is closed as part of its
unregistration, which sets dev->dismantle.

Fixes: 19881618ffa4 ("RDMA/rxe: Hold netdev reference for transmit skbs")
Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>
---
On rdma for-next (3e89eb91d933). Tested in QEMU with rxe on a veth
pair between two network namespaces, on x86-64 and on arm64. 38 steps:
rping and the state of QP 1 around "ip link set down" and "up" of each
device, of a device under a VLAN and of a device moved to another
namespace; a delete or a move of the netdev during a transfer; a
delete after a set down. Right: base 23, this patch 35, and 35 on the
parent of the commit in the Fixes tag (arm64, on 80e90eda17fc). No
step is right on the base and wrong with this patch, and no delete or
move waits for the netdev. KASAN and lockdep: no report.
Not changed here, the same on the parent (the 3 steps that fail on
every kernel): when a connection is closed while the netdev is down,
QP 1 ends in the error state as well.
Found and written with the help of an AI coding assistant.

 drivers/infiniband/sw/rxe/rxe_net.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/sw/rxe/rxe_net.c b/drivers/infiniband/sw/rxe/rxe_net.c
index 9265e9b29249..9ccb5ea5b1d4 100644
--- a/drivers/infiniband/sw/rxe/rxe_net.c
+++ b/drivers/infiniband/sw/rxe/rxe_net.c
@@ -778,7 +778,8 @@ static int rxe_notify(struct notifier_block *not_blk,
 	switch (event) {
 	case NETDEV_GOING_DOWN:
 		/* Start draining TX queues before the netdev disappears. */
-		rxe_flush_qps(rxe);
+		if (ndev->dismantle)
+			rxe_flush_qps(rxe);
 		break;
 	case NETDEV_UNREGISTER:
 		rxe_flush_qps(rxe);

base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
-- 
2.39.3 (Apple Git-146)

