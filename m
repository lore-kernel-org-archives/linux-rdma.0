Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797984721;
	b=g+mUe2H6KKm+aQ/rZYSitYIZoqzzKWedCFWt/cvSw35nyvgDQqMf7Yoi3N+3KHjTAIVV
	 B5M+ifMXAff5wTUF1W9GypFk7QL/Ipoyp9znLFH9nBGsoTkp+JgA/qNm7cOSZsthbm6CS
	 U38AfolFgd7K7L8QoP/ZX0KpNw7bK4Oy1qRQzrnUKQfecOVy/bLJ2wg/w8ZU8Yb8u+zUM
	 Z/sJykrXDTK7kRGuJdLBS7sz+DrUedmiG2QUoheJN8K7dTmEg1zB0EsvinCwBfZdONCVf
	 hlohD4nF0bijzj+CYJmi84lXnv6A5Zkr1jLxlAJY0jxj/Iff2rIulhvuAhQjCNR+BDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lXd78Jn+azz9yNbL7+PMcZZPx2RjKj3v3TPhY1UAHeg=;
	b=qP4jNYPyL3oklxilXuJSVtX0qtGmFAWD9PJJ32B09mfElf5dViFLkxMRQbxtCzAOhFm0
	 33c8l32GEgQtAnj9VxSxlB2bGWRLFjikP3CqgYyE90pcVbSqI8MMORxmQoN0yARmxwqOt
	 HLEcKoLV7aXsRxSxEO4RyJXDBk78AIz/GJd5yUWqdogP+mwiQiO2EsPxV7xXl7z+GhCr7
	 8njPM9iz9gbdmrAmBkq0NGLGsdirllOwC6+mkUl63Zhc3i0TSOtPfwW0kBybvmoI1Dw44
	 WcWl1Kq17tuP+JfecwxKummUf+gKDJrFMW8ryLR+lgfudMZreClBMS+hZkOVeqVxXbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iFEZvoBe;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D537606A333
	for <linux-rdma@vger.kernel.org>; Wed, 23 Dec 2026 00:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D537606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iFEZvoBe
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8f2468a852dso672541b3a.3
        for <linux-rdma@vger.kernel.org>; Tue, 22 Dec 2026 16:12:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797984721; x=1798589521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lXd78Jn+azz9yNbL7+PMcZZPx2RjKj3v3TPhY1UAHeg=;
        b=iFEZvoBeCZm8Dt0hxTxjfMHyCfPkQy3sh6Fo5ruc1BsSpp+UlF/+TapUzcXud8zUE/
         G50IoxRQiWp3ZZyvDLJTMsAWsim5IwAOzh68sJTPQ6xzTbm9/xQXXx+OpSXwMGgIaBBF
         XtdDPYpqN56b7RZwMVoGKysy3zFJ6KG2Nlk12K4dCV3rP3CaaBdoN8eI3bZqgOE+y7G6
         q8Tjf7uGdNMlYIOPYEJoVNgckTv8NnmPHUXCzDyox10yxf/Q0dPrSDygGTga0r/F/lX+
         d8hyP24lDP0wH3d9Rrbz7PX4p2cGCUDhZhYJHjSdQqTA5meli68j0dfkmdM6FTZNyMc/
         eVoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797984721; x=1798589521;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lXd78Jn+azz9yNbL7+PMcZZPx2RjKj3v3TPhY1UAHeg=;
        b=saLaotiprFxppnJkhBjmjrraaaI9LHKAurqsRMs7Juz5yAj0YB+AiacPeIuOb4oqNW
         sRGSpqyo4e9EOWDNxHw74oSZLvGtoCuSkcNWWJpq1H+LKSgBnZAHZBhjE53IccXH71SC
         wfvGPfHXs7BL0EET25BpDCc1cAtUVzQZ6VGfNsJCOvhdqFHwgKZ8ab3x6VsK1oHDW2B8
         ZQ2jSZjulZIoiNzwjTktiEgDANpgPZJRh8RmaKqRe/o0kGLC00g1Rqsd2Le9kQce6bU9
         ZAPFlliWnGmai3TnyRhZpxQb0UVgw3yQL6lQzgZZr02KMXNhdnLBOokF8mzinUKPUUNb
         lZYw==
X-Forwarded-Encrypted: i=1; AL+hErFh9pJ/Mn+XZCAjjl2J8PKDewTe6gJryPZKQTGJEYTN7DP44SOZ3bP2Vn1mNtJKYCUbdHl6HVpArj87@vger.kernel.org
X-Gm-Message-State: AB4q+uH2zuTsqCtfVHpDhNh4RUVCKtZwWgzn3n5a5VAkYwGb57DutEse
	z2KxBYuwAYxeQzeghC6Ca5oFsLa2YEKyH8vn148qtQ4Y3N5K5cHQMJpW
X-Gm-Gg: AZFdTZfKwwjwSvSCBOS/V/dfXymzqNtaBYzmNIrALv4bko0abZWte4DC0oP+g0tAk2l
	VFlTZOriZI9Z1PKCYwAXR+fAspkRYp/t+q/g+RqIJIi1+XjXDQh3oGQKn5hfXH0yf3Cwt3e9D4e
	vA5L3lkXF1dmesEKRa191KrgU6ROWbKJ7d+qTugMam4SAHjUbMKtqf8XwESCOHHUT3/vyaI3U5l
	hR/0iXdOEFxJdUS98oxGT/jGohxoFSkiLAisukb9eKqKW1g5/+1zYsmRSRgb1qSwtNO/0g8QlO+
	v78UZEOXj7U/yOGOzn14lf++GzzaZ9UJL95j+Hf8X4IO21+1T1801LKzXqVksI3tTfHCO3T5yGf
	vgNLpTWcPZ7gl1/e2Xi+jVTHKVT6WRGg+aEHSq1Frb09vEJ6SwTEhhu2HfLCyMacKyXUTLS2qlr
	jhuyGxhqFMOuOkS8jLN0jGMAvPAjVqoIUlzTJws+QfrYSpf2+eJBJxvXw0UDhnKtD5DTm+nVHjs
	R4SCl9hibocgruBpWQ7dhAzJm0Dt8Puub2RYNCIeJKTMW+SkGwvhKDIFqEQq+UcK89B9P8COI6f
	BzKhzLori03QwCRMRa8zbFOMlh1feqxtYrEKcx8ebdOiIH+1BZoOJYelX8EBMGs/GJNSjtVpJWu
	1YWW3BJ7e+HeD+cuvJqyQk4lRticZFN6793MpBKSUEremp0E9wKU6mb3Pfhs5dWWI4AwpLOqCFS
	kOpwuDL/2HgDQ8ZL65VqbNkQq5zOE=
X-Received: by 2002:a17:90b:33c9:b0:3bb:730b:45bb with SMTP id 98e67ed59e1d1-3bbbb499e85mr3225566a91.39.1797984720723;
        Tue, 22 Dec 2026 16:12:00 -0800 (PST)
Received: from manbing-B360-AORUS-GAMING-3-WIFI.dynamic.kbronet.com.tw (180-177-201-98.dynamic.kbronet.com.tw. [180.177.201.98])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3bb6df083f4sm8511065a91.0.2026.12.22.16.11.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:12:00 -0800 (PST)
From: Eren Chou <manbing3@gmail.com>
To: netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	linux-rdma@vger.kernel.org,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Jay Vosburgh <jv@jvosburgh.net>,
	Doug Ledford <dledford@redhat.com>,
	linux-kernel@vger.kernel.org,
	Eren Chou <manbing3@gmail.com>,
	syzbot+d74535df2e7569594384@syzkaller.appspotmail.com
Subject: [PATCH net v3] net: annotate data-races around dev->flags
Date: Wed, 23 Dec 2026 08:11:40 +0800
Message-Id: <20261223001140.1940787-1-manbing3@gmail.com>
X-Mailer: git-send-email 2.34.1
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

syzbot/KCSAN reported a data-race between __dev_open() and
is_eth_port_of_netdev_filter():

  BUG: KCSAN: data-race in __dev_open / is_eth_port_of_netdev_filter

  read-write to 0xffff8881178020b0 of 4 bytes by task 3644 on cpu 0:
   __dev_open+0x354/0x550
   __dev_change_flags+0x1c8/0x490
   rtnl_configure_link+0x171/0x2a0
   rtnl_newlink_create+0x219/0x4a0
   rtnl_newlink+0x1255/0x1510
   ...

  read to 0xffff8881178020b0 of 4 bytes by task 12 on cpu 1:
   is_eth_port_of_netdev_filter+0x8c/0x1b0
   ib_enum_roce_netdev+0x117/0x1d0
   ib_enum_all_roce_netdevs+0x89/0x100
   netdevice_event_work_handler+0x253/0x3d0
   ...

  value changed: 0x00001002 -> 0x00001103

Writers of dev->flags in net/core hold the device instance lock taken
by netdev_lock_ops_compat(): RTNL for most devices, dev->lock for
ops-locked devices. __dev_change_flags() asserts this with
netdev_assert_locked_ops_compat(). Some readers hold neither lock. For
example, the RoCE GID code reads dev->flags through
netif_is_bond_master() and netif_is_bond_slave() from a workqueue
under rcu_read_lock() only.

In net/core, __dev_set_promiscuity() and netif_set_allmulti() already
update dev->flags with WRITE_ONCE(). Do the same for the remaining
plain stores in net/core, in netif_set_up() and __dev_change_flags(),
and use READ_ONCE() in netif_is_bond_master() and
netif_is_bond_slave().

This patch only converts writers in net/core. Drivers that update
dev->flags directly are not covered. In particular, the bonding driver
still uses plain read-modify-writes in bond_master_upper_dev_link(),
bond_upper_dev_unlink(), bond_setup_by_slave() and bond_ether_setup().
Those will be handled in a separate patch.

Fixes: 238fdf48f2b5 ("IB/core: Add RoCE table bonding support")
Reported-by: syzbot+d74535df2e7569594384@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=d74535df2e7569594384
Signed-off-by: Eren Chou <manbing3@gmail.com>
---

Notes:
    Compile-tested only; not yet verified against the syzbot reproducer.
    
    v3:
     - use full name in From: and Signed-off-by: (no code change)
     - rebase on net/main
    
    v2: https://lore.kernel.org/all/20261216232740.1787637-1-manbing3@gmail.com/
     - also use READ_ONCE() in netif_is_bond_slave()
     - describe writer locking in terms of netdev_lock_ops_compat()
       instead of RTNL
     - s/__dev_set_allmulti()/netif_set_allmulti()/
     - state that only net/core writers are converted; bonding will
       follow separately
     - rebase on net/main
    
    v1: https://lore.kernel.org/all/20261215152734.1478335-1-manbing3@gmail.com/

 include/linux/netdevice.h |  6 ++++--
 net/core/dev.c            | 11 ++++++-----
 net/core/dev.h            |  4 ++--
 3 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index e7a91d3febc0..9fb525d10352 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -5656,12 +5656,14 @@ static inline bool netif_is_macvlan_port(const struct net_device *dev)
 
 static inline bool netif_is_bond_master(const struct net_device *dev)
 {
-	return dev->flags & IFF_MASTER && dev->priv_flags & IFF_BONDING;
+	return READ_ONCE(dev->flags) & IFF_MASTER &&
+	       dev->priv_flags & IFF_BONDING;
 }
 
 static inline bool netif_is_bond_slave(const struct net_device *dev)
 {
-	return dev->flags & IFF_SLAVE && dev->priv_flags & IFF_BONDING;
+	return READ_ONCE(dev->flags) & IFF_SLAVE &&
+	       dev->priv_flags & IFF_BONDING;
 }
 
 static inline bool netif_supports_nofcs(struct net_device *dev)
diff --git a/net/core/dev.c b/net/core/dev.c
index c28fc8e415ed..5b73e4c9c984 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10068,11 +10068,12 @@ int __dev_change_flags(struct net_device *dev, unsigned int flags,
 	 *	Set the flags on our device.
 	 */
 
-	dev->flags = (flags & (IFF_DEBUG | IFF_NOTRAILERS | IFF_NOARP |
-			       IFF_DYNAMIC | IFF_MULTICAST | IFF_PORTSEL |
-			       IFF_AUTOMEDIA)) |
-		     (dev->flags & (IFF_UP | IFF_VOLATILE | IFF_PROMISC |
-				    IFF_ALLMULTI));
+	WRITE_ONCE(dev->flags,
+		   (flags & (IFF_DEBUG | IFF_NOTRAILERS | IFF_NOARP |
+			     IFF_DYNAMIC | IFF_MULTICAST | IFF_PORTSEL |
+			     IFF_AUTOMEDIA)) |
+		   (dev->flags & (IFF_UP | IFF_VOLATILE | IFF_PROMISC |
+				  IFF_ALLMULTI)));
 
 	/*
 	 *	Load in the correct multicast list now the flags have changed.
diff --git a/net/core/dev.h b/net/core/dev.h
index 4e9e8cd15697..25f84922d379 100644
--- a/net/core/dev.h
+++ b/net/core/dev.h
@@ -200,9 +200,9 @@ void unregister_netdevice_many_notify(struct list_head *head,
 static inline void netif_set_up(struct net_device *dev, bool value)
 {
 	if (value)
-		dev->flags |= IFF_UP;
+		WRITE_ONCE(dev->flags, dev->flags | IFF_UP);
 	else
-		dev->flags &= ~IFF_UP;
+		WRITE_ONCE(dev->flags, dev->flags & ~IFF_UP);
 
 	if (!netdev_need_ops_lock(dev))
 		netdev_lock(dev);
-- 
2.34.1

