Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543862;
	b=wTDWf6Awb1ml0v4c1QiokQIl8sbsWOEIustWVxTWiTcT+G7RmPGZCe+AxfjG0ajnfQ9D
	 e5+xW4u+qoJbMYyEG6Z/DtnybkfLsX060FlXFft2UTR1EtlYD49xXAWbNV9Qy+b4RdoG0
	 45pUyFEM8cCsiQVhD8wuibWBjhlg0s8stWgfi10Beobf43RR7U1j3o7B4ubUMQJfOUWec
	 v5+CfDwn9cIDGR+4Zhw91efJD8NbXAcgbI/uPK5U1HOj71F3nsuT4TAvm5KRxYi7xZI+P
	 dV+gp15LAqvqH9nin0We9k0BxgLQyrs8GUpItg7Wj9IPcmtAOZX+Tq3OF6yoSD/tl/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543862;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v1BwVXLJdxAxQecRkFu6IL9mUmdrSNEfTR5NUouv0fo=;
	b=yHKPW3moPPXAJAXlvOAJV3G0CRl/m3pSNgiu5JhPXavTNOPdnMTm79makjUY0S7+34y4
	 8yx1uelj850YIhs+yT5fWi53/1AzsYzyhy94RpcndUou7qaIeWyog57hjPQPyB+YqWheL
	 ykEStHqhVvA8jDNk43szCg4LiB6OBAowHx8jHgNPg33+cfUoPLMlZxGuUPiUBLNt8nVh2
	 LdDPjaZXHGvUm0fs2eCOSpIwtA0lNTfzwKYkQken3M1rBxNbfOipwA2PR3JWB4ktbAgFl
	 zRDxf8iRhyl1aFhn4YTFD/LtqOo1c4WZkhzpMRHuLTj/n+fnxKVaFwgghYmWzm3JzGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=KbNjuNzi;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A62606A31D;
	Thu, 17 Dec 2026 21:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57A62606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=KbNjuNzi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797543859; bh=3YwQqSKM8RflDEAL4SgBDs3H/aM55lhnfyr5SRNZzto=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=KbNjuNziS4/S94mwKCQNVz3aEgsWQurj2DgM9HoWTLFnzWtMU2TDnwwvhceKvYvkJ
	 ueczuOREPi2VRgX43GmFiMhXxEEUPLdbrDxASsF9C+WXGjHtZOcTwztokFzzC5+YnQ
	 5NAFrX1cqSjxbpwuoBOjK9lNcLlPVJ75078CI+y1HKpXxmw0iWkHqnhfyZC/bRfCr3
	 JrZRImkSbAb7DF1e/AgxX04T9g5hvlK9+zKjShb8AYf5NSULYz9vUnXPOueWbyoluC
	 oICk9w3TLaR8geYm5rrue4ePK9UtJ/jS+Sl5LFmZkZOYEWMWchoS9oA2MF1wR+cZKA
	 2//x/LiVG7zLQ==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id 7F6E644C0265;
	Thu, 17 Dec 2026 22:44:19 +0100 (CET)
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
	Cosmin Ratiu <cratiu@nvidia.com>,
	Jianbo Liu <jianbol@nvidia.com>,
	Boris Pismenny <borisp@nvidia.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org
Subject: [PATCH net-next v2 1/4] net/mlx5: fs_chains: keep reg_b on a chain 0 miss in NIC RX
Date: Thu, 17 Dec 2026 22:44:08 +0100
Message-ID: <20261217214412.1857499-2-acassen@corp.free.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217214412.1857499-1-acassen@corp.free.fr>
References: <20261217214412.1857499-1-acassen@corp.free.fr>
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

In NIC RX, the miss rule of a TC chain writes the chain mapping to
reg_b. SW reads it to resume the classification in this chain. SW
already starts at chain 0. The mapping of chain 0 restores nothing.

reg_b also holds the SA handle of an IPsec decrypted packet. Stop
writing the mapping of chain 0. The RX path then skips the mapping
lookup of a packet that misses chain 0. The next patches send IPsec
decrypted packets back to chain 0.

Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
 .../net/ethernet/mellanox/mlx5/core/lib/fs_chains.c    | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lib/fs_chains.c b/drivers/net/ethernet/mellanox/mlx5/core/lib/fs_chains.c
index 684cd9b5ffde..bf28b226346c 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/lib/fs_chains.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/lib/fs_chains.c
@@ -230,6 +230,12 @@ create_chain_restore(struct fs_chain *chain)
 	    !chains->chains_mapping)
 		return 0;
 
+	/* SW starts at chain 0. In NIC RX, reg_b may hold the SA handle of an
+	 * IPsec decrypted packet.
+	 */
+	if (!chain->chain && chains->ns == MLX5_FLOW_NAMESPACE_KERNEL)
+		return 0;
+
 	err = mlx5_chains_get_chain_mapping(chains, chain->chain, &index);
 	if (err)
 		return err;
@@ -387,9 +393,7 @@ mlx5_chains_add_miss_rule(struct fs_chain *chain,
 	dest.type  = MLX5_FLOW_DESTINATION_TYPE_FLOW_TABLE;
 	dest.ft = next_ft;
 
-	if (chains->chains_mapping && next_ft == chains_end_ft(chains) &&
-	    chain->chain != mlx5_chains_get_nf_ft_chain(chains) &&
-	    mlx5_chains_prios_supported(chains)) {
+	if (chain->miss_modify_hdr && next_ft == chains_end_ft(chains)) {
 		act.modify_hdr = chain->miss_modify_hdr;
 		act.action |= MLX5_FLOW_CONTEXT_ACTION_MOD_HDR;
 	}
-- 
2.43.0

