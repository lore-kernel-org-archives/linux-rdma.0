Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454451;
	b=otxriIrMo9fssEsvpY7FqEz5fz2XirDqAIvtDQCG3Wle3m9PgTeGegdeM3Za4Tv7iC2s
	 uqIPjipp0mjoSmxpYpm8eu6snHSfHnJmkU8MmzGfLKT9MutUnUN9xTyCYm9YBZeu+MJB/
	 vCT1PAPhyXKRitAAE7j6qs004qKq4FeikxBZkpT91erCETT/KtAH1iQUv+WXQV1hIgz5G
	 Y3XN/NJa7uSK7CkFRXdT/IVp7ilvT7I6cSYWT2CJG5t3y89ABiTmSSuO84MMTdeZXfGcH
	 xhbzFoCo9tCTPxX7B6zuU6D1q+DOUkGyxdNhNrJeMur6vNa/mhoQgfD1k9FD+MNZ8ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gqBe0d/0r+bdMH+qUZwCsfUNPVDnFcz3Ycvs2s7Zf8Q=;
	b=w1KrfSUwQFypwCijaHgvNEb4FndZVTXmyP+M47Bic/r4M9LleKzH8gFZ2ARFHBi72+nd
	 r1r2mSFVYI2qaJ8ubcL7kKs8f3oOmwQx5Cx3EIYzftftMDDlp2Zl9FT1ogin42JydxDV4
	 io6NFr9/kboqfj0AB8iC9NCkc92M22glAJr3J9+cZ9z9saSI3dztpsEvCKc9Z34WGVSFz
	 2ibR4jppC3+RfcUOXDlVmRAiU26MPOmd8+qtUZS8/s5dG/t+uFxrZbpWkPz2ZrGzkDaDX
	 SdyCna7JEPDX9EqeN8YwHbPLegewVedwO9MGqTYe8Dsl/QKutjyN81GDY3tM39mDsiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6EEvOzY;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F16606A69D
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 20:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66F16606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6EEvOzY
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94960131b30so9421085a.0
        for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 12:54:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797454450; x=1798059250; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gqBe0d/0r+bdMH+qUZwCsfUNPVDnFcz3Ycvs2s7Zf8Q=;
        b=K6EEvOzYcUlFI/jknUBeCQah4rB1c/A1iJuG3zjwFjxx4K8/Flcs3nqJqhC+S+XWL2
         WWZvaA7Y40XDJ6VbaY2fbY3A1vo4yU0OJizuehK8m/bJAFD4cWhi+V+G6yVmcTxQt1PA
         LfIKoqOsRwPJoVfj67k6uy6tCJl7i1OUYgxfYAIAgYWBC0hehLPeDLeCyHHl8G9Qygjn
         M0rG8c/wkY8MASSdHq2/p/6ctT90hGQs2u4p2D1P7JxKzHlv+/QcLxIkzcj/DZaZdK42
         n0UQ6iXI8wUGoVKSUldFJKLy4x9UcTh0se5wvWXlga2givWQ/b6+/mCwF20cK395Vecp
         WJ6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454450; x=1798059250;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gqBe0d/0r+bdMH+qUZwCsfUNPVDnFcz3Ycvs2s7Zf8Q=;
        b=0y8PEreTpJVpoy6sp5S4ubF7wgQLZU4hxH4VecS1GJpm47WnM83o0WdJPfKY6SCnhi
         Loq6jV1X8QBR/o6qyENHpskN0pzp78aPBQ++jazbvOJ0nHNrIXCz6LxzHOwgzu7IarBP
         sMHgEy52cZfqqXI5A1TzFtHEM5f8X6terxJfvxvRl8tx6GljplM9JbxLpKtkIFgySeou
         uwgX/2FajhVeMQSgUcq+6Ix5D60cg2bhCzAUuJmTlThqDyNnnTDXlTnT7qVUB36rfHbQ
         5t2KZ98vGatBWuCB66hKAWotFFjNi4/kVjaQkCiu29hvC6tpbr4X5zQMEWJ1SfVEf7nQ
         mLMQ==
X-Gm-Message-State: AB4q+uFu1Pu/kCvNvACQIAfC8D1Xlm++pkNpapdWP5QSobOF/RtoIITn
	kCezX5CV/SxxCRuBnK5awStobtO+XFVaWmQb4yaylzehfdRIBWwZ1Er7
X-Gm-Gg: AZFdTZfY96zqTy4gC9Qi7DaKgKIh8wIZaYrPgh8PIEG5ZT9lNypiIDBNiw+SE+itFha
	kaSwDsp4Og6LNnrcySYO3BkfSm17mX2FpSbV+eTrrfeQLXeMAImZqVTsEy7fwJVLuIVozfOPwzI
	QUCX7tclZKv/hXIhJO4Gmyx7NWS4pP0ws0wRFVqnbXpMI8omOHvW6QeJ9uy/Mx73jmeESvjOl+1
	/3VACXqFdM2jBSWsrm8EoGCQa+np4Kg5MJrJokZnNMowuhagiP3rmYrv1JfYO512QKbtfeMsX6m
	R/ftBpd60PdWJdDbBj+npgk3iW0yPAJrfRz7xPmQql2vj2CGFGXUbZ8FfEsrCwxhSI2Mn1t2Wtq
	pMrlDhMPPx8FSf5IYr+mDe6wyAkYETqG/5LA5xyHMoP7JuZLf0fGGUkS4/S+gQUyVS6+wjhgCQv
	YC2WL9l/3xgLcSaJCktTBVBCSM6e4QI+0/CJgGjFIReCPprH2Ma/RhpzZOalhNz7cpnZOuGOF+y
	KUEd+hLpj7N8OebwOHNTqTCWOBR7h/vBWsfCRJ+UFpL+s5p5o+GKIPBZiN2VQCNBQbI73mnNii8
	xuNbTnq6m5g6Me3hco/HFIihcKWkoiIL5eYjO9vuBqI4Ve3cSV22uZDa6pjgjZ7v743T+b6fvGA
	jteN83oER7SslzvZqVK790qhKwWPfA8gLDYBFzT0w6z0qBsGiDgy4HmJR
X-Received: by 2002:a05:620a:414f:b0:94e:49e3:9ef0 with SMTP id af79cd13be357-94e4a034aaemr319054785a.63.1797454450342;
        Wed, 16 Dec 2026 12:54:10 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e64f7bfsm264306085a.23.2026.12.16.12.54.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 12:54:09 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH rdma-next v2] RDMA/core: Use the local IPv4 address for RoCE GIDs
Date: Wed, 16 Dec 2026 12:54:05 -0800
Message-Id: <20261216205405.60391-1-evanfengff@gmail.com>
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

Several addresses of a net device can have the same local address:
10.9.0.1/24 and 10.9.0.1/16, and now also 10.9.0.1/24 and 10.9.0.1
peer 10.9.0.2.  They share one GID, and removing one of them deleted
it.  Keep the GID until the last of them is removed.

Fixes: 03db3a2d81e6 ("IB/core: Add RoCE GID table management")
Cc: stable@vger.kernel.org
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
v2: keep the GID while another address of the net device has the same
local address. With v1, deleting "10.9.0.1 peer 10.9.0.2" beside
10.9.0.1/24 removed the GID of 10.9.0.1 (found by the Sashiko review).
The same loss with 10.9.0.1/24 and 10.9.0.1/16 is older and is fixed
too. Rebased on for-next (00beefb7c437).
v1: https://lore.kernel.org/r/20261216035309.96056-1-evanfengff@gmail.com

Tested in QEMU (arm64) with rxe on a veth pair. 57 steps add and delete
addresses (with and without a peer, the same local address two and
three times in every order of deleting, secondaries, VLAN, macvlan,
bridge and bond above, MAC change, link down and up, scan at
registration) and compare the IPv4 GIDs with the local addresses: the
base is right in 19, v1 in 46, v2 in 57, and no step that is right on
the base is wrong with v2. rping over a peer address fails on the base
and works with v2. KASAN, lockdep and kmemleak: no report.
irdma, cxgb4 and usnic read ifa_address in their own code: not touched,
no hardware here.
Found and written with the help of an AI coding assistant.

 drivers/infiniband/core/roce_gid_mgmt.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/core/roce_gid_mgmt.c b/drivers/infiniband/core/roce_gid_mgmt.c
index 59a504b648d5..b57337541b35 100644
--- a/drivers/infiniband/core/roce_gid_mgmt.c
+++ b/drivers/infiniband/core/roce_gid_mgmt.c
@@ -398,7 +398,7 @@ static void enum_netdev_ipv4_ips(struct ib_device *ib_dev,
 			continue;
 
 		entry->ip.sin_family = AF_INET;
-		entry->ip.sin_addr.s_addr = ifa->ifa_address;
+		entry->ip.sin_addr.s_addr = ifa->ifa_local;
 		list_add_tail(&entry->list, &sin_list);
 	}
 
@@ -921,9 +921,17 @@ static int inetaddr_event(struct notifier_block *this, unsigned long event,
 	struct sockaddr_in	in;
 	struct net_device	*ndev;
 	struct in_ifaddr	*ifa = ptr;
+	struct in_ifaddr	*other;
+
+	if (event == NETDEV_DOWN) {
+		in_dev_for_each_ifa_rtnl(other, ifa->ifa_dev) {
+			if (other->ifa_local == ifa->ifa_local)
+				return NOTIFY_DONE;
+		}
+	}
 
 	in.sin_family = AF_INET;
-	in.sin_addr.s_addr = ifa->ifa_address;
+	in.sin_addr.s_addr = ifa->ifa_local;
 	ndev = ifa->ifa_dev->dev;
 
 	return addr_event(this, event, (struct sockaddr *)&in, ndev);

base-commit: 00beefb7c43778cdada3dd1162fa31d86263ade0
-- 
2.39.3 (Apple Git-146)

