Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796562896;
	b=pyTueczVi0LpkNpLmeRjGnrx3teu/v+Pnb/HUmwmo58gvwvYhkc1GEJ4KWH9OAxk7rBI
	 6scGd9RnMcuyAZoqXNrFjpC9YwfpGn2Dv/BdDqrouoGRsPz3KnybuIkiqRTOqhZF8Wk1W
	 fWF9HEnEBFkDJd4NuI9xqv2p3A8qF+TrRQVb7kXBOV3ZbL8C6xNZyhWdhgas59WA8Ou8b
	 4GQ2U5WfSJyvbdQb+d819R+trjT0mgVF1oseOk4KRTaOn+Os+XOKzF7B81ydxl+vNhd2C
	 oIeDTUEhUfoQniaK6/ac+FZ52qjIkmnTUVqCxduIkHiRT8TJqdyLe0EjnVpOMksOegw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796562896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FoA0TkSgJJsZeMNZfZgTaFDdLrlEOxzYS3PX0lc81UE=;
	b=VEksdo4R/0y9cS5rsp4dp9I04c4h+EcntA8sibeQSF3uzdcazI7Or8lSWhvKyXEEc3J4
	 QpY1kIe81+APF7xeN1ee16e7Yz05EPEKOf/12OSj+eVcHuj321LxqQaUJjhpeqB15ETz/
	 +vamuSSnIYPWLzhEDIxZmtttKEmSpe4M6W1eh4Ho0MCM8tFpmoFE6q6/HgHO7wAaJYfkX
	 mH9gw+YWgJRnMdql5FBcZhiG/2bNfChFHk9Xb1UhE/S89dVVKCvRl9SLFrwEGZR0ajnni
	 cRPN60tqw/dfYUF/flVQ5PO8PxuUFXowRXlf5zKJY3Vy3IifviJArls6Bu0SkQCVmMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R4mCX1zK;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC71606A321
	for <linux-rdma@vger.kernel.org>; Sun,  6 Dec 2026 13:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EC71606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R4mCX1zK
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-36a6ce64b95so1158491eec.1
        for <linux-rdma@vger.kernel.org>; Sun, 06 Dec 2026 05:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796562894; x=1797167694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FoA0TkSgJJsZeMNZfZgTaFDdLrlEOxzYS3PX0lc81UE=;
        b=R4mCX1zKnZjpbzGfZie7J2fS0OaB8/MQhE3diMoDPXN6E1MFyO9ezZIEZju2sstY6z
         nQSPB0ZEo4faIO5ShGIvo2yUexk2daY9VWzjAimTGwS/M+d/3SAH03quDPWKLKvPuHNF
         YNfeMirhguZa3+dshdJ6Nxqp9qAMN5jujv6rXRtMAqTVoHE+V4lL/DNjfO4LizZZk3tE
         aPXeo76pI8wPxbSJHeLlWp640HYp+Iyt2toMiHaz8ULvzwyihkYa1zXFk6krUtgGg889
         fVDvQX8sogSlawbyB5eJrH6Uvp4fg925MJ6qGMPeTa07gup8IYTFwq6NSTbeQEi07IA3
         j+Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796562894; x=1797167694;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FoA0TkSgJJsZeMNZfZgTaFDdLrlEOxzYS3PX0lc81UE=;
        b=tPcAclMyrHog7IhblOtpGZL6bX+oJ6CMRHpD6h89eqTlrU0pIjPYL2hBDYwT/aKv81
         YCS2xQQd0LRcTl4gRmB3AHDvuNvrF1IgmnqhuuQ1QH38l6pWDcf6Bj5ly7WXuKcDEe1I
         IuWGNtLYwfJGp4mP89hnkxan2mqkaBmBI92qn9EC66mqqAQ9btGo5sqp2AEsNIPeVhU8
         7Vj/R6mPWk5FBbleYw7dcP7P37AvFA/kpCqP+GtltgeiQgIMQoNXm5ZxBCvKrswr4bU2
         YN3GP9UC3vP73Zb6BPJMTtj3eVnLRjF/LZYH944gP1IHYm9u4oSUtluBeY7RMuvHmYWz
         Pnlg==
X-Forwarded-Encrypted: i=1; AL+hErGiB5zjFSB42MWoDrrvC/S/eh/hwwsjo9og1ve8Ib625lhRFxKpK5GHEwdKU8y6oxvv3BXa6GJAonbo@vger.kernel.org
X-Gm-Message-State: AB4q+uFB2JOBOQWab8PwwUsDH8dKTNYq7fHbFbhrX/uZS4wfeE6R1o8P
	ZIs868lqVpaH0RUu7skFivLCmNvvMPrG5wx+5zn2owzl2FgsFvDacC06
X-Gm-Gg: AZFdTZeldB3tCnRnr9Sb/mFn9cUlYlX2bJcv8JtiddA/XzlmLnbHNp3uBbwXZhCq2Uy
	ZvLz7tHVCqi+3sFUZV1hKBVzI4XzTRuFrh8B9LrsgEJ6i9uKSWyLS4HwKOcoMFtAemxpIeUNwMd
	1E0swGmMblWzzJdjZdsEsgX5Cyx8F0nJDAAGJ0tQx5LmvqytJVArbl81xw4ls6WPz9OtbcY45Vt
	nmlKNoQ0PWf3i7D9enaKioWaktn1SrTV6ERLGnki8KS6itlipKIcrW6r3ta0dDnYgT+uU63DpGy
	71QRZ4zsIVbS2ERSD2j0Waym4zBf6GlNCOVBHX1bvUMmzsLwAeAuY8Ijbwxdw500A605wiLVKsd
	kJq0vuZHqdraQvB/RkU5DT7dpPa+FJ3QdgJ7VfeWtUHtbyIya7yo7fU1rVIciTBVm9QOIz7ZAUS
	ILzrIceXKHzJjbNcC78dqzO/sL+fsSH3V4aAwiS+cR5g4SPhI8Shx/56ws3FWG6aU4zIcikg/A4
	/7JZePy9Iy0x7mVI/KN/0e1obN2am+vlJYD63odqC1KVdWZFcZriU1hnIzNz2ut9TYjdj6D37cE
	qMzvKHL1LYTarvSFR/guTQLyzjz51p29nlBOjHqcMMg2mVieADE6/3HAj+jtVXwfiAkqrgTOzy1
	Low==
X-Received: by 2002:a05:7300:8811:b0:386:a70b:75dc with SMTP id 5a478bee46e88-3875212b893mr8531320eec.11.1796562894221;
        Sun, 06 Dec 2026 05:14:54 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm34056793eec.11.2026.12.06.05.14.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:14:52 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Shay Drory <shayd@nvidia.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+9a9d0804227064a915d3@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: [PATCH] RDMA/cma: Cancel the route query before dropping handler_mutex on removal
Date: Sun,  6 Dec 2026 13:14:41 +0000
Message-ID: <20261206131441.1767711-1-zhangjiayi1014@gmail.com>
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
reads the cleared device:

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

Before commit 3647a28de1ad ("RDMA/cma: Using the standard locking
pattern when delivering the removal event"), the removal path cancelled
the operation before it delivered the event, so a destroy that the
event itself triggers, such as ucma's close_work, could not run first.
That commit moved the cancel to after handler_mutex is dropped. Since commit
889d916b6f8a ("RDMA/core: Don't access cm_id after its destruction"),
cma_release_dev() also clears id.device, which turns the late cancel
into a NULL pointer dereference.

Cancel the route query before handler_mutex is dropped. rdma_destroy_id()
takes handler_mutex before it releases the device, so id.device is still
set at that point. ib_sa_cancel_query() does not wait for the query
callback, and the callback does not take handler_mutex (it queues the
work that does), so it can be called with the mutex held.
rdma_addr_cancel() waits for the address resolution work, which takes
handler_mutex, so it stays after the unlock.

The other case of cma_cancel_operation(), RDMA_CM_LISTEN, only acts on
a wildcard listener. A user listener on the device's list has a
specific address, and the wildcard per-device listeners on that list
return non-zero from cma_listen_handler() for the removal event, so
they are destroyed above and never get here. Calling
rdma_addr_cancel() directly therefore does not change the behaviour
for that state.

Fixes: 3647a28de1ad ("RDMA/cma: Using the standard locking pattern when delivering the removal event")
Fixes: 889d916b6f8a ("RDMA/core: Don't access cm_id after its destruction")
Reported-by: syzbot+9a9d0804227064a915d3@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6b14cd41.7375a9b9.1d867b.10ff.GAE@google.com/
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
The patch applies to rdma/for-next as well; cma.c there is the same as
in mainline.

syzbot posted the report with a C reproducer; the tests below were done
before that, without it. Tested in QEMU (2 CPUs, the
syzbot config, kernel 693c2e04e3f1) with a test program that creates an
rxe device on eth0 through RDMA netlink, resolves 64 ucma IDs to the
local address, and then issues RESOLVE_ROUTE on all of them in one
thread while another thread deletes the rxe device, in a loop. Without
a delay the window is too narrow (no crash in 3 instances of 10
minutes). Two test-only delays widen it: msleep(50) after the unlock in
cma_send_device_removal_put() when the old state is
RDMA_CM_ROUTE_QUERY, and msleep(20) at the start of cma_work_handler()
for route resolution work, so that more IDs are still in
RDMA_CM_ROUTE_QUERY when the device goes away. With the delays the same
null-ptr-deref (same address and call path) happened in all 5
instances; with this patch and the same delays, in none of 5 instances
of 10 minutes, and there was no other crash. The config has lockdep
enabled. rxe is RoCE, so the test covers the NULL dereference but not
ib_sa_cancel_query() with handler_mutex held; that part rests on the
code: it only takes spinlocks and queues the callback.

AI tools assisted with the analysis, the code and the changelog.

 drivers/infiniband/core/cma.c |   11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
index 337a49d..6b36d98 100644
--- a/drivers/infiniband/core/cma.c
+++ b/drivers/infiniband/core/cma.c
@@ -5347,13 +5347,22 @@ static void cma_send_device_removal_put(struct rdma_id_private *id_priv)
 		_destroy_id(id_priv, state);
 		return;
 	}
+
+	/*
+	 * Cancel any pending SA route query while handler_mutex is still held
+	 * so a concurrent destroy_id_handler_unlock() cannot clear
+	 * id_priv->id.device via cma_release_dev() first.
+	 */
+	if (state == RDMA_CM_ROUTE_QUERY)
+		cma_cancel_route(id_priv);
 	mutex_unlock(&id_priv->handler_mutex);
 
 	/*
 	 * If this races with destroy then the thread that first assigns state
 	 * to a destroying does the cancel.
 	 */
-	cma_cancel_operation(id_priv, state);
+	if (state == RDMA_CM_ADDR_QUERY)
+		rdma_addr_cancel(&id_priv->id.route.addr.dev_addr);
 	cma_id_put(id_priv);
 }
 
-- 
2.53.0

