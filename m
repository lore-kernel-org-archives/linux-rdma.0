Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365247;
	b=ljeas4gcAZ9405xPvp/3fXqdcFQLDt8qq/RQvfL0EkyfEMnVZRiUZ0lit1EBGyAOmYVm
	 uW/ua4gP+n+BfGnia3BeBeyFz0/13S3gqWIpBzrQ/FGR48LndWFhR0aGiqnnTMdhkzijH
	 V77hOu/oK+OV4Rs64dM/3li1u+2lhoesHgA9Q8Q46ZhIi/sObzc6acd2hBpKBId839TYN
	 kLd7fJYSO9zeL85kU2H6dtrIBFY+PtK2ay9JznOWxLO7bOz13xYoX2nDrQOTaVrLpVnHK
	 i0kaetL+wndF7VAiA60wTrGCYRSWTsCradBNESPxY0jEiIWRgVhE+LNRMIum67CehGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365247;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=4zNXxeFaGt+T2Dw7wpQG1SG7nRqqDTyF9hfThPoR+x0=;
	b=oqbsxYCx54YV+6iiyJs7f/uoufSmNbzlPSVWDfS5IU1HQgWvIJ4Zz+maQNHJykDPQTWr
	 lKTL2TsRYvMccSZP8H9rr7aObxx3GLrk1D0NJ8PiLh+60AwlMGHhp4HvzraMzXJekKEBL
	 d2E6WeUK9kJSsN1jqNVn+HL6NfOWBHOWrtdLGTDyt7lVwWfopPbLNceOVjm+71rzqgeE9
	 F5pzwIUSrTcry1aVnB1De0+/SGjMWxfnL9wzxx1e/C2mjZk4GYyGVVhcHvOnln/CdIKHj
	 +gvOPUyhmqrLXgMF5SQsVOFi7p/yRRsZyzH/MszmZF67W6OAU45RFERc6/Kwlhn/TZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="nd6/S7SA";
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E57606A31A;
	Sun, 27 Dec 2026 09:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97E57606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nd6/S7SA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=4z
	NXxeFaGt+T2Dw7wpQG1SG7nRqqDTyF9hfThPoR+x0=; b=nd6/S7SAaUIIJWAo6s
	btU7nnCTyOA05XCi15/JT4u+Csht9AaBsywskUpJbdGwCWG4yl1od0wWyhIqm9t6
	tAwiojRTP+F9xUIyGqh7QN9n/UZLVGMdg3IOjY4QyYzDwr7f4VQ06xGEeMiZbxtS
	J4WuLOAHOeEKi6s1CmwFV0VJQ=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wAH5A8R4DBrDNKXRg--.46567S2;
	Sun, 27 Dec 2026 17:53:21 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net/mlx5e: Bound GENEVE TLV option length to stack buffer size
Date: Sun, 27 Dec 2026 17:53:20 +0800
Message-ID: <20261227095320.1925769-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wAH5A8R4DBrDNKXRg--.46567S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ar4DuF47XFy8JFyxCFWkCrg_yoW8uw1Dpa
	4UAa4a9rWvyr1Iqw4DAa1xX34fAw4kGFWUKFyrKaySqr1DXayjg34Fgr4aga42krs5Xr1a
	v3sFvFy7XrZ8A3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j8Ef5UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hEjc2sw4BHD6gAA3s

In mlx5e_tc_tun_parse_geneve_options(), opt_data_key and opt_data_mask
are 4-byte __be32 stack variables. The function only checks
option_key->length against max_tlv_option_data_len (a 5-bit firmware
capability allowing up to 31 dwords, or 124 bytes) and does not check
option_mask->length at all.

When firmware advertises max_geneve_tlv_option_data_len > 1, a tc
flower offload rule with a multi-dword GENEVE option key or mask
causes the memcpy() calls into opt_data_key and opt_data_mask to
overflow those 4-byte stack buffers, corrupting the kernel stack.

Reject options whose key or mask data length exceeds
sizeof(opt_data_key) or sizeof(opt_data_mask) before creating the TLV
option object.

Found by LLM-assisted static analysis.
Tested in QEMU with KASAN by invoking
mlx5e_tc_tun_parse_geneve_options() directly; not tested on real
hardware.

Fixes: 9272e3df3023 ("net/mlx5e: Geneve, Add support for encap/decap flows offload")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c
index 102403ba87c0..e798b478ba8b 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c
@@ -241,7 +241,9 @@ static int mlx5e_tc_tun_parse_geneve_options(struct mlx5e_priv *priv,
 	    !memchr_inv(option_mask->opt_data, 0, option_mask->length * 4))
 		return 0;
 
-	if (option_key->length > max_tlv_option_data_len) {
+	if (option_key->length > max_tlv_option_data_len ||
+	    option_key->length * 4 > sizeof(opt_data_key) ||
+	    option_mask->length * 4 > sizeof(opt_data_mask)) {
 		NL_SET_ERR_MSG_MOD(extack,
 				   "Matching on GENEVE options: unsupported option len");
 		netdev_warn(priv->netdev,
-- 
2.54.0 (Apple Git-157)

base-commit: 9a886f7feb76a9986d901f5f6d90293bf8ff7de3

