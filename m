Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042487;
	b=zFNnjDNGvz3w7f+sPKPL4tU0ML+ENMk5kHrO1TbunS/hn6Q62TboAlaK4fifEXb90Dyp
	 4AV2tLHI2Z6Dpoyk9/WbHRDdXt/A43Dbk8+ddQD6y5bq/+7H1IZl8111n6Fh/f7aNskrN
	 snp5vsBT+8hal4DZjnuV4E5LpCxw+bsaiu9Df38WfdyNXL0VNuKffprPB26ctAhAyti0e
	 sPEgobH0sn4ZilJJG70zINtHpyOwF8IsxneK3FD8rwDDeYNQq4btCcw8Zw7jPVk+OCL9X
	 Jcj3astyHggkMEwza8CzDbBLjdlj7vPsMRII7Z/BuJ2lT0E20HLgc4VQoHKLh5bHxnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=0sQcOsSLwh9Yj2rtZiBXOR2XO9e0dd8vdrmVeR8vF2Q=;
	b=r9rg4Mgm673BuFRInyBAaXMjA+6dbYgszs5NeSJh+5qvod3tTJ4R9PCiT207AQVJt0h5
	 RzdEHiWdjQod5vFBAO5izkqJcY8JeDx+Iqbm8vOHilQ/Xbd2xHSVSa8GyJtgIdmGjnBhh
	 gfQzQfL3gg8u5KIoMfCbOJ4EiyIsOXcMe4kSdf7vuNI3dux5b7TpooveAtNuImyoSPJPA
	 4CMB8kufqNVUwE5nBnRk2W8aD0BGnNoM3Kd9xLedBmmGsmxm0Q8dvxEFF3/3+eDOsvSql
	 Ywg8d8lcnXlooZOh+OJ+gxGHm7trTWNgfmMMgl41ZM4EcnhlhPA3y4ijYBhfM1uuG8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KjPfbgjD;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8482D606A31A
	for <linux-rdma@vger.kernel.org>; Sat, 12 Dec 2026 02:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8482D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KjPfbgjD
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93909014c85so346109985a.0
        for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 18:28:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797042485; x=1797647285; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0sQcOsSLwh9Yj2rtZiBXOR2XO9e0dd8vdrmVeR8vF2Q=;
        b=KjPfbgjDZLb92iaWEmlnmMlJQSoBDplwHHpgK2+j/GofGN58jwYw5e7p71sh8L8Ljc
         kHnj/cvzM4XkpbsqbKn5gDAPOHUVqFVv1qlv/9+5cmrXb+ByaWJsqPAmesUp/oYAIJD2
         IelxkVwuI3G0feb2ALeEKjnc+RhDfwv2/2FjJnPFvZ77jtEtRqdnzFUjPkHp51nBoBIe
         28V7KRSustz0/XtkPd0P3tWIsnsqBH0enczX7rHtMjDZ9z4Lcx0Wx9x7NdMoqVT6w0Dw
         iiYqTKje+foM1srRU93SkaitdWNkZhMdf21/JJyGXF1zsWF4W9zM//ewKuYgl+fFLif0
         3IeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042485; x=1797647285;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0sQcOsSLwh9Yj2rtZiBXOR2XO9e0dd8vdrmVeR8vF2Q=;
        b=eymquG9WeP17ztOmNwWhlf8ZPFYTzb/s08tLJ9ZjQBL518Ho1EHZIWjVBdyPOTYMgO
         fdOq8Hn7GpB6YOjpohc1ZeB2dgXjlaWn76TnF8mEvIbJfVXhaENYMwEKpXpt/IL/+oT5
         PBOeweAU+zdiCqQcQ8oKMZQUj4u0h6+ndS+dRMOVc/w6/sDJPkuEhLwTKdw2WEi25UFc
         OWerq523AsALPRxOh/eAXQxpLK48xOJJatl6n+79OrIDHOm5B9r74/43GJ4phg4O83MN
         OEjpp+blA+3/opZ5kp5ssLS2I/yyicjapvpbcsUuUKMg2B5Fz03T//R2xdNUbshDw/wy
         zrjA==
X-Forwarded-Encrypted: i=1; AL+hErF1bcWF1tDruAeUIVvtetREbcGFA8hwozi8SCzvQdRej1CmK92qQnkL8Q/vusfr5q6AnQClkWyMOUCT@vger.kernel.org
X-Gm-Message-State: APuU4Z8AO3waJcnb1ZC7Oxg+cmJAAcMiTQX8leWV9Ydc13o4HKj3T1wI
	5BU+Pt4ASM7yLb0NZ6+OroGAcdG3Rn1AbMtxNQA4aZt5JDAhzeO9lcMABz5DLSTTuFqApIuxFDC
	mgPoyFiuPoA==
X-Received: from qkoe9.prod.google.com ([2002:a05:620a:12a9:b0:93f:20dc:bb74])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:40c6:b0:947:920d:662d
 with SMTP id af79cd13be357-94afde4ead7mr37450885a.35.1797042485324; Fri, 11
 Dec 2026 18:28:05 -0800 (PST)
Date: Sat, 12 Dec 2026 02:27:53 +0000
In-Reply-To: <20261212022755.747945-1-jmoroni@google.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261212022755.747945-1-jmoroni@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212022755.747945-2-jmoroni@google.com>
Subject: [PATCH iwl-net v2 1/3] idpf: reset the device before removing the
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

If the device never reports a completed reset, the reset task now gives
up before the core is deinitialized, so the core and the RDMA aux
devices are left in place and no "AFTER_RESET" event is sent. They are
intentionally left in place since the HW has not been confirmed to
be in reset, so removing them would potentially release memory that
may still be in use. IDPF_HR_FUNC_RESET stays set in that case, so
the driver keeps treating a reset as in progress.

Also send a new "WARN_REMOVE" event during removal/shutdown so that
irdma doesn't wait for an "AFTER_RESET" that can never come.

Tested on an idpf VF (GEN3 HW) together with the irdma change that
waits for the event. In 3/3 test cases, the new event was emitted
about 3 seconds after the reset was requested. Prior to this change,
the aux device was removed ~2 seconds _before_ the reset was even
requested. The resets were requested through a test-only module
parameter that makes the next CQP command time out.

Fixes: bf86a012e676 ("idpf: implement remaining IDC RDMA core callbacks and handlers")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf.h      |  3 ++-
 drivers/net/ethernet/intel/idpf/idpf_idc.c  |  5 +++--
 drivers/net/ethernet/intel/idpf/idpf_lib.c  | 22 ++++++++++++++-------
 drivers/net/ethernet/intel/idpf/idpf_main.c |  8 ++++++++
 include/linux/net/intel/iidc_rdma.h         |  2 ++
 5 files changed, 30 insertions(+), 10 deletions(-)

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
index f0ebc0f18620..795e1f15cfa5 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
@@ -1939,15 +1939,16 @@ static void idpf_init_hard_reset(struct idpf_adapter *adapter)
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
 
-		idpf_vc_core_deinit(adapter);
-		if (!is_reset)
+		if (!idpf_is_reset_detected(adapter))
 			reg_ops->trigger_reset(adapter, IDPF_HR_FUNC_RESET);
-		idpf_deinit_dflt_mbx(adapter);
 	} else {
 		dev_err(dev, "Unhandled hard reset cause\n");
 		err = -EBADRQC;
@@ -1962,6 +1963,13 @@ static void idpf_init_hard_reset(struct idpf_adapter *adapter)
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

