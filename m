Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393195;
	b=UCeibTjtnCLg1br+0t9p9SFde8XFAKUax5tsOC65Kx2Z7PgDUjnA3QocQWZatiS1mHKG
	 +tjHbc5oDwl2tLCEryxqF8gIK381XF1D7rvXsndIEKHo17OyKM+phsbsDWjRDxx9GndlL
	 /rnqfxDxMwowx2Ozr+C3VHvrE09SZ9MbRZZxb23k0s+21Wt+Tct2hNJmtkdTs3QRG0tTB
	 l0vpNHfxGEoNA5iurEU5Ej5NfvX5hg8aljeGvflKq+mVs38lZQ+N3d4C+3XrFjYWIA+vx
	 pP4RmZwVljAspECEFIveB6Adet+Kg719DRNQ67Qf4o5/dYQKDOfvqh0a3qfMs0NjOpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=85PMpy+JdklOlxXs9j0Z7JXVf799S+nrTf/5xYX0pBU=;
	b=rZzrq3wAS2O/pPn87OX6LcWxWrpvj1oeKRa9m/WypUT0lAWHQxMVNb9uawi5gbeGEvlF
	 i832EVvTRyj4FMd1Xewex66geH2jnaJFF7lI7g5FcgyeCyOxRsBro2cP+dOVBAKUwGbz+
	 KVLRoXz4BwKuIq2JatNtM9EtH4VqCrsHjDyoq4hOfgC7h/gV63gYodvRcdlVjOfVxolRw
	 mCQcCBT42SLRRJp/tTXtsVdoLOHDmEc6hLZzpXGUF77Kb9rgLx6yC474wqqTshPLqblBk
	 WGjoyboPtmSXUNgq+Cjd4v/1ZC9zfH2MJaMF+r19NfXUPpRCDV1ihEBL1Y8vQ/yEACw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SV0TaYOT;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B49606A322
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 03:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43B49606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SV0TaYOT
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-9243be03094so510816d6.1
        for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 19:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797393194; x=1797997994; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=85PMpy+JdklOlxXs9j0Z7JXVf799S+nrTf/5xYX0pBU=;
        b=SV0TaYOTHCMZEQUfGRWXZzisRf6kBQ7QTvk6PBfektSC4uPMg7Yfk+Xy2XnNkYqcmA
         P74oZZgG8zGCBOVS0HzCH6Pxn5F8PTlxaEoqPFY/zrPEk1UeXjxsXnXai9xhaXE+p/sX
         haRHM/7Apl1vOT4RZsa9xrhpoBrjADSQpHOLqRi8gvqYh12IGdYNdJMtMunV7tNHaQiA
         F0VuJNzU/ZfDOdFt9Icl3nN2+s7sX/ZQXt344UusZzhteUv1kKB3p7d3rCziCuW2gRsA
         mroph7H3mi5rDiVxBkqeYMapzgM3D4wrNof4SlydbOlK69L11XXo0JC4LT4f3lWaOYiU
         xt0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393194; x=1797997994;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=85PMpy+JdklOlxXs9j0Z7JXVf799S+nrTf/5xYX0pBU=;
        b=n9vXJjTdtQ8+GhtFBp4rU4f3kAV6ARTs9mO+6CoricjOLA3zH8xXV6HHCkrTBQXtl3
         hRlqaz99IML9l8F6ilgTyQwOgz5sgkgIx8uNp3msHbWMABMzmKEvQPn9Mamrmd16P6XM
         8xN3jTSfK6R3+s05OXyM+X07nnvxtfDI2Hcz4VBCby7/tcxUALyUSgtbguDgZ7SoSoki
         MB0D4vhUjwG+0jIZ0O6lQiZaIYEzA/8R3dElMT5ppdsueJQi/D0cKHIhWmOpxBlRT2ZH
         yp0eGqnreyUEs9o6W8SZwCzpi53ef9ommgLRAhdzX0ibmXRGBzsgAfiBvu8PdyAt6NEG
         l0/w==
X-Gm-Message-State: AB4q+uEXzSO8kZPtEgPZ4L7V0r6cdl4FSUuWBasYYW2YwWQDOebeopLb
	8nTYZNwzdhAErX4KKflfV1Bk4Y6vtNBFFUBnEV4Hm3QQANTCkbYmJmVf
X-Gm-Gg: AZFdTZd9r8TQFCgt8xSMwYua9Ocd786yEAyCpMyijkCsSpnDaaevyJ/tf1cGs36EDrm
	y1jIOjC2Pd65A3KEQLGAyowTjsTSrqw9mf9z7dIuYg0sCF57SnHNowkwdlETk65bxvFKd7A1d64
	ZaTbaMRbakr71FxJx+8wpp0QZmmUTeturwGa7d+iNutDwCKErjXnlyZ/CD2F/J9kVDrTvUflLR1
	VFmNUpJD/yYY1fymr6g+UVuyRgK4bOVEtofAArfoBd4VCdzCakL9ER9XsrmnFBCPFMuwqusni+4
	jkKFliXTyj/DqfIjjlAuomszoMHl46t7eWQKIrRu4fXf+S8ZOmqJMWbotSl1W/ADmxSopBiqBCh
	zyahdatTJQg0XR2yPtxoEVW9kC4etRJ0oplh8FJyRIUOrh0DsiMU6h5+P4oUBzLZb9v670d3MZE
	NcAV/S54uOe4STfrumjPlzkE4VQan3Sp9QL/UZidRaXHILtzo7GN7eSX6kbgdm4+DVZlrW2HZil
	7dO8lyWgbQOL2qqilZMMUZK2Atov6jjNH8eRnpXjGt23zHo67VMCxMWHAUnX7wrhHA/j/PXQQ1P
	Ax/TUZ6na8Dd0tRM03RLMcXL6chEboS1ZhifFfor0zQ2XMsdP6mJc/dPOMrZhuk4+ipkbefh+Ss
	Xl1+K5NuIfB8rFDl4tPvYq7mIG3qaW98Ir9DKJt93J3T7VETMPgFVi51yUK9SesyueeJfxww6SG
	gqZM3tGJ4Nb9Lg+WCztw==
X-Received: by 2002:a05:6214:3bc5:b0:924:32ae:5ea with SMTP id 6a1803df08f44-924358f3000mr25981346d6.56.1797393194210;
        Tue, 15 Dec 2026 19:53:14 -0800 (PST)
Received: from localhost.localdomain (c-107-3-155-154.hsd1.ca.comcast.net. [107.3.155.154])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243587327esm9769096d6.45.2026.12.15.19.53.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 19:53:13 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH rdma-next] RDMA/core: Use the local IPv4 address for RoCE GIDs
Date: Tue, 15 Dec 2026 19:53:09 -0800
Message-Id: <20261216035309.96056-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

roce_gid_mgmt takes the IPv4 address of a GID from ifa_address.  For
an address with a peer address, ifa_address is the peer and ifa_local
is the address of the interface:

  # ip addr add 10.9.0.1 peer 10.9.0.2 dev veth0
  # cat /sys/class/infiniband/rxe0/ports/1/gids/1
  0000:0000:0000:0000:0000:ffff:0a09:0002

The GID table then holds the address of the other host and not the
local one.  rdma_bind_addr() to the local address fails with -ENODEV
and rdma_resolve_addr() ends in RDMA_CM_EVENT_ADDR_ERROR.

Use ifa_local, both when the addresses of a net device are listed and
when an address is added or removed.  Without a peer address the two
fields are equal.

Fixes: 03db3a2d81e6 ("IB/core: Add RoCE GID table management")
Cc: stable@vger.kernel.org
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
On rdma for-next (54d968ac9ab7). Tested in QEMU (arm64) with rxe on a
veth pair: with a peer address rping and ibv_rc_pingpong fail without
the patch and work with it. The IPv4 GIDs equal the local addresses in
25 steps (addresses with and without a peer on the device and on a
VLAN, macvlan, bridge and bond above it; MAC change; link down and up;
scan at registration). KASAN, lockdep and kmemleak: no report.
Not changed here: if one local address is on a device twice
(10.30.0.1/24 and 10.30.0.1/16), removing one of them removes the GID.
irdma, cxgb4 and usnic read ifa_address in their own code: not touched,
no hardware here.
Found and written with the help of an AI coding assistant.

 drivers/infiniband/core/roce_gid_mgmt.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/core/roce_gid_mgmt.c b/drivers/infiniband/core/roce_gid_mgmt.c
index 4a2a4638b476..a652879b7b26 100644
--- a/drivers/infiniband/core/roce_gid_mgmt.c
+++ b/drivers/infiniband/core/roce_gid_mgmt.c
@@ -358,7 +358,7 @@ static void enum_netdev_ipv4_ips(struct ib_device *ib_dev,
 			continue;
 
 		entry->ip.sin_family = AF_INET;
-		entry->ip.sin_addr.s_addr = ifa->ifa_address;
+		entry->ip.sin_addr.s_addr = ifa->ifa_local;
 		list_add_tail(&entry->list, &sin_list);
 	}
 
@@ -883,7 +883,7 @@ static int inetaddr_event(struct notifier_block *this, unsigned long event,
 	struct in_ifaddr	*ifa = ptr;
 
 	in.sin_family = AF_INET;
-	in.sin_addr.s_addr = ifa->ifa_address;
+	in.sin_addr.s_addr = ifa->ifa_local;
 	ndev = ifa->ifa_dev->dev;
 
 	return addr_event(this, event, (struct sockaddr *)&in, ndev);

base-commit: 54d968ac9ab784aa537ba93b7732b1010904700e
-- 
2.39.3 (Apple Git-146)

