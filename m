Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587310;
	b=CPRpXyuPV+wyMdfEuuUPYIrynO96hFU0i+UsI203JT3kd5U3o+U4d7JQ0rZwagjJiDeh
	 r9FGbCMfLRx8RnpsVYGrAnAm/a/LJT+J7mI6j8+N2iSKYjFKLL1uUI4kP/AVgFrK4LLB9
	 0bFTJdYpx58HEFILo6ye5WKkomXCPkr05UyMFtIaNOGh6oiijhIbma7sU+0BvorK/A8nx
	 5xGThvWgBOiBv6OPy8cIT3+BRyvhJIX0+TVF4pjxEe91S+M8MKwJQ4RfqpNI05raVeQMd
	 UvAul+ZF2uz5W0cmxnJMcU0bBmSST8Rpdx0KGoeq+etSkU0GB3NAHzEvaibypRABT2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587310;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lvT6mMudWnlSaskPINxbkYDGcjzurycE3Ak1CvW6l34=;
	b=wD96MtHIVj+783HRL3eGuWCsp65GxVep9GzOWgSEUxFQyFzdz1DX3BdX4N7Alt5Hd+kD
	 bidCd55eIKhGeHhmd5MRqv3ncToUhir0Ph9mPefSD5Q8so/zJjtYFCxGKETI7O9DDi3AM
	 Uvgsynws55K41JKqhJQWBaaP266dzVIhMWR8TaCWPbiF329P6vdPzRL2z+F2zf1/zGT16
	 hGG+O3UivD6w67qQ5kfiR17K797lRsBihce+7uMYA5pVJLf6qcoTMyWFr9osamDLkJD4u
	 aWQZmis+4C9UEFD639oRfxGboFPZs02jpx/iEElfNRs+KrcFxMaMUC1AhFnFfnfsQVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i4etfF8m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E3D606A32D;
	Fri, 18 Dec 2026 09:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i4etfF8m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6BE01F000D9;
	Fri, 18 Dec 2026 09:48:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797587310;
	bh=lvT6mMudWnlSaskPINxbkYDGcjzurycE3Ak1CvW6l34=;
	h=From:To:Cc:Subject:Date;
	b=i4etfF8mWn25lbHG7QqHqpJD0lSE3LsUYNSK07gkWvUnNx8WXiag5X/OAzmbg2Tpg
	 eFn679MxWeX7Dr2YnbNOEpyz0ra5oNOh2VmVNbDXZFoeDxZv1OZz7RJF9juU1qcq4W
	 4lwGFMrb6TWX4Mv6e/W//5P3gQNRWO8MfDfdKsPAX7I6zhgkJ+Ag7xlpyHSRM96cKn
	 Ivj7j51KuRjBw0c8F2N2Qx2kxPkI4lD2cT6fWBgGTct0VEsngDYg9duy/KO0NyXIcz
	 7Yhp7NNoVG8YcKNDB7i1IwuqcxnC8zYv/rCtKqeDe+woJnKvoGNucX2Yt8lYWm94Mi
	 RMGHCua3gY17Q==
From: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Cc: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	linux-rdma@vger.kernel.org
Subject: [PATCH net] net/mlx5e: xsk: Don't call virt_to_page() on UMEM
Date: Fri, 18 Dec 2026 10:48:16 +0100
Message-ID: <20261218094821.965419-1-bjorn@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mlx5e_xmit_xdp_buff() calls virt_to_page(xdp->data) before it checks
the memory type. On an AF_XDP zero-copy queue, xdp->data points into
the UMEM vmap(), where virt_to_page() is invalid. The XSK path never
uses the page, but with CONFIG_DEBUG_VIRTUAL=y on x86-64, the
translation alone hits the VIRTUAL_BUG_ON() in __phys_addr(). Any XDP
program that returns XDP_TX on a zero-copy queue triggers it in NAPI
context.

Sashiko, an AI code review agent, found this while reviewing a similar
AF_XDP fix. The AF_XDP selftests have no XDP_TX case, so netdev CI
does not hit it.

Look up the page only on the page_pool path, its only user.

Fixes: bfc63c979690 ("net/mlx5e: Remove redundant page argument in mlx5e_xmit_xdp_buff()")
Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
Sashiko report:
https://lore.kernel.org/netdev/179754629455.3147.9179560257079764002@kernel.org/

 drivers/net/ethernet/mellanox/mlx5/core/en/xdp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/xdp.c b/drivers/net/ethernet/mellanox/mlx5/core/en/xdp.c
index c7995821a2f7..e6368feb6ca7 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/xdp.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/xdp.c
@@ -62,11 +62,11 @@ static inline bool
 mlx5e_xmit_xdp_buff(struct mlx5e_xdpsq *sq, struct mlx5e_rq *rq,
 		    struct xdp_buff *xdp)
 {
-	struct page *page = virt_to_page(xdp->data);
 	struct mlx5e_xmit_data_frags xdptxdf = {};
 	struct mlx5e_xmit_data *xdptxd;
 	struct xdp_frame *xdpf;
 	dma_addr_t dma_addr;
+	struct page *page;
 	int i;
 
 	xdpf = xdp_convert_buff_to_frame(xdp);
@@ -129,6 +129,7 @@ mlx5e_xmit_xdp_buff(struct mlx5e_xdpsq *sq, struct mlx5e_rq *rq,
 	 * mode.
 	 */
 
+	page = virt_to_page(xdp->data);
 	dma_addr = page_pool_get_dma_addr(page) + offset_in_page(xdpf->data);
 	dma_sync_single_for_device(sq->pdev, dma_addr, xdptxd->len, DMA_BIDIRECTIONAL);
 

base-commit: 210f0db78707eca357ab77be475bb32593532aa6
-- 
2.56.1

