Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960774;
	b=kh+kSjlwd8Iy/Ax334dgL1AYecNPnKnt97W0u2nS+Eha/dgzqf/q0SHkx5/gS7oZhlRQ
	 yR3F7Zmn9jtpqofaF8He1A+oOgOXpvxeEK7c2WGly/c7xUgvZdYyM2OHV+omVUNznT15y
	 g/oUs4sJVVaSk2JbK2bP417HUdTZIYYnkHmLTdQmpIXb2yBjfgIB4K4bvcW6PBwqgw3sJ
	 44jdZLLAFIjrzUCYezeoD2IAiWv+RxfIUvYUP4+DkfpBgr45WXjBTGLrYZCJL/MS4PW8Z
	 y0mknDmClYhFQhETWxLqgHJ4n/KIaQAA9XzB0KJuf2SFAD5IjHj4K5UW88CQITnHaKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rBiAKur7zSeecgleDXj4BM7T/WfEUu+qbtfxjmrWnN8=;
	b=nNt0VOSHGH7k8HDDGK3lrulwf71mbtgNVlihUWcxUOXmPziccMfoEmzxW5W8SLQ8Pdwh
	 ZB6vPvdPqjTSVoN2vC1Oq3S+W5HFPDaYR+vlVoXh46Cw/2iQ0TVcvzMnjoQ9mOOLOxlMF
	 OO3R9FguAvpLqoXpoSmvp/Zsfs6vJWS4u6BRwopYKrvsgUwZrkwZQ6Hhm9WWHlcB/tIR1
	 8s2Rj9CL+AuigRoRptkBcln5PVwCk5i3Fnpwpxuu/bG1TlV7Le3plQm8ODpwnZNVacye3
	 sMxHWlEj+z4yNFS81HZfad3H/wPPfkOVrpOkqJ0mkgC0ST6kZ5ccNAo17Nokh5SRBxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LmevyLhB;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1214A606A31A
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 03:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1214A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LmevyLhB
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso518133eec.0
        for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 19:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796960773; x=1797565573; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rBiAKur7zSeecgleDXj4BM7T/WfEUu+qbtfxjmrWnN8=;
        b=LmevyLhBi5c8aO4U0vfyM6gPvGjZDlZyN8DyYWs2p/ODJOpi7lPgqZOCsM3QPNZyUH
         IMsVVaQaiq2V3K3gsMZQQC9xVhYj37Z5F5eQczbG3SDzNY4Pjoj4BX6CVRmS77NlCZzd
         WVZNxB1Jk3POjz4XcvqVyUeASvNybwf2N3x2j0sGm2nKSvMpMLnXyOMOF3XZqwm+Wafq
         WVdc05O1l6NUEeofM+6RMq86r68ZaWQRLCjKcHg17YF/9rgc1ZSzLbmzsDEknOKlD9op
         2BlCKZmJnBoRuNim9THLynpNYlevKJE1vtphCBNpgBtlskB9agrmcVHgogFNeNnWbPhy
         liDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960773; x=1797565573;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rBiAKur7zSeecgleDXj4BM7T/WfEUu+qbtfxjmrWnN8=;
        b=Xq6IxK0gvmBjJbjlcGyOimNmRPno4+N6rUGmV/hlbuWq8NtzkpAkI9NWI4MRpZ9vJC
         Crjy/kG2MowfT0CNnBg31mJ1CraoxR/GeoPXpBeHJ9fOGV6Lsq9QiEpqfFPOG/JVbTSI
         2CtRrCdPj+TzLnf2npNvsQGda+EPbd1c2nFvvif7oW+Cq1YHhV+U8oIZKYcklAWTDJmO
         ksDA7oL/BPIpu/7jn3VLFWIuZrt4ratULR/ZTvo/F1xbbQaBlF8ZKCzR8qe7y2KYwJOv
         rr72t2ePPP2QWsosVa36R94a6cATjIQGuvZQJzU06ZcZ3C8LfEysRT/7dL/RFKBL/N40
         YiAA==
X-Forwarded-Encrypted: i=1; AL+hErHQCcE3x1PBpgcFzLpOe26pxN8bAAdZLlLVNs0nrV8m2maPmj1TWWBxVD3ywcBKLGz2yw8rZ5CPoMFz@vger.kernel.org
X-Gm-Message-State: AB4q+uHg4psk0oajvWl4oSupOdvbCLJOnpiIFMmcBbOtOIMSoeRkzCK8
	AXTixzz364SvjjDt3SFJWMN6k5ateYfIuI+ncdYjjWsPRBVOeRQnN309
X-Gm-Gg: AZFdTZe4twXbE2QzAziTHvZa26TMUGWV15S2y7aSrH3qSva/EtOv/mcdnjC2gf9oyzg
	iwNvvmMOyUaUCrEGIhGov45uJy7hQker3GouPVVwm2imE4odKTEo95eZVpp8WTU82I9pj/rXV2u
	Vko3xCCuz00scoatBrPu652CfWz3Ifc6EUySvLQd1mveD5QJ4IesJlsi5NcB1oWHIkupKW/raoy
	oLU0+hjAn6RIqQzBijjH5wsymNudlJZ1J9mWtkiOPsUP9vuiOLGKbc1mD5GlVnLaHkrvhIo234d
	kXzm/nRBo92AYQhoUYoWL6Zw0SBT2TzUAIknUcjZocZjl5MlfeF0d6ooihS89rpiXSTrqs0nWcx
	yJ452XH4uyZypZNKEm9sK1PI4bZsbHQhoBmjiC8j/FU+h2HGO23bblzQ06EJpbdvJn41Yz8OmDh
	Ydmzm2vnLV1N9Vni6yDkTAtMULPwFGr2ln3fOhSpSWtKyMPlzyvryzWTM/+af+0rufsydqTM+PT
	2yrlq4bhOlWo+oe3iGkQnJAgXmYPgSpQzJDb/QwHfRf8hdts75nkoZ7xfvHSgFmetRdF3fcsBTy
	RFvwQF7imjMh7MwKOeKk4tlhJTcwiDrfTgw8WF6+U/mfc/7RYW5uHdCD
X-Received: by 2002:a05:7301:3c88:b0:386:e392:5031 with SMTP id 5a478bee46e88-389e35ee579mr1308771eec.14.1796960772981;
        Thu, 10 Dec 2026 19:46:12 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61887ed8dsm1313586c88.0.2026.12.10.19.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:46:12 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Shay Drory <shayd@nvidia.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+9a9d0804227064a915d3@syzkaller.appspotmail.com,
	syzbot+4b630f5b31c39d869eb7@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: [PATCH v2] RDMA/cma: Don't touch the device when cancelling a route query
Date: Fri, 11 Dec 2026 03:46:00 +0000
Message-ID: <20261211034600.1294489-1-zhangjiayi1014@gmail.com>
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

When an RDMA device is removed, cma_send_device_removal_put() moves the
ID to RDMA_CM_DEVICE_REMOVAL, delivers the event to the ULP, drops
handler_mutex and then calls cma_cancel_operation() with the previous
state.

The ULP may destroy the ID as soon as handler_mutex is dropped; ucma
does this from its close_work. destroy_id_handler_unlock() sees
RDMA_CM_DEVICE_REMOVAL, leaves the cancel to the removal thread, and
_destroy_id() calls cma_release_dev(), which sets id_priv->id.device to
NULL. The reference held by the removal thread keeps id_priv alive, but
if the previous state was RDMA_CM_ROUTE_QUERY, cma_cancel_route() then
passes the cleared device to rdma_cap_ib_sa():

  KASAN: null-ptr-deref in range [0x0000000000000798-0x000000000000079f]
  RIP: 0010:rdma_cap_ib_sa include/rdma/ib_verbs.h:3563 [inline]
  RIP: 0010:cma_cancel_route drivers/infiniband/core/cma.c:1924 [inline]
  RIP: 0010:cma_cancel_operation drivers/infiniband/core/cma.c:1979 [inline]
  RIP: 0010:cma_send_device_removal_put drivers/infiniband/core/cma.c:5356 [inline]
  RIP: 0010:cma_process_remove+0x6ae/0xc50 drivers/infiniband/core/cma.c:5372
  Call Trace:
   cma_remove_one+0x18a/0x340 drivers/infiniband/core/cma.c:5479
   ...
   nldev_dellink+0x3a4/0x440 drivers/infiniband/core/nldev.c:1906

The device check is not needed. id_priv->query is only set by an SA
query, so a non-NULL query already means that the port has an SA, and
ib_sa_cancel_query() does nothing for a query that has already
finished. Drop the check, so that cancelling the route query no longer
reads the device.

Fixes: 3647a28de1ad ("RDMA/cma: Using the standard locking pattern when delivering the removal event")
Fixes: 889d916b6f8a ("RDMA/core: Don't access cm_id after its destruction")
Reported-by: syzbot+9a9d0804227064a915d3@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6b14cd41.7375a9b9.1d867b.10ff.GAE@google.com/
Reported-by: syzbot+4b630f5b31c39d869eb7@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=4b630f5b31c39d869eb7
Suggested-by: Jason Gunthorpe <jgg@nvidia.com>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
Changes in v2:
- Use the simpler fix suggested by Jason: drop the rdma_cap_ib_sa()
  check in cma_cancel_route(), instead of cancelling the route query
  before handler_mutex is dropped.
- Also close the second syzbot report, "general protection fault in
  cma_cancel_operation", which faults at the same address range in the
  same call.
v1: https://lore.kernel.org/all/20261206131441.1767711-1-zhangjiayi1014@gmail.com/

Tested as for v1: in QEMU with the syzbot config (lockdep enabled), a
test program creates an rxe device through RDMA netlink, resolves 64
ucma IDs to the local address, and issues RESOLVE_ROUTE on all of them
while another thread deletes the rxe device, in a loop. Two test-only
delays widen the window: msleep(50) after the unlock in
cma_send_device_removal_put() when the old state is
RDMA_CM_ROUTE_QUERY, and msleep(20) at the start of cma_work_handler()
for route resolution work. With the delays and without a fix, all 5
instances hit the null-ptr-deref above; with this patch and the same
delays, none of 5 instances of 10 minutes did, and there was no other
crash. rxe is RoCE, so ib_sa_cancel_query() itself is not reached in
this test.

AI tools assisted with the analysis, the code and the changelog.

 drivers/infiniband/core/cma.c |    6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
index 337a49d..457b49f 100644
--- a/drivers/infiniband/core/cma.c
+++ b/drivers/infiniband/core/cma.c
@@ -1921,10 +1921,8 @@ static inline u8 cma_user_data_offset(struct rdma_id_private *id_priv)
 
 static void cma_cancel_route(struct rdma_id_private *id_priv)
 {
-	if (rdma_cap_ib_sa(id_priv->id.device, id_priv->id.port_num)) {
-		if (id_priv->query)
-			ib_sa_cancel_query(id_priv->query_id, id_priv->query);
-	}
+	if (id_priv->query)
+		ib_sa_cancel_query(id_priv->query_id, id_priv->query);
 }
 
 static void _cma_cancel_listens(struct rdma_id_private *id_priv)
-- 
2.53.0

