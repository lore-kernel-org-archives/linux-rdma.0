Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797911799;
	b=gmK/UnHSTnmeCM3BuEhdsAP4ISpKWlVnFxJCj1jrOPQPGTtcrCPALWp79oIR/cZL8Xsf
	 nGdT7nJlW7AY0Zlq62ibtnptqW3ODmrwdahAQpDG1xdFU2GNTNIyrh941l0ys3XZM+mAg
	 62UwZaotPc3YwxXJOBVVlNE+E2Rj5az06nkdLK8tz5JrlPDj/72RT0U6v5ioPTsq6szjn
	 3R8VOemz3zw8k71eRDM85XHp0JA/FvUnx0QV2pvqNJ6UBFX6OEH57Dfw2VleWPDRH6Ad+
	 vfU017PlPGisFc1YR64yCfE4XZjT+4QypsdeFtgFBXv54CXDXZGgf+MGWkL290ZfY0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=aJvChSmjzSRrpZisEr29+A2U3JNVO96YI7EzBQ6AFzo=;
	b=acf4Q+JnyifEsN8wMZkZ1+sIhtoyWDm2zEpjBLshcmheByuZb1pGLrwojL2oF4lrCN/3
	 q7zK4IbbFaBu8DLtScT/Sdp+HYzmjRyvkAflmq9waYX+zyBk6FvfVcquMukTN3swHrONh
	 W1BGMZ61Wks+zUWm3zyXJw3AdzDmeKOIORBKkaLcMHK+Zh01AHrE784frHPItGUw5Y7/+
	 Guq1cV+X7Tt3dlIt/oeiSaAwlP4WwDIhxngHem6vf34vhjnaoy9drmn7DAEfGkF+9iF9n
	 AAQF0mP3TFSqSec//7pgd5yaoRW+DmkrKVEgPbmHe6wuSiwp0YOgfoxoymH1YqBG7lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZiVrmA8s;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EBCF606A31A
	for <linux-rdma@vger.kernel.org>; Tue, 22 Dec 2026 03:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EBCF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZiVrmA8s
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94b0803169eso32309585a.3
        for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 19:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797911798; x=1798516598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aJvChSmjzSRrpZisEr29+A2U3JNVO96YI7EzBQ6AFzo=;
        b=ZiVrmA8sHZjtU6BYGM9vbvfCE68r+0AHKGSdVMWCfpgw7lytWJPZKGjRYeo0rABN+I
         EPKPJbMHA+p5PKc7IqpQoqUyLi75yMbG+0aNcFuos91xoI/nPyh2XqDlxYE9hbhMIvn4
         0vUEUuhp8lI0ZwvJftgIJQWVLOTQi02UDpi7IcEuWxVURCNa+cOdckuG3SIPtf2r0o8K
         l8BmAkko5uiGuKhoDzwwvriJvUmBEup1oy7hGNuk8gnVOs72HDmSiJxVFWCs0+jfq/QP
         g6xFy2ENXuqFrnaRt1rVJrC19Np+kIlb0NH/ADJk3pJuX5NEemyFhVxk+2wyiFToZDtI
         GmWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797911798; x=1798516598;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aJvChSmjzSRrpZisEr29+A2U3JNVO96YI7EzBQ6AFzo=;
        b=1uq9JSbY/L0QXOo9M4bvlTUioWfhHGEZPxHzwcTmjAGQvsNx1grc3ztvZMerUkh9ul
         ygx9PkdvN+BSV7HoNau8sPt3IrkvYl5rx2wu9ZeV/3EamlKHPGZXTMugeQYVus7PbQCt
         vxAhncLswNJQBQs7nWIhf1rg9SflbebamAd2p+RKXsfG5fF6P8rMzWPS0ufcXAcoudEL
         //UPFCD7ETQslaVTAJ4t4abPT/t0gI+T+NymXCsjXryI7KoV0vCeT1oiLv6os9+pZyes
         X8RXodJdSUewkousNjCKuSJS/Cal1sSuo55oDLvneV4Dmifj8Ckc6JkBRqAaV3kJseTL
         uHnA==
X-Gm-Message-State: AB4q+uGDGGfhMYdp5e3HvdkkfIsApUhLyf+MPYa8AzKB+tkKK9Ixjfj8
	LcZfuJTHVzitXTuGOw2PkfQhXtxW9Ww5ZD2zl6NusColZEmq4uhpiRtf
X-Gm-Gg: AZFdTZevjOBQEoL6HSlbjJPL/uBGS54eswKIyUjtHyN7wmLYaG/OrXKrDsWPWP8Al7X
	sNyf/Cb7hmAdU9Ky0pDrKm9vNVctW+DO6wqpqQbJL3Q0tLHrnXB1wWoXZiEu/oPGUv8onAqdDP0
	io7LqjY4dB2JtVoT/lYdP6eCgEK6T1KajPcwNCP/tXJmwMiR1pU1CQgGvwPNHWtl1+8tB63pZjO
	CJSez5rCpluO6KGQKPUE5umg5sfVhCtEENYacw4gj95e7JRJFbUb7VTVcZWf08NfGt58DBYahwq
	/EPd9H1AMbPAmXHevG6SKU1kgXfygcMF3YHejvGlJgYkQ1dEZx1x2/wkGb8dAufqEMyvxWunkqr
	pMAFMdWtsdz0s0jCOXYWMtcQJD901080+4n0doxPQF5Miv98e6NfTDNmJNTapXJdKGdktyW7ijl
	nlRRxNLSLSmZ7U+n9LYv7DUpx3pbaAtQTNotsQadZU9z9PFuBrtssC4Lcyq9L9HV5Fj27fZCZf0
	+RXnOXZOXZ6lQSoJbfDMuY08Gqjd33jaJGnBWpfUIeF8orX4VZ/7LdHWTKBbyIPDyFd+kjugTk7
	LEOTsAYxGUVGIwIwQRY75dA+ncQVHWk2353MywaI1zjLvUA/PjfS4BjARQpMEB+YcQ83cjKFzh8
	ff3d3awrzuAYbNSU53F4Sf8QtJy9RVPObClUkTB/FcrInG1T8W+jztmFm1BrXcoybHl/jvlXrQJ
	ST5jzm5BB8ptoN/maH4A==
X-Received: by 2002:a05:620a:40cf:b0:952:7539:e425 with SMTP id af79cd13be357-9562b2686ccmr125312885a.28.1797911798182;
        Mon, 21 Dec 2026 19:56:38 -0800 (PST)
Received: from localhost.localdomain (c-107-3-155-154.hsd1.ca.comcast.net. [107.3.155.154])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42d568sm705280985a.23.2026.12.21.19.56.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 19:56:37 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH rdma-next v3] RDMA/core: Use the local IPv4 address for RoCE GIDs
Date: Mon, 21 Dec 2026 19:56:33 -0800
Message-Id: <20261222035633.12707-1-evanfengff@gmail.com>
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
it.  Keep the GID until the last of them is removed.  The other
addresses are looked at only on Ethernet devices, the only ones that
get these GIDs, and not while the whole in_device is destroyed, when
every address is removed.

Fixes: 03db3a2d81e6 ("IB/core: Add RoCE GID table management")
Cc: stable@vger.kernel.org
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
v3: walk the address list only for Ethernet devices and not while the
whole in_device is being destroyed (in_dev->dead). inetdev_destroy()
removes all addresses under one RTNL hold, and the walk of v2 made
that quadratic (found by the Sashiko review of v2). Deleting a dummy
device with 40000 addresses takes 0.6 s on the base and with v3, and
4.0 s with v2 (x86-64, KVM).
v2: keep the GID while another address of the net device has the same
local address. Rebased on for-next (00beefb7c437).
v2: https://lore.kernel.org/r/20261216205405.60391-1-evanfengff@gmail.com
v1: https://lore.kernel.org/r/20261216035309.96056-1-evanfengff@gmail.com

Tested as v2 was, with the same results: in QEMU (arm64, and x86-64
with KVM) with rxe on a veth pair, 57 steps add and delete addresses
and compare the IPv4 GIDs with the local addresses. The base is right
in 19 and v3 in 57, and no step that is right on the base is wrong
with v3. New: 53 steps with devices that go away (deleted, moved to
another namespace, an MTU below 68), the address ioctls, addresses
that expire, a bridge and a bond; v3 is right in all. rping over a
peer address fails on the base and works with v3. KASAN, lockdep,
UBSAN and kmemleak: no report.
The wrong GID and the -ENODEV of rdma_bind_addr() also show on a
ConnectX-6 Dx (mlx5) with a 5.15 kernel and the mlnx-ofed-kernel 25.10
modules, which have the same two lines. The patch was not run there.
The walk remains when a primary address is deleted and takes its
secondaries with it. fib_del_ifaddr() walks the same list for each of
them: with 40000 secondaries on a dummy device that takes 4.6 s on
the base and 7.5 s with v3 (x86-64, KVM), on the loopback device 4.1 s
and 4.0 s. If that is too much, the check can move into the work item,
which runs without RTNL.
On a TUN device, which rxe accepts, the table is filled when the RDMA
device is registered and address events are ignored, before and after
this patch: not touched.
irdma, cxgb4 and usnic read ifa_address in their own code: not touched,
no hardware here.
Found and written with the help of an AI coding assistant.

 drivers/infiniband/core/roce_gid_mgmt.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/core/roce_gid_mgmt.c b/drivers/infiniband/core/roce_gid_mgmt.c
index 59a504b648d5..dae13f48ebec 100644
--- a/drivers/infiniband/core/roce_gid_mgmt.c
+++ b/drivers/infiniband/core/roce_gid_mgmt.c
@@ -398,7 +398,7 @@ static void enum_netdev_ipv4_ips(struct ib_device *ib_dev,
 			continue;
 
 		entry->ip.sin_family = AF_INET;
-		entry->ip.sin_addr.s_addr = ifa->ifa_address;
+		entry->ip.sin_addr.s_addr = ifa->ifa_local;
 		list_add_tail(&entry->list, &sin_list);
 	}
 
@@ -921,9 +921,18 @@ static int inetaddr_event(struct notifier_block *this, unsigned long event,
 	struct sockaddr_in	in;
 	struct net_device	*ndev;
 	struct in_ifaddr	*ifa = ptr;
+	struct in_ifaddr	*other;
+
+	if (event == NETDEV_DOWN && !ifa->ifa_dev->dead &&
+	    ifa->ifa_dev->dev->type == ARPHRD_ETHER) {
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

