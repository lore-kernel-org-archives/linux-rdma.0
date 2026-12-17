Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548073;
	b=LN0sdzz+IRYLM57e8haqbLSaW3i/xSKL8X5ri4ypUZ4hu0AirgAq7mmJDBv3Mrcl7JE4
	 193mN8LapRc16nLC0w1odl7EvUYMMemZS1amLUrH5xQxoS3QheI1pUeuKDvyAKsyqupxR
	 U5y6xaVrw0h7UQ6hF9T8lL0wOW23DXG83nVbQFr1IZiO4+BwI+1FJ0xKhClqYcWgM8ehD
	 Vg5aSDazbwZSpQBIHWr5GjeXXEPJ7Sd7Mj3hWXoAUCPRCW5bC5aWXoeD9jx5fNxekOB0k
	 b/JJqt5PbT5Dv9iKdtBJSNqPJKtgZPgHtMpGyfYi6XqIOcWO2Ah0NqA3RmXoIktGpig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=j6kfgilt1BM68/F6UuMuTec1UPNVGp3fsFYdK1pMnzw=;
	b=S0Tb3Rq+q+8ZuE8/5nzd5tlZSfPGmLsx7xJiUm09wgosMcNBrmIySuV2SZb7KDznWj3z
	 4hmICaWpw0U/FavuRyW2rOeFkz/dgIjQVyNrJAT9IJsBd2SZuhw+tVdL1ypgr0ij3tT7q
	 sF4uv8wLUiKCAasiE+3aHT9rKGkFr8qPxgUlguHpdCytoYWHzpTXfG9feJCT2XimrWvH6
	 52c0Ezr/68vwUsZ2+US1LzOQEBjKuVME78TPkk15aGXSd+2IzVDh9cNLYZ/aHUA+Y5+kE
	 kAvffEgmWGwbl50IQEXbbyy7s6mVrDbvesfoN3TmnCMt6rNoxW9LQXQZbyBgW5jDfrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lMsRfDrs;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E216606A680
	for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 22:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E216606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lMsRfDrs
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4dab94dc3e7so1788066b6e.0
        for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 14:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797548072; x=1798152872; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j6kfgilt1BM68/F6UuMuTec1UPNVGp3fsFYdK1pMnzw=;
        b=lMsRfDrs/MQV0vCmFJryPgAgIW35o1/CWvCyA7w+rdud28E2XfM/9ajJU2Ff2LjCSZ
         v1Tkmv2TnUXq1Pr1StGvsLuSBHwGP/DaU/Km96cS1etvCOgtz8Zv+7YS6UVEmZlCBgqF
         AJbqscGd3VTKE75qvm5ylEusmNNvkKa/pLo0h41v6y5+bK9ve6KpTqmfbxIdfIyHCgVH
         T2rCtLKX4J76aOsjxh4HwSKPo2/WYfX8nNHUsrjouB/Nv6sRG4diM7viuClVDz6LLwBa
         jEFBpgMsO5T3yRjd2XaxQv2pWA+VDo1DEJ/OBBA0bXgqaKa5mWM5QUN4lrZJR5PZZPEP
         8JPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548072; x=1798152872;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j6kfgilt1BM68/F6UuMuTec1UPNVGp3fsFYdK1pMnzw=;
        b=pPUWFKdfM0tKN72G2pCtNTKIjM+qqzDVQuEsgZXBNQP+ZmOOLq+QOrtSq3sdaR34dx
         pbuafluZjsd2rsRxwtArt/TNQzCp4BoY5U/DReilRmV4C1s+j3NeKqfa3ya7y0H6i53M
         a7KY1y5NK59hs6DG4XteuUJMBcY04MKN6DB0F1lhrwEn39cgxmTvFdBct+EAZjKIs9PX
         JaM4ckDnZbfFmz855hRJUsGJDgbCie9efnOdhI6iK0UHg70plHQxRVwCu76/Y0dPKlhi
         S32pEurr5PKlLZYM5zNHl3YZAqZnrxcXetXQY1odKYxQmcmYX0p/ALB4TXoymyBggDwh
         nIoA==
X-Gm-Message-State: AB4q+uHEuTJ8/6xth2OnWlF6AgdbR/UclHoCwpckYcDqZr+086GFuFhh
	HPugHlvTH7j3l8INn7IwOWaVMqDvxfxV/8agiPI2uI15OJAcYOQEFE6RZrQqcwO00j7CiRV7bI4
	JqQcDYDMZchkpWOsC7CKvoylEbkPusG1pXw==
X-Received: from jaic19.prod.google.com ([2002:a05:6638:e0d3:b0:624:4795:b055])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:15a4:b0:582:3f78:8def with SMTP id 5614622812f47-5827266c0cfmr2675460b6e.18.1797548071908;
 Thu, 17 Dec 2026 14:54:31 -0800 (PST)
Date: Thu, 17 Dec 2026 22:54:27 +0000
In-Reply-To: <20261217225428.2470806-1-rathodpriyank@google.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217225428.2470806-1-rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217225428.2470806-2-rathodpriyank@google.com>
Subject: [PATCH 1/2] RDMA/irdma: Make reset and vchnl_up flags plain bools
From: Priyank Rathod <rathodpriyank@google.com>
To: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

rf->reset and sc_dev.vchnl_up are 1-bit bitfields written without a
lock from several contexts: CQP timeout handling, the IIDC event
handlers and the virtual channel timeout. A bitfield store is a
read-modify-write of the whole storage unit, so it can race with stores
to neighbouring flags:

- rf->reset shares its byte with rf->hwqp1_rsvd, which QP create and
  destroy update at runtime. A lost store can leave a reset unnoticed,
  so CQP commands keep being posted, or corrupt the QP1 reservation.
- sc_dev.vchnl_up shares its byte with sc_dev.ceq_valid, which CEQ 0
  setup and teardown update.

Make both flags standalone bools so their stores no longer touch other
flags.

Fixes: d6ed4b69b8ea ("RDMA/irdma: Add GEN3 virtual QP1 support")
Fixes: d5edd33364a5 ("RDMA/irdma: Add GEN3 core driver support")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/infiniband/hw/irdma/main.h | 2 +-
 drivers/infiniband/hw/irdma/type.h | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/hw/irdma/main.h b/drivers/infiniband/hw/irdma/main.h
index 8c17a201c1fd..0254cd925ab9 100644
--- a/drivers/infiniband/hw/irdma/main.h
+++ b/drivers/infiniband/hw/irdma/main.h
@@ -258,7 +258,7 @@ struct irdma_gen_ops {
 };
 
 struct irdma_pci_f {
-	bool reset:1;
+	bool reset;
 	bool rsrc_created:1;
 	bool msix_shared:1;
 	bool hwqp1_rsvd:1;
diff --git a/drivers/infiniband/hw/irdma/type.h b/drivers/infiniband/hw/irdma/type.h
index 8b4d2c0b283f..5342e3e446d2 100644
--- a/drivers/infiniband/hw/irdma/type.h
+++ b/drivers/infiniband/hw/irdma/type.h
@@ -722,9 +722,9 @@ struct irdma_sc_dev {
 	u16 hmc_fn_id;
 	u16 vf_id;
 	bool privileged:1;
-	bool vchnl_up:1;
 	bool ceq_valid:1;
 	bool is_pf:1;
+	bool vchnl_up;
 	u8 protocol_used;
 	struct mutex vchnl_mutex; /* mutex to synchronize RDMA virtual channel messages */
 	u8 pci_rev;
