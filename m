Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785532;
	b=TjStWYtGyrnrHGXp30StjeXjv26DOa+VkXdMQHXR96voGMeU6u2VeopfQNENL+4MVB5v
	 DFeyeSTGqq8tuquLwygdtgn8akooZehP0viBIeJKwspvpuGkRYvki8ubl9o4Do7nUrpAA
	 44d19IFwg0v6p3lTwYRosVPdYS57U9ZjY1ryyE+oy3gNb0OGIyFyhkpw+LpGKu1ue3buo
	 hw9qq1h9RC4Lr8aK4ZHtibeO7dABlv3bPr8nPAJ5zwP12//8mNV/eFjqPxkHDYxegTRbt
	 Nbxi7K7j8YIokXMgIoFfsZAFGXAUSW87cqel/juNBD3GFBso+Mk5gnMbCnZs4V2Z9ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=CIbHd1eOLjBky8PBztT1h1K4fAyNo2mJV6fB/T2vhJI=;
	b=lDmvA5hM/fzxGJwwc7FrKbzB86wd9BhtCISHUVyKwD44QfZOG3S1YiXYZscUkFexOvRq
	 6aJU0pfO01Alfo8sxc2ZH/n8SgGAHMuTw9tBGPLow3nEbxmUq7DdlomHN60ehKQlEvgnY
	 WvI6kePXp8ps9CJQwwfR5KrESJ/u7iuMzW4gGt5ISo2/dYNFm53ekLPbvN2Q6wVXkKoYI
	 zwqfYCa04uy8bA2ah1tViIvoV+U1b4aokEGA/nEYuP3rBuxA7rlR7mtdAiH5ghP2qGNIP
	 q002llwAeNMFA4CheE29ERXBQMGk0abFIx90vwvjnWFbyYkllbiGyb1FrkuST5+5pEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=puEy7WSL;
	arc=none smtp.remote-ip=209.85.128.199
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5312E606A335
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 03:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5312E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=puEy7WSL
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b37869f851so9227687b3.2
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 19:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785531; x=1797390331; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CIbHd1eOLjBky8PBztT1h1K4fAyNo2mJV6fB/T2vhJI=;
        b=puEy7WSLepNUQMO6+19aUBQKiOadFnNNUqsXuy3GN1gSaoi+P/bIdvkZKhTAezwwOI
         NHOP8wFzpnm2EAznGPd2zcuh38z1esRWimQhmcFG73V+IomHzfoz9AeGqWQddJ0pcNSM
         S5/if14FcNMgo6Ul2JlbAxEmPtzB6Mk9VumZj6Ja2B5xL37svjfLGFNtIwQtHLseKqjF
         21hpoYcVwgf3RVYQzlkGJ50lRfeGwBFGkIhQzIf4gmk/utSf5eGCcUtjyeGsT1MDDUxP
         9goKLspgRtZ89ALn/GaCi6BiR5xrtP2jfNgH2tgGOzwQrAd+DMZ5ciuKJgQi8TLdB6cW
         bX3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785531; x=1797390331;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CIbHd1eOLjBky8PBztT1h1K4fAyNo2mJV6fB/T2vhJI=;
        b=GDf9z9o3nqEsQp89ThUG88+28Dc2irUms8kM1QH/xmCtOvtDzhoCWn2BNKi1H8Hz0t
         Ml8ahv1U3SQ+ca2AC5QGidcIXAuOmSuqw9zGN5y3Q2eJvdNV7wIFrjaYJK/xtX/BeY6+
         VCtPYtU29xML2ztigTDffs80ttCzs+iB0J2ncNYAqPF2jWEl8QdgfLN5lLMJfBKEl3st
         UBd6I2dgRAQm+ntNXhqq2dbgegDsTPXaZA/ytQCxHY+cc7Ay98avMtRTfzB4JZF9GcB6
         p6l55wr5Vc4liWGdXdzakleIqtVT1WAOyZywsArWy/cpPgTwmq8g1Kom1tXwX4rqNziT
         cfsQ==
X-Forwarded-Encrypted: i=1; AL+hErETk2nooAPVQIIJNBHDF26Zt2+DifpW5NCHgDZ6DKnoS/ASaXTSWub1lQwzVBO9ouCtnbCmKfN4tKOj@vger.kernel.org
X-Gm-Message-State: AB4q+uFgcJyTvv6vZEpUL0CFXGYoMLDez066jqwEjDf9MQWHxLPQlaZd
	TbrIP2oxdF2kbBYeBrzlrgAHh9+BYBHYYNhYhe9cVbUnIJj6lVOa2YvmmcOIK4/oZIVCOTsTIHB
	wwL7EGH9ABA==
X-Received: from ywtt20.prod.google.com ([2002:a05:690c:a594:b0:8b4:d8f1:cc81])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by 2002:a05:690c:60c6:b0:8b4:da4e:ef2f
 with SMTP id 00721157ae682-8b735aa1493mr4253677b3.30.1796785531081; Tue, 08
 Dec 2026 19:05:31 -0800 (PST)
Date: Wed,  9 Dec 2026 03:05:20 +0000
In-Reply-To: <20261209030522.1257086-1-jmoroni@google.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209030522.1257086-1-jmoroni@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209030522.1257086-2-jmoroni@google.com>
Subject: [PATCH iwl-net 1/3] idpf: reset the device before removing the RDMA
 aux devices
From: Jacob Moroni <jmoroni@google.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com, 
	przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, jgg@ziepe.ca, leon@kernel.org, 
	tatyana.e.nikolova@intel.com, emil.s.tantilov@intel.com, jay.bhat@intel.com, 
	joshua.a.hay@intel.com, madhu.chittim@intel.com, mustafa.ismail@intel.com, 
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
devices are left in place and no AFTER_RESET event is sent. They are
intentionally left in place since the HW has not been confirmed to
be in reset, so removing them would potentially release memory that
may still be in use. IDPF_HR_FUNC_RESET stays set in that case, so
the driver keeps treating a reset as in progress.

Tested on an idpf VF (GEN3 HW) together with the irdma change that
waits for the event. In 3/3 test cases, the new event was emitted
about 3 seconds after the reset was requested. Prior to this change,
the aux device was removed ~2 seconds _before_ the reset was even
requested.

Fixes: bf86a012e676 ("idpf: implement remaining IDC RDMA core callbacks and handlers")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf.h     |  3 ++-
 drivers/net/ethernet/intel/idpf/idpf_idc.c |  5 +++--
 drivers/net/ethernet/intel/idpf/idpf_lib.c | 22 +++++++++++++++-------
 include/linux/net/intel/iidc_rdma.h        |  1 +
 4 files changed, 21 insertions(+), 10 deletions(-)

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
diff --git a/include/linux/net/intel/iidc_rdma.h b/include/linux/net/intel/iidc_rdma.h
index 8baad1082042..3a85005c3af4 100644
--- a/include/linux/net/intel/iidc_rdma.h
+++ b/include/linux/net/intel/iidc_rdma.h
@@ -18,6 +18,7 @@ enum iidc_rdma_event_type {
 	IIDC_RDMA_EVENT_AFTER_TC_CHANGE,
 	IIDC_RDMA_EVENT_WARN_RESET,
 	IIDC_RDMA_EVENT_CRIT_ERR,
+	IIDC_RDMA_EVENT_AFTER_RESET,
 	IIDC_RDMA_EVENT_NBITS		/* must be last */
 };
 
-- 
2.56.1.987.g2ec0ab4260-goog

