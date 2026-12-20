Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764469;
	b=w3RHYWxUfAwrOmjCu5a0RmjUeHZVeldQ3Ouxk+hRe/qOaY0WzLYY/C1XRImJOnSaHyyh
	 7kbOpD0WatRTQuWJjQJp/Az7ROuYKDH+5Vp1BGHs6qKCwfc/o6nW+Tab/LvwF1Q+hyhOP
	 bOOsPMYUSV8wip5p3p2Fdx2Koq5dFQ+aXzoqfcMAEEE/8sgUz0GiJMDXSnBTNroWU2ADg
	 zFzljrZ7YkWqmzprT8vr7XAvCmGVJLikUnjWgh8ig9asxfbOrxt+yTEN9bZTeiLeMoPDn
	 fbYRBz2IZF0e0TLl8UaB7JVW1p1RriqPBGn1yCwuoThOs+8u7NVexIzOA4muCtaOD2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764469;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OcbzIqmk9hJY97scGSHpeJ74TbwLDK+ZBIO37JO8jTU=;
	b=a8CedLDl41ba6Uz96Rh5/ARUOdvunTkvj8R3CT7quRAMSBwQx/2FJV2WQ3inqWkK92n9
	 epBNtKYLETaaOo5GTN1pOorQ/Cw1LoCcxA5qDSA9PaYea3pe+wEhbKYXNLujq61je0eFa
	 D74aaay4Ii/Gv7MoGQEjI1Zs0lBoVpx2Oh5UOd+yKrdUtuVYDfdlG6LiWe8CGN7aTnYiE
	 8GKFyypyUeJt/9XL9Mupfyb4/W9EJecwTUKhL8MdBPItvQsLLtUALwCM1cFVfJ+K2QQUD
	 OftJhAc3+3Tde6NeuXOtZMwSVd/cbxCl/rZHsB1TVHqKTA77jk0uD2FcnPX+d7XsIfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UH4mjK6V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95268606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 11:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UH4mjK6V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF9721F000E4;
	Sun, 20 Dec 2026 11:01:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797764469;
	bh=OcbzIqmk9hJY97scGSHpeJ74TbwLDK+ZBIO37JO8jTU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UH4mjK6Vcat/A5gyiB++dutVBqILHzWTKZbT7hxyA93lkPnJ4btDiiivXEfc9NU5j
	 nsXISQ3TF+M/FxTYAivejgmwyrW/IUhencUOuj6xkJ9U9U2K++c7TRlLZrW6QdArzj
	 3zx0JnWAKtPMOrFy4csmDnvfBQBB9GOEu7EjeGQ+UFlI6IuqpK0HuhrHi4GWorIZtC
	 vCy1KguBEa1+Qt4NkSIlbSEY+6r/2hzXaOdv0dQUMRTSUrc4djO91TTLleD5+YMlzk
	 8QaiB1akZkt7bt8k0Au5/y3uI39nnIzKKqaAS74hT7RIEC5ecMF9itNuiAKHBdb0xW
	 h59oq77moRJpQ==
From: Geliang Tang <geliang@kernel.org>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Bernard Metzler <bernard.metzler@linux.dev>
Cc: Geliang Tang <geliang@kernel.org>,
	linux-rdma@vger.kernel.org
Subject: [PATCH rdma-next 2/3] RDMA/siw: create device and CM sockets in the netdev netns
Date: Sun, 20 Dec 2026 19:00:42 +0800
Message-ID: <043d9b3ca3ab1653776648d1eb78e760c3b95efd.1797764032.git.geliang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797764032.git.geliang@kernel.org>
References: <cover.1797764032.git.geliang@kernel.org>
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

siw allocates the IB device in init_net, ignoring the netdev namespace.
It creates the CM sockets in the caller's namespace. This is wrong when
the caller runs in a different namespace than the device, for example a
workqueue or a configfs writer.

In ib_alloc_device_with_net(), allocate the device in the netdev namespace.
In sock_create_kern(), create the CM connect and listen sockets in the
device namespace.

Signed-off-by: Geliang Tang <geliang@kernel.org>
---
 drivers/infiniband/sw/siw/siw_cm.c   | 7 +++++--
 drivers/infiniband/sw/siw/siw_main.c | 2 +-
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/infiniband/sw/siw/siw_cm.c b/drivers/infiniband/sw/siw/siw_cm.c
index ed49818793dd..6fd8e2035798 100644
--- a/drivers/infiniband/sw/siw/siw_cm.c
+++ b/drivers/infiniband/sw/siw/siw_cm.c
@@ -1442,7 +1442,9 @@ int siw_connect(struct iw_cm_id *id, struct iw_cm_conn_param *params)
 	siw_dbg_qp(qp, "pd_len %d, laddr %pISp, raddr %pISp\n", pd_len, laddr,
 		   raddr);
 
-	rv = sock_create(v4 ? AF_INET : AF_INET6, SOCK_STREAM, IPPROTO_TCP, &s);
+	rv = sock_create_kern(rdma_dev_net(&sdev->base_dev),
+			      v4 ? AF_INET : AF_INET6, SOCK_STREAM, IPPROTO_TCP,
+			      &s);
 	if (rv < 0)
 		goto error;
 	siw_reclassify_socket(s);
@@ -1821,7 +1823,8 @@ int siw_create_listen(struct iw_cm_id *id, int backlog)
 	if (addr_family != AF_INET && addr_family != AF_INET6)
 		return -EAFNOSUPPORT;
 
-	rv = sock_create(addr_family, SOCK_STREAM, IPPROTO_TCP, &s);
+	rv = sock_create_kern(rdma_dev_net(&sdev->base_dev), addr_family,
+			      SOCK_STREAM, IPPROTO_TCP, &s);
 	if (rv < 0)
 		return rv;
 	siw_reclassify_socket(s);
diff --git a/drivers/infiniband/sw/siw/siw_main.c b/drivers/infiniband/sw/siw/siw_main.c
index c08796e4262a..90442e4adb12 100644
--- a/drivers/infiniband/sw/siw/siw_main.c
+++ b/drivers/infiniband/sw/siw/siw_main.c
@@ -284,7 +284,7 @@ static struct siw_device *siw_device_create(struct net_device *netdev)
 	struct ib_device *base_dev;
 	int rv;
 
-	sdev = ib_alloc_device(siw_device, base_dev);
+	sdev = ib_alloc_device_with_net(siw_device, base_dev, dev_net(netdev));
 	if (!sdev)
 		return NULL;
 
-- 
2.55.0

