Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798493463;
	b=z05fYS/+JKscVa53hRq0eXKMoO66wEkB90qZdaljmyWZVxgTpKJLlrAmdjuHX75iVYNP
	 6Hg0Si2Xicgqprjykni+xWd3c1Qr5Z8YKErG/FaR6LVZRT/g6K5NZnSwjuYikU1INlzJu
	 JXcpEDaxfkxLZPkbPYvGGN26exBworLIdeVprAhDLPAp8Y+kDr35vceXz+LHrRo77iSIk
	 kqIiWpWwhrt3kLl8F6MFOB91ya19fqtfjYc53Cb6PhaxzhcXhrTC90SgYR8t8OskdxbTb
	 cdb9pakgKeHE9GbTxkJpAvhqH17TA5PNfEBf6NlSPfIAxJgM2bIh9OKSe6I5cNCTD4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798493463;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WLc5ZMxRUPoX0+ADmsv8r/aSXn2PgfNaVCRdR5LFDb0=;
	b=erDhD2FpU7vEyYUkcgLrehbkqIwS0jUpRaK9pOqHg/dIH6UeWuaI2LcWqjOy1GSNZMWJ
	 8KoF2T1K5pWYYc8wp8v0HXPe4sPLYIoG22+/6C5mUciaO4d+FWha+Z7L3iVQmfumqdJjD
	 x4rEyDQE+eMV0kyco1bV5TEdW5K4ZnaVvyj6ZI8GfUtIqDnkrFH1kUYPNGg1nARurYMBa
	 bAFBRaFVCznKwMqOQu4D+1wIK05mUfcRP27rtftzLxs0yCby2tCdimJJdzNu3hpl33nLe
	 czQXeQY8QgYlh+nKNEtuK7E7KtB3B9+PLu7qhIG6roflIz8Uor4avkd6Dj88pg16Rbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ipt1IL7y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD52606A31F
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 21:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ipt1IL7y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 128991F000D9;
	Mon, 28 Dec 2026 21:31:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798493463;
	bh=WLc5ZMxRUPoX0+ADmsv8r/aSXn2PgfNaVCRdR5LFDb0=;
	h=From:To:Cc:Subject:Date;
	b=Ipt1IL7yFpgG2lcLw0TKuNJ9SH2Rdnj+4TxpYSVOXWMgtUfF9L/fTibuQ7oqltyaA
	 fMJuy39w/IPtdAhVap3F8mfAuBAoOXM09jfHdgLVIq7yVptKJ065n4NEEeHkFulBhk
	 o5eljnmO8e2mhPJ+CFFgsiINNmkYRleGn9HGDSFr1XM4vligrkTvfvIgttXuRGlHkv
	 k3uvlXlJpIAcIJZK1NpImUt14C6jAem3CtK4SxD5Oaa3SQ56E8CmAm87g+cfzylRjP
	 HyXC18FqL742GZbqd3FNbr3mDBo7n4oL4+8Y2N3B8vQlOkEFZo8j9WSIwpHAmGD8s1
	 QYlGh951po8ZQ==
From: Jakub Kicinski <kuba@kernel.org>
To: leon@kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	jgg@ziepe.ca,
	yishaih@nvidia.com,
	linux-rdma@vger.kernel.org
Subject: [PATCH] RDMA/mlx5: Use the default P_Key on raw Ethernet ports
Date: Mon, 28 Dec 2026 13:31:01 -0800
Message-ID: <20261228213101.1755690-1-kuba@kernel.org>
X-Mailer: git-send-email 2.98.0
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

The raw Ethernet profile, used when RoCE is disabled and for the uplink
representor, installs mlx5_ib_dev_port_rep_ops to report the default
P_Key without asking the firmware. That op never takes effect.
The CAPS stage installs mlx5_ib_dev_ops, with mlx5_ib_query_pkey(),
before the NON_DEFAULT_CB stage runs, and ib_set_device_ops() does not
override ops which are already set. So the P_Key cache setup in
ib_register_device() still sends QUERY_HCA_VPORT_PKEY.

Firmware without RDMA support rejects that command, so the device fails
to register:

  mlx5_core 0000:5e:00.0: mlx5_cmd_out_err:825:(pid 1139): QUERY_HCA_VPORT_PKEY(0x765) op_mod(0x0) failed, status bad operation(0x2), syndrome (0x3590f5), err(-22)
  infiniband mlx5_0: ib_query_pkey failed (-22) for index 0
  infiniband mlx5_0: Couldn't set up InfiniBand P_Key/GID cache
  mlx5_ib.rdma mlx5_core.rdma.0: probe with driver mlx5_ib.rdma failed with error -22

Until commit 4354ab7a85d1 ("RDMA/mlx5: Fix mlx5_ib_dev_res_init()
failure when XRC cap is absent") such devices failed the probe earlier,
in the device resources stage. Since then machines with RoCE disabled
print the sequence of errors on each boot.

Move .query_pkey to the per-profile port ops, so that each profile
gets the op it asks for.

Fixes: 4354ab7a85d1 ("RDMA/mlx5: Fix mlx5_ib_dev_res_init() failure when XRC cap is absent")
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
---
CC: leon@kernel.org
CC: jgg@ziepe.ca
CC: yishaih@nvidia.com
CC: linux-rdma@vger.kernel.org
---
 drivers/infiniband/hw/mlx5/main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/mlx5/main.c b/drivers/infiniband/hw/mlx5/main.c
index 85ff5da00b26..b84eccf781b9 100644
--- a/drivers/infiniband/hw/mlx5/main.c
+++ b/drivers/infiniband/hw/mlx5/main.c
@@ -4693,7 +4693,6 @@ static const struct ib_device_ops mlx5_ib_dev_ops = {
 	.query_ah = mlx5_ib_query_ah,
 	.query_device = mlx5_ib_query_device,
 	.query_gid = mlx5_ib_query_gid,
-	.query_pkey = mlx5_ib_query_pkey,
 	.query_port_speed = mlx5_ib_query_port_speed,
 	.query_qp = mlx5_ib_query_qp,
 	.query_srq = mlx5_ib_query_srq,
@@ -4911,6 +4910,7 @@ static int mlx5_ib_stage_caps_init(struct mlx5_ib_dev *dev)
 static const struct ib_device_ops mlx5_ib_dev_port_ops = {
 	.get_port_immutable = mlx5_port_immutable,
 	.query_port = mlx5_ib_query_port,
+	.query_pkey = mlx5_ib_query_pkey,
 };
 
 static int mlx5_ib_stage_non_default_cb(struct mlx5_ib_dev *dev)
-- 
2.98.0

