Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797533362;
	b=nq9PwQBSptSsbD2zI2FINJ1kQxmEysIWukkofSdgGpm5CUIdW70ln3sfocN7v5BETfgw
	 sReJYcJdHxVOXfEct1VwLFVx6GDO+dG4x7P7ghk9Vq5DP5/Zkty2GPPcSvuF8oGmhsSz1
	 LC7u783aO4WW5cX0xx1BR++Jp30sBhpMltbKxOgmlTkxK0djwWod5HI4/yUjW6zl9O3FA
	 y5IbP3PTPoK20FgYLuFf3fbwCk5ejvDZ9XXDDLL2h0KrCJMw6OapwngdGyCXCaNMQxEeN
	 F3W6PZVmV7aai+9jEzdSiZJZUlL8+XH6xv91aBX7umZR1+MgAenvPpTQWMvmg+GeBww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533362;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+pP3srI6df1DhoJqLGS3k/E8eMHZVBLHPspAATdwXWI=;
	b=mkUUtyoYs4cSBLaoqWQye8zA0K8bhYC9fOZSxwcsLXY68nAuZibTF/rNE0zv3fl3pKvI
	 wUPtWSZ02E+qvnDfAcVVzmpRKLU7hj0MbWK60WlKh3d760+JsBzA2xFky0DNQL3KU9kZ6
	 Hi8jo3a9DApdNdAFr4e9UgybZWvhPDVstR0fH/Dv1Cf7DwVLpzLhfnwostLOZMPipNOq4
	 dNGAFayMZY0oajItEAghe6pr20OV2sUbs6MLaZ7ptFK94xfn4eeVnb0vh8bygW87K+x6u
	 6JtnySx2qiSUcVQcY5/nIz7XoW6aZBoqOHZs8Qei0kuv9nKa8XDx9clG9K5c3YOHf6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AUVkOZdV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92656606B79C;
	Thu, 17 Dec 2026 18:49:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AUVkOZdV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797533362;
	b=uCc0LshhvEvsWuuGfjOj/JuDw6cciTUHGtwMGsETqEZfPJzeFfOhmWwA7ie1gadJGTGl
	 DK2aRm0+VQnAcscIpYYy1GjTbt30oCFJ0IhY73zUTn72h9Xu/Of3qOCwuNTuajuUkzXci
	 btpmEPmMYjUaW0rLBW2HSDUYq3FhrIdMAQEyd9NzTCRpzfYf2+oiu+FzRX4stnQFTbIrP
	 Wz7aJu8tWWqB2MxBpmoOHalOolsbm4d+UOuf0IerSrTzRO9FsfN2jKJkw1e8BYI8X4ElM
	 +qDmLTnV0tAo9ukbJpu4gUxHX/q/JlENsIIeOlqFLIaL+yf2Lc1ZTskqbwsyCl0+fvQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533362;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+pP3srI6df1DhoJqLGS3k/E8eMHZVBLHPspAATdwXWI=;
	b=DxZQMtoriMYTKu86RYyocvxBsHx3uuKrThQAMG/kvFzK3xcrubDAqcSgQ/t3BoIItZ+A
	 Xtusvlzpk2d1fgT/I74j33+Gr8PE7VtieQWw4ykZV+l58TmcN5aGaK2dqXjA98Dsi2/3c
	 01AhalKoryTscvpLEzKG4LRQsc0/SlKp5QYUie2WDJ/eRK2bzKMX1zFJKgWdCuUBV39sV
	 KFMvTxJqUyFUheYiurOqxinKzUFflFyEdQ6G9Fp3a5wRD8pmxe8mnWFHcd0a8O+1CiiTX
	 1/JTIXqrUzBR4qr1XlpFMytR/PSVSi3dBsv2eyjDh1GSSSbIU5lf2rEhMjjnYhi70jg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 577391F000D9;
	Thu, 17 Dec 2026 18:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533362;
	bh=+pP3srI6df1DhoJqLGS3k/E8eMHZVBLHPspAATdwXWI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AUVkOZdV/yfJqy8ybrJgE8e8FUGApb3fRKzKkfAXiUO0c5QYmvI0CuGJV3/n8mfyz
	 3al1W3kbauYeLty9Np8KYZnhA9UezAfajsnrdvQHP5QcScdMGtcLOP/llk7ZuCAjnS
	 9GKjCOe9hjy4yNiEwMB2JYxKsOwGo/qn14MX2NYtvI8l+Yw8CjDqxn2SYqf4iCJiRd
	 /bC6xL8QNCxtsXOdooYvedb4g+aJGrpX3yyGFAkrDNSURzNk7pZltxwJI3La8jOpGz
	 XQKW4v0IGLELm3GbQtpSWzOLtv8JaohBis0+NfuD6POsiCFTyuJ/LoEYBu/xpiqc8P
	 w7pdXy0YG60LA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D7D5241210;
	Thu, 17 Dec 2026 18:49:19 +0000 (UTC)
From: Eric Davis via B4 Relay <devnull+eric.davis.broadcom.com@kernel.org>
Date: Thu, 17 Dec 2026 10:49:00 -0800
Subject: [PATCH rdma-next v4 02/14] RDMA/core: widen the uverbs object key
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-uet-ib-core-v4-2-e4e3e9075b44@broadcom.com>
References: <20261217-uet-ib-core-v4-0-e4e3e9075b44@broadcom.com>
In-Reply-To: <20261217-uet-ib-core-v4-0-e4e3e9075b44@broadcom.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: Michael Margolin <mrgolin@amazon.com>, linux-rdma@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Eric Davis <eric.davis@broadcom.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797533358; l=1286;
 i=eric.davis@broadcom.com; s=20261014; h=from:subject:message-id;
 bh=y2p2p7aIaESL00SFH3Xn6pNg6Yf62+BJwA0Tmnrzc0U=;
 b=wKIFJz5DaHQAR2k7nOvWT6xBkZRAwu1NFWEzABR5Ph/yd7yTmWz9w595RjnYC75qlnx8ea8Zs
 /nTJQ39c/nRAPPM3uxTMLi0xwqdHWtuKiMPOCM0Wkqsk40ztVtYru7j
X-Developer-Key: i=eric.davis@broadcom.com; a=ed25519;
 pk=uy3oCTOYBipIPjryXGMynBmtPvbO6qN2FOrduzpiI4A=
X-Endpoint-Received: by B4 Relay for eric.davis@broadcom.com/20261014 with
 auth_id=1186
X-Original-From: Eric Davis <eric.davis@broadcom.com>
Reply-To: eric.davis@broadcom.com
Content-Transfer-Encoding: 7bit

From: Eric Davis <eric.davis@broadcom.com>

Three more core objects would leave drivers nine object keys, and mlx5
alone uses ten. Add a bit to the object key.

Signed-off-by: Eric Davis <eric.davis@broadcom.com>
---
 include/rdma/uverbs_ioctl.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/rdma/uverbs_ioctl.h b/include/rdma/uverbs_ioctl.h
index 1aaaadb8daf6..a920e57ce990 100644
--- a/include/rdma/uverbs_ioctl.h
+++ b/include/rdma/uverbs_ioctl.h
@@ -108,7 +108,7 @@ struct uverbs_attr_spec {
  *  object_id, attr_id, method_id
  *
  * Which is a 48 bit value, with most of the bits guaranteed to be zero. Based
- * on the current kernel support this is compressed into 16 bit key for the
+ * on the current kernel support this is compressed into 17 bit key for the
  * radix tree. Since this compression is entirely internal to the kernel the
  * below limits can be revised if the kernel gains additional data.
  *
@@ -144,7 +144,7 @@ enum uapi_radix_data {
 		UVERBS_API_METHOD_KEY_BITS + UVERBS_API_METHOD_KEY_SHIFT - 1,
 		UVERBS_API_METHOD_KEY_SHIFT),
 
-	UVERBS_API_OBJ_KEY_BITS = 5,
+	UVERBS_API_OBJ_KEY_BITS = 6,
 	UVERBS_API_OBJ_KEY_SHIFT =
 		UVERBS_API_METHOD_KEY_BITS + UVERBS_API_METHOD_KEY_SHIFT,
 	UVERBS_API_OBJ_KEY_NUM_CORE = 20,

-- 
2.56.1


