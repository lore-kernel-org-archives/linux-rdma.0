Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383566;
	b=rAHMr9YVkqP1UlT/EnhodtclmO7mr6Q5uJzo08Z59xCn3VNYR+v50I4QtxOnW0U+q9n3
	 9/M7zzcgfhxwuJ/XYtivueH/RIGsOXHQagyrmCwxsZIVHo9jTYhhaRGpexNJiz9Dwv1yY
	 VhVkJf6IOsZruD8qOGcuMu4dTXUBLXdW/qmG9sn7Cja81S6j5If0mAWkF7zD5w3/Y05FO
	 ARRYet/cTq6LjSOIt6YnLV/hKtmIEqWqdrlHwMWOWR7qv9W24NdNziVe2ofxl0TBuy+G6
	 LjbvVZklUztxUX6GOxCZQdBdmhTnombU8OE+U/9BjjkmqlaL1q9K0IrjEniTKAyyNeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iRUjRWwZ2g2vj+r4DfFfYmlgYj5Mb0AQir3nKTevObk=;
	b=q+equddTbmtLJghDRqkX5UVmdte6tIkZWlKQ600U1LRrwtlFBZ/9OvhG8HS6w4eWCWr4
	 YGnfNQS3lac0C1++SG/gdK0z5Ko7O6xIs1fvmpxWzGsAjR4TpNLG224BP7aI1McIyP/tK
	 n5uuWDqLDPmLhtS4JHIk1ripjB+/15XGi41/pNlhtAsGEQ3PE+iXZEg2kp81StYlHcAkJ
	 AIgNw+tQDx8NL6OBWhvLSljtx3FwjXnkLV8iG05q1499iO17uDvlzyu48F0LN3+hMoT0Z
	 aQi2583Inl7vKQ7cpcQhJdSXjV27bRyYiTHOClWcBHEz9m+0N3BwdOlaLr0+syvFU8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dd24bka7;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC48A606A320
	for <linux-rdma@vger.kernel.org>; Sun, 27 Dec 2026 14:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC48A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dd24bka7
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f79ad9e321so24846595ad.1
        for <linux-rdma@vger.kernel.org>; Sun, 27 Dec 2026 06:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383565; x=1798988365; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iRUjRWwZ2g2vj+r4DfFfYmlgYj5Mb0AQir3nKTevObk=;
        b=dd24bka7q1ctkT2dZL8lgcr7L4T8e4SL1A1bXJcvktTJr1EQNeFliApnnn+/EcEJlw
         1LFgO1IkjqBEwnnewc+GpesQVzqPtVMHn3W3IqpZinJiYHVJeCe6HD9QkxvqWuh1kZC1
         HmzzzDanW1LEWwQ0DliiD8ssEbSIz71RCWaCqgPIkbqG2JHf9GKT3H3hUDnlcKmgDjH4
         r+K2T/qgFXWjeXORcoJDoKiQFFjwqaz3BRBa2aKA4JmJU7oRGnwyduwCqxY0v3HAejWG
         /+hUzu46285EQLwEThLYzpaxbYKzJWGpF2l4x0oAwQJmIlS0TriX05Pfd0RoLmwm5vOp
         um/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383565; x=1798988365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iRUjRWwZ2g2vj+r4DfFfYmlgYj5Mb0AQir3nKTevObk=;
        b=oD9By52pLf3Dq3tsNtNwqeSmXaHG5uTDKQrIxDk2zS9v6te8hgOMMC07B55nJzYiEA
         xw07tcFNMqw84BEXIfB+1NNMjzTyNvN/Q2Et1RNpj9RkUtBKu8SAu8HN1bys7AZM99Ru
         Q1jVllBbxoTygIfL3EH/cWnJM/U2J3R+mqk0FT34zNv9fTpbJw1vZJKAgerVKPowvxcf
         6uNUcBa9cwKGxuMDTtVGrC83tjHDAaay805iL3sdTHK/pJx40JEcj0H6rDdx9cZQhmtg
         6iw1PHdnq6P17VSZsNuQeXRugAZXdS/ZQKVdODuEQJdpMNTEG2eK6ecWOMT7/rg+rgw6
         TlHA==
X-Forwarded-Encrypted: i=1; AL+hErFYKOik4W7Uifs8iiVei9X8tKr3y/OnM1lqBAny8aYFg4DrGAIFrSUGmI2z0pTX1OOhhPWrwFxjSwms@vger.kernel.org
X-Gm-Message-State: AB4q+uE7iNcue5qscUqnJEJ4Fy700+guj+xddLkhozZAa7ReZIharcQp
	6MdLP3JyLQtSCHtrsLzTxaQSj5T3ilXGao1AqLjiouTcigdlFr2oSTNj
X-Gm-Gg: AZFdTZc0e7+fJwobRi56TuJgjzjJqekCkeMC/2y8VCF10aevPANC3MNiaTMO8Ye8A77
	Kk0yG6Y5T8a+G5mmAxibfpOtEOFjB00iR1eBR3JxFNse3vW3Hs1I/Ui+TLLA9M/FMqscJp3Rj4f
	cpfwz4ZiAh7izitsHJ/b9hq6//7NdttX/I/nelusLP3kdUfhIZ8hocR9GBFMNnv2S9gNKhmqZkF
	cTyUC1Wy/Nk1tWkq/KzNsftVnEUqff75SsBAH4C++i1hgtZ6+Ron6RTNSqvHoErWhgvSojmo5ss
	2pVofY2HFzJnR9Oru4JCg6DTc1mU7IfblYkUG+hX9fU44lYK87YjValgJOQfOLMWFmURpxFw6xl
	k+AzIGTGqhmuze9FnyikoItxfcMhdT4ReLR3SSp4LyJ9ObIiUgiqI+xT2oWqJkhT84vWAUdNA4E
	CCgrEhhMS5AZCk7mbj04rz4ROFxlcDJwNLkttj1+/g0wSM5elKDFvEh+8LRjNF/0EQPaJIJHDFc
	sfdclAypRfLTayeTg176nW0lH8sf4KIPa5O+eG6Gky6JNvuxXXKV/v3sjTRmnqVSCk9C73y3Ar0
	EfyjWFAxfYEqG8S1qL+r0RFPibxnB29g4DiZz//nF1k5U2b9/bnl+OcRvScWztuayc3sueh38uw
	qzlUtMexROcLP9Gwx4Fq4bciN0we8jhs6PWCdqplPT+fwn1hQtFbK0+YeZwbCO2KFMtkvV0cfEM
	6qD/1oHIOpeuqEoG6cMoWBFKdfLIFW
X-Received: by 2002:a17:90a:ae15:b0:3b9:b9e6:9915 with SMTP id 98e67ed59e1d1-3bbbb7d5402mr10632777a91.54.1798383564978;
        Sun, 27 Dec 2026 06:59:24 -0800 (PST)
Received: from manbing-B360-AORUS-GAMING-3-WIFI.dynamic.kbronet.com.tw (180-177-201-98.dynamic.kbronet.com.tw. [180.177.201.98])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3bbf8da3b87sm20700924a91.6.2026.12.27.06.59.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 06:59:24 -0800 (PST)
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
	Eren Chou <manbing3@gmail.com>
Subject: [PATCH net v4 2/2] bonding: annotate data-races around dev->flags
Date: Sun, 27 Dec 2026 22:58:11 +0800
Message-ID: <20261227145811.1464203-3-manbing3@gmail.com>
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

netif_is_bond_master() and netif_is_bond_slave() can be called without
RTNL. For example, the RoCE GID code calls them from a workqueue under
rcu_read_lock() only. The bonding driver updates dev->flags under RTNL
with plain read-modify-writes, which can race with these readers.

bond_master_upper_dev_link() is a likely case:
netdev_master_upper_dev_link() emits NETDEV_CHANGEUPPER, which queues
the RoCE work, and IFF_SLAVE is set right after that.

Use WRITE_ONCE() for these updates. In bond_setup_by_slave(), merge the
two updates into a single store.

bond_setup() is left alone, because it runs before the device is
registered.

This does not change bond_ether_setup() calling ether_setup(), which
resets dev->flags before IFF_MASTER is restored. A lockless reader can
still see that intermediate value.

Found by code review, not by a KCSAN report.

Fixes: 238fdf48f2b5 ("IB/core: Add RoCE table bonding support")
Signed-off-by: Eren Chou <manbing3@gmail.com>
---

Notes:
    Compile-tested only.
    
      v4:
       - new patch

 drivers/net/bonding/bond_main.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index 649741a9d8b3..0004df1965e3 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -1576,8 +1576,9 @@ static void bond_setup_by_slave(struct net_device *bond_dev,
 		slave_dev->addr_len);
 
 	if (slave_dev->flags & IFF_POINTOPOINT) {
-		bond_dev->flags &= ~(IFF_BROADCAST | IFF_MULTICAST);
-		bond_dev->flags |= (IFF_POINTOPOINT | IFF_NOARP);
+		WRITE_ONCE(bond_dev->flags,
+			   (bond_dev->flags & ~(IFF_BROADCAST | IFF_MULTICAST)) |
+			   IFF_POINTOPOINT | IFF_NOARP);
 	}
 	if (was_up)
 		dev_open(bond_dev, NULL);
@@ -1719,14 +1720,14 @@ static int bond_master_upper_dev_link(struct bonding *bond, struct slave *slave,
 	if (err)
 		return err;
 
-	slave->dev->flags |= IFF_SLAVE;
+	WRITE_ONCE(slave->dev->flags, slave->dev->flags | IFF_SLAVE);
 	return 0;
 }
 
 static void bond_upper_dev_unlink(struct bonding *bond, struct slave *slave)
 {
 	netdev_upper_dev_unlink(slave->dev, bond->dev);
-	slave->dev->flags &= ~IFF_SLAVE;
+	WRITE_ONCE(slave->dev->flags, slave->dev->flags & ~IFF_SLAVE);
 }
 
 static void slave_kobj_release(struct kobject *kobj)
@@ -1862,7 +1863,7 @@ static void bond_ether_setup(struct net_device *bond_dev)
 	unsigned int flags = bond_dev->flags & (IFF_SLAVE | IFF_UP);
 
 	ether_setup(bond_dev);
-	bond_dev->flags |= IFF_MASTER | flags;
+	WRITE_ONCE(bond_dev->flags, bond_dev->flags | IFF_MASTER | flags);
 	bond_dev->priv_flags &= ~IFF_TX_SKB_SHARING;
 }
 
-- 
2.43.0

