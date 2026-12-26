Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294105;
	b=tEwZPAEgdCkAeWM0ntWIotjeXYvwM/AO79FuzUAGuzBzThbBw3MKPcU71n8XJ98cZM0N
	 +m/31ttjiUJG5KaXpJywu1HmT5GT41gpypMxLHagHUeFac1I6RO+zRh8MU3naIUg7aFyj
	 7SOvxE98/Eg2O8alaMrnjIsD48rA7sB6OchKCbCq+p8Ig8tf9+z41QRtIElxBo72Q1q3T
	 l2t/WZ8u0yd40dcJiB8OIy5986kTZ7/wTr1rXUU4HS+y28nZlKNuwR4z7VhfiPpthFboE
	 T0Y7uGcFnVneMUqb5m5/Lzk+Z2tLlOUz8oLv3ScRNv45i3l+SOv7RerBC01saKrONbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dk4fvzaim3iB9U7MnxnJ3U8ITo/cI8Z1hWTfmcElSCA=;
	b=PpTmkRrOBCXi+F7EaI4mR729HCght2/Ut7Rh77NicW/LEUm5SiEhfQDVbB6mErYHN7OF
	 ZgKHLamVQneiX3wghi3JXRGlZd1eQ1dHKE39SNlRjCJRNDXcfJsP8b2KI3D3NsxldYu9s
	 BJ7Wg62zhtKeWapu+4IiBCQuYouZTTLoP5EYa+t7SNlLJho5Cj6f9vfw/E4U6oPBlHYQd
	 pPsGY0scvas8x4LTg//+03yZnCOTomPRH+0OEiXrEfM/WNlp9s4XT7DqtH172eH0s8Qqo
	 ws1wgflBgkzHsz2lWl1d8sH/jAja+hZQYjLgoL42OiSxnTjqVVwm5w8LDKBRiahqJSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yc0mc3I6;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCBFB606A31A
	for <linux-rdma@vger.kernel.org>; Sat, 26 Dec 2026 14:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCBFB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yc0mc3I6
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38adaf3b69aso4279831eec.0
        for <linux-rdma@vger.kernel.org>; Sat, 26 Dec 2026 06:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798294104; x=1798898904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dk4fvzaim3iB9U7MnxnJ3U8ITo/cI8Z1hWTfmcElSCA=;
        b=Yc0mc3I6uci6eEVJGu9OHOGfOMfoj2ljEydIz8EW9d9R9SF8GRgWm/znPT7fHZqlBj
         6CQhpZIXX6Eohdg6oggmpdrh6ToX8UawKYH6drT6S3HqTrH1nsMfqinM3KoU2Cs38wds
         87BoGhZDsQI2OVEJgKjk7BgZJui+kn4Kw2wLU6ZpHB971Qel/2O/g+XCmKaAtvry8S8f
         DWVNxpDJXslUcVPzjtHWIEIlexBCgWq/HjWtfDXUndRUE92KSNQw+9G2yznbY7JGfE0u
         /nrbr25rjfovZOxBwHyY7eUh4e9fH4nOGMTQxjKfW7t/X3FuJsSPA+RHWa8N0ZoGijPS
         /ypQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798294104; x=1798898904;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dk4fvzaim3iB9U7MnxnJ3U8ITo/cI8Z1hWTfmcElSCA=;
        b=2YoyJN3GnVniX8RtD86dUTeysIqyZFS8/MmKgCcRs/70EdlIp17Z/J94DNaqgiwakF
         Lo/VsqODRE9sTQMJBF+Ba/gyMaZn7I8M0B3fdhcOQGA7+Nlr/pEudtwl2D4bPJ1Gt1Zn
         aU/rNgT8FJLHwEkVfoSJsTiKpa7FgKLa8G7tN7kS9ezOxHKOGGDASZSX4wQltHdEOHCu
         RuyLtXHHToxRp4U2SBuRwcNl1YFyS8orlYBnxlCpzwW2dVrKhrnvPDQZilxtnmMvtclI
         TzdgXQpr2YqI81vbQp4VgI2v9KD7X4kN9DQNgFOQBAgm9+XSVkahbIi8adKNSOuJYgra
         bFRg==
X-Forwarded-Encrypted: i=1; AL+hErGC5vQTA3FC5G8+QhGminXmNrtmH9lthIIPIvRG+xhDJ39i7YMDHK2tvV//iL3VFPbQ6mkf+IZ484hQ@vger.kernel.org
X-Gm-Message-State: AB4q+uG8obAY984rHzVeIu7U/luyfrlZe32inoX0Nh1VESvcH92pvhI5
	5v6t74dA9o3LBhZdvf9xGO3MZhEB/BHFCGxlcqTkfTaq/ir3+b0O0S/Z
X-Gm-Gg: AZFdTZcmPRK9++GYIx0OLgUM0NErUKTyyHlu5/+llKji9Q2p7bR37BdoPvZfLc5Bd16
	0g0ZdWfoU7jL8KGtulodwOCo3PhuiUF5u8Jsd4DxiuPom/qFjzGUyMIIR188DIm6/f/z9vKYYn9
	mLS8fqhEDPYFH079/7qWMuVSsHtpfw964lPbyZq5qy4Q9tFRlIBlzUC7NXEWljX8/6gYniGHJQY
	9cSV4UDJHYKBnkNtTIuY3UbJKwRlWavYiPTgTesLRkFf8xx/JmCLDGr9dNQfjaJbYYh8VTfCppk
	H9p6EfqYHc5Xx+uEA32PB9M7J262SxcQeN2OzeJiTJQOGP8buKCuWsFAbHiPkhjw0ppjkAaXteA
	ZMpiOfMWAPD2S4KgEDXRJFDlp9vopzLMnxKO1vQGEmHTBf6YdybIfcspe7sivvKAFAfTe7SdEWW
	J0qRPmREQOk3FY+9Wq1j8HvBji+Wcze7uXJZ5AIF80bjKarNAMag4Hf25KBEFeRwyjHdKUjicb1
	0TQiwuIc0zBrX7vXPUiySFsrj5yhA/ZJoGj14c4fwDePcKQgPTkK2eAKNmSc9+2syT/rksrwIz9
	GTtL7i0gBp783Tlj0gEU2g77CwvwJBKj/vI4+5VlT+cNe77of4LfH5RQ0rkvMwEvi4mUL+xKwle
	rdpdb+blQnvKoZrayMcgCMFgvbrojceCC
X-Received: by 2002:a05:7301:d813:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38b2554105bmr13580596eec.28.1798294103628;
        Sat, 26 Dec 2026 06:08:23 -0800 (PST)
Received: from arch ([2409:40f2:3006:7bd4:f158:b6dd:539d:b73])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm18222686eec.9.2026.12.26.06.08.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:08:23 -0800 (PST)
From: Kritharth Shetty <kritharth26@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Casey Chen <cachen@purestorage.com>,
	linux-rdma@vger.kernel.org
Subject: [BUG] nvme-rdma: device removal hangs while a queue is connecting
Date: Sat, 26 Dec 2026 19:37:01 +0530
Message-ID: <20261226140756.1128919-1-kritharth26@gmail.com>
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
Content-Transfer-Encoding: 8bit

Hi,

If an RDMA device is removed while an nvme-rdma queue is still
connecting, the removal never finishes. I can reproduce this on 7.4-rc6,
and the code involved is the same in 7.4.

Cause
-----
nvme_rdma_alloc_queue() sleeps in nvme_rdma_wait_for_cm() until cm_done
is completed. On removal, cma_send_device_removal_put() moves the id to
RDMA_CM_DEVICE_REMOVAL, after which the CMA drops later events for it,
and delivers RDMA_CM_EVENT_DEVICE_REMOVAL as the last one.
nvme_rdma_cm_handler() ignores that event, so nothing completes cm_done.
The sleeper still holds the cm_id, and cma_process_remove() waits for it:

  Workqueue: ib-unreg-wq ib_unregister_work [ib_core]
   wait_for_completion+0x148/0x280
   cma_process_remove+0x3fb/0x4a0 [rdma_cm]
   cma_remove_one+0xb1/0x1c0 [rdma_cm]
   remove_client_context+0xaa/0x100 [ib_core]
   disable_device+0xf0/0x1f0 [ib_core]
   __ib_unregister_device+0x1b1/0x250 [ib_core]

  Workqueue: nvme-wq nvme_rdma_reconnect_ctrl_work [nvme_rdma]
   wait_for_completion_interruptible+0x24/0x40
   nvme_rdma_alloc_queue+0x1b5/0x290 [nvme_rdma]
   nvme_rdma_configure_admin_queue+0x43/0x410 [nvme_rdma]
   nvme_rdma_reconnect_ctrl_work+0x46/0x70 [nvme_rdma]

(The traces are shortened to the main calls.)

A user can interrupt "nvme connect", but not the reconnect worker. The
event was already ignored before 0525af711b66 ("nvme-rdma: remove timeout
for getting RDMA-CM established event"), but the wait then timed out
after 3 seconds.

How to reproduce
----------------
nvme-rdma over rdma_rxe on an emulated igb NIC in QEMU:

  1. connect a controller, then pause the target VM so that connect
     requests go unanswered (its address pinned with "arp -s");
  2. wait for a reconnect attempt to start;
  3. echo 1 > /sys/bus/pci/devices/<nic>/remove

A new connect in step 2 behaves the same. On my laptop, under KVM, the
removal was still blocked after 131 s in 4 of 4 runs (two new connects,
two reconnects), which is when the script stops watching. Without a
removal, the same connect gives up after about 82 s. On a second machine,
without KVM, it was blocked after 131 s in 5 of 5 runs, and after 400 s
in 2 of 2 longer runs where the target was resumed 40 s after the
removal.

This all uses software RDMA on an emulated NIC. I have not tested RDMA
hardware.

Relation to other patches
-------------------------
"nvme-rdma: fix ib_device removal race that hangs PCI unbind" v3 [1] ends
in the same cma_process_remove() wait, but fixes a controller published
after nvme_rdma_remove_one() walked the list. With v3 applied, a new
connect plus PCI removal still hung (1 run, without KVM).

The reconnect case also hits the use-after-free that "nvme-rdma: hold
nvme_rdma_device reference in remove_one" [2] fixes.

Possible fix
------------
Only completing cm_done on RDMA_CM_EVENT_DEVICE_REMOVAL is not enough.
The error path calls rdma_destroy_id() before it destroys the QP and CQ,
and that lets cma_remove_one() finish. With a 5 s sleep added between the
two, device teardown overtook the cleanup and KASAN reported
use-after-free (2 of 2 runs).

The diff below also destroys the QP and CQ before the cm_id, under
rdma_lock_handler(), and ignores CM events from then on. With it, removal
finished without warnings in four different tests, one run each, without
KVM. Two of them had the same 5 s sleep and [2] applied. It has not been
tested with I/O under load, target restarts or RDMA hardware.

It changes the teardown order for every queue, and the comment it removes
says the current order was chosen to avoid late CM events. So I would
like your view first: is this the right direction, or should
nvme_rdma_remove_one() stop and wait for connects in progress instead?

I would like to work on the fix myself, and can send a proper patch for
whichever approach you prefer.

The bug was found and this report and the diff were written with the help
of an AI assistant (Claude), which also ran the tests.

[1] https://lore.kernel.org/r/20260831221355.1715088-1-cachen@purestorage.com
[2] https://lore.kernel.org/r/20260704162757.1792325-1-zzzccc427@gmail.com

Thanks,
Kritharth Shetty

diff --git a/drivers/nvme/host/rdma.c b/drivers/nvme/host/rdma.c
index c45e45d..26aad70 100644
--- a/drivers/nvme/host/rdma.c
+++ b/drivers/nvme/host/rdma.c
@@ -88,6 +88,7 @@ enum nvme_rdma_queue_flags {
 	NVME_RDMA_Q_ALLOCATED		= 0,
 	NVME_RDMA_Q_LIVE		= 1,
 	NVME_RDMA_Q_TR_READY		= 2,
+	NVME_RDMA_Q_CM_CLOSING		= 3,
 };
 
 struct nvme_rdma_queue {
@@ -443,12 +444,7 @@ static void nvme_rdma_destroy_queue_ib(struct nvme_rdma_queue *queue)
 		ib_mr_pool_destroy(queue->qp, &queue->qp->sig_mrs);
 	ib_mr_pool_destroy(queue->qp, &queue->qp->rdma_mrs);
 
-	/*
-	 * The cm_id object might have been destroyed during RDMA connection
-	 * establishment error flow to avoid getting other cma events, thus
-	 * the destruction of the QP shouldn't use rdma_cm API.
-	 */
-	ib_destroy_qp(queue->qp);
+	rdma_destroy_qp(queue->cm_id);
 	nvme_rdma_free_cq(queue);
 
 	nvme_rdma_free_ring(ibdev, queue->rsp_ring, queue->queue_size,
@@ -457,6 +453,20 @@ static void nvme_rdma_destroy_queue_ib(struct nvme_rdma_queue *queue)
 	nvme_rdma_dev_put(dev);
 }
 
+/*
+ * The cm_id keeps the RDMA device from being torn down, so it must go last.
+ * Close it to further CM events first, as they may use the QP.
+ */
+static void nvme_rdma_destroy_queue_cm(struct nvme_rdma_queue *queue)
+{
+	rdma_lock_handler(queue->cm_id);
+	set_bit(NVME_RDMA_Q_CM_CLOSING, &queue->flags);
+	nvme_rdma_destroy_queue_ib(queue);
+	rdma_unlock_handler(queue->cm_id);
+
+	rdma_destroy_id(queue->cm_id);
+}
+
 static int nvme_rdma_get_max_fr_pages(struct ib_device *ibdev, bool pi_support)
 {
 	u32 max_page_list_len;
@@ -589,6 +599,7 @@ static int nvme_rdma_alloc_queue(struct nvme_rdma_queue *queue)
 	else
 		queue->pi_support = false;
 	init_completion(&queue->cm_done);
+	clear_bit(NVME_RDMA_Q_CM_CLOSING, &queue->flags);
 
 	if (idx > 0)
 		queue->cmnd_capsule_len = ctrl->ctrl.ioccsz * 16;
@@ -629,8 +640,7 @@ static int nvme_rdma_alloc_queue(struct nvme_rdma_queue *queue)
 	return 0;
 
 out_destroy_cm_id:
-	rdma_destroy_id(queue->cm_id);
-	nvme_rdma_destroy_queue_ib(queue);
+	nvme_rdma_destroy_queue_cm(queue);
 out_destroy_mutex:
 	mutex_destroy(&queue->queue_lock);
 	return ret;
@@ -658,8 +668,7 @@ static void nvme_rdma_free_queue(struct nvme_rdma_queue *queue)
 	if (!test_and_clear_bit(NVME_RDMA_Q_ALLOCATED, &queue->flags))
 		return;
 
-	rdma_destroy_id(queue->cm_id);
-	nvme_rdma_destroy_queue_ib(queue);
+	nvme_rdma_destroy_queue_cm(queue);
 	mutex_destroy(&queue->queue_lock);
 }
 
@@ -1921,6 +1930,9 @@ static int nvme_rdma_cm_handler(struct rdma_cm_id *cm_id,
 		rdma_event_msg(ev->event), ev->event,
 		ev->status, cm_id);
 
+	if (test_bit(NVME_RDMA_Q_CM_CLOSING, &queue->flags))
+		return 0;
+
 	switch (ev->event) {
 	case RDMA_CM_EVENT_ADDR_RESOLVED:
 		cm_error = nvme_rdma_addr_resolved(queue);
@@ -1952,7 +1964,11 @@ static int nvme_rdma_cm_handler(struct rdma_cm_id *cm_id,
 		nvme_rdma_error_recovery(queue->ctrl);
 		break;
 	case RDMA_CM_EVENT_DEVICE_REMOVAL:
-		/* device removal is handled via the ib_client API */
+		/*
+		 * Teardown is handled via the ib_client API, but no further
+		 * CM event will arrive: wake a queue still connecting.
+		 */
+		cm_error = -ENODEV;
 		break;
 	default:
 		dev_err(queue->ctrl->ctrl.device,
