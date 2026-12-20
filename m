Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764463;
	b=qguhu36kg+9vf66Mnxon/vx+6DTwQPtisLTYeq8+Q69WG1PzHqFbcLjkljYAnTpbR5Xy
	 EoxQILPr7kvT8SyRqj6TJnC5FVNE/stPAwb8qEjAlV4isTGH3GUrHeijWKq5mm2kx+r9R
	 pB8ovtTQd5EvJpE2AGT8JE3/tTitp98pa2FmmEBXCrO2/w1MrDSPqKo77asSQWjJU8hbU
	 zrwTDDv3GJZy+vWX/A8FBgr0u2N9YOTXXh6o6kOvjcx4CMyav7kJDWHQuR9T7GCAtra06
	 WyJuODBSPzBlapm+0EwJucX8uqzrA40oDhLJu95cCkpaf2UhfHmn5GOQ4cRjDR7Ftpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764463;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vp6Lc41CFXMs225/GFztkxz+sgJKvmAIby+YFS29PGk=;
	b=K187kizlj8PFxwzoSJi26JVPnmwwMblLXIj/9MaSrlN/omurXrVVKsVFG6u9tSMv33ka
	 y0526lg5CQyTEEcmeFYvghbEyM73uHb1S08Sk1jYVyhGLWLwO+hJvrdDvozH6SEhrDE0F
	 c/X/JkcUqTq/446Sb3Avz4WbN+yayk0tHgSaeI02DfxZ2sQ/i1TMSsNBeD6wkzCgrvSFG
	 1BLfdu4RyXxoJkRBuKctwZcVBA09hXI7vO1elIWjvrx3XUesFwnB6ZMxPKOsb6Z6GnqBk
	 Q6dC2oSj6flSwqmF8xwNS1o2456Jg1TZP4jG9DMOCXSbQQayKXw47iXATkq4hS2A7kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZEBIjKC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B7C606A332
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 11:01:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZEBIjKC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFE8C1F000D9;
	Sun, 20 Dec 2026 11:01:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797764463;
	bh=vp6Lc41CFXMs225/GFztkxz+sgJKvmAIby+YFS29PGk=;
	h=From:To:Cc:Subject:Date;
	b=fZEBIjKC6G91ta7Ba1sRQpsVZR8MzTD2lnWNRTII+kIVvWGesr+YXUrDe583PaEn7
	 roijIrxvDs4MY2/rqc7d/0SAPduIOuul0HJhsW6VOVYALvwb1vu6RvYIzg43XXrf29
	 WL9Zdv3y/ppeOUutxakOIVpYOIHuqSDz79rWyuFzCaa/Ps8fIX0UWJTx++ekHuT0P8
	 /1Y8UbGNdRTgHB+qrhhKgxbsxrEiDq2TpZWn97kEg18gHZWMMf8GaWXWvrwtQkqo9+
	 7aj7zp2ujOpNcpKVKT2pjLK6EC+5Zymuv8AgTn0TSrgiOt01f51cZoKUzezXZ8u79V
	 Er2/YBjGBSCPA==
From: Geliang Tang <geliang@kernel.org>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Bernard Metzler <bernard.metzler@linux.dev>
Cc: Geliang Tang <geliang@kernel.org>,
	linux-rdma@vger.kernel.org
Subject: [PATCH rdma-next 0/3] RDMA/rxe and siw netns placement
Date: Sun, 20 Dec 2026 19:00:40 +0800
Message-ID: <cover.1797764032.git.geliang@kernel.org>
X-Mailer: git-send-email 2.55.0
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

I found these issues while debugging NVMe over RDMA in a network
namespace. rxe and siw allocate the device in init_net. The QP and CM
sockets are not in the device namespace either. So nvme over rdma fails
there.

This series puts the device in the netdev namespace and the sockets in
the device namespace. The last patch adds a selftest check.

The nvme-rdma changes go separately to the nvme list. Based on rdma
for-next (51d3bd983).

Geliang Tang (3):
  RDMA/rxe: create device and QP socket in the netdev netns
  RDMA/siw: create device and CM sockets in the netdev netns
  selftests: rdma: check rxe device netns in rping test

 drivers/infiniband/sw/rxe/rxe_net.c           |  2 +-
 drivers/infiniband/sw/rxe/rxe_qp.c            |  3 ++-
 drivers/infiniband/sw/siw/siw_cm.c            |  7 ++++--
 drivers/infiniband/sw/siw/siw_main.c          |  2 +-
 .../selftests/rdma/rxe_rping_between_netns.sh | 24 +++++++++++++++++++
 5 files changed, 33 insertions(+), 5 deletions(-)

-- 
2.55.0

