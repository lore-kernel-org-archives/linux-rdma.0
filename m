Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383519;
	b=OMD3+zPMGI4YmLpSlKRkbHN3she6VtVZlS8bv964AbrA14qxZ1v9Dup4IZoyDpg3wFVo
	 ppAG23iqIeWM+btQxM8QAOoKSqj2DxrZk/aQgdfCbJop7UqC1AwDCUJ9wIpVjrmMfJP69
	 21nxHE01ztc6Auv5Fia+eUiSuhegNgv5/8Xo75MjlJjYBdGc3URuoBFKUIZhCTHRggvXU
	 +kUnJWvC1/0oPVsizNOagzq8c+tAU9TsGRwogpL7asg+uP41pSxrHU50rnorutWoSgFGG
	 Hvar2492ry8/BUtThq22nRtz08pCP8s/8fSUTAgSJ+gVnM5FFT8ZEyDFxHKoNNqlTVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=soKRAzsaOnD7zXXjjd1+aQlnRuznoshdvpaEC71N894=;
	b=kLVKuI0r6Vn/RHUZ/6lsNyn46qJMWqKEWieoUBkpJtrc2sB1EcOPpCUd0WFk+P7PcYzp
	 0SYLtkqsXS+UBOe2kmGl4BvoPfOBxWIcRkfDOFbwKRA6bAObhZHrAVpQ8Q+PJL7iai8/W
	 znYzAE5+WpbDVmBJAGwAoPjdY4+7/uPFK5NAQPhLb0ycsVoQZxXCHNfQCEASfvdiCyX9p
	 DISHbUZan9sYxx4IBUwMMkIrG3Nwjh1nyWl4X/Qu4eCyOu1FT1+JxLkav7e84OmdkS5I2
	 wj5XyGhNuvl2a03ogaUzueVu9O5EIcwUSX4a0zBvPR7X3MZZbyQmyvuePDOW59ex6mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NiPGdQjh;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 321C7606A31F
	for <linux-rdma@vger.kernel.org>; Sun, 27 Dec 2026 14:58:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 321C7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NiPGdQjh
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f7a7d28898so23912175ad.0
        for <linux-rdma@vger.kernel.org>; Sun, 27 Dec 2026 06:58:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383518; x=1798988318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=soKRAzsaOnD7zXXjjd1+aQlnRuznoshdvpaEC71N894=;
        b=NiPGdQjhEllLCRhUlsswgepA0plwZU3s/OItNlUAlgkme2a3Ky7Jgx+ps415XKQr3F
         9aEuudWX/ctopIaNNPkRG+q6CItdFAr2hQkgxLQfzR5TzG9ZQ4lb9PHaXKJ0PY7klBbR
         rvT7x31574eeLB3lv4Ow9Y5bvZiLSYNJXnWT2y3jvcT53TPMFRHMj9t1WKA760j+7YO3
         Xe7HPlVqhlWLUV8MZFHEAglssgD2s8B3+lxls+QeyUqtx/a7UAymYHgvh5zNhdrIJlPo
         14qirCGDHWINsJA4pz5wSHCuKuzPwbjpBu1KWuWOsDO3ny/9ygnUjjAOiTY1wDMGKU4k
         A0xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383518; x=1798988318;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=soKRAzsaOnD7zXXjjd1+aQlnRuznoshdvpaEC71N894=;
        b=QJ1+VZNlSZgjoF7O+uwgaiHnJXLYe/tKYNrc12gddUp3JH/u1lZbnMbLc30sB9LdyU
         GLSD3FweUfIaIQ65miLISxWH1oI0nwOU9MmI6VTrs7/QD9S06l+ghvQEMwFyuQs4Je8O
         zLhoY9RiF+L1X6dMKxxxIs2NZSkaHCPnI+3/yRH61efhvU6vE07pgwbQ8ISp1CF4v/H3
         S2jPnPYIXMRvldOSlwJhnjOKSr2m7dl3qxr0+WalN/Pywnnr+21PHqy2LMfGQLTlDDwX
         54sgcl0FDZKYY5KE+naBJ40I05n0F0AnlDqADsK0BgAP8BTDC6ihTeDWGX3k5XAb/fA/
         AZfQ==
X-Forwarded-Encrypted: i=1; AL+hErGvwZBFnqX5q30uh3NQq//nB76uplej/eM+Hd9zJxiKxgXOJRL+x/Yo34LWJ9omGTMcPpbIAyCPSlaU@vger.kernel.org
X-Gm-Message-State: AB4q+uEXCrA//QGEG2sxoYOB86SzC2LUIARVmKUTYlp0jafMnBSdh1j6
	yyd9sNj7aa04ioDnCXeWlHBVfXQXraD563XiBcjRbX19rmi8XCKoXLqA
X-Gm-Gg: AZFdTZduv3cqmyFNuJfuhgJJN7CqMzPwmoAu0fDUOJYTDsKcEvtwcMnCAJPDGavUyjT
	TiBrImkz9+wP3Hqa5cGrQjnN/k7QfyiZBZnXfNANvahjBiBBV5XwWGuJoQC05tBPiBQjIlodlsm
	y3Q5eBtwSudpAS7XdcrZ6nO7UaVYB1ZPBd5D3YmvBMCkLrQqedk8QrDwdCKiCE2c3pzYdCuWHfl
	plbE/OYhGMKc5XGOFspwPZmtquwVnvPcHk6iIVH5QJElcnTWO9mHS5b3GEmmrqacPKsZOw1Zpzm
	Cebmeh+oK9wGcIFN2iqZXWaAO/WC8b5JQFnrgoqlk5R75DFYq2XkTEPXghgBOtRNaxv82U19Imr
	MRJvlBjQSfbZHr2tRiGFGYyeKhXK3ksR5vZ/vlsxp0RVmMIROvN+ZlQ2vVfxWZLYJO+RQ/CiqjY
	C5zAVymiAMFqKMdE01GN9Ks1KR3tRHxPjOh3XFhyhTs7K992yUBdRuU/IdNC7ErCqVc2YheFV1s
	iKQ8rB2dUhVvTNwdKDcgr8z+qNGgkJYAMpeUaOdpNCWn2109WcRJKODms54jjHyOcsP/Zv1XvT/
	urbOb/0akR2g3ulMQteSKacJOU6hLC+41svjJZid27bWaoHUPmXMkYB/rYCJ3K4+1/U/k82nclC
	h8yaQAxFIo3qgvkzz4gyfGN9IUoPWXBZpnUZy6j4cJUWbaDuUhm+TkdQNkFIzHXCJiU88sVqHbP
	2N3JxMRllxtsRTvxITcVynLFeHQaQ=
X-Received: by 2002:a17:90a:d153:b0:3bb:aee5:4a4f with SMTP id 98e67ed59e1d1-3bbbaebb14emr10182634a91.9.1798383518471;
        Sun, 27 Dec 2026 06:58:38 -0800 (PST)
Received: from manbing-B360-AORUS-GAMING-3-WIFI.dynamic.kbronet.com.tw (180-177-201-98.dynamic.kbronet.com.tw. [180.177.201.98])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3bbf8da3b87sm20700924a91.6.2026.12.27.06.58.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 06:58:37 -0800 (PST)
From: Eren Chou <manbing3@gmail.com>
To: netdev@vger.kernel.org
Cc: Jay Vosburgh <jv@jvosburgh.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Stanislav Fomichev <sdf.kernel@gmail.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	Eren Chou <manbing3@gmail.com>,
	syzbot+d74535df2e7569594384@syzkaller.appspotmail.com
Subject: [PATCH net v4 1/2] net: annotate data-races around dev->flags
Date: Sun, 27 Dec 2026 22:58:10 +0800
Message-ID: <20261227145811.1464203-2-manbing3@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227145811.1464203-1-manbing3@gmail.com>
References: <20261227145811.1464203-1-manbing3@gmail.com>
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
The next patch converts those.

Fixes: 238fdf48f2b5 ("IB/core: Add RoCE table bonding support")
Reported-by: syzbot+d74535df2e7569594384@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=d74535df2e7569594384
Signed-off-by: Eren Chou <manbing3@gmail.com>
---

Notes:
    Compile-tested only; not yet verified against the syzbot reproducer.
    
      v4:
       - refer to the new bonding patch in the commit message (no code change)
    
      v3: https://lore.kernel.org/netdev/20261223001140.1940787-1-manbing3@gmail.com/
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
2.43.0

