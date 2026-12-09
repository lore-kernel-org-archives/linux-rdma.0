Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785538;
	b=APRVo2ckTbo7DmI23vFnN8pnoR1vppIYJZn1TbFyEe4Ec4n/1RWErKd5e7IyKoNzVM+d
	 g+LYyAyjy1Qm0wsuoe49eCbPzDYLTAvIyjfK5Ock6ixOlmae4OIpb1egQOi/Curr7mmv6
	 Zg13vu+PCsBh6v7H943wZgPgH9ACZC96ZQ8kBfBghsY3vVWyK9QIE3qpf64jZPFShf+pF
	 R6t9vj0ACmz5638UXWCOCO4zq2bl+15524k7DPFgvUlF8EbYQP3KCCDEclMDhMlAtnsFr
	 LogJW1k62cFVS3qnY2XZ4+J4xMKTLmxn9SDB7S/Wsp45bSUZ/6Y9+fhAU1RqEKUnvlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=R7fluzomVNO5t3hMEE81LwRv6O3zr/FiwU7WjGp/ZrM=;
	b=yrey0kkjjG1IE0VbZuxo9CHti/hVEDg7/lDzNzRTLoUZxs+6ULzxyo07oU0047GHwx40
	 mpXYoLdBqGsDHXANa+vXGPC1FAsv5RnCVUTxm6bNdR6YlGKa84UBAMSIYw0uzSs+/HiBW
	 +ZI3QINkO/1/vuMZ0UDDcEfSZ/iFhf7Yq3A8kuN5WuGwfEyIfRVxjNxmVU3hJKYUkEWNL
	 q2KaVpoxty50yh4rnwOsbbYZS+0oq9bMhTymdwXpDmJ/BtFiq4CT6fZIsHTAxfY9kTOQK
	 LCur3tVqAU4mLzbyy5fxmJ1fMjaa7Kzks8qkd0yXViKrG68nmWxraBRfZ1iesYJm4Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QShCMIcj;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACAE8606A320
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 03:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACAE8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QShCMIcj
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921db6a9009so9309496d6.3
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 19:05:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785536; x=1797390336; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R7fluzomVNO5t3hMEE81LwRv6O3zr/FiwU7WjGp/ZrM=;
        b=QShCMIcjQkrnIWZww79/39H19x4THNJkWtwQCYreMKk67Zg+ed2ofIjHahJsLgtbsO
         vEfx2BGAkptwlSNjgAqzevHz/FEdiKanrj3Ct6zNxm3TvNb9siGjLf2fadS7WR2tyO+e
         8S5tiLSHevlOmdgXxqzMMILHiBHEFz72Qa0I92GakjQCJJhb7AeUorn7eG2dWgHbCn2a
         urBcWcQfEYH6NS9pS0Si46q269hLYndtKCQTSLrH8kqf+/rHaAbaNTzWIkQhOftfhjq9
         qR0xOy7f916FDhcYoR+zcFTo7HsqIFw4IiIWarYzdDK/K2v0i2nDoIx9Wr60BlPs5RBD
         99cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785536; x=1797390336;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R7fluzomVNO5t3hMEE81LwRv6O3zr/FiwU7WjGp/ZrM=;
        b=Dn6SZ90pGsFu+PFlJu/fOeQ06p7+OCLFF8Yd0Z+wMFsvjt6LgTpkNjPCvdZ5cqHmfp
         xBG6D6cnzKS0f8yAAtVfAwJld48DmF6mRkqaoMnmquxep23KOEZa4BfWxDSaldth9X4R
         /vYX5kFUhxbY1LTTLIUH2d4wQYs30o/X5c529nfc8UGiHYjtgSOThiiCZq0bhdXQPCV1
         rmdE+TdkilUeegbnPWajU+TPoXfSukh/DnQn8e0rbbWTRHQnVDAMipcIwgaPMya+pgtP
         yqDe7vJdEA5vLM6c5m3UW7Wso58s2f4OGHfJUSXkI4QS7MpQ+HW7kaDaihVibIb06CIa
         K8aA==
X-Forwarded-Encrypted: i=1; AL+hErFBWE0gx2/64MNsSEeoak4Fn9C5BNEWc8QDpZqykF3DPBVK6UeC/n8fHDk9ny99YPhxR79wkb+QNu0U@vger.kernel.org
X-Gm-Message-State: APuU4Z+UBUxPmmewkuLjgBVO365d2fCXQaUSdqmhHQY2jx/Xi8Cx1gxf
	MyHVeGqGJ3Gt8bCNBFtZE/IVm+CTOEfPv7C0Jp1vdKypSQXDjOLIpxpJpVWFNQEjIYosnvpdifd
	u+OVsUoiabA==
X-Received: from qknpi39.prod.google.com ([2002:a05:620a:37a7:b0:93c:2c1a:736d])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:19a6:b0:94a:86a:4977
 with SMTP id af79cd13be357-94ac2f44668mr273702785a.41.1796785536417; Tue, 08
 Dec 2026 19:05:36 -0800 (PST)
Date: Wed,  9 Dec 2026 03:05:22 +0000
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
Message-ID: <20261209030522.1257086-4-jmoroni@google.com>
Subject: [PATCH iwl-net 3/3] RDMA/irdma: Wait for the reset when a dma-buf
 revoke fails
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

If the deregistration issued by irdma_umem_dmabuf_revoke() fails, the
key may still be valid in hardware. The callback therefore requests a
reset since it's the only option, but it returns without waiting for
the device to actually enter reset. The exporter then releases the
pages while the hardware can still access them.

Fix this by waiting for the reset to actually complete before returning.

The wait only applies for idpf. ice and i40e do not yet send the event.

Tested on an idpf VF (GEN3 HW) with a test exporter and a debug hook
that fails the deregistration, while a peer writes into the MR. Before
this change the revoke returned at once and writes continued for ~27 ms
in 2/2 runs. With it the revoke returns after ~3 seconds and nothing is
written afterwards in 5/5 runs.

Fixes: 4707bf5f6c86 ("RDMA/irdma: Add support for revocable pinned dmabuf import")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
---
 drivers/infiniband/hw/irdma/main.h  | 1 +
 drivers/infiniband/hw/irdma/utils.c | 2 +-
 drivers/infiniband/hw/irdma/verbs.c | 1 +
 3 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/irdma/main.h b/drivers/infiniband/hw/irdma/main.h
index 45cc2eda58d0..e94cef5a14d6 100644
--- a/drivers/infiniband/hw/irdma/main.h
+++ b/drivers/infiniband/hw/irdma/main.h
@@ -522,6 +522,7 @@ bool irdma_cqp_crit_err(struct irdma_sc_dev *dev, u8 cqp_cmd,
 int irdma_handle_cqp_op(struct irdma_pci_f *rf,
 			struct irdma_cqp_request *cqp_request);
 void irdma_hw_reset_done(struct irdma_pci_f *rf);
+bool irdma_wait_hw_reset(struct irdma_pci_f *rf);
 
 int irdma_modify_qp(struct ib_qp *ibqp, struct ib_qp_attr *attr, int attr_mask,
 		    struct ib_udata *udata);
diff --git a/drivers/infiniband/hw/irdma/utils.c b/drivers/infiniband/hw/irdma/utils.c
index 5c5a03950a41..c3bd30f5fa3b 100644
--- a/drivers/infiniband/hw/irdma/utils.c
+++ b/drivers/infiniband/hw/irdma/utils.c
@@ -760,7 +760,7 @@ void irdma_hw_reset_done(struct irdma_pci_f *rf)
  *
  * Return: true if the hardware was reset, false if it is not known.
  */
-static bool irdma_wait_hw_reset(struct irdma_pci_f *rf)
+bool irdma_wait_hw_reset(struct irdma_pci_f *rf)
 {
 	unsigned long timeout = msecs_to_jiffies(IRDMA_HW_RESET_WAIT_MS);
 
diff --git a/drivers/infiniband/hw/irdma/verbs.c b/drivers/infiniband/hw/irdma/verbs.c
index 9cc1b65eea26..7fd56a12a051 100644
--- a/drivers/infiniband/hw/irdma/verbs.c
+++ b/drivers/infiniband/hw/irdma/verbs.c
@@ -3723,6 +3723,7 @@ static void irdma_umem_dmabuf_revoke(void *priv)
 			iwdev->rf->reset = true;
 			iwdev->rf->gen_ops.request_reset(iwdev->rf);
 		}
+		irdma_wait_hw_reset(iwdev->rf);
 	}
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

