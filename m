Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796482376;
	b=orxi3+NQ5WfRB7ZlDncRFT6FB4S2EAMPS6BQCEanwvs1fzYyCWxIDUCyjc9/nlpGQ5kS
	 xNhhwhsLMYRl9cpD8g/oF2udCK6zG3HumYsBuCFCU3FwC5Jp5uuSxK1L/3yBao5ujvTkX
	 Rq4Jt59RphcD84/Sj5G8+9LdRXspYvZu0iXNjmH5KgupJ8v60jbjdfftYXWAhxyjN3EpQ
	 vD98p8AVRuv3UzFotZB28QPTtnkUynUupAtuhnmxUDCl+XeDPmo2ovK6cx0ivn2mEbHXb
	 h4dPaMdRmYgAyf9os/jVgZIuAYuoAtTRAyBT9difxvpx7hDAb3xCCGgDKSDHYbUr2vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796482376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rezMs8Rwa2eGFnKC6aHjt0B4ewi9IUYb3y5/DrtYnhE=;
	b=bztzlpL/lQ6grfwlfgJ6shibPrB+saZPV1dmcPxy4c08OjXXRMT9YUHV8zmA5HtggXsO
	 TMMgfY1ilB4hK6MQKgp9640IgfFY++ZMukdvX6LwKsbDdLthDKQEmCyLc9adqdss29EbT
	 3k+/1/MBDP8KlmXlGUbrNw5EjpzhEn3AJ/GzEHJxHbo3rNgx9RTc0/E05RD8MzT+imDxu
	 VA6yZxReYXlZCvyFhN/D8+0P7MGhxabJ/nH9CMXPk+0CK0z2CUioFjerq4On9AN9RhR25
	 P1sgkcNFGrmURgGUYKeiVNMZpobg8gJ3tw1yvX2c0+gJEpHT/u96OpNFvvvv7A+5WUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cO5tx+6b;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9047E606A322
	for <linux-rdma@vger.kernel.org>; Sat,  5 Dec 2026 14:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9047E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cO5tx+6b
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f04b676219so13087385ad.0
        for <linux-rdma@vger.kernel.org>; Sat, 05 Dec 2026 06:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796482376; x=1797087176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rezMs8Rwa2eGFnKC6aHjt0B4ewi9IUYb3y5/DrtYnhE=;
        b=cO5tx+6bYJzSXl0JYlssjYXkf1ddVMqAEqImTs1EPkuz1+xAZP4jWtOYG8e3qpBxig
         It0WiuakqVnYiZ9sd5J6i9ALyt+9t0m53ArPJC/Fw7nQzffqSu42F1MffHU9r1XgrtVO
         YplSh/aN84k2ZKVz4vNL0XuDD18hl4VR+emd2B0z8rgWwZ1QjYuo8i6bUphYvxl9nXOR
         B0HtZHrVIgf3T+LBeQU7eFRKaHkiQ9fM5jgs17BOG8mNUv4BUefzzaiFUOwuHGyI6cOX
         5/Lbw2Z8Z1b2g9nkkuu1neqXYvPiU6/Sd4pg1Fa/qqr6D0Sh+uTgw3CO2wtiLU240QVx
         yXXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796482376; x=1797087176;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rezMs8Rwa2eGFnKC6aHjt0B4ewi9IUYb3y5/DrtYnhE=;
        b=MxaPdD6n66X5YPhJX4An/bg68TQ1eGsN0gHYYsYlYSzxQ5fPTCMChoKrkP1fBwJG+a
         2NyoflC0OMXfThay4mJYxXh5wB439+7xt6YMG0vFzzGm0mnIPlPGxOIcCe4vz1gDluST
         BmJiqpR7C02DX2ciCLGBV45Yv8+HJ9Lbl8c9Wwnh1t6S5NP0/DGdKNCKpXpPblq673EU
         Wt/GG+0KHHJE2CAm+YiFVcluupmXRzTNOEg3fEJ/5eF+OHREQoGRVsQC7nwaiz1eJh30
         RoM1y5I0+waCCW+fqhGdsMGueqGcE6pFODmbJW7bUfIAP6J2EZWtNLWO0HFN78RhOK9A
         0cCA==
X-Gm-Message-State: AB4q+uFrLk8i9ysHgk4mbICouaqIKmnv1vIwLwpjxACeMzo1qE0BN0R1
	8V0cdKfUjNyyOe/PmV1YHOA5hDOK3xn+B3TfvMzcDlUbwXoWHAES3HQZPRz0uw==
X-Gm-Gg: AZFdTZdQkgBs9E4ftiJLDCW2qclUQ4J0NZMhvw8lE2hLHfR8IXb5bm5fRznQJCtn7Wg
	Ox7ZNH7P3ZakT21Wh0Y2mrw+nLvghhtfkUL7TARCRnc/Mo5FmEhBBTTVZ8Rn26FF/Iejyg+yBk4
	PSXcXX2GEPiIhbHbgEJOReBW0nNs9mYPPPJ05eNBIzd5fjlMaXIoh6tKKW7HcjXEXDwL/0Hxav9
	zmabQ/YvAHCw/XHCiQzylLVx6p51bLgajrPj1qhhqY3mzxDobhhGPMwgbdFNtePESvGa9DzY5lc
	/WhyryJv1E7XBfU5+deeJq4uhoukuDancfRH19X9sWkl4Af38rVKaBH4t62HqVyx92zaCj+BrQ4
	7RaDsRaxqybLDKLmaXoFxxirZZjpNkPI2dKm9gMseQ1wvDhDlYMct7BuRJDy1kBymkQdKjRBd2y
	rgkYyYyjk3ETHXAcFMJyyaNY1Z5vddlk2Oc7D12eQ+FXjyNtVijHd6LomMo+Rd5SbWcBIkfLBf7
	OsuGSnJdjUe1M2YOGpjp//l3lvzwuQU1B30Oq6o5Mhw2ieL51t52ABAtXyju/XtCK4zORPwJh5A
	BUChAHDrJGgmQfX2mTr2SEwfQGEYwf7kSsKhx6NeYQWiTe5T7dKLiA==
X-Received: by 2002:a17:902:f543:b0:2e5:4604:c375 with SMTP id d9443c01a7336-2f1ba1c9df0mr45826115ad.48.1796482375797;
        Sat, 05 Dec 2026 06:52:55 -0800 (PST)
Received: from dell (pdf8686c5.kngwnt01.ap.so-net.ne.jp. [223.134.134.197])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784d7b8sm27154375ad.10.2026.12.05.06.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:52:55 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Tatyana Nikolova <tatyana.e.nikolova@intel.com>
Cc: linux-rdma@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] RDMA/irdma: clear push_wqe_mmap_entry on error in irdma_setup_push_mmap_entries()
Date: Sat,  5 Dec 2026 22:52:47 +0800
Message-ID: <20261205145247.1712139-1-0xbeac@gmail.com>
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

In irdma_setup_push_mmap_entries(), iwqp->push_wqe_mmap_entry is stored
upon the first irdma_user_mmap_entry_insert(). If the second
irdma_user_mmap_entry_insert() for iwqp->push_db_mmap_entry fails,
irdma_setup_push_mmap_entries() calls
rdma_user_mmap_entry_remove(iwqp->push_wqe_mmap_entry) -- dropping the
sole kref and freeing the entry -- and returns -ENOMEM without resetting
iwqp->push_wqe_mmap_entry to NULL.

Crucially, both irdma_modify_qp_roce() and irdma_modify_qp() ignore the
error returned by irdma_setup_push_mmap_entries(). Consequently, either
an immediate ib_respond_udata() failure or a later _irdma_destroy_qp()
after an otherwise successful modify_qp calls
irdma_remove_push_mmap_entries(iwqp) and passes the freed entry to
rdma_user_mmap_entry_remove() a second time, triggering a use-after-free:

  BUG: KASAN: slab-use-after-free in rdma_user_mmap_entry_remove
  Call Trace:
   rdma_user_mmap_entry_remove
   _irdma_destroy_qp
   irdma_destroy_qp

Clear iwqp->push_wqe_mmap_entry to NULL after removing it in
irdma_setup_push_mmap_entries() so subsequent cleanup via
irdma_remove_push_mmap_entries() does not touch the freed entry.

Fixes: b48c24c2d710 ("RDMA/irdma: Implement device supported verb APIs")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Compiled drivers/infiniband/hw/irdma/verbs.o with W=1 on x86_64
(0 warnings, 0 errors) and verified on v7.4-rc5 in an x86_64 KASAN QEMU
guest via irdma_modify_qp_roce() failing push_db_mmap_entry insertion
followed by irdma_destroy_qp(): before this fix, KASAN reports a
slab-use-after-free in rdma_user_mmap_entry_remove(); after this fix,
10/10 iterations complete with iwqp->push_wqe_mmap_entry == NULL and 0
KASAN, BUG, or WARNING diagnostics.

 drivers/infiniband/hw/irdma/verbs.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/infiniband/hw/irdma/verbs.c b/drivers/infiniband/hw/irdma/verbs.c
index 9cc1b65ee..a8ced7bd0 100644
--- a/drivers/infiniband/hw/irdma/verbs.c
+++ b/drivers/infiniband/hw/irdma/verbs.c
@@ -554,6 +554,7 @@ static int irdma_setup_push_mmap_entries(struct irdma_ucontext *ucontext,
 					push_db_mmap_key);
 	if (!iwqp->push_db_mmap_entry) {
 		rdma_user_mmap_entry_remove(iwqp->push_wqe_mmap_entry);
+		iwqp->push_wqe_mmap_entry = NULL;
 		return -ENOMEM;
 	}
 
-- 
2.53.0
