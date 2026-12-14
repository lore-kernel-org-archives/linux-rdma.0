Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291732;
	b=XeGrCwRLFyCn/rxsQNI3MauXHEA1XQeQWDiUbe3P8O1lWSMBunAXJ8DRTsuRFKyyxCHa
	 Y4SELg/AocwezFQbI289v8Ey0XyexcHXgn4/+iGOVLSZxsWfEjCo0EaL9QWhZD/yZNcQi
	 AK2rauZVF1gmwEYyGTjgwfJYhw0CPy0LrQNIK0HAe7Zkd1Ijfsa3T+b37iKa40V6DJAB/
	 PSm2Cb/xenGqjfZrTIzNz8XtcrUwZehuS64IL9nYCEM9cZ4AVRhn7125yfNhtKuAgvV7E
	 doZ8vCOhd4aa3AtGq+/wqnhfi2i4gmBwNVuSHYpAwlHGSEGa3maeDg/iVdKJcTnKZiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1EVzmH5GwVlXfDzSZYDp8mbJe1RqwjafzsUaifKCVDY=;
	b=zeLLriAuZhPHV9HcIxe7+LOJktg/0+thPTnrBRtKI4oGh+u30hicySS0xsudqkQcrGFT
	 g/iZUGqXlJ4zeFetHtDeIiZu8WJSZn+9goHaN6aTVGnfe4sRNjWSeDBZOVSjGX54gy+81
	 CJ5GkswF3LwKV+KTJGPjsTTTBGh3fZRqwuXGfyXMTjEQA1DByy8VKsgWf/eXGYO34YoVm
	 ZpbMh+VyP7Fji4U1NfnJS2s8e5C/0zh4Jbk90jv3PGeXqIWF+Zxbe1dq4wpOFzwLJw3jX
	 nBkmmiQagU5tkgrzt5Js+twtfHB+JE07zgue6i5DZjh+m69u9nYAvR9hPhxtQd6MG2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bb15u3Sj;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E48BB606A31D
	for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 23:42:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E48BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bb15u3Sj
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94c91069873so40858385a.2
        for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 15:42:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291731; x=1797896531; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1EVzmH5GwVlXfDzSZYDp8mbJe1RqwjafzsUaifKCVDY=;
        b=bb15u3SjXnZ5i3FSirhfVHGejR8pSJXl2UgY6y8MIRqvI6MwWc2cmJTJjih5VESLL4
         2La7f3i02G44xf+LL11UuHOh4msGdJE3kuWR9IV/sTyEvc2CAJQA3c6NjhHRmU+nMCu1
         hhNBNmDe/ub4vnUASwD2sQZLnS8mVS9OU7PqYQk1a9nYI64vL52DgYzFeg7bg7OKeU/I
         pZahcYcxbaNpyJttpaHixSmOTvU29/ChQYRHt6E9j0w4IL7MclSnIFohLx+xsd+qT+I/
         JkYuX3MtQ41L9buFc00itZJ/Wlq/lVtXzWZ32IybjmYB9FmD7jLyhnI0EUn2jM32hB59
         dSsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291731; x=1797896531;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1EVzmH5GwVlXfDzSZYDp8mbJe1RqwjafzsUaifKCVDY=;
        b=KAUINwb4P33BiW3dPfjxPsi/oFkv9QZX+jS7sSfWy5O1RfAqs0JAZ7sJS50Js8WCyw
         ePWpGmKnlrZnuCx30AtZi7y0i46aV3TSjT/x3XbYXyu09qthnuVRGijfX4kF0VI0sTOy
         xDX35TCHT+9Jg2KxlJHNCVv7FF4Xb+fxf3puHCeGjINX4mNJ5ZArxjlD8PS85+H/xJ8h
         hkfgug1MIzJBHz8m0u4Kfbkxf3r3rnl5hm9Yx0dgYdF2o3+EZW7hTeHKWuzFimcqB4Ws
         eWvqPzbZOab5X9V1X3i1sXGSy4XQsKSk6zZhD/x1NwARFgkzFfB4p5yehBc5eMx2RIxI
         8Ayw==
X-Forwarded-Encrypted: i=1; AL+hErHDAMNwDgeof7wa0b+0SwbpUu2oIW0NSIP8YlsB193tAvkNemn7mY0xTk/XuGYPlf/DZue7/5Oqapvc@vger.kernel.org
X-Gm-Message-State: APuU4Z8uFhufUeeyU6YRdAQH2ovLiGhphEWBFa7AAZUTN12gvP/0O/Nm
	PJ7lleBIfbXjV4ZdJmGfX8sN4+YNeqx3Hsp4EvXvFJXwn/bottJUO3fx68NhzCJUGZL1ifb7e1M
	kK+g05nGdwQ==
X-Received: from qkil17.prod.google.com ([2002:a05:620a:c11:b0:93c:be6b:b210])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:2310:20b0:94c:a0c9:4d94
 with SMTP id af79cd13be357-94cae6e9bbbmr53088585a.1.1797291730850; Mon, 14
 Dec 2026 15:42:10 -0800 (PST)
Date: Mon, 14 Dec 2026 23:42:02 +0000
In-Reply-To: <20261214234204.3449583-1-jmoroni@google.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214234204.3449583-1-jmoroni@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214234204.3449583-2-jmoroni@google.com>
Subject: [PATCH iwl-net v3 1/3] idpf: reset the device before removing the
 RDMA aux devices
From: Jacob Moroni <jmoroni@google.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com, 
	przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, jgg@ziepe.ca, leon@kernel.org, 
	tatyana.e.nikolova@intel.com, emil.s.tantilov@intel.com, jay.bhat@intel.com, 
	joshua.a.hay@intel.com, madhu.chittim@intel.com, brianvv@google.com, 
	Jacob Moroni <jmoroni@google.com>
Content-Type: text/plain; charset="UTF-8"

On a driver-initiated reset (for example, an IRDMA CQP timeout),
the IDPF driver removes the RDMA aux device before it actually
triggers the HW reset. However, by this point, the IRDMA driver's
reset state has already been latched, which causes all CQP commands
to be dropped. As a result, the destroy calls made during RDMA device
removal free their memory without telling the hardware, which is still
running. This can lead to DMA-after-free.

Fix this by triggering the reset and waiting for it to complete, then
notifying IRDMA with a new "AFTER_RESET" event before the core is
deinitialized, which is where the RDMA aux devices are removed.

idpf_vc_core_deinit() used to release PTP before the reset was
triggered. It now runs after the reset, so call idpf_ptp_release()
before triggering the reset. Otherwise the PTP clock and its aux worker
would keep running across the reset, and indefinitely if the reset
times out.

This relies on "idpf: wait for the reset completed state in
idpf_check_reset_complete()" so that idpf_check_reset_complete() does
not return before the hardware reset has actually completed.

If the device never reports a completed reset, the reset task now gives
up before the core is deinitialized, so the core and the RDMA aux
devices are left in place and no "AFTER_RESET" event is sent. They are
intentionally left in place since the HW has not been confirmed to
be in reset, so removing them would potentially release memory that
may still be in use. IDPF_HR_FUNC_RESET stays set in that case, so
the driver keeps treating a reset as in progress.

Also send a new "WARN_REMOVE" event during removal/shutdown so that
irdma doesn't wait for an "AFTER_RESET" that can never come.

As before, idpf_idc_issue_reset_event() takes device_lock() to keep
adev->dev.driver valid, so a concurrent manual unbind of irdma during
a reset blocks AFTER_RESET and falls back to irdma's bounded wait
timeout.

Tested on an idpf VF (GEN3 HW) together with the irdma change that
waits for the event. In 3/3 test cases, the new event was emitted
about 3 seconds after the reset was requested. Prior to this change,
the aux device was removed ~2 seconds _before_ the reset was even
triggered. The resets were requested through a test-only module
parameter that makes the next CQP command time out.

Fixes: bf86a012e676 ("idpf: implement remaining IDC RDMA core callbacks and handlers")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf.h      |  3 ++-
 drivers/net/ethernet/intel/idpf/idpf_idc.c  |  5 +++--
 drivers/net/ethernet/intel/idpf/idpf_lib.c  | 23 ++++++++++++++-------
 drivers/net/ethernet/intel/idpf/idpf_main.c |  8 +++++++
 include/linux/net/intel/iidc_rdma.h         |  2 ++
 5 files changed, 31 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf.h b/drivers/net/ethernet/intel/idpf/idpf.h
index 98adaed4d3a2..311393e7a993 100644
--- a/drivers/net/ethernet/intel/idpf/idpf.h
+++ b/drivers/net/ethernet/intel/idpf/idpf.h
@@ -1027,7 +1027,8 @@ int idpf_idc_init_aux_core_dev(struct idpf_adapter *adapter,
 			       enum iidc_function_type ftype);
 void idpf_idc_deinit_core_aux_device(struct idpf_adapter *adapter);
 void idpf_idc_deinit_vport_aux_device(struct iidc_rdma_vport_dev_info *vdev_info);
-void idpf_idc_issue_reset_event(struct iidc_rdma_core_dev_info *cdev_info);
+void idpf_idc_issue_reset_event(struct iidc_rdma_core_dev_info *cdev_info,
+				enum iidc_rdma_event_type event_type);
 void idpf_idc_vdev_mtu_event(struct iidc_rdma_vport_dev_info *vdev_info,
 			     enum iidc_rdma_event_type event_type);
 
diff --git a/drivers/net/ethernet/intel/idpf/idpf_idc.c b/drivers/net/ethernet/intel/idpf/idpf_idc.c
index 9d3c55854477..7016b6548784 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_idc.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_idc.c
@@ -261,10 +261,11 @@ static void idpf_unplug_aux_dev(struct auxiliary_device *adev)
 /**
  * idpf_idc_issue_reset_event - Function to handle reset IDC event
  * @cdev_info: IDC core device info pointer
+ * @event_type: Reset event type.
  */
-void idpf_idc_issue_reset_event(struct iidc_rdma_core_dev_info *cdev_info)
+void idpf_idc_issue_reset_event(struct iidc_rdma_core_dev_info *cdev_info,
+				enum iidc_rdma_event_type event_type)
 {
-	enum iidc_rdma_event_type event_type = IIDC_RDMA_EVENT_WARN_RESET;
 	struct iidc_rdma_core_auxiliary_drv *iadrv;
 	struct iidc_rdma_event event = { };
 	struct auxiliary_device *adev;
diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/ethernet/intel/idpf/idpf_lib.c
index f0ebc0f18620..2f2a34860d20 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
@@ -1939,15 +1939,17 @@ static void idpf_init_hard_reset(struct idpf_adapter *adapter)
 	/* Prepare for reset */
 	if (test_bit(IDPF_HR_DRV_LOAD, adapter->flags)) {
 		reg_ops->trigger_reset(adapter, IDPF_HR_DRV_LOAD);
-	} else if (test_and_clear_bit(IDPF_HR_FUNC_RESET, adapter->flags)) {
-		bool is_reset = idpf_is_reset_detected(adapter);
-
-		idpf_idc_issue_reset_event(adapter->cdev_info);
+	} else if (test_bit(IDPF_HR_FUNC_RESET, adapter->flags)) {
+		/* Notify the RDMA driver that a reset is pending. It will be
+		 * notified again after the reset completes before the aux devs
+		 * are removed.
+		 */
+		idpf_idc_issue_reset_event(adapter->cdev_info,
+					   IIDC_RDMA_EVENT_WARN_RESET);
+		idpf_ptp_release(adapter);
 
-		idpf_vc_core_deinit(adapter);
-		if (!is_reset)
+		if (!idpf_is_reset_detected(adapter))
 			reg_ops->trigger_reset(adapter, IDPF_HR_FUNC_RESET);
-		idpf_deinit_dflt_mbx(adapter);
 	} else {
 		dev_err(dev, "Unhandled hard reset cause\n");
 		err = -EBADRQC;
@@ -1962,6 +1964,13 @@ static void idpf_init_hard_reset(struct idpf_adapter *adapter)
 		goto unlock_mutex;
 	}
 
+	if (test_and_clear_bit(IDPF_HR_FUNC_RESET, adapter->flags)) {
+		idpf_idc_issue_reset_event(adapter->cdev_info,
+					   IIDC_RDMA_EVENT_AFTER_RESET);
+		idpf_vc_core_deinit(adapter);
+		idpf_deinit_dflt_mbx(adapter);
+	}
+
 	/* Reset is complete and so start building the driver resources again */
 	err = idpf_init_dflt_mbx(adapter);
 	if (err) {
diff --git a/drivers/net/ethernet/intel/idpf/idpf_main.c b/drivers/net/ethernet/intel/idpf/idpf_main.c
index 21be83dc82b1..30c9ccd4cb83 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_main.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_main.c
@@ -134,6 +134,11 @@ static void idpf_remove(struct pci_dev *pdev)
 	if (adapter->num_vfs)
 		idpf_sriov_configure(pdev, 0);
 
+	/* The reset task cannot run any more. Tell the RDMA driver not to wait
+	 * for a reset while its devices are removed.
+	 */
+	idpf_idc_issue_reset_event(adapter->cdev_info,
+				   IIDC_RDMA_EVENT_WARN_REMOVE);
 	idpf_vc_core_deinit(adapter);
 
 	/* Be a good citizen and leave the device clean on exit */
@@ -206,6 +211,9 @@ static void idpf_shutdown(struct pci_dev *pdev)
 	 * transaction that is already running keeps its own timeouts.
 	 */
 	WRITE_ONCE(adapter->vc_xn_timeout_ms, IDPF_VC_XN_SHUTDOWN_TIMEOUT_MSEC);
+
+	idpf_idc_issue_reset_event(adapter->cdev_info,
+				   IIDC_RDMA_EVENT_WARN_REMOVE);
 	idpf_vc_core_deinit(adapter);
 	idpf_deinit_dflt_mbx(adapter);
 
diff --git a/include/linux/net/intel/iidc_rdma.h b/include/linux/net/intel/iidc_rdma.h
index 8baad1082042..041f77abefa3 100644
--- a/include/linux/net/intel/iidc_rdma.h
+++ b/include/linux/net/intel/iidc_rdma.h
@@ -18,6 +18,8 @@ enum iidc_rdma_event_type {
 	IIDC_RDMA_EVENT_AFTER_TC_CHANGE,
 	IIDC_RDMA_EVENT_WARN_RESET,
 	IIDC_RDMA_EVENT_CRIT_ERR,
+	IIDC_RDMA_EVENT_AFTER_RESET,
+	IIDC_RDMA_EVENT_WARN_REMOVE,
 	IIDC_RDMA_EVENT_NBITS		/* must be last */
 };
 
-- 
2.56.1.987.g2ec0ab4260-goog

