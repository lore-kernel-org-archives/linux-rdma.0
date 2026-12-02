Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181658;
	b=P1DRfu8rGAx91UOPCtWQKIFpDq+JPBfs2a2qhQ1yjXiJtZDfUZaPSNpt8+OELT/J6qJt
	 3ET6/3ME+061F67yDvpJ19orD3BGQaf0MXZLrDxV/Z/pB3A1O4ZL3gcC0oMakJlqGvUxz
	 7yUDbc4eYzW+8kJ0WIm1cb9eyCi/TIo49SXNoOyBLW2amPmresgwx5Zjv1829ZepvRfrF
	 PZZqZHSwz4VvOCw6eLqYrGmpzZ+AET7Qbt9nzso4nY/HnbEhW/5Br5HmETuSJttSl0c8S
	 +8x4lmFAbXWooXWZbqDic/eQiuT2FYQ+uLLOJ1AVHDN+LDuaKP9pmSTNTHMSotIFcig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gkoJyP8iZPadZE0+4ecJJ3ayyOWlLioqyM6hRG07Ktg=;
	b=vNVcBnv0rlZm3Ke1DaYk7L+9xGYKFYHzLEoYJUXlsBm35aY7KlTZyykDzFDHOXAXcHSy
	 dx8X1w7cEsCUYrFMtX51V708Gl5026NtPWGuaL2uU2BfK72cAC2QBW7bIlFEP5Vmb5xSt
	 ZkoRv0zJUQXdOCFDSTLy2w2VG0+5WA21AG/KLw8b5C2rIAbXNOXyo13JABL6TAOhXkH5o
	 NwxkRRiXpi2zkeJxi38dUy50kvon0loyvKb5PjpVFzrb76dK9J6dO/47IPNmwx2M+msKE
	 CgNSUKuEc+CwH1t93X5kpTw4WV/24xwOm25Vf1uC3MjXtVMo9VqJw1zC5xr7lsZfo5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4NfB+L6;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59706606A331
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 03:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59706606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4NfB+L6
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so105171785e9.0
        for <linux-rdma@vger.kernel.org>; Tue, 01 Dec 2026 19:20:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181657; x=1796786457; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gkoJyP8iZPadZE0+4ecJJ3ayyOWlLioqyM6hRG07Ktg=;
        b=a4NfB+L69UWTirhliOBNvQgqHOctT5om6b3qK5KbhCc1jrveels5XrnIdMPWSfl5SI
         79F/SwKQbRBQp8CrlGtrIeRwo2QvGR7EFBHBeQQx0bvtKq3GKm/iVudvEwy+l+QPSdTf
         4dmASgUlg2YcAjxgbV+oEA+D6dYjeJntAKYDxnhgeH8qMkhytrVwcIKtS/6ZeFwJBRAJ
         il0xwVVgjh8/rwFIDZU+SWv06SS4ZAWHtIcNuiYbCoDTymM/WqGPbCBFEl3Q7MmUDsLP
         EK4MY/7dRKitPa9DfMviI0VtMHFHaDhQRzh06FjEuZFkzxMFMA9oKMKoknHoPVU27a9H
         7bBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181657; x=1796786457;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gkoJyP8iZPadZE0+4ecJJ3ayyOWlLioqyM6hRG07Ktg=;
        b=ro10wihPw6Hjan42uRl143DfCo7doIWP8/FhQvwk5slfGV0JtXAq7cEXOM8JChbXI1
         rsVnYX4FYuitHF7sKoPPfgNoq+9pluDpW5mFNuN7195OfrpBpfaA+JFkKzABqtePEEVj
         2788VzxsVpeNDmKA5w5NLPuH6dnq/FYa3QM2bIhC5NdKnvJdjvOx96CqC6mCspr5Z0F1
         9gSi6JY6tLBHJbVh5fZpWWnXFFdAwKwcsEqpfWtLjj6LE41VcIMARFLCkC1N7L4NdRTM
         HCoE7tsaZO7otD4ibankRdXWfFj+b8NFkJQTgc2OZ26T191RY00dA6StcMmct/gIJjjn
         0Alg==
X-Forwarded-Encrypted: i=1; AL+hErG92b02lKrZCfWijtFbWD3F+zvFxwtHbsuo6DcQPyTvNmpcA0jO77kI/wZEwwsEfD/fazgbx8803wuT@vger.kernel.org
X-Gm-Message-State: APuU4Z+NWz7kf6CSH2wRbwFmnb2lDvXcrJaotPJhWY/ykd1C9exM+bon
	PN6cYn5QkjYDwJBbEsULKN2yNPTNq0QIg8GSfJpdgn7Xkg0IDK95zw5i
X-Gm-Gg: AZFdTZeSBahMg36VlhScFfCcpgvm5GY1IKuof3V/rV8LZSU7eRxd290gfuX84D0Ntxp
	nKEi1Y14OxgyShoI3rl0CF9+on2pCWu3a0ZZZDlL0kEtaRrF64B6/ZqIYUhu8E0jeqkcB7jc7gv
	LxV1hgQp4XpkqC7J1dTzrCxDVMnf3iUGMQ8Q+bNK6g8PhV/6Qn780mL2qLmzg7D5it1BcZt2Tk1
	heXvQgxw4DSzrXNIK5Fa+jvpNQivGIfbJOpchjWBezJufvAqkGYpQkUH79thk7BSylRmqAvDNN7
	UORjuDDWPc1nj0nhl+YLI1Cssce5DuD17+kgZaFeCQgB6nD1qPnfjBeq6p7uBhF2CFC4/l5D/QF
	LtldHeo939bNcPmVJ2gy6f0EirdAUCxiZmfteQWsyh511X02evqSB2Nr+3ap/GpTyQxtaLJznuQ
	qWA78AHb/zr2d+LHsXGgymJX9hrrSvymUmkubpkLDU4jFgEZBIgSLjX2Ln36oJSr4J85/UeQkxu
	S0Lo+QVVmczg4DMf0EsqPffizFajq//Vhx34H/xqBi01o0sqOLn1uYMTc2yWOkYu2RkP36tJK1k
	3ClzYQAQqTPKm2BPeMpzYgrrA7H/K67Od7PbaA==
X-Received: by 2002:a05:600c:a085:b0:4bb:7bee:5496 with SMTP id 5b1f17b1804b1-4bb8880f04dmr808508395e9.13.1796181656697;
        Tue, 01 Dec 2026 19:20:56 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9067a0e6sm571874835e9.4.2026.12.01.19.20.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:20:56 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Leon Romanovsky <leon@kernel.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	linux-rdma@vger.kernel.org
Subject: [RFC PATCH v2 2/5] RDMA/mlx5: Use PAGE_SIZE_MIN/MAX in build-time page size checks
Date: Wed,  2 Dec 2026 03:17:38 +0000
Message-ID: <20261202032044.1705331-3-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202032044.1705331-1-ericcurtin17@gmail.com>
References: <20261202032044.1705331-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a
compile-time constant, so it cannot be used in BUILD_BUG_ON() or
static_assert().

In calc_total_bfregs(), check that MAX_BFREGS is a multiple of
MLX5_NON_FP_BFREGS_IN_PAGE_MAX and not smaller than
MLX5_NON_FP_BFREGS_IN_PAGE_MIN. In mlx5r_umr_alloc_xlt(), check that
PAGE_SIZE_MIN is a multiple of MLX5_UMR_FLEX_ALIGNMENT.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/infiniband/hw/mlx5/main.c | 4 ++--
 drivers/infiniband/hw/mlx5/umr.c  | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/infiniband/hw/mlx5/main.c b/drivers/infiniband/hw/mlx5/main.c
index 2ab38068db83..6e7bbd1317a4 100644
--- a/drivers/infiniband/hw/mlx5/main.c
+++ b/drivers/infiniband/hw/mlx5/main.c
@@ -1910,8 +1910,8 @@ static int calc_total_bfregs(struct mlx5_ib_dev *dev, bool lib_uar_4k,
 	if (req->total_num_bfregs == 0)
 		return -EINVAL;
 
-	BUILD_BUG_ON(MLX5_MAX_BFREGS % MLX5_NON_FP_BFREGS_IN_PAGE);
-	BUILD_BUG_ON(MLX5_MAX_BFREGS < MLX5_NON_FP_BFREGS_IN_PAGE);
+	BUILD_BUG_ON(MLX5_MAX_BFREGS % MLX5_NON_FP_BFREGS_IN_PAGE_MAX);
+	BUILD_BUG_ON(MLX5_MAX_BFREGS < MLX5_NON_FP_BFREGS_IN_PAGE_MIN);
 
 	if (req->total_num_bfregs > MLX5_MAX_BFREGS)
 		return -ENOMEM;
diff --git a/drivers/infiniband/hw/mlx5/umr.c b/drivers/infiniband/hw/mlx5/umr.c
index 711075e3d9ea..1401040526c8 100644
--- a/drivers/infiniband/hw/mlx5/umr.c
+++ b/drivers/infiniband/hw/mlx5/umr.c
@@ -500,7 +500,7 @@ static void *mlx5r_umr_alloc_xlt(size_t *nents, size_t ent_size, gfp_t gfp_mask)
 	size_t size;
 	void *res = NULL;
 
-	static_assert(PAGE_SIZE % MLX5_UMR_FLEX_ALIGNMENT == 0);
+	static_assert(PAGE_SIZE_MIN % MLX5_UMR_FLEX_ALIGNMENT == 0);
 
 	/*
 	 * MLX5_IB_UPD_XLT_ATOMIC doesn't signal an atomic context just that the
