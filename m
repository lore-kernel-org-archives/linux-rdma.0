Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312391;
	b=29xCoBQVV6QML8UG7eCXo1b5ovQbVewrwTVVFdtPS4rYRPCMYd31npj7wWppCi36bInc
	 lvK55kVU8QR9Ng7BZuSR2RL3mfdwRapsBlEmNd13TNAC9tExpa4ltY5yEr5T8uAWTiKAs
	 lCfbYEkFZVdB8Htts3KyR+WIVuOgOiopNT+zEZSmvFvVO3b5JImaLmYHl07SPjjt1X4TL
	 h3EvSt3VG5DXLhGV3yRs1352ErTq6PkfGrXOXZ1eeOOhtbDrBSod89H9oR6euayfZFNNN
	 0pKE8tmOuMduBw67uiQNO31ADXrIkJB8Vy/2A3iZ4lrT4Ml0lbBpoyrD7TIMBFSRjCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fps9f/8OGdhHkSnAYU037RdcAYrD/3A7VVIte/ZpE2o=;
	b=wXf7fHDhQmZqGAxnLOj8Hklr7z9SfKGwbk56Jf9uzYyKIcGFU8ljq+DQmt/FmSMQsziJ
	 X6aDuN8Aaoj/C46pQKn3P/IAjIea7bXw6iQb/pMdj5B8eGnKOfZG5rznlfAe8PpG54fLP
	 iCOQoL6YaoICGgOvn8NjRgwpC/TfAC7oSmHAhQ6ZjezgpuNut3GV3vb2wprijwR70M8Mi
	 eaNEnqetZ6hz9k7Nqo+qQrc1rGyLiiXJqlxIiUxhkc91OY/xRXv974idyz+QClMuuIL8m
	 SShx1gCaZyu+ERWQUr2s1m3y1LxfVGqH+vLvqg3gHGca5pVbw0Oyewub4Kg2zEoLNeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozLoqs0f;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A70606A32D
	for <linux-rdma@vger.kernel.org>; Thu,  3 Dec 2026 15:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8A70606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozLoqs0f
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-170135e43c7so9306945c88.0
        for <linux-rdma@vger.kernel.org>; Thu, 03 Dec 2026 07:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796312390; x=1796917190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fps9f/8OGdhHkSnAYU037RdcAYrD/3A7VVIte/ZpE2o=;
        b=ozLoqs0fgfH4JgYLXFmzTlCi5OZm4R1fZRH0KBDZOa+dxmBj0FrVw/NwbpcoTRJ8TL
         ++oJPloOMxEDSaL3QpwjGny03gm1FYcLy8q+N0hjKwpec/UQt8/J4n26Pl2kEJ71TR9A
         QKzTOzELrsEx39ghf82DnA+mgNGr6wffU/4iTU1CLXhZrZE1KhNkhJPwD8lpG2MrKs9r
         tFNsvVeR84YKM7pt+4ebK+DQ/fs/pEwlTDWeHB5wversMo0PJFLDhPqLDa2dUC/WacDY
         njP7+DtZhDFSSx6wQ2QMKAbONXhGWLZQr4jFfEIEn436Np0MxANljr2vvnp4dUNdG9SV
         ryPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312390; x=1796917190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fps9f/8OGdhHkSnAYU037RdcAYrD/3A7VVIte/ZpE2o=;
        b=aeAhlnMEgMy2IWC+AAoADt+scwHx5Nk4KpeTkiyo0end306IupcB9s15+XsVx6CuOp
         /IfDN4ABw6i/Ne49rR3r+Vb3aONN8yr0CohCb+0R12OH0HZbdxhbqJ2CbHEiKgURxEUf
         SP2+R50Hmy2UCNNbmMkkBaddjf+HOCZRXPICCOePMC7TZ3u1cOvTn5Ti7ewuzv6f/lJw
         HFcsSEGJNf296Fre8uxb6Txvbn+Lm3qyDk8/ckfz+9+zeYXA6tv9QUI84zfBaza8JzFn
         dwlRxhlrQsKGUICK6PGXDCnu0dk+PMcrwwtg3xUHHuLcDuNK526mKZ3jYcdL4Xmd3dcV
         E7Nw==
X-Forwarded-Encrypted: i=1; AL+hErH1rFDYwLsmeURfiANaeY0w9hLUdJ46tuKj/jfAzUN/Kbe9Gudo9PepVl6tBY4/W3aGEW7byD5JYv3b@vger.kernel.org
X-Gm-Message-State: APuU4Z83ZvcWH6ZbBhS4/j0FEHW982wIlEAjL0WGaLBX3w7GClvg30EZ
	0b2m0TVtVJ0YJ5FglKjzpKoVPDV/2YzpgFe6htnhiH2+8mIobcnV+Qms
X-Gm-Gg: AZFdTZfaq45PenO5FRaHeaQ1M9c7RE4jNwaAsDgYlTSwOzIrWtW+VCNmCcGGEwj91cP
	klckLMkKvam77n7thPjGcRAsvAvf/timIik0BNoDLTnzt6WukSdPq6+4gzql4rmrSHaBaKtUsYe
	Nb9vRTWxMAtBZFU1VkduT3tAdxLzXXnWBnZU8SDgjw/XRWZt+a+UGBXzYBqayTgiMJLj6iIJTie
	D1ZoiRWpCRDlqFvzDTo+Soo/E0Ln+jj8qP48ucmbgIILQAA2PfI+3TzHFz0v4HBuVcHu55IJtTB
	MrlB6TcY/NPxjxNyeESoaYKfE1rEhQp+eZNuXHbe+bDyHtQ8iHvX06xGWNx1RI6MINIGJ+tcfto
	zU3aponguedRD8L9s4DcF83r1RoWNBltx7WpBeZ/XkxWj09h5aVfWdTzJq5XREtAgS/HFUUFHB8
	4xvsHAZPio6jpC9EJDIVcA5ZbHnDuTRPUJf3kqJ0jXzQkdV9AcamKZZjczT3y5cSOYS4TFF9Il3
	vyNGG+Q+wazAbBr3+F5UjGbMfUukxVt85Ure3z88UoifdJK+bYzFV3xjhxjYNrQPVLG8eHMfaCs
	eFbTRZ43si4qZm5YMGo2pl85D99QDef/LciqJkkcdF2JyGkyj/yWSuO4nRIGG2pFVnDWs89PHmE
	qJfbycoTKMQRdv310yg==
X-Received: by 2002:a05:7022:285:20b0:1a9:f97a:34d with SMTP id a92af1059eb24-1b5763bcdc0mr33759047c88.13.1796312389578;
        Thu, 03 Dec 2026 07:39:49 -0800 (PST)
Received: from zorinLS.. ([2804:19c:2591:7000:8394:f950:9202:6c9b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm129329352c88.5.2026.12.03.07.39.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:39:49 -0800 (PST)
From: Ermenson Junior <ermenson.sec@gmail.com>
To: alibuda@linux.alibaba.com,
	dust.li@linux.alibaba.com,
	sidraya@linux.ibm.com,
	mjambigi@linux.ibm.com
Cc: tonylu@linux.alibaba.com,
	guwen@linux.alibaba.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org
Subject: [PATCH net-next v2 3/4] net/smc: set a new link's peer gid and mac at creation
Date: Thu,  3 Dec 2026 12:35:13 -0300
Message-ID: <20261203153514.1440337-4-ermenson.sec@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203153514.1440337-1-ermenson.sec@gmail.com>
References: <20261203153514.1440337-1-ermenson.sec@gmail.com>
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

smcr_link_init() leaves lnk->peer_gid and lnk->peer_mac zero. They are
filled only once the peer's CLC accept or confirm has been processed, by
smc_link_save_peer_info(), which copies them out of smc_init_info. Both
values are already in smc_init_info when the link is created, so set them
there. This changes when the fields become valid, not what they hold.
peer_qpn, peer_psn and peer_mtu come from the CLC message and stay where
they are.

The add-link paths pass a zeroed smc_init_info, so the new link gets zeros
as before, and smc_llc_save_add_link_info() fills both from the ADD_LINK
message straight after.

No reader changes behaviour: the QP is programmed from the gid only after
the peer info is saved, smcr_lgr_match() looks at active links, and the
netlink and diag paths display the field.

Signed-off-by: Ermenson Junior <ermenson.sec@gmail.com>
---
 net/smc/smc_core.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
index a3164201c142..d265e83f1845 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -824,6 +824,15 @@ int smcr_link_init(struct smc_link_group *lgr, struct smc_link *lnk,
 		lnk->wr_rx_sge_cnt = 1;
 		lnk->wr_rx_buflen = SMC_WR_BUF_SIZE;
 	}
+	/* peer_qpn, peer_psn and peer_mtu come from the peer's CLC CONFIRM and
+	 * are filled later by smc_link_save_peer_info(). The gid and the mac are
+	 * already in ini here, and smc_link_save_peer_info() copies them from the
+	 * same fields, so this changes when they become valid and not what they
+	 * hold. The add-link callers pass a zeroed ini and overwrite both in
+	 * smc_llc_save_add_link_info() straight after.
+	 */
+	memcpy(lnk->peer_gid, ini->peer_gid, SMC_GID_SIZE);
+	memcpy(lnk->peer_mac, ini->peer_mac, sizeof(lnk->peer_mac));
 	get_device(&lnk->smcibdev->ibdev->dev);
 	atomic_inc(&lnk->smcibdev->lnk_cnt);
 	refcount_set(&lnk->refcnt, 1); /* link refcnt is set to 1 */
-- 
2.43.0

