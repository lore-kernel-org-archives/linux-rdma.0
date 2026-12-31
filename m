Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798681221;
	b=0KQDNwc0wXjBxSNq/47IBPap0xrZM55j1vtxDUoSBQD50GU4ybj4uDNGUvNMYkSwMnph
	 3e7fMKbNEQAtojWQaVAACvruvSaNd7RwHQaoHx+JjXNbenRgOeACLXleXDlXmW00C3/G7
	 B1Qg1VbwEa5QvusXwWbtcYvYDWjvcV2G8Vus5FIvOQ3Tya4Xv4EbgEA0UcLJ0DplKzC2O
	 RxLk4g8UhDspaeEO9OL1VDqh3xFRPMEpI0xopGFAsx1EjthRoqKHMIyhMsIWygDsbOVjs
	 3UPE4Gz0OAUSbC2kFpfVLNxrh/i77DtUwF9ByPkuRlQV0FjYHwfCvOcVDkTKMvcMAmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798681221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IeS6IYQSUuenNXmQ6N83ibENdcaB2orNR+Y1HI/Dmik=;
	b=YGUJNdIEZYgJv19Y4w1brdKdd0v3BeMoIVhRr2wzYCMgjY8zq2RJQIljAQWPayokDeud
	 GYKbr3hiW1CSSfhtThUU+6dSf9o9e9cFNS3fxyfCni812KFpwYG3KbzG3+lskYgDBYWVl
	 Pu8329JcLqOvY2ZRzj9NZ8pF6q6WgGzMdlV+KO34W4EzrbTDsOVx9366YqBpq2AWryehd
	 WSyFZkX4q69Sz4I9f1KMHxTA4SQe1EawCYfKi8RArLI6dQb5057BXxXw0AV9Ix7xYIpAY
	 fKF48nkV0CSJcm4tt25KnxPgeWLFgzQ6Hj7FpV8E7XQulHj5RaYg0rcuos7mOCoeOqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wk470N43;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA28606A31F
	for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 01:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFA28606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wk470N43
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1ded16011so3976834a12.1
        for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 17:40:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798681220; x=1799286020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IeS6IYQSUuenNXmQ6N83ibENdcaB2orNR+Y1HI/Dmik=;
        b=Wk470N43qgwisoeOFY1SncvadzBN3DAmaGovl4y/VNTZqvjSkhMGSs7muf/WYFTzIN
         0DmznUkmo002Sql6OwxuvpEaeGKJK9IhwPTWjttwnnfoZSMt2sBrHA73HSZbAAj2AmK7
         Y0W2EqvG94smxnnzwedJ56lvY+pfBM/0ihz7crFlMe+z/oagJPIOHI9JWdteqS8TLa6k
         KA7ALblMLeYLU3nSTKky6E58uJjJHLjc1b5/Z4ThNTEMjTAQl0FTFuJr/Sqj06mDThRS
         ZjD8nTzFfA5B0EcvESxh6Kddx9OPQZch87FTCloCbmFSsfr5C4ms7dtRDlbI8mpvAOCR
         fdkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798681220; x=1799286020;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IeS6IYQSUuenNXmQ6N83ibENdcaB2orNR+Y1HI/Dmik=;
        b=GWCxf7BU/D73+4NAFHV8Lfcq4D43fd8U8YNcwNnM2oOOI5cJ3wmtnGODh0p7fCZniO
         qu2HIkMZ/oeY+XNOQWxrIohkiPEHUnuU1kYCHAXTUE0b1XiXGPmRL1HrqpMEYwwgijHW
         yISVaTbLbSp2+QQIG0wCEl/AEfELURsyp0nc5iVKpF/qGMiDiiEyARGeKlQCSxG+bZgD
         9FRpFra4oGue9RKbErQvVqke+4pryCPqG/6pUvPYqQvMpY6Fz2h84SKlchvjNfQf+x1Z
         anMpz0oX0Lre286/9uB7CTc9EKOkyw0O60ut/idcSFWJxBFgMwBkqw1oQF9CYWFcy2YH
         sdsw==
X-Forwarded-Encrypted: i=1; AL+hErGQW92HeV3mnRFCk1ao5t8H2HPYZJJadxtwudx0Y+GHAzhRgdjZBS9FrExZnenfDuM11iK9pQX8n7B9@vger.kernel.org
X-Gm-Message-State: AB4q+uFOR+abtFRQ098JQqJtx14HD2fjQH5nocqqQaKOx8dcLe8yGy6J
	kT2fVZHm3dEt6WQ2T3YWwWdod6iIokQfVd16hu+ssHrYSsJYRvyi2Ko4
X-Gm-Gg: AZFdTZeFf2W8pB4gmxhMboBpyF+IiFCVIzb53JOurIbGJmsSHU3pxBw/W2AEuMXd+WK
	6jJD5edfTcYnrhvmM45HIXTYV9clT0Jl/w5Soi7sAMfY66J+Nf73AjWqFZzhcgIbT0BhKF5u+Af
	oHjoSwbITBdSmmvIna5m6GEwqkKcz3Ofj5A+SoIhhIq0EU/ERcq7BdgaelA60615TiVA0NcCgJr
	NQqpyDQUY4ObRSUnHdD3wZuzlVrhs6V0+WWlhpF/66ZuC0W9OXYexDU3kXJG3HndvjMQH2959g6
	I5hyPuaZCdORCTea/FJDfLcWVTYOzZdjgNJRUqhIvfGY2bt1at2lvaY9m/rg+6n/RJDqtHYpxdL
	BEMx0UxLYFcgNrwoswBCXPlwRcwGMQ+lbb2g8IYRBq28e/2zpoqVGg+Fw/IwiGXoB5DYVJkx3dG
	LsyXASS5AudTPU8NW/wo3QOgpPS4Mq7f7LgoLxeMjdQBGToPBaTK6XavxxIXW63TO788lQ0x51P
	oT8YoQ3m+AhAQ7HsP7daTpZtxNEaMGoG/g8DleJLAltr4PbKEoKodM4BFOZtJeKN6JHMAmNoC2T
	GVTggNeCKAQntNRcnwFs0XyHXsRFDao+MVQMuH3mWeX+juspfeUBeJmfFB8+PsSBcYUVwC13zso
	seorHfIMD7nLVR6hq6dYZ3eeJlYi1Q6bZR+oD2Gc3aem67GOFclsUAQ/z
X-Received: by 2002:a05:6a21:6104:b0:42d:9516:274d with SMTP id adf61e73a8af0-430de1f5684mr25534672637.74.1798681219912;
        Wed, 30 Dec 2026 17:40:19 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d142a3dsm24327060a12.12.2026.12.30.17.40.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 17:40:19 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Stefan Metzmacher <metze@samba.org>,
	Parav Pandit <parav@nvidia.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <yifan.feng@bytedance.com>,
	stable@vger.kernel.org
Subject: [PATCH rdma-rc] RDMA/cma: Filter CM devices by network namespace
Date: Wed, 30 Dec 2026 17:40:12 -0800
Message-Id: <20261231014012.37086-1-evanfengff@gmail.com>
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

From: Yifan Feng <yifan.feng@bytedance.com>

In exclusive RDMA netns mode, loopback and native IB address
resolution can attach a CM ID to a device in another namespace.
A wildcard listener can also create child IDs on inaccessible
devices. This can make loopback address resolution fail in userspace even
when a device exists in the caller's namespace.

Skip inaccessible devices in all three paths.

Fixes: 41c6140189af ("RDMA: Check net namespace access for uverbs, umad, cma and nldev")
Cc: stable@vger.kernel.org
Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>
---
Tested in QEMU on x86-64 and arm64 with rxe in exclusive netns mode:
loopback (IPv4, IPv6) and AF_IB address resolution and a wildcard
listener now use only the devices of the caller's namespace.
Found and written with the help of an AI coding assistant.

 drivers/infiniband/core/cma.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
index a8723848dc83..fa24c91ab301 100644
--- a/drivers/infiniband/core/cma.c
+++ b/drivers/infiniband/core/cma.c
@@ -933,6 +933,7 @@ static int cma_resolve_ib_dev(struct rdma_id_private *id_priv)
 {
 	struct cma_device *cma_dev, *cur_dev;
 	struct sockaddr_ib *addr;
+	struct net *net = id_priv->id.route.addr.dev_addr.net;
 	union ib_gid gid, sgid, *dgid;
 	unsigned int p;
 	u16 pkey, index;
@@ -947,6 +948,8 @@ static int cma_resolve_ib_dev(struct rdma_id_private *id_priv)
 
 	mutex_lock(&lock);
 	list_for_each_entry(cur_dev, &dev_list, list) {
+		if (!rdma_dev_access_netns(cur_dev->device, net))
+			continue;
 		rdma_for_each_port (cur_dev->device, p) {
 			if (!rdma_cap_af_ib(cur_dev->device, p))
 				continue;
@@ -2725,6 +2728,8 @@ static int cma_listen_on_dev(struct rdma_id_private *id_priv,
 	lockdep_assert_held(&lock);
 
 	*to_destroy = NULL;
+	if (!rdma_dev_access_netns(cma_dev->device, net))
+		return 0;
 	if (cma_family(id_priv) == AF_IB && !rdma_cap_ib_cm(cma_dev->device, 1))
 		return 0;
 	if (id_priv->restricted_node_type != RDMA_NODE_UNSPECIFIED &&
@@ -3447,6 +3452,7 @@ static void cma_set_loopback(struct sockaddr *addr)
 static int cma_bind_loopback(struct rdma_id_private *id_priv)
 {
 	struct cma_device *cma_dev, *cur_dev;
+	struct net *net = id_priv->id.route.addr.dev_addr.net;
 	union ib_gid gid;
 	enum ib_port_state port_state;
 	unsigned int p;
@@ -3456,6 +3462,8 @@ static int cma_bind_loopback(struct rdma_id_private *id_priv)
 	cma_dev = NULL;
 	mutex_lock(&lock);
 	list_for_each_entry(cur_dev, &dev_list, list) {
+		if (!rdma_dev_access_netns(cur_dev->device, net))
+			continue;
 		if (cma_family(id_priv) == AF_IB &&
 		    !rdma_cap_ib_cm(cur_dev->device, 1))
 			continue;

base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
-- 
2.39.3 (Apple Git-146)

