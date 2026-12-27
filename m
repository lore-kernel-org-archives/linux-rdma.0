Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365287;
	b=NQqEI4RTq+A7lD/4f5SGdCiqHR92e32FbEM/8+r1ZSTSgc8c/XpjIa4S7Giu+wN5Cz6T
	 /xLiyfVACxJcf/gOuf+idiLcFA92qSdAgJB6Ri70cB/DnsYlGkVDaD+Go4BMeuSyRBYgk
	 uCfnYPkv0dtnVB+sbA/qGJyx+Zl3BWFGlbw9P3x675pMQoWErRpuoNHakbpLY4ZqlIsOK
	 +oxjWpQoV0LGvl9l0T3aUFpXPyuNYVOU4txFhDaXt/DlMipKwbLYDfOF5qAe+qoAQ1NXp
	 YhPHvzMdYaRwI/m6PR3x2tkbudWr5alkyESsjeodX/s9V8s34RW1FKtkbVT7+6IPiSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365287;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=/tg6OazJPVwCmwiK8Dv/urPXSZEji9KJmMkSOdxxD94=;
	b=p58ul2s9bk5/MkdDfLH43+dfShfg4qSFgiaU+8Sd7KaePGm/opvetIJ4I5eRA0rhkhlT
	 NkEjTt0KkAlcHNfGQDG/+1nHidB8YGdjyGRsd6I7HsFTI31WHyaj3Ix3vKhEJTDKOyvsr
	 dNfseV4akfZ3i1FPIlcxxV34CpMLpEFE41/cMf0ZWRhjv+UWP2/XHC9lmqcaqDD65E9GQ
	 sft1OG6uXhdJpsDWMqhBvw2QDPcLUh9hdlEex2E9idKcDF+7Xi6vRQu2g4744VQaROo3q
	 3xDngep7JbT9OWHMwqb3w6JFUmnQj/E/dSgXuIPhTCgYtxIQ7HGz7qLvQqGpcfoHQeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HlPFpaT8;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A55606A31A;
	Sun, 27 Dec 2026 09:54:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93A55606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HlPFpaT8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=/t
	g6OazJPVwCmwiK8Dv/urPXSZEji9KJmMkSOdxxD94=; b=HlPFpaT8StvXlYHtW3
	auu3O0ozLKeQl7ElhnDp3MOTRDcviwKkiuVykOFuD6WPgUqlYzZyohstB5+sPpb6
	E/gRS6gNi+laPYBlza1KKYHGybqOyAOFUV+0RykwyBiJu+mMrxYHMkob/UpIlKW0
	iL/UNG1Obyo05JuLnHYnFQuu4=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3X+1a4DBrKTVJRA--.32806S2;
	Sun, 27 Dec 2026 17:54:35 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] RDMA/nldev: avoid NULL netdev deref in monitor error logs
Date: Sun, 27 Dec 2026 17:54:33 +0800
Message-ID: <20261227095433.1926044-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD3X+1a4DBrKTVJRA--.32806S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAw4DJFWkXFWkJFWxtrWfAFb_yoW5Ar4Dpa
	15ta45KrWkK3W7Wa13Xr13AFyUCa4ku34DKw10k34j93WUtryY9FW8KryUt3W5JrZ3Ja4S
	qw4qyFyq9a4UAFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jn73kUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Rs1hWsw4FvRTQAA36

rdma_nl_notify_err_msg() looks up the netdevice for attach and
rename monitor events and prints netdev->ifindex without checking
the pointer. ib_device_get_netdev() returns NULL when the port has
no associated netdev or port_data is missing. The sibling helpers
fill_mon_netdev_rename() and fill_mon_netdev_association() already
handle a NULL netdev.

rdma_nl_notify_event() calls this helper from its err_free path
when filling the message or rdma_nl_multicast() fails (excluding
-ESRCH, for example -ENOBUFS when a listener sets
NETLINK_BROADCAST_ERROR). Because the helper re-looks up the
netdev without holding it across the notification, a concurrent
detach can leave it NULL and crash the kernel.

Skip the ifindex print and dev_put() when the lookup returns NULL,
and log the port number only.

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64. QEMU KASAN+lockdep A/B directly
called rdma_nl_notify_event() on a synthetic unregistered dummy
ib_device (port_data=NULL so ib_device_get_netdev() returned NULL)
and used a kretprobe to force rdma_nl_multicast() to -ENOMEM; the
unpatched kernel oopsed and the patched kernel returned cleanly.
Not tested on real hardware.

Fixes: 9cbed5aab5ae ("RDMA/nldev: Add support for RDMA monitoring")
Fixes: 7566752e4d7d ("RDMA/nldev: Add IB device and net device rename events")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/infiniband/core/nldev.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/infiniband/core/nldev.c b/drivers/infiniband/core/nldev.c
index 849a5db54e1cb09236a3cff5b3938f95be5a89d6..64f06ad1bf4e5b2118f6b9c3423dca36ad5cce2f 100644
--- a/drivers/infiniband/core/nldev.c
+++ b/drivers/infiniband/core/nldev.c
@@ -3172,6 +3172,12 @@ static void rdma_nl_notify_err_msg(struct ib_device *device, u32 port_num,
 		break;
 	case RDMA_NETDEV_ATTACH_EVENT:
 		netdev = ib_device_get_netdev(device, port_num);
+		if (!netdev) {
+			dev_warn_ratelimited(&device->dev,
+					     "Failed to send RDMA monitor netdev attach event: port %d\n",
+					     port_num);
+			break;
+		}
 		dev_warn_ratelimited(&device->dev,
 				     "Failed to send RDMA monitor netdev attach event: port %d netdev %d\n",
 				     port_num, netdev->ifindex);
@@ -3189,6 +3195,12 @@ static void rdma_nl_notify_err_msg(struct ib_device *device, u32 port_num,
 
 	case RDMA_NETDEV_RENAME_EVENT:
 		netdev = ib_device_get_netdev(device, port_num);
+		if (!netdev) {
+			dev_warn_ratelimited(&device->dev,
+					     "Failed to send RDMA monitor netdev rename event: port %d\n",
+					     port_num);
+			break;
+		}
 		dev_warn_ratelimited(&device->dev,
 				     "Failed to send RDMA monitor netdev rename event: port %d netdev %d\n",
 				     port_num, netdev->ifindex);
base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

