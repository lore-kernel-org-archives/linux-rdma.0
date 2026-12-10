Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936675;
	b=aWMpBBGcieeobSIXroV0mbgTTWjSC4VxyQeWnhqADQcAQxvvZZEEzAZ/dwcorPIqhnSQ
	 VfLYaceY7QX0EiJpPEVhlqKf+j2IrulkjU/rigUqdfy2UuGzoIA0CPSie4wOVbhcdXElP
	 Zh6dacfQS/B3e1IKTbk7tT+fL7bDhmeSa9l8EFIOTl4NeovT5BlpyugQhpxdfdObgJ3ja
	 a4o0HMm0x5fRDPLg90tuxTrQ8Y4R2Gty3ulUBXIfqm/f+8S8PeSndfjaQHlhrJ6qma9Pe
	 Qnkr+lR7HCwavfivGNhES/22MpJw5IS6pltOMuMqREU96lUnX5AW0pDXfu+n97DTI+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p6rvZHtLQLfNyhriPBmD17NYiziqUe79xX57WmLmFNI=;
	b=4GLXIzisiYiw2iv6bOQwekvpnjivfg3pCdC6GHLdM7C9y/gHnzXLRDYyrb6553PNP5ze
	 2SBum5GwoWA9NNuH8rwF4VLBHbn/u917ehSXUA7HH1OghHF3zb0TQLZ8fgyIT1QN6dAbh
	 q33Jwwly9FA/hHXVdA0JXlONR+FFfRdHLfNvQr3GkBUn//PftxCIw33MGd5wIqdb2s9Do
	 CMVg1ZFj/DUkzWuMIJEarAyveAVKRG+dVJiI2kWeVngP9P2g/8+AbzpFxuglVUFGiRRgp
	 ApoZOaqJ7R4bYvUjc5uEQSbNd/A3BzLuKGFq+CM0KI1AUw81MdYXdXRGwGMdyIX7Jbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHZgUo70;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FAA7606A329
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 21:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FAA7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHZgUo70
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so48255b3a.2
        for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 13:04:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796936671; x=1797541471; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p6rvZHtLQLfNyhriPBmD17NYiziqUe79xX57WmLmFNI=;
        b=HHZgUo70yKIznAdf3qA6tI6+YH4lyDx7Rmv7vB6iXIuAGp7xX41w4fhGs6a4G3mR8g
         byA0HFhXn1Al5Ybfj+TOoSMWPLtTDjS+FmDRNOBvsh+WtejhXSgl0o715Aubnhzfrytl
         Q4Ka2ySTqN3dTGo0ovp+fPzJfO/n8JWIYdY95esTWMD1trrgr/ILQJ68Gx3y5lBoTU8Q
         JiYFS/s8zEdsScqYkFiop4u8A3UigzKsBEjRqCAHPS7+6H0zGrYRMedu3xNQ03E8yCBD
         ah3bCRc5vYNUSsO0drqksvzYklrX4IJtcNrbDr5Gu85k8/w7BEOeNAQKJ/1Sw2+AwNq5
         Phrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936671; x=1797541471;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p6rvZHtLQLfNyhriPBmD17NYiziqUe79xX57WmLmFNI=;
        b=mzOTzGhyUluqzExHbKF8t0ItqyXv07y/pAgD9K7Jai/P+RGh/VyuYcq3BU5TIsFfIz
         lCsUGY6y7NehZ0D6HZkBeT9AnOAYVgas1X4h8nUOVYZRsYq2M7BO3KsKJnU0Oa5mUtIu
         6y30OF1aPqsDrmU75JGSDuo1kRSTvrSGbitQ/LIrbTjc+f6fTCJ2XEERtSBS5A+HxBAF
         a3SsLpwHfsB1ZJ9rMk/kR7wvXi5S1GNr6fFFnBozo1OtIXf3q+JhdYl4UPWg4A1raooE
         wLBRWY9erC/aG447zmbK0AdHtRxylBdyD4dDB9Ynwq7m+0PSJe9YIlz4RqtlL6a8ivtM
         yQ8Q==
X-Forwarded-Encrypted: i=1; AL+hErHnu3ov/F/BLdqTla2lURDfL6c/mm1X1PYcsSU70NvZg54Ep9hDPbbGBo/harFkrKGUJmr6rasI9n2I@vger.kernel.org
X-Gm-Message-State: AB4q+uHb5D5WkfZLqWtBJ4LvCFbKyRQFmYhow+XQ5jfph12FP6ZTevQP
	Fq5/qQtWukQgbqiYRJj8/umMPyQaN0JCJtVuwKynTmu/mc6AqGPHXwJp
X-Gm-Gg: AZFdTZfOffMvcDzXN0/aZ84WHNNT/titA8VfTXmeqJgvSgagJAR+qHY8hx2q1zePqSV
	2M21OCfKxqZdPngbBcirZfArbxnU66rYJfkHHE6AVFCA4+WcqygQ06kNWpYdQtRGnYUCy0IoRu0
	pRprnWLPOyTMCn/NN0ThQowMF+BC6a3+FRto8GDIn9XV2UQtAou+gJzizrZCepGGJ9PPif/90u/
	WTjJghQKlHxReCEvkUtXWzD8sPjQ2THKGh7JbtFB3vOckOxzrS6ZoQ3SMtGlDE4kZI88EK9OwrH
	BIGQDWlilc9q52a2BosIh4xR6lzn/1banwkKqxU/SQJvLYVuSA8OylKb3YAIIS+V07cOT9VrdT9
	bbdwVa12WDvb531w/gRz5BnoDuJjjOEKYkIdS2oEacdGmBhjBMfNSJ4maGqFjtC98AfNIIIFxTk
	dCHj/UCbgcX2WUnl8rN57OI5BV50W27zKlDPSjtnzqlWydmQL5ZkkCWv95OOIgkLYeV7TH06p2j
	Tb35lRXwTlzDS3TzcOr/rTMVeN6v8pd2zhFFErxxMV9KYv36zPYj/59iWthYKtA9KwXwDKmlYlv
	GdMlmR3nyu58qMVRvQHhy4WjQkPOHeJWYA==
X-Received: by 2002:a17:90b:3944:b0:3b4:393:452a with SMTP id 98e67ed59e1d1-3b8ba7f3345mr201851a91.23.1796936670628;
        Thu, 10 Dec 2026 13:04:30 -0800 (PST)
Received: from localhost ([2a03:2880:7ff:5::])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e8087bad14sm53226b3a.48.2026.12.10.13.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:04:30 -0800 (PST)
From: Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>
To: "David S. Miller" <davem@davemloft.net>
Cc: Saeed Mahameed <saeedm@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Carolina Jubran <cjubran@nvidia.com>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>
Subject: [PATCH net] net/mlx5e: Hold netdev instance lock for XDP features on profile change
Date: Thu, 10 Dec 2026 13:04:29 -0800
Message-ID: <20261210210429.3191091-1-dimitri.daskalakis1@gmail.com>
X-Mailer: git-send-email 2.52.1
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

From: Dimitri Daskalakis <daskald@meta.com>

Switching the eswitch between legacy and switchdev re-inits the
registered uplink netdev, and mlx5e_nic_init() and
mlx5e_build_rep_params() update its XDP features holding only RTNL.
xdp_set_features_flag_locked() requires the instance lock, so lockdep
warns whenever the features change across the switch.

Take the instance lock inside RTNL, as mlx5e_attach_netdev() does right
after profile init.

This was verified on a host with a ConnectX-7 and lockdep enabled.
With an XDP program attached, legacy -> switchdev -> legacy:
  before: WARNING: ./include/net/netdev_lock.h:17 at xdp_set_features_flag_locked+0x65/0x70
  after:  no warnings

Fixes: 8f7b00307bf1 ("net/mlx5e: Convert mlx5 netdevs to instance locking")
Signed-off-by: Dimitri Daskalakis <daskald@meta.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c | 13 +++++++++----
 drivers/net/ethernet/mellanox/mlx5/core/en_rep.c  | 13 +++++++++----
 2 files changed, 18 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
index 227695dfa51d..30f1eaba06a1 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -6047,7 +6047,7 @@ void mlx5e_destroy_q_counters(struct mlx5e_priv *priv)
 static int mlx5e_nic_init(struct mlx5_core_dev *mdev,
 			  struct net_device *netdev)
 {
-	const bool take_rtnl = netdev->reg_state == NETREG_REGISTERED;
+	const bool need_lock = netdev->reg_state == NETREG_REGISTERED;
 	struct mlx5e_priv *priv = netdev_priv(netdev);
 	struct mlx5e_flow_steering *fs;
 	int err;
@@ -6080,16 +6080,21 @@ static int mlx5e_nic_init(struct mlx5_core_dev *mdev,
 	mlx5e_health_create_reporters(priv);
 
 	/* If netdev is already registered (e.g. move from uplink to nic profile),
-	 * RTNL lock must be held before triggering netdev notifiers.
+	 * RTNL and the netdev instance lock must be held before triggering
+	 * netdev notifiers.
 	 */
-	if (take_rtnl)
+	if (need_lock) {
 		rtnl_lock();
+		netdev_lock(netdev);
+	}
 
 	/* update XDP supported features */
 	mlx5e_set_xdp_feature(priv);
 
-	if (take_rtnl)
+	if (need_lock) {
+		netdev_unlock(netdev);
 		rtnl_unlock();
+	}
 
 	return 0;
 }
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rep.c b/drivers/net/ethernet/mellanox/mlx5/core/en_rep.c
index ca5da48626f6..a7c5678fd70d 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_rep.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rep.c
@@ -847,7 +847,7 @@ static int mlx5e_rep_max_nch_limit(struct mlx5_core_dev *mdev)
 
 static void mlx5e_build_rep_params(struct net_device *netdev)
 {
-	const bool take_rtnl = netdev->reg_state == NETREG_REGISTERED;
+	const bool need_lock = netdev->reg_state == NETREG_REGISTERED;
 	struct mlx5e_priv *priv = netdev_priv(netdev);
 	struct mlx5e_rep_priv *rpriv = priv->ppriv;
 	struct mlx5_eswitch_rep *rep = rpriv->rep;
@@ -872,14 +872,19 @@ static void mlx5e_build_rep_params(struct net_device *netdev)
 		params->log_rq_mtu_frames = MLX5E_REP_PARAMS_DEF_LOG_RQ_SIZE;
 
 	/* If netdev is already registered (e.g. move from nic profile to uplink,
-	 * RTNL lock must be held before triggering netdev notifiers.
+	 * RTNL and the netdev instance lock must be held before triggering
+	 * netdev notifiers.
 	 */
-	if (take_rtnl)
+	if (need_lock) {
 		rtnl_lock();
+		netdev_lock(netdev);
+	}
 	/* update XDP supported features */
 	mlx5e_set_xdp_feature(priv);
-	if (take_rtnl)
+	if (need_lock) {
+		netdev_unlock(netdev);
 		rtnl_unlock();
+	}
 
 	/* CQ moderation params */
 	params->rx_dim_enabled = MLX5_CAP_GEN(mdev, cq_moderation);
-- 
2.52.1

