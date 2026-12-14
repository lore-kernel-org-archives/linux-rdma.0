Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271318;
	b=Il1RfBCjw+HhaXOtZNeC5xiA0VwBcWAyNRGNm/XKDUlhaMN/F2sxhHVCmWqblUSShvHk
	 1sHbAOqNmjrXKh5lY3V1nf6kbrW5zFry4tUrY0AYIeUuAo3wt3u/4dCqqhmss5rUZG40s
	 1C4EVxk7OllOXW29TjjIzffBnsz55y13uwFHgSyWwaBChEAf8tm+VrhpqDcLxEtp2H0vb
	 m0DYwYeJ5WhR6uHanIofaOGukWQDMmKBWQ9pJ+I54/UGn7jz7vuPL1afydZashC9MYfpR
	 Q72P6k3lu0DgylQaF4BXWMFP0GcvzBFjsdVJyMTxHatu9opdelBj0DH9Rby7rqQ9yXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271318;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w9XwlLBDKRD36+IDej9BsZYLdbY4sqU5Hyx1Mzl09fg=;
	b=d4yG/KN2Wn/Axl9j5IhogThQve+48WFMc9tWj4m+hq6vA+Gq97xExDxGPnTcUMcwpb6O
	 zuYtYM2uf1HmPFT7wAb8VQ6hGcq0pdwJ7J8fy3hjtqkwedxJYBHIDVN3QhvtmQA53DsdT
	 3CJEAj+2CyM41ZCJ7KKifMpdS2DyaZZ2exdO8STH6TI4JXOcoSm/2Ru1cod6V9csvetOF
	 BrhPtB1S4bIe2e7AmJ4fzzsz3g8NoPgG8wlQQ8YOBaRgQvuj55naFZgM5IArDaGWVn6vO
	 P671va1U4tnpZ/5H2r2Yy08PSZhjqfs2yPexOcwzrE+19ngTXRWfdBsJD/ZnCcRlTvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=YCqFdGEI;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A193606A69C;
	Mon, 14 Dec 2026 18:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A193606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=YCqFdGEI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797271315; bh=XZcn8jSDH0arjq632lVIvRukQWFf/83ktEdDAKNKvZk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=YCqFdGEIRMV64WL55nmPAk63MfBlw4byILyrxw2LQg5X4jJTI8i2AljCnhIDXOdUe
	 G3H2HYCSw8arFOVKS9PKhgLctKlqgEaODjyus8Jd8BEx9JljLnFlWyMp6FmdnwSeYB
	 VJbiunugXp6Y+6XKV1ANu2GozDlsAg6P59YCGasgu6Lb4oa2sKZH+cQkZ8jFE680YZ
	 7z0QeJnH2rNuQsorj0v8eYxm1ODX/81BW0Rs5780t6+K1NCA5wFCqEoKy3eVXD71hy
	 nzoAzFmj6eQDMiq0Evw4F1DP0CHvSKLu7IaMsG9CZHCvDA1kNuWWxn6tCuP87Pd4HG
	 LM5wxE6I0Y6pw==
Received: from localhost.localdomain (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id DE6A744C6E48;
	Mon, 14 Dec 2026 19:01:54 +0100 (CET)
From: Alexandre Cassen <acassen@corp.free.fr>
To: Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Jianbo Liu <jianbol@nvidia.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v5 6/6] docs: networking: describe GTP-U TEID partitioning in TC queue filtering
Date: Mon, 14 Dec 2026 19:01:42 +0100
Message-ID: <20261214180145.1290933-7-acassen@corp.free.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214180145.1290933-1-acassen@corp.free.fr>
References: <20261214180145.1290933-1-acassen@corp.free.fr>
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

GTP-U TEID partitioning steers blocks of sessions to RX queues with a
mask on gtpu_teid. Document this use, the port the key requires and
where mlx5 offloads it. Also document that mlx5 drops the traffic of an
RX queue_mapping filter when its queue goes away.

Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
 Documentation/networking/tc-queue-filters.rst | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/Documentation/networking/tc-queue-filters.rst b/Documentation/networking/tc-queue-filters.rst
index 6b417092276f..d33148f8a8ff 100644
--- a/Documentation/networking/tc-queue-filters.rst
+++ b/Documentation/networking/tc-queue-filters.rst
@@ -35,3 +35,21 @@ queues and/or a single queue are supported as below:
    devices, TC filter directing traffic to a queue have higher
    priority over flow director filter assigning a queue. The hash
    filter has lowest priority.
+
+   On mlx5 devices, removing the channel of a queue drops the traffic
+   of its filters until the channel returns.
+
+GTP-U TEID partitioning splits the TEID space into blocks. One filter with
+a mask on gtpu_teid steers a block to its own queue. This helps with
+traffic that RSS cannot spread because its hashed fields barely vary, such
+as GTP-U tunnels between a few endpoints. The user plane of a mobile
+network can then place a session on a queue by allocating its TEID from
+the block of that queue::
+
+  # GTP-U TEIDs whose two top bits are 01 go to queue 1
+  tc filter add dev eth0 ingress protocol ip flower skip_sw \
+      ip_proto udp dst_port 2152 gtpu_teid 0x40000000/0xc0000000 \
+      action skbedit queue_mapping 1 skip_sw
+
+The gtpu_teid key requires UDP destination port 2152. mlx5 devices offload
+it outside switchdev mode. Their firmware must enable flex parser profile 3.
-- 
2.43.0

