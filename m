Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574158;
	b=RKvtDnSGN3sET0Pf8yWaMpSdJfN9Ls99eHtu/8ONlEiClzZJsuxVNTWGNzBJVDJ95LvU
	 TbjBZNPotL5UgHwV9LraP4QNqJNpu/Z037MngYSB6E7ZZ/r6JZb7FG81+sTX7WUctIw69
	 hkQ5CTkKm/K7fhWUiyMU4UsBa+zac2yMlkVTC/6p7ymk7A3Ku3gPxPkC5o/P+L0rVbjRq
	 CEHud+Kh7dGe+obIFz6QAKIjRFqUvTezXFSo1mEnVZ5FyjqmidGiKQmCSO/nSyLQUQmbh
	 RuLR1SFbjc3pseqPDN5kVcTDF2DsaGLsO75zE2jmM0bTRRfWwAW/+YlipvO2SXLkeFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=H/J8TvctLYqx/XKBPyBbTa1XYw7SwLJOIgDOG7phiXY=;
	b=HlqKZB4iiwVbqtqkIZ8LvGS35x4oRO/kmy0JQ6ihS/LQjAjUXeKTpPQCHPErnSCcQhyF
	 ahkhsOpQjItLpMG3H0QK3cvI5GPweqrqjo//LHvomoSckkqRLn6gmxmduiHye6MmbogqC
	 yC4ULqGE0Zac+5djqhRlKLEg+s1onHoJggmQiQczRHPWVLUby2yagTO6NRR0UZxydqJ3X
	 nclZfJxbAilTyLJ6HnDvOg+ySWyLZbPsalY/zA9UuDFIRXWsRDmHN9/gi2ih1iyfKgm+W
	 cU2cZSOmlUto/yr6cnqqrLFaR9rvXzuHKmzsVyd/GWZZpvTnWSPlTWtVv8Y80Fj/UPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jljqvzuZ;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA9CE606A682
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 19:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA9CE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jljqvzuZ
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bce91d3800so12175a91.2
        for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 11:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798574157; x=1799178957; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H/J8TvctLYqx/XKBPyBbTa1XYw7SwLJOIgDOG7phiXY=;
        b=jljqvzuZ5bSuIaQqelsD3zj7icrYynPQrz45fQlt9otmuoE5+SzlX5wNHmpTMfUsJ6
         QJxGvrGdvPkbzhTWgy29B4+2yOUK7pe2GacQIUmSYvoGLvPtR+YQ4sNXxCEzTKn0akdM
         JfeFIH0kpAL5uC0GHnTnAea/zDMFiqKfXRPmAJMHWQ++dEqFlN3doCdFjJ9TkpBDzwfQ
         +Q0WIDaICjAv483VGYNPOkIhrLjbViEvXi0q8RZ9Z1gywJwnTsMdVg5lXhKN3uTUFsQ5
         AuxSgoqbgC7B3ytF1p5Y0kdw864VAqRgkDvz46DVDwIPurMpJpzpmWYxZvCSDytaGaak
         6TCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798574157; x=1799178957;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H/J8TvctLYqx/XKBPyBbTa1XYw7SwLJOIgDOG7phiXY=;
        b=rQJVAL6y1olPMt1KpfQwJo3UEEpogLyU1t0r+rE7kJteOMdGa7cULaGS1wBO5Q47Om
         FE9IGJBbL/Qgfz1FjQrSOEd5cxaWjlIkT9O57vZLOUtYWIvMo6gTzrHw/LwzMS7TPTau
         l0WqgmakMMkJJCiE1pa9cbNjOaE8uCZyY47t2KP83MPDYdKzruo1s+wAGimsJ5cXS+R6
         NusL8RmFMe0CqC4b6DvrkmRSJnsLzaqwLCWIfXGbBlzSnT/SybZD7GXTm3bIUJS5agzV
         AArJtmX2UHg4voKWyY5OFdI0k2KaWYAj25xocW9KMdOtSEtpyZuDw7TkKP3JTb3XPsCE
         XyDw==
X-Forwarded-Encrypted: i=1; AL+hErHg80lHHSa39jqd4Hakoc9IaXhx0DgyoCVkJknOIjr6Sc1T1DIW6XQC9TCQQ8R/tzfN5fO1A7wnS+iD@vger.kernel.org
X-Gm-Message-State: AB4q+uEQm1RF9naXFC5wlnnlJKCG6V0ZTQxXkgwFSv0y81LFgAPORBId
	eGNMzIwBUT/SvSZRQZf0xzfFA6JLyoANbVMjT1+VR07/5HmzAYS/mx2WgJiquGZoBhX4m6mw0cY
	2RUgcSJQBSGVZ3Pb/50B7nMAxsaj1Tcvihg==
X-Received: from pgclo12-n1.prod.google.com ([2002:a05:6a02:8e8c:10b0:ce4:29e7:577a])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:48:b0:3b4:f457:9e5d with SMTP id 98e67ed59e1d1-3bbbaf8e514mr18766066a91.9.1798574156918;
 Tue, 29 Dec 2026 11:55:56 -0800 (PST)
Date: Tue, 29 Dec 2026 19:55:56 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229195555.248686-2-rathodpriyank@google.com>
Subject: [PATCH rdma-next v2] RDMA/irdma: Make reset and vchnl_up flags plain bools
From: Priyank Rathod <rathodpriyank@google.com>
To: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>
Cc: Jacob Moroni <jmoroni@google.com>, Shiraz Saleem <shiraz.saleem@intel.com>, 
	Mustafa Ismail <mustafa.ismail@intel.com>, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org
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
Changes in v2:
- Resent standalone against rdma/for-next after holding patch 2/2 per
  review feedback [1].
- No code changes from v1 [2].

Verified with an out-of-tree KUnit layout test in QEMU x86_64 (not
tested on bare-metal hardware): before, rf->reset and rf->hwqp1_rsvd
shared byte 0 and sc_dev.vchnl_up and sc_dev.ceq_valid shared byte
12762; after, all four reside in distinct bytes (0/1 and 12763/12762).
Build-tested with W=1 C=2 KCFLAGS="-Werror" across x86_64 (m/y) and
i386.

[1] https://lore.kernel.org/linux-rdma/CAHYDg1SYQ6kcXEF7hsd3Av4H0hUhT1YZGe_=JTcZ3Kf9bKB+aw@mail.gmail.com/
[2] https://lore.kernel.org/linux-rdma/20261217225428.2470806-2-rathodpriyank@google.com/

 drivers/infiniband/hw/irdma/main.h | 2 +-
 drivers/infiniband/hw/irdma/type.h | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/hw/irdma/main.h b/drivers/infiniband/hw/irdma/main.h
index 813d0eb33ec8..349ca03b9b02 100644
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

base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
-- 
2.98.0.rc2.307.g244b56dba8-goog

